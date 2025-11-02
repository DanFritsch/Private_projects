using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading.Tasks;

namespace Nakładanie_się_warstw
{
    public class ImageEditor
    {
        private Bitmap bitmap;
        [DllImport("Nakładanie_Asm.dll")]
        static extern int MyProc1(IntPtr scan0, int width, int height, int x, int y);

        public ImageEditor(string imagePath)
        {
            bitmap = new Bitmap(imagePath);
        }

        public void SetPixelRed(int x, int y)
        {
            
            if (x >= 0 && x < bitmap.Width && y >= 0 && y < bitmap.Height)
            {
                SetPixelAsm(x, y);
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

        public void SetPixelAsm(int x, int y)
        {
            Rectangle rect = new Rectangle(0, 0, bitmap.Width, bitmap.Height);
            var bmpData = bitmap.LockBits(rect, System.Drawing.Imaging.ImageLockMode.ReadWrite,
                                          bitmap.PixelFormat);

            IntPtr ptr = bmpData.Scan0;

            MyProc1(ptr, bitmap.Width, bitmap.Height, x, y);

            bitmap.UnlockBits(bmpData);
        }

        public void Save(string outputPath)
        {
            bitmap.Save(outputPath);
        }
    }

}
