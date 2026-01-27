using System.IO;

namespace Przenikanie_obrazów
{
    public partial class Form1 : Form
    {
        private ImageEditor editor = new ImageEditor();
        public Form1()
        {
            InitializeComponent();
            AsmSelector.SelectedItem = "Używaj Asm";
        }
        public void updateDisplay()
        {
            InputDisplay.Image = (editor.getResult());
            TopLayerImage.Image = (editor.getTop());
            BottomLayerImage.Image = (editor.getBottom());
        }
        private void ChooseTop_Click(object sender, EventArgs e)
        {
            string inputPath;
            using (var dialog = new OpenFileDialog())
            {

                dialog.Filter = "Image Files|*.bmp;*.png;*.jpg;*.jpeg;*.gif|All Files|*.*";

                if (dialog.ShowDialog() == DialogResult.OK)
                {
                    inputPath = dialog.FileName;

                    editor.loadTop(inputPath);

                    updateDisplay();
                    EditImageButton.Enabled = true;
                    SaveButton.Enabled = true;

                }
                else
                {
                    inputPath = null;
                }
            }
        }

        private void ChooseBottom_Click(object sender, EventArgs e)
        {
            string inputPath;
            using (var dialog = new OpenFileDialog())
            {

                dialog.Filter = "Image Files|*.bmp;*.png;*.jpg;*.jpeg;*.gif|All Files|*.*";

                if (dialog.ShowDialog() == DialogResult.OK)
                {
                    inputPath = dialog.FileName;

                    editor.loadBottom(inputPath);

                    updateDisplay();
                    EditImageButton.Enabled = true;
                    SaveButton.Enabled = true;

                }
                else
                {
                    inputPath = null;
                }
            }
        }

        private void EditImageButton_Click(object sender, EventArgs e)
        {
            long time;
            double opacity = (Double)OpacitySlider.Value / 100;
            if (AsmSelector.SelectedItem == "Używaj Asm")
                time = editor.multiThreadEdit(true, opacity, (int)ThreadCounter.Value);
            else
                time = editor.multiThreadEdit(false, opacity);
            updateDisplay();
            MessageBox.Show("Obraz przetworzono w " + time + " milisekund.");
        }

        private void SaveButton_Click(object sender, EventArgs e)
        {
            using (var dialog = new FolderBrowserDialog())
            {
                dialog.Description = "Choose a folder to save the file";

                if (dialog.ShowDialog() == DialogResult.OK)
                {
                    string folder = dialog.SelectedPath;
                    string outputPath = Path.Combine(folder, "result.png");
                    editor.Save(outputPath);
                }
            }
        }

        private void OpacitySlider_Scroll(object sender, EventArgs e)
        {
            OpacityLabel.Text = "Opacity: " + OpacitySlider.Value.ToString() + "%";
        }

    }
}