# MovieDB – learning guide

A simple C# WPF app that stores movies in a MySQL database. You can add, edit, delete and search them.
This guide explains how it works so you can rebuild it or add to it later.

---

## 1. The big picture

The app is split into layers. Each layer only talks to the one next to it.

```
 MainWindow.xaml      what you SEE (boxes, buttons, table)
        │  {Binding ...}
 AddValueViewModel    what the window SHOWS and what the buttons DO
        │
 Repository           middle man – asks for data
        │
 DbHandler            the ONLY file with SQL in it
        │
 MySQL database       moviedb: movies, genres, age_ratings
```

This pattern is called **MVVM** (Model – View – ViewModel):

| Part | File | Job |
|---|---|---|
| **Model** | `Movie.cs` | One movie's data. One `Movie` = one row in the `movies` table. |
| **View** | `MainWindow.xaml` | The layout. No logic. |
| **ViewModel** | `AddValueViewModel.cs` | Values for the boxes, the table list, and the button code. |
| Code-behind | `MainWindow.xaml.cs` | Connects the window to the view model and passes button clicks on. |
| Repository | `Repository.cs` | Passes requests from the view model to the database code. |
| Database | `DbHandler.cs` | Opens the connection and runs SQL. |

**Why split it up?** Each file has one job, so it's easy to find things. If you switched to a different database, only `DbHandler.cs` would change.

---

## 2. What happens when you click "Add Movie"

1. **MainWindow.xaml:** the button has `Click="btnAdd_Click"`.
2. **MainWindow.xaml.cs:** `btnAdd_Click` runs `vm.AddMovie()`.
3. **AddValueViewModel.AddMovie():**
   - `MovieFromForm()` checks the boxes (title not empty, duration is a number) and builds a `Movie`.
   - `Repository.AddMovie(movie)` passes it on.
4. **DbHandler.AddMovie():** runs `INSERT INTO movies ...`.
5. Back in the view model:
   - `LoadMovies()` refills the table from the database.
   - `ClearForm()` empties the boxes.
   - It sets `Message`.
6. The window updates by itself, because of **binding** (see below).

Update and Delete follow the same steps, using `UPDATE` and `DELETE`.

---

## 3. Key ideas

### Binding
In the XAML, `Text="{Binding Title}"` links the text box to the `Title` property in the view model. It works in both directions:
- When you type in the box, `Title` changes.
- When code sets `Title = ""`, the box clears.

`DataContext = vm;` in `MainWindow.xaml.cs` is what tells the window to look in the view model.

`UpdateSourceTrigger=PropertyChanged` means the property updates on every key press. Without it, the property only updates when you click out of the box.

### INotifyPropertyChanged
For code changes to show on screen, the view model has to tell the window "this value changed". Every property follows this pattern:

```csharp
string title = "";                       // private field holds the value
public string Title
{
    get => title;                         // reading it
    set { title = value; Changed("Title"); }   // saving it AND telling the window
}
```

### ObservableCollection
`Movies` is an `ObservableCollection<Movie>`, which is a list that tells the window when items are added or removed. That's why the table updates without any extra code. A normal `List` would not do this.

### The search
`SearchText` is bound to the search box. Every time it changes, `LoadMovies()` runs:

```csharp
Movies.Clear();
string search = SearchText.Trim().ToLower();

foreach (Movie movie in Repository.ReturnMovies())
{
    if (movie.Title.ToLower().Contains(search) || movie.Genre.ToLower().Contains(search))
    {
        Movies.Add(movie);
    }
}
```

- `ToLower()` on both sides makes "dark" match "The Dark Knight".
- An empty search `""` is contained in every title, so everything shows.

### SQL parameters
```csharp
cmd.Parameters.AddWithValue("@title", movie.Title);
```
`@title` in the SQL is a placeholder, and the real value is sent separately. This means:
- A title with an apostrophe, like `Schindler's List`, doesn't break the SQL.
- Nobody can type SQL into a box to attack the database. That attack is called **SQL injection**.

### JOIN
The `movies` table only stores numbers: `GenreID` and `AgeRatingID`. `GetMovies()` uses `JOIN` to look up the matching **names** in `genres` and `age_ratings`.

### Validation with TryParse
```csharp
if (!int.TryParse(Duration, out int mins)) { ... }
```
`int.TryParse` tries to turn text into a number. It returns `false` instead of crashing if the text isn't a whole number.

---

## 4. How to add a new field (checklist)

Use this whenever you add something, such as the end-credits scene, duration or user rating. Do the steps in order:

