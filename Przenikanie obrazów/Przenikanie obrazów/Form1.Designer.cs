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
            ((System.ComponentModel.ISupportInitialize)InputDisplay).BeginInit();
            SuspendLayout();
            // 
            // ChooseTop
            // 
            ChooseTop.Location = new Point(12, 52);
            ChooseTop.Name = "ChooseTop";
            ChooseTop.Size = new Size(141, 23);
            ChooseTop.TabIndex = 0;
            ChooseTop.Text = "Wybierz górną warstwę";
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
            InputDisplay.Size = new Size(545, 324);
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
            EditImageButton.Text = "Przenikanie";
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
            SaveButton.Text = "Zapisz";
            SaveButton.UseVisualStyleBackColor = true;
            SaveButton.Click += SaveButton_Click;
            // 
            // ChooseBottom
            // 
            ChooseBottom.Location = new Point(12, 97);
            ChooseBottom.Name = "ChooseBottom";
            ChooseBottom.Size = new Size(141, 23);
            ChooseBottom.TabIndex = 4;
            ChooseBottom.Text = "Wybierz dolną warstwę";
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
            // Form1
            // 
            AutoScaleDimensions = new SizeF(7F, 15F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(800, 450);
            Controls.Add(AsmSelector);
            Controls.Add(ChooseBottom);
            Controls.Add(SaveButton);
            Controls.Add(EditImageButton);
            Controls.Add(InputDisplay);
            Controls.Add(ChooseTop);
            Name = "Form1";
            Text = "Form1";
            ((System.ComponentModel.ISupportInitialize)InputDisplay).EndInit();
            ResumeLayout(false);
        }

        #endregion

        private Button ChooseTop;
        private PictureBox InputDisplay;
        private Button EditImageButton;
        private Button SaveButton;
        private Button ChooseBottom;
        private ComboBox AsmSelector;
    }
}
