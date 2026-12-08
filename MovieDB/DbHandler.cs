using MySqlConnector;   // NuGet package that lets C# talk to MySQL

namespace MovieDB
{
    // =====================================================================
    //  DATABASE  -  DbHandler.cs
    //  The ONLY file that contains SQL. Every method follows the same 4 steps:
    //    1. open a connection     2. make a command (the SQL)
    //    3. add the values        4. run it
    //
    //  "using" in front of a variable means it is closed automatically at the
    //  end of the method, so connections are never left open.
    // =====================================================================
    internal class DbHandler
    {
        // Where the database is and how to log in (XAMPP default: root, no password).
        static string connectString = "Server=localhost;Database=moviedb;User ID=root;Password=;";

        // ---------- Drop-down lists ----------

        public static List<string> GetAgeRatings()
        {
            return ReadList("SELECT Name FROM age_ratings ORDER BY AgeRatingID");
        }

        public static List<string> GetGenres()
        {
            return ReadList("SELECT Name FROM genres ORDER BY Name");
        }

        // ---------- READ: every movie ----------
        // movies only stores GenreID / AgeRatingID numbers, so JOIN looks up
        // the matching NAMES in the other two tables.
        // W3Schools: https://www.w3schools.com/sql/sql_join_inner.asp
        public static List<Movie> GetMovies()
        {
            List<Movie> movies = new List<Movie>();

            using MySqlConnection conn = new MySqlConnection(connectString);
            conn.Open();

            string sql = @"SELECT m.MovieID, m.Title, g.Name, a.Name, m.OscarWinner, m.EndCreditsScene, m.DurationMins, m.UserRating
                           FROM movies m
                           JOIN genres g ON g.GenreID = m.GenreID
                           JOIN age_ratings a ON a.AgeRatingID = m.AgeRatingID
                           ORDER BY m.Title";

            using MySqlCommand cmd = new MySqlCommand(sql, conn);
            using MySqlDataReader reader = cmd.ExecuteReader();

            // reader.Read() moves to the next row; it returns false when there are no rows left.
            // The numbers 0-7 are the column positions in the SELECT above (counting from 0).
            while (reader.Read())
            {
                movies.Add(new Movie
                {
                    MovieID = reader.GetInt32(0),
                    Title = reader.GetString(1),
                    Genre = reader.GetString(2),
                    AgeRating = reader.GetString(3),
                    OscarWinner = reader.GetBoolean(4),
                    EndCreditsScene = reader.GetBoolean(5),
                    DurationMins = reader.GetInt32(6),
                    UserRating = reader.GetInt32(7)
                });
            }

            return movies;
        }

        // ---------- CREATE: add a movie ----------
        // @title, @genre ... are PARAMETERS (placeholders). The real values are added
        // separately below. This stops a title like  Schindler's List  breaking the SQL,
        // and protects against SQL injection.
        // W3Schools: https://www.w3schools.com/sql/sql_injection.asp
        public static void AddMovie(Movie movie)
        {
            string sql = @"INSERT INTO movies (Title, GenreID, AgeRatingID, OscarWinner, EndCreditsScene, DurationMins, UserRating)
                           VALUES (@title,
                                   (SELECT GenreID FROM genres WHERE Name = @genre),
                                   (SELECT AgeRatingID FROM age_ratings WHERE Name = @rating),
                                   @oscar, @credits, @duration, @userRating)";

            using MySqlConnection conn = new MySqlConnection(connectString);
            conn.Open();

            using MySqlCommand cmd = new MySqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@title", movie.Title);
            cmd.Parameters.AddWithValue("@genre", movie.Genre);
            cmd.Parameters.AddWithValue("@rating", movie.AgeRating);
            cmd.Parameters.AddWithValue("@oscar", movie.OscarWinner);
            cmd.Parameters.AddWithValue("@credits", movie.EndCreditsScene);
            cmd.Parameters.AddWithValue("@duration", movie.DurationMins);
            cmd.Parameters.AddWithValue("@userRating", movie.UserRating);
            cmd.ExecuteNonQuery();   // "NonQuery" = runs SQL that doesn't return rows

            // The database picks the new ID itself (AUTO_INCREMENT) - store it on the movie.
            movie.MovieID = (int)cmd.LastInsertedId;
        }

        // ---------- UPDATE: change a movie ----------
        // WHERE MovieID = @id makes sure only that ONE row changes.
        // W3Schools: https://www.w3schools.com/sql/sql_update.asp
        public static void UpdateMovie(Movie movie)
        {
            string sql = @"UPDATE movies
                           SET Title = @title,
                               GenreID = (SELECT GenreID FROM genres WHERE Name = @genre),
                               AgeRatingID = (SELECT AgeRatingID FROM age_ratings WHERE Name = @rating),
                               OscarWinner = @oscar,
                               EndCreditsScene = @credits,
                               DurationMins = @duration,
                               UserRating = @userRating
                           WHERE MovieID = @id";

            using MySqlConnection conn = new MySqlConnection(connectString);
            conn.Open();

            using MySqlCommand cmd = new MySqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@title", movie.Title);
            cmd.Parameters.AddWithValue("@genre", movie.Genre);
            cmd.Parameters.AddWithValue("@rating", movie.AgeRating);
            cmd.Parameters.AddWithValue("@oscar", movie.OscarWinner);
            cmd.Parameters.AddWithValue("@credits", movie.EndCreditsScene);
            cmd.Parameters.AddWithValue("@duration", movie.DurationMins);
            cmd.Parameters.AddWithValue("@userRating", movie.UserRating);
            cmd.Parameters.AddWithValue("@id", movie.MovieID);
            cmd.ExecuteNonQuery();
        }

        // ---------- DELETE: remove a movie ----------
        // W3Schools: https://www.w3schools.com/sql/sql_delete.asp
        public static void DeleteMovie(int movieID)
        {
            using MySqlConnection conn = new MySqlConnection(connectString);
            conn.Open();

            using MySqlCommand cmd = new MySqlCommand("DELETE FROM movies WHERE MovieID = @id", conn);
            cmd.Parameters.AddWithValue("@id", movieID);
            cmd.ExecuteNonQuery();
        }

        // ---------- Helper ----------
        // Runs a SELECT and returns the first column of every row as a list of text.
        // Used by GetAgeRatings and GetGenres so that code isn't written twice.
        static List<string> ReadList(string sql)
        {
            List<string> list = new List<string>();

            using MySqlConnection conn = new MySqlConnection(connectString);
            conn.Open();

            using MySqlCommand cmd = new MySqlCommand(sql, conn);
            using MySqlDataReader reader = cmd.ExecuteReader();

            while (reader.Read())
            {
                list.Add(reader.GetString(0));
            }

            return list;
        }
    }
}
