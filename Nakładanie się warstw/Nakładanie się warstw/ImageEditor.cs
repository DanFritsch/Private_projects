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
        [DllImport("Nakładanie_Asm.dll")]
        private static extern void MyProc1(IntPtr scan0, int stride, int x, int y);

        public ImageEditor(string imagePath)
        {
            bitmap = new Bitmap(imagePath);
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

                
                //{
                //    int i = rowStart + x * bytesPerPixel;
                //    rgbValues[i + 0] = 0;   // Blue
                //    rgbValues[i + 1] = 0;   // Green
                //    rgbValues[i + 2] = 255; // Red
                //    rgbValues[i + 3] = 255; // Alpha
                //}

                unsafe
                {
                    fixed (byte* p = rgbValues)
                    {
                        MyProc1((IntPtr)p, stride, x, y);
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
