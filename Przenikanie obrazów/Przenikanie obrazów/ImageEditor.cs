using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Imaging;
using System.Linq;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading.Tasks;
using System.Diagnostics;
using static System.Runtime.InteropServices.JavaScript.JSType;


namespace Przenikanie_obrazów
{
    public class ImageEditor
    {
        private bool topLoaded, bottomLoaded;
        private Bitmap top, bottom, result;
        private double opacity = 0.5;

        [DllImport("Przenikanie.dll")]
        private static extern void SetPixelsAsm(IntPtr scan0, int begin, int end, IntPtr top);


        [DllImport("PrzenikanieCpp.dll", CallingConvention = CallingConvention.Cdecl)]
        private static extern void SetPixelsCpp(IntPtr res, IntPtr top, int begin, int end, int stride, double ratio);


        public void loadTop(string imagePath)
        {
            top = new Bitmap(imagePath);
            topLoaded = true;

        }

        public void loadBottom(string imagePath)
        {
            bottom = new Bitmap(imagePath);
            bottomLoaded = true;

        }

        public bool isTopLoaded() { return topLoaded; }

        public bool isBottomLoaded() { return bottomLoaded; }

        public Bitmap getResult()
        {
            return result;
        }
        public Bitmap getTop()
        {
            return top;
        }
        public Bitmap getBottom()
        {
            return bottom;
        }

        public void setOpacity(double opacityAmount)
        {
            opacity = opacityAmount;
        }

        public long multiThreadEdit(bool useAsm, double opacity, int threadCount = 0)
        {
            if (threadCount <= 0)
                threadCount = Environment.ProcessorCount;

            result = (Bitmap)bottom.Clone();

            if (top.PixelFormat != result.PixelFormat)
                throw new InvalidOperationException("Formats must match");

            int height = result.Height;
            int width = result.Width;
            int rowsPerThread = height / threadCount;
            Rectangle rect = new Rectangle(0, 0, result.Width, result.Height);

            var resData = result.LockBits(rect, ImageLockMode.ReadWrite, result.PixelFormat);
            var topData = top.LockBits(rect, ImageLockMode.ReadOnly, top.PixelFormat);

            IntPtr scan0Res = resData.Scan0;
            IntPtr scan0Top = topData.Scan0;
            int stride = resData.Stride;

            int baseRows = height / threadCount;
            int extra = height % threadCount;


            var sw = Stopwatch.StartNew();

            unsafe
            {
                byte* p = (byte*)resData.Scan0;
                p[0] = 0;   // B
                p[1] = 0;   // G
                p[2] = 255; // R
                p[3] = 255; // A
            }



            Parallel.For(0, threadCount, i =>
            {
                int rowsForThisThread = baseRows + (i < extra ? 1 : 0);

                int firstRow = (baseRows * i) + Math.Min(i, extra);
                int lastRow = firstRow + rowsForThisThread;

                int rowBytes = width * 4;
                int begin = firstRow * rowBytes;
                int end = lastRow * rowBytes;

                if (useAsm)
                {
                    SetPixelsAsm(scan0Res, begin, end, scan0Top);
                }
                else
                {
                    SetPixelsCpp(scan0Res, scan0Top, begin, end, stride, opacity);

                }
            });

            sw.Stop();

            top.UnlockBits(topData);
            result.UnlockBits(resData);

            result.Save("debug_result.png", ImageFormat.Png);

            return sw.ElapsedMilliseconds;
        }

        public void Save(string outputPath)
        {
            result.Save(outputPath);
        }
    }

}