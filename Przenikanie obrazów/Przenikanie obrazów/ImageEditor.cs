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
        private static extern void SetPixelsAsm(IntPtr scan0, int begin, int end);

        [DllImport("PrzenikanieCpp.dll", CallingConvention = CallingConvention.Cdecl)]
        private static extern void SetPixelsCpp(IntPtr scan0, int begin, int end);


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

        public void setOpacity(double opacityAmount)
        {
            opacity = opacityAmount;
        }

        public void displaySingleLayer()
        {
            if (bottomLoaded)
                result = bottom;
            else if (topLoaded)
                result = top;
        }

        public long multiThreadEdit(bool useAsm = true, int threadCount = 0)
        {

            threadCount = 4;
            if (threadCount <= 0)
                threadCount = Environment.ProcessorCount;

            displaySingleLayer();

            int height = result.Height;
            int width = result.Width;
            int rowsPerThread = height / threadCount;
            Rectangle rect = new Rectangle(0, 0, result.Width, result.Height);
            var bmpData = result.LockBits(rect, ImageLockMode.ReadWrite, result.PixelFormat);
            IntPtr scan0 = bmpData.Scan0;
            int stride = bmpData.Stride;

            int baseRows = height / threadCount;
            int extra = height % threadCount;


            var sw = Stopwatch.StartNew();

            Parallel.For(0, threadCount, i =>
            {
                int rowsForThisThread = baseRows + (i < extra ? 1 : 0);

                int firstRow = (baseRows * i) + Math.Min(i, extra);
                int lastRow = firstRow + rowsForThisThread;

                if (useAsm)
                {
                    int begin = firstRow * stride;
                    int end = lastRow * stride;

                    SetPixelsAsm(scan0, begin, end);
                }
                else
                {
                    int begin = firstRow * stride;
                    int end = lastRow * stride;

                    SetPixelsCpp(scan0, begin, end);
                }
            });

            sw.Stop();

            result.UnlockBits(bmpData);

            return sw.ElapsedMilliseconds;
        }

        public void setRowsAsm(IntPtr scan0, int stride, int firstRow, int lastRow)
        {
            int begin = firstRow * stride;
            int end = lastRow * stride;

            SetPixelsAsm(scan0, begin, end);
        }


        public void Save(string outputPath)
        {
            result.Save(outputPath);
        }
    }

}


