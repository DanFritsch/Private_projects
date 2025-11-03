using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading.Tasks;

namespace Nakładanie_się_warstw
{
    internal class Program
    {
        static void Main(string[] args)
        {
            string projectDir = Directory.GetParent(AppDomain.CurrentDomain.BaseDirectory).Parent.Parent.FullName;
            string source = Path.Combine(projectDir, "Eddie_lowres.bmp");
            var editor = new ImageEditor(source);
            editor.SetPixelRed(45, 33);
            //for (int i = 0; i < 45; i++) { editor.SetPixelRednoAsm(i, 33); }
            editor.Save(Path.Combine(projectDir, "Wyjscie.bmp"));
        }
    }
}
