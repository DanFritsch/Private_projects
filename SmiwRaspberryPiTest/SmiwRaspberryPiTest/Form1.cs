using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.Windows.Forms;

namespace SmiwRaspberryPiTest
{
    public partial class Form1 : Form
    {
        private bool on = false;
        private float angle = 0;
        private float redFactor = 1f;
        private float greenFactor = 0f;
        private float blueFactor = 0f;
        private System.Windows.Forms.Timer timer = new System.Windows.Forms.Timer();
        private Image img;

        public Form1()
        {
            InitializeComponent();
            img = Image.FromFile("C:\\Users\\Boss\\source\\repos\\DanFritsch\\Private_projects\\SmiwRaspberryPiTest\\Cog.png");

            timer.Interval = 30; // rotation speed
            timer.Tick += Timer_Tick;
            timer.Start();
        }

        private void Timer_Tick(object sender, EventArgs e)
        {
            if (!on) return;
            angle += 5f;
            if (angle >= 360f) angle = 0f;
            Invalidate();
        }

        private void OnOff_Click(object sender, EventArgs e)
        {
            on = !on;
            OnOff.Text = on ? "Turn off" : "Turn on";
        }

        protected override void OnPaint(PaintEventArgs e)
        {
            base.OnPaint(e);
            if (img == null) return;

            float[][] matrixElements = {
        new float[] {redFactor, greenFactor, blueFactor, 0, 0},
        new float[] {0, greenFactor, 0, 0, 0},
        new float[] {0, 0, blueFactor, 0, 0},
        new float[] {0, 0, 0, 1, 0},
        new float[] {0, 0, 0, 0, 1}
    };
            ColorMatrix colorMatrix = new ColorMatrix(matrixElements);
            ImageAttributes attr = new ImageAttributes();
            attr.SetColorMatrix(colorMatrix);

            float scale = 0.5f;
            int w = (int)(img.Width * scale);
            int h = (int)(img.Height * scale);

            e.Graphics.TranslateTransform(Width / 2f, Height / 2f);
            e.Graphics.RotateTransform(angle);
            e.Graphics.DrawImage(img,
                new Rectangle(-w / 2, -h / 2, w, h),
                0, 0, img.Width, img.Height,
                GraphicsUnit.Pixel, attr);
            e.Graphics.ResetTransform();
        }

        private void trackBar1_Scroll(object sender, EventArgs e)
        {
            redFactor = 1 - trackBar1.Value / 10f;
            greenFactor = 1f - Math.Abs(5f - trackBar1.Value)/5f;
            blueFactor = trackBar1.Value / 10f;
            Invalidate();
        }
    }
}