1. **Database:** add the column in phpMyAdmin:
   `ALTER TABLE movies ADD MyField INT NOT NULL DEFAULT 0;`
2. **Movie.cs:** add a property, e.g. `public int MyField { get; set; }`.
3. **DbHandler.cs:**
   - `GetMovies()`: add `m.MyField` to the SELECT, and read it with the next column number.
   - `AddMovie()`: add it to the `INSERT` column list and `VALUES`, plus a `Parameters.AddWithValue` line.
   - `UpdateMovie()`: add `MyField = @myField` to the `SET` part, plus a `Parameters.AddWithValue` line.
4. **AddValueViewModel.cs:**
   - Add the field and property with `Changed(...)`.
   - Copy it in `SelectedMovie`.
   - Add it in `MovieFromForm()`.
   - Reset it in `ClearForm()`.
5. **MainWindow.xaml:** add the box (`{Binding MyField}`) and a table column.

**Common mistakes**
- If the app crashes on start-up, check the column exists in the database and in the SELECT.
- If it saves but doesn't show when you click a row, you probably missed the `SelectedMovie` part of step 4.
- If a box doesn't update when code changes it, the property is probably missing `Changed("...")`.

---

## 5. Database setup

The database is `moviedb` in phpMyAdmin (XAMPP), with three tables:

| Table | Columns |
|---|---|
| `age_ratings` | AgeRatingID, Name (U, PG, 12+, 15+, 18+) |
| `genres` | GenreID, Name (Action, Comedy, Drama, Horror, Sci-Fi) |
| `movies` | MovieID, Title, GenreID, AgeRatingID, OscarWinner, EndCreditsScene, DurationMins, UserRating |

- `GenreID` and `AgeRatingID` in `movies` are **foreign keys**: they point to rows in the other two tables.
- To add sample films, run `add_80_movies.sql` in phpMyAdmin's SQL tab.

The connection string is in `DbHandler.cs`:
```
Server=localhost;Database=moviedb;User ID=root;Password=;
```
If you set a MySQL password, put it after `Password=`.

---

## 6. Learn more on W3Schools

**C#**
- [Classes and objects](https://www.w3schools.com/cs/cs_classes.php)
- [Properties (get and set)](https://www.w3schools.com/cs/cs_properties.php)
- [Constructors](https://www.w3schools.com/cs/cs_constructors.php)
- [Methods](https://www.w3schools.com/cs/cs_methods.php)
- [Lists](https://www.w3schools.com/cs/cs_list.php)
- [foreach loop](https://www.w3schools.com/cs/cs_foreach_loop.php)
- [If…Else](https://www.w3schools.com/cs/cs_conditions.php)
- [String methods (ToLower, Contains, Trim)](https://www.w3schools.com/cs/cs_strings_methods.php)
- [Interfaces (what `: INotifyPropertyChanged` means)](https://www.w3schools.com/cs/cs_interface.php)

**SQL**
- [SELECT](https://www.w3schools.com/sql/sql_select.asp) · [WHERE](https://www.w3schools.com/sql/sql_where.asp) · [ORDER BY](https://www.w3schools.com/sql/sql_orderby.asp)
- [INSERT INTO](https://www.w3schools.com/sql/sql_insert.asp) · [UPDATE](https://www.w3schools.com/sql/sql_update.asp) · [DELETE](https://www.w3schools.com/sql/sql_delete.asp)
- [INNER JOIN](https://www.w3schools.com/sql/sql_join_inner.asp)
- [ALTER TABLE](https://www.w3schools.com/sql/sql_alter.asp) · [DEFAULT](https://www.w3schools.com/sql/sql_default.asp)
- [Primary key](https://www.w3schools.com/sql/sql_primarykey.asp) · [Foreign key](https://www.w3schools.com/sql/sql_foreignkey.asp) · [Auto increment](https://www.w3schools.com/sql/sql_autoincrement.asp)
- [SQL injection (why we use parameters)](https://www.w3schools.com/sql/sql_injection.asp)

W3Schools doesn't cover WPF or MVVM. For those, Microsoft's own guide is the best source: search **"WPF data binding overview Microsoft Learn"**.

---

## 7. Try it yourself (practice ideas)

1. Add a **Year** field (number, 1888 to now), following the checklist in section 4.
2. Make the search also match the **age rating**, by adding a third `bool` in `LoadMovies()`.
3. Show a **"No movies found"** message when the search finds nothing. Hint: check `Movies.Count == 0`.
4. Stop **duplicate titles**: before adding, loop through `Movies` and check whether the title already exists.
