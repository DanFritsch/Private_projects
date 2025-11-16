using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Imaging;
using System.Linq;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading.Tasks;

namespace Nakładanie_się_warstw
{
    public class ImageEditor
    {
        private Bitmap bitmap;
        [DllImport("C:\\Users\\dfrit\\source\\repos\\DanFritsch\\Private_projects\\Nakładanie się warstw\\x64\\Debug\\Nakładanie_Asm.dll")]
        private static extern void SetPixelAsm(IntPtr scan0, int stride, int x, int y);

        public ImageEditor(string imagePath)
        {
            bitmap = new Bitmap(imagePath);
        }

        public void MultiThreadEdit(int threadCount = 0)
        {
            if (threadCount <= 0)
                threadCount = Environment.ProcessorCount;

            Rectangle rect = new Rectangle(0, 0, bitmap.Width, bitmap.Height);
            var bmpData = bitmap.LockBits(rect, ImageLockMode.ReadWrite, bitmap.PixelFormat);
            IntPtr scan0 = bmpData.Scan0;
            int stride = bmpData.Stride;
            int height = bitmap.Height;
            int width = bitmap.Width;

            Console.WriteLine(threadCount);
            int rowsPerThread = height / threadCount;
            Parallel.For(0, threadCount, i =>
            {
                int startY = i * rowsPerThread;
                int endY = (i == threadCount - 1) ? height : startY + rowsPerThread;

                for (int y = startY; y < endY; y++)
                {
                    for (int x = 0; x < width; x++)
                    {
                        SetPixelAsm(scan0, stride, x, y);
                    }
                }
            });

            bitmap.UnlockBits(bmpData);
        }

        public void SetPixelRed(int x, int y)
        {
            

            if (x >= 0 && x < bitmap.Width && y >= 0 && y < bitmap.Height)
            {
                Rectangle rect = new Rectangle(0, 0, bitmap.Width, bitmap.Height); 
                var bmpData = bitmap.LockBits(rect, ImageLockMode.ReadWrite, bitmap.PixelFormat); 
                IntPtr ptr = bmpData.Scan0; int stride = bmpData.Stride; 
                int bytes = Math.Abs(bmpData.Stride) * bitmap.Height; 
                byte[] rgbValues = new byte[bytes]; 

                System.Runtime.InteropServices.Marshal.Copy(ptr, rgbValues, 0, bytes);

                int bytesPerPixel = 4;
                int rowStart = y * stride;

                unsafe
                {
                    fixed (byte* p = rgbValues)
                    {
                        for (int i = 0; i < bitmap.Width; i++)
                            SetPixelAsm((IntPtr)p, stride, i, y);
                    }
                }

                System.Runtime.InteropServices.Marshal.Copy(rgbValues, 0, ptr, bytes);
                bitmap.UnlockBits(bmpData);

            }
            else
            {
                throw new ArgumentOutOfRangeException("Pixels outside range");
            }
           
        }

        public void SetPixelRednoAsm (int x, int y)
        {

            if (x >= 0 && x < bitmap.Width && y >= 0 && y < bitmap.Height)
            {
                bitmap.SetPixel(x, y, Color.Red);
            }
            else
            {
                throw new ArgumentOutOfRangeException("Pixels outside range");
            }
        }

        public void Save(string outputPath)
        {
            bitmap.Save(outputPath);
        }
    }

}
