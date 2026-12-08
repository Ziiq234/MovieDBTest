namespace MovieDB
{
    // =====================================================================
    //  MODEL  -  Movie.cs
    //  One Movie object = one row in the "movies" table in the database.
    //  It only holds data. It does not talk to the database or the window.
    // =====================================================================
    public class Movie
    {
        // { get; set; } is an "auto property": other code can read and change it.
        // W3Schools: https://www.w3schools.com/cs/cs_properties.php
        public int MovieID { get; set; }             // the row's unique ID (primary key)
        public string Title { get; set; } = "";      // = "" so it is never null
        public string Genre { get; set; } = "";      // the genre NAME, e.g. "Action"
        public string AgeRating { get; set; } = "";  // the rating NAME, e.g. "12+"
        public bool OscarWinner { get; set; }        // true / false
        public bool EndCreditsScene { get; set; }    // true / false
        public int DurationMins { get; set; }        // length in minutes, e.g. 148
        public int UserRating { get; set; }          // 0 = not rated, 1-10

        // ----- Text shown in the table -----
        // "=>" means: work this out every time it is read (read-only property).
        // "condition ? a : b" is a short if/else: if condition is true use a, otherwise b.
        // W3Schools: https://www.w3schools.com/cs/cs_conditions.php
        public string OscarText => OscarWinner ? "Yes" : "";
        public string EndCreditsText => EndCreditsScene ? "Yes" : "";
        public string UserRatingText => UserRating > 0 ? $"{UserRating}/10" : "";

        // 148 minutes -> "2h 28m".  "/" gives whole hours, "%" gives the minutes left over.
        // $"..." lets you put {values} inside a string (string interpolation).
        public string DurationText => DurationMins > 0 ? $"{DurationMins / 60}h {DurationMins % 60:00}m" : "";
    }
}
