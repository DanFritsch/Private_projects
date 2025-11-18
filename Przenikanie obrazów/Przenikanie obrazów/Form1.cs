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
            //if (editor.isTopLoaded() && editor.isBottomLoaded())
            //{
            //    if (AsmSelector.SelectedItem == "Używaj Asm")
            //        editor.multiThreadEdit(true);
            //    else
            //        editor.multiThreadEdit(false);
            //}
            //else 
            //    editor.displaySingleLayer();

            editor.displaySingleLayer();

            InputDisplay.Image = (editor.getResult());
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
            if (AsmSelector.SelectedItem == "Używaj Asm")
                time = editor.multiThreadEdit(true);
            else
                time = editor.multiThreadEdit(false);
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

        
    }
}
