namespace SmiwRaspberryPiTest
{
    partial class Form1
    {
        /// <summary>
        ///  Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        ///  Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        ///  Required method for Designer support - do not modify
        ///  the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            OnOff = new Button();
            trackBar1 = new TrackBar();
            ((System.ComponentModel.ISupportInitialize)trackBar1).BeginInit();
            SuspendLayout();
            // 
            // OnOff
            // 
            OnOff.AccessibleDescription = "Button that turns the app functionality on and off";
            OnOff.AccessibleName = "OnOffButton";
            OnOff.Location = new Point(341, 12);
            OnOff.Name = "OnOff";
            OnOff.Size = new Size(144, 75);
            OnOff.TabIndex = 0;
            OnOff.Text = "Turn on";
            OnOff.UseVisualStyleBackColor = true;
            OnOff.Click += OnOff_Click;
            // 
            // trackBar1
            // 
            trackBar1.Location = new Point(172, 375);
            trackBar1.Name = "trackBar1";
            trackBar1.Size = new Size(488, 45);
            trackBar1.TabIndex = 1;
            trackBar1.Scroll += trackBar1_Scroll;
            // 
            // Form1
            // 
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            BackgroundImage = Properties.Resources.BackgroundPark;
            BackgroundImageLayout = ImageLayout.Stretch;
            ClientSize = new Size(800, 450);
            Controls.Add(trackBar1);
            Controls.Add(OnOff);
            DoubleBuffered = true;
            Name = "Form1";
            Text = "Form1";
            ((System.ComponentModel.ISupportInitialize)trackBar1).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion
        private Button OnOff;
        private TrackBar trackBar1;
    }
}
