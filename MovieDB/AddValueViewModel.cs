using System.Collections.ObjectModel;   // ObservableCollection
using System.ComponentModel;            // INotifyPropertyChanged

namespace MovieDB
{
    // =====================================================================
    //  VIEW MODEL  -  AddValueViewModel.cs
    //  Holds everything the window shows and does all the work behind the buttons.
    //  The window never reads its text boxes directly - instead each box is
    //  BOUND to a property here, e.g.  Text="{Binding Title}"  in MainWindow.xaml.
    //
    //  INotifyPropertyChanged = "I will tell the window when one of my values changes,
    //  so it can redraw that box". Without it, setting Title = "" in code would not
    //  clear the text box on screen.
    // =====================================================================
    public class AddValueViewModel : INotifyPropertyChanged
    {
        // ---------------- Boxes on the form ----------------
        // Pattern for every box: a private field holds the value, and the public
        // property's "set" saves it and calls Changed(...) so the screen updates.

        string title = "";
        public string Title { get => title; set { title = value; Changed("Title"); } }

        string genre = "Action";
        public string Genre { get => genre; set { genre = value; Changed("Genre"); } }

        // Duration is text (string) because it comes from a text box.
        // It is checked and turned into a number in MovieFromForm().
        string duration = "";
        public string Duration { get => duration; set { duration = value; Changed("Duration"); } }

        string ageRating = "U";
        public string AgeRating { get => ageRating; set { ageRating = value; Changed("AgeRating"); } }

        // Slider: 0 = not rated, 1-10
        int userRating;
        public int UserRating { get => userRating; set { userRating = value; Changed("UserRating"); } }

        bool oscarWinner;
        public bool OscarWinner { get => oscarWinner; set { oscarWinner = value; Changed("OscarWinner"); } }

        bool endCreditsScene;
        public bool EndCreditsScene { get => endCreditsScene; set { endCreditsScene = value; Changed("EndCreditsScene"); } }

        // ---------------- Drop-down lists (loaded from the database) ----------------
        public List<string> Genres { get => Repository.ReturnGenres(); }
        public List<string> AgeRatings { get => Repository.ReturnAgeRatings(); }

        // ---------------- The table ----------------
        // ObservableCollection is a List that tells the window when items are
        // added or removed, so the table updates by itself.
        public ObservableCollection<Movie> Movies { get; } = new ObservableCollection<Movie>();

        // ---------------- Search box ----------------
        // Every time the search text changes, reload the table with only the matches.
        string searchText = "";
        public string SearchText
        {
            get => searchText;
            set
            {
                searchText = value;
                Changed("SearchText");
                LoadMovies();
            }
        }

        // ---------------- Constructor ----------------
        // Runs once when the view model is created ("new AddValueViewModel()").
        // W3Schools: https://www.w3schools.com/cs/cs_constructors.php
        public AddValueViewModel()
        {
            LoadMovies();
        }

        // Fills the table from the database, keeping only movies that match the search.
        // ToLower() on both sides makes the search ignore capital letters.
        // W3Schools: https://www.w3schools.com/cs/cs_foreach_loop.php
        //            https://www.w3schools.com/cs/cs_strings_methods.php
        public void LoadMovies()
        {
            Movies.Clear();
            string search = SearchText.Trim().ToLower();

            foreach (Movie movie in Repository.ReturnMovies())
            {
                bool titleMatches = movie.Title.ToLower().Contains(search);
                bool genreMatches = movie.Genre.ToLower().Contains(search);

                // An empty search ("") is contained in every title, so everything shows.
                if (titleMatches || genreMatches)
                {
                    Movies.Add(movie);
                }
            }
        }

        // ---------------- Clicking a row ----------------
        // The table's SelectedItem is bound to this. When a row is clicked,
        // copy that movie's values into the boxes so they can be edited.
        Movie? selectedMovie;   // "?" means it is allowed to be null (nothing selected)
        public Movie? SelectedMovie
        {
            get => selectedMovie;
            set
            {
                selectedMovie = value;
                Changed("SelectedMovie");
                if (value != null)
                {
                    Title = value.Title;
                    Genre = value.Genre;
                    Duration = value.DurationMins > 0 ? value.DurationMins.ToString() : "";
                    AgeRating = value.AgeRating;
                    UserRating = value.UserRating;
                    OscarWinner = value.OscarWinner;
                    EndCreditsScene = value.EndCreditsScene;
                }
            }
        }

        // ---------------- Message under the buttons ----------------
        string message = "";
        public string Message { get => message; set { message = value; Changed("Message"); } }

        // ---------------- Validation ----------------
        // Checks the boxes. If something is wrong it shows a message and returns null,
        // otherwise it builds a new Movie from the boxes.
        Movie? MovieFromForm()
        {
            if (Title.Trim() == "")
            {
                Message = "Enter a title.";
                return null;
            }

            // int.TryParse tries to turn text into a number. It returns false
            // (instead of crashing) if the text isn't a whole number.
            if (!int.TryParse(Duration.Trim(), out int mins) || mins < 1 || mins > 600)
            {
                Message = "Enter the duration in minutes (1-600).";
                return null;
            }

            return new Movie
            {
                Title = Title.Trim(),
                Genre = Genre,
                AgeRating = AgeRating,
                OscarWinner = OscarWinner,
                EndCreditsScene = EndCreditsScene,
                DurationMins = mins,
                UserRating = UserRating
            };
        }

        // ---------------- Buttons ----------------
        // Each one: check the form -> save to the database -> reload the table -> clear the form.

        public void AddMovie()
        {
            Movie? movie = MovieFromForm();
            if (movie == null) return;

            Repository.AddMovie(movie);
            LoadMovies();
            ClearForm();
            Message = $"Added {movie.Title}.";
        }

        public void UpdateMovie()
        {
            if (SelectedMovie == null)
            {
                Message = "Pick a movie in the table first.";
                return;
            }
            Movie? movie = MovieFromForm();
            if (movie == null) return;

            Repository.UpdateMovie(SelectedMovie, movie);
            LoadMovies();
            ClearForm();
            Message = $"Updated {movie.Title}.";
        }

        public void DeleteMovie()
        {
            if (SelectedMovie == null)
            {
                Message = "Pick a movie in the table first.";
                return;
            }
            Movie movie = SelectedMovie;   // keep it - reloading the table clears the selection

            Repository.DeleteMovie(movie);
            LoadMovies();
            ClearForm();
            Message = $"Deleted {movie.Title}.";
        }

        public void ClearForm()
        {
            SelectedMovie = null;
            Title = "";
            Genre = "Action";
            Duration = "";
            AgeRating = "U";
            UserRating = 0;
            OscarWinner = false;
            EndCreditsScene = false;
            Message = "";
        }

        // ---------------- Telling the window something changed ----------------
        // The window listens to this event. Changed("Title") means
        // "the Title value is new - redraw whatever is bound to Title".
        public event PropertyChangedEventHandler? PropertyChanged;
        void Changed(string name) => PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(name));
    }
}
