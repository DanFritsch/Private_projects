using Windows.UI.Xaml.Controls;
using Windows.UI.Xaml.Media.Imaging;
using Windows.UI.Xaml;
using Windows.UI.Xaml.Media;

namespace IoTCore
{
    public sealed partial class MainPage : Page
    {
        private bool on = false;
        private double angle = 0;
        private DispatcherTimer timer;

        public MainPage()
        {
            InitializeComponent();

            CogImage.Source = new BitmapImage(
                new System.Uri("ms-appx:///Assets/Cog.png"));

            timer = new DispatcherTimer();
            timer.Interval = System.TimeSpan.FromMilliseconds(30);
            timer.Tick += Timer_Tick;
            timer.Start();
        }

        private void Timer_Tick(object sender, object e)
        {
            if (!on) return;

            angle += 5;
            if (angle >= 360) angle = 0;

            CogRotation.Angle = angle;
        }

        private void OnOff_Click(object sender, RoutedEventArgs e)
        {
            on = !on;
            OnOff.Content = on ? "Turn off" : "Turn on";
        }

        private void trackBar1_Scroll(object sender,
            Windows.UI.Xaml.Controls.Primitives.RangeBaseValueChangedEventArgs e)
        {
            double value = e.NewValue / 10.0;

            CogImage.Opacity = 0.5 + value * 0.5;
        }
    }
}
