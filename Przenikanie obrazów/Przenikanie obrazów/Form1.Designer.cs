namespace Przenikanie_obrazów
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
            ChooseTop = new Button();
            InputDisplay = new PictureBox();
            EditImageButton = new Button();
            SaveButton = new Button();
            ChooseBottom = new Button();
            AsmSelector = new ComboBox();
            TopLayerImage = new PictureBox();
            BottomLayerImage = new PictureBox();
            OpacitySlider = new TrackBar();
            OpacityLabel = new Label();
            ThreadCounter = new NumericUpDown();
            ThreadLabel = new Label();
            ((System.ComponentModel.ISupportInitialize)InputDisplay).BeginInit();
            ((System.ComponentModel.ISupportInitialize)TopLayerImage).BeginInit();
            ((System.ComponentModel.ISupportInitialize)BottomLayerImage).BeginInit();
            ((System.ComponentModel.ISupportInitialize)OpacitySlider).BeginInit();
            ((System.ComponentModel.ISupportInitialize)ThreadCounter).BeginInit();
            SuspendLayout();
            // 
            // ChooseTop
            // 
            ChooseTop.Location = new Point(12, 52);
            ChooseTop.Name = "ChooseTop";
            ChooseTop.Size = new Size(141, 23);
            ChooseTop.TabIndex = 0;
            ChooseTop.Text = "Choose top layer";
            ChooseTop.UseVisualStyleBackColor = true;
            ChooseTop.Click += ChooseTop_Click;
            // 
            // InputDisplay
            // 
            InputDisplay.BackColor = SystemColors.ActiveCaptionText;
            InputDisplay.BackgroundImageLayout = ImageLayout.Center;
            InputDisplay.BorderStyle = BorderStyle.FixedSingle;
            InputDisplay.Location = new Point(184, 27);
            InputDisplay.Name = "InputDisplay";
            InputDisplay.Size = new Size(688, 370);
            InputDisplay.SizeMode = PictureBoxSizeMode.Zoom;
            InputDisplay.TabIndex = 1;
            InputDisplay.TabStop = false;
            // 
            // EditImageButton
            // 
            EditImageButton.Enabled = false;
            EditImageButton.Location = new Point(12, 207);
            EditImageButton.Name = "EditImageButton";
            EditImageButton.Size = new Size(141, 23);
            EditImageButton.TabIndex = 2;
            EditImageButton.Text = "Overlay";
            EditImageButton.UseVisualStyleBackColor = true;
            EditImageButton.Click += EditImageButton_Click;
            // 
            // SaveButton
            // 
            SaveButton.Enabled = false;
            SaveButton.Location = new Point(12, 343);
            SaveButton.Name = "SaveButton";
            SaveButton.Size = new Size(141, 23);
            SaveButton.TabIndex = 3;
            SaveButton.Text = "Save";
            SaveButton.UseVisualStyleBackColor = true;
            SaveButton.Click += SaveButton_Click;
            // 
            // ChooseBottom
            // 
            ChooseBottom.Location = new Point(12, 97);
            ChooseBottom.Name = "ChooseBottom";
            ChooseBottom.Size = new Size(141, 23);
            ChooseBottom.TabIndex = 4;
            ChooseBottom.Text = "Choose bottom layer";
            ChooseBottom.UseVisualStyleBackColor = true;
            ChooseBottom.Click += ChooseBottom_Click;
            // 
            // AsmSelector
            // 
            AsmSelector.ForeColor = Color.Black;
            AsmSelector.FormattingEnabled = true;
            AsmSelector.Items.AddRange(new object[] { "Używaj Asm", "Nie używaj Asm" });
            AsmSelector.Location = new Point(12, 168);
            AsmSelector.Name = "AsmSelector";
            AsmSelector.Size = new Size(141, 23);
            AsmSelector.TabIndex = 5;
            // 
            // TopLayerImage
            // 
            TopLayerImage.BackColor = SystemColors.InactiveCaptionText;
            TopLayerImage.BackgroundImageLayout = ImageLayout.Center;
            TopLayerImage.BorderStyle = BorderStyle.FixedSingle;
            TopLayerImage.Location = new Point(906, 27);
            TopLayerImage.Name = "TopLayerImage";
            TopLayerImage.Size = new Size(254, 140);
            TopLayerImage.SizeMode = PictureBoxSizeMode.Zoom;
            TopLayerImage.TabIndex = 6;
            TopLayerImage.TabStop = false;
            // 
            // BottomLayerImage
            // 
            BottomLayerImage.BackColor = SystemColors.InactiveCaptionText;
            BottomLayerImage.BackgroundImageLayout = ImageLayout.Center;
            BottomLayerImage.BorderStyle = BorderStyle.FixedSingle;
            BottomLayerImage.Location = new Point(906, 257);
            BottomLayerImage.Name = "BottomLayerImage";
            BottomLayerImage.Size = new Size(254, 140);
            BottomLayerImage.SizeMode = PictureBoxSizeMode.Zoom;
            BottomLayerImage.TabIndex = 7;
            BottomLayerImage.TabStop = false;
            // 
            // OpacitySlider
            // 
            OpacitySlider.Location = new Point(430, 414);
            OpacitySlider.Maximum = 100;
            OpacitySlider.Name = "OpacitySlider";
            OpacitySlider.Size = new Size(442, 45);
            OpacitySlider.TabIndex = 8;
            OpacitySlider.Value = 50;
            OpacitySlider.Scroll += OpacitySlider_Scroll;
            // 
            // OpacityLabel
            // 
            OpacityLabel.AutoSize = true;
            OpacityLabel.Location = new Point(244, 414);
            OpacityLabel.Name = "OpacityLabel";
            OpacityLabel.Size = new Size(76, 15);
            OpacityLabel.TabIndex = 9;
            OpacityLabel.Text = "Opacity: 50%";
            // 
            // ThreadCounter
            // 
            ThreadCounter.Location = new Point(12, 275);
            ThreadCounter.Name = "ThreadCounter";
            ThreadCounter.Size = new Size(59, 23);
            ThreadCounter.TabIndex = 10;
            // 
            // ThreadLabel
            // 
            ThreadLabel.AutoSize = true;
            ThreadLabel.Location = new Point(12, 257);
            ThreadLabel.Name = "ThreadLabel";
            ThreadLabel.Size = new Size(159, 15);
            ThreadLabel.TabIndex = 11;
            ThreadLabel.Text = "Number of threads (0 - auto)";
            // 
            // Form1
            // 
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(1202, 479);
            Controls.Add(ThreadLabel);
            Controls.Add(ThreadCounter);
            Controls.Add(OpacityLabel);
            Controls.Add(OpacitySlider);
            Controls.Add(BottomLayerImage);
            Controls.Add(TopLayerImage);
            Controls.Add(AsmSelector);
            Controls.Add(ChooseBottom);
            Controls.Add(SaveButton);
            Controls.Add(EditImageButton);
            Controls.Add(InputDisplay);
            Controls.Add(ChooseTop);
            Name = "Form1";
            Text = "Form1";
            ((System.ComponentModel.ISupportInitialize)InputDisplay).EndInit();
            ((System.ComponentModel.ISupportInitialize)TopLayerImage).EndInit();
            ((System.ComponentModel.ISupportInitialize)BottomLayerImage).EndInit();
            ((System.ComponentModel.ISupportInitialize)OpacitySlider).EndInit();
            ((System.ComponentModel.ISupportInitialize)ThreadCounter).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Button ChooseTop;
        private PictureBox InputDisplay;
        private Button EditImageButton;
        private Button SaveButton;
        private Button ChooseBottom;
        private ComboBox AsmSelector;
        private PictureBox TopLayerImage;
        private PictureBox BottomLayerImage;
        private TrackBar OpacitySlider;
        private Label OpacityLabel;
        private NumericUpDown ThreadCounter;
        private Label ThreadLabel;
    }
}
