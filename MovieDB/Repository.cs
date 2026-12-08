namespace MovieDB
{
    // =====================================================================
    //  REPOSITORY  -  Repository.cs
    //  The "middle man" between the view model and the database.
    //  The view model asks the Repository for data; the Repository asks DbHandler.
    //  Why bother? If you swap MySQL for something else later, only DbHandler
    //  changes - the view model and window stay exactly the same.
    //
    //  "static" means you call these on the class itself, e.g.
    //  Repository.ReturnGenres(), without needing "new Repository()" first.
    // =====================================================================
    internal class Repository
    {
        public static List<string> ReturnAgeRatings()
        {
            return DbHandler.GetAgeRatings();
        }

        public static List<string> ReturnGenres()
        {
            return DbHandler.GetGenres();
        }

        public static List<Movie> ReturnMovies()
        {
            return DbHandler.GetMovies();
        }

        public static void AddMovie(Movie movie)
        {
            DbHandler.AddMovie(movie);
        }

        // newMovie holds the edited values from the form; oldMovie is the row
        // that was clicked. Copy the ID across so the database knows which row to change.
        public static void UpdateMovie(Movie oldMovie, Movie newMovie)
        {
            newMovie.MovieID = oldMovie.MovieID;
            DbHandler.UpdateMovie(newMovie);
        }

        public static void DeleteMovie(Movie movie)
        {
            DbHandler.DeleteMovie(movie.MovieID);
        }
    }
}
