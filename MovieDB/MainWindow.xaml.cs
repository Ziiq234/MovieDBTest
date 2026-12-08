using System.Windows;

namespace MovieDB
{
    // =====================================================================
    //  CODE-BEHIND  -  MainWindow.xaml.cs
    //  Kept as small as possible on purpose. It only:
    //    1. creates the view model
    //    2. connects it to the window (DataContext)
    //    3. passes button clicks on to the view model
    //  All the real work happens in AddValueViewModel.cs.
    // =====================================================================
    public partial class MainWindow : Window
    {
        AddValueViewModel vm = new AddValueViewModel();

        public MainWindow()
        {
            InitializeComponent();   // builds the window from MainWindow.xaml

            // DataContext tells every {Binding ...} in the XAML where to look.
            // {Binding Title} now means "vm.Title".
            DataContext = vm;
        }

        // "=>" here is a one-line method: when the button is clicked, run vm.AddMovie().
        private void btnAdd_Click(object sender, RoutedEventArgs e) => vm.AddMovie();
        private void btnUpdate_Click(object sender, RoutedEventArgs e) => vm.UpdateMovie();
        private void btnDelete_Click(object sender, RoutedEventArgs e) => vm.DeleteMovie();
        private void btnClear_Click(object sender, RoutedEventArgs e) => vm.ClearForm();
    }
}
