-- 80 more movies for MovieDB (16 per genre). Paste into phpMyAdmin's SQL tab and press Go.
-- Oscar = 1 means it won at least one Oscar; Credits = 1 means it has a mid/post-credits scene.
INSERT INTO movies (Title, GenreID, AgeRatingID, OscarWinner, EndCreditsScene, DurationMins, UserRating)
SELECT m.Title, g.GenreID, a.AgeRatingID, m.Oscar, m.Credits, m.Mins, m.Score
FROM (
    SELECT 'Gladiator' AS Title, 'Action' AS Genre, '15+' AS Rating, 1 AS Oscar, 0 AS Credits, 155 AS Mins, 9 AS Score
    UNION ALL SELECT 'Die Hard'                           , 'Action', '15+', 0, 0, 132, 8
    UNION ALL SELECT 'Top Gun: Maverick'                  , 'Action', '12+', 1, 0, 131, 9
    UNION ALL SELECT 'Mission: Impossible - Fallout'      , 'Action', '12+', 0, 0, 147, 8
    UNION ALL SELECT 'Black Panther'                      , 'Action', '12+', 1, 1, 134, 7
    UNION ALL SELECT 'Avengers: Endgame'                  , 'Action', '12+', 0, 0, 181, 8
    UNION ALL SELECT 'Skyfall'                            , 'Action', '12+', 1, 0, 143, 8
    UNION ALL SELECT 'Casino Royale'                      , 'Action', '12+', 0, 0, 144, 8
    UNION ALL SELECT 'Raiders of the Lost Ark'            , 'Action', 'PG' , 1, 0, 115, 9
    UNION ALL SELECT 'Terminator 2: Judgment Day'         , 'Action', '15+', 1, 0, 137, 9
    UNION ALL SELECT 'Spider-Man: Into the Spider-Verse'  , 'Action', 'PG' , 1, 1, 117, 9
    UNION ALL SELECT 'Kill Bill: Vol. 1'                  , 'Action', '18+', 0, 0, 111, 8
    UNION ALL SELECT 'Logan'                              , 'Action', '15+', 0, 0, 137, 8
    UNION ALL SELECT 'Captain America: The Winter Soldier', 'Action', '12+', 0, 1, 136, 8
    UNION ALL SELECT 'Thor: Ragnarok'                     , 'Action', '12+', 0, 1, 130, 8
    UNION ALL SELECT 'Spider-Man: No Way Home'            , 'Action', '12+', 0, 1, 148, 8
    UNION ALL SELECT 'Shrek'                              , 'Comedy', 'U'  , 1, 0,  90, 8
    UNION ALL SELECT 'Finding Nemo'                       , 'Comedy', 'U'  , 1, 1, 100, 8
    UNION ALL SELECT 'Up'                                 , 'Comedy', 'U'  , 1, 0,  96, 9
    UNION ALL SELECT 'Inside Out'                         , 'Comedy', 'U'  , 1, 1,  95, 8
    UNION ALL SELECT 'Zootropolis'                        , 'Comedy', 'PG' , 1, 0, 108, 8
    UNION ALL SELECT 'The Grand Budapest Hotel'           , 'Comedy', '15+', 1, 0,  99, 8
    UNION ALL SELECT 'Shaun of the Dead'                  , 'Comedy', '15+', 0, 0,  99, 8
    UNION ALL SELECT 'Superbad'                           , 'Comedy', '15+', 0, 0, 113, 7
    UNION ALL SELECT 'Ferris Bueller''s Day Off'          , 'Comedy', '15+', 0, 1, 103, 8
    UNION ALL SELECT 'Groundhog Day'                      , 'Comedy', 'PG' , 0, 0, 101, 8
    UNION ALL SELECT 'Mrs. Doubtfire'                     , 'Comedy', '12+', 1, 0, 125, 7
    UNION ALL SELECT 'Home Alone'                         , 'Comedy', 'PG' , 0, 0, 103, 8
    UNION ALL SELECT 'The Hangover'                       , 'Comedy', '15+', 0, 1, 100, 7
    UNION ALL SELECT 'Elf'                                , 'Comedy', 'PG' , 0, 0,  97, 7
    UNION ALL SELECT 'Ratatouille'                        , 'Comedy', 'U'  , 1, 0, 111, 8
    UNION ALL SELECT 'Monsters, Inc.'                     , 'Comedy', 'U'  , 1, 1,  92, 8
    UNION ALL SELECT 'The Godfather'                      , 'Drama' , '15+', 1, 0, 175, 10
    UNION ALL SELECT 'The Godfather Part II'              , 'Drama' , '15+', 1, 0, 202, 9
    UNION ALL SELECT 'Schindler''s List'                  , 'Drama' , '15+', 1, 0, 195, 10
    UNION ALL SELECT 'Pulp Fiction'                       , 'Drama' , '18+', 1, 0, 154, 9
    UNION ALL SELECT 'Fight Club'                         , 'Drama' , '18+', 0, 0, 139, 9
    UNION ALL SELECT 'Goodfellas'                         , 'Drama' , '18+', 1, 0, 146, 9
    UNION ALL SELECT 'The Green Mile'                     , 'Drama' , '18+', 0, 0, 189, 9
    UNION ALL SELECT 'Saving Private Ryan'                , 'Drama' , '15+', 1, 0, 169, 9
    UNION ALL SELECT 'Whiplash'                           , 'Drama' , '15+', 1, 0, 106, 9
    UNION ALL SELECT 'La La Land'                         , 'Drama' , '12+', 1, 0, 128, 8
    UNION ALL SELECT 'Oppenheimer'                        , 'Drama' , '15+', 1, 0, 180, 9
    UNION ALL SELECT 'The Social Network'                 , 'Drama' , '12+', 1, 0, 120, 8
    UNION ALL SELECT '12 Years a Slave'                   , 'Drama' , '15+', 1, 0, 134, 8
    UNION ALL SELECT 'Good Will Hunting'                  , 'Drama' , '15+', 1, 0, 126, 8
    UNION ALL SELECT 'Rocky'                              , 'Drama' , 'PG' , 1, 0, 120, 8
    UNION ALL SELECT 'The Truman Show'                    , 'Drama' , 'PG' , 0, 0, 103, 8
    UNION ALL SELECT 'The Shining'                        , 'Horror', '15+', 0, 0, 144, 9
    UNION ALL SELECT 'Halloween'                          , 'Horror', '18+', 0, 0,  91, 7
    UNION ALL SELECT 'The Silence of the Lambs'           , 'Horror', '18+', 1, 0, 118, 9
    UNION ALL SELECT 'Jaws'                               , 'Horror', '12+', 1, 0, 124, 9
    UNION ALL SELECT 'Psycho'                             , 'Horror', '15+', 0, 0, 109, 9
    UNION ALL SELECT 'A Nightmare on Elm Street'          , 'Horror', '18+', 0, 0,  91, 7
    UNION ALL SELECT 'The Conjuring'                      , 'Horror', '15+', 0, 0, 112, 7
    UNION ALL SELECT 'Hereditary'                         , 'Horror', '15+', 0, 0, 127, 7
    UNION ALL SELECT 'It'                                 , 'Horror', '15+', 0, 0, 135, 7
    UNION ALL SELECT 'Scream'                             , 'Horror', '18+', 0, 0, 111, 7
    UNION ALL SELECT 'The Babadook'                       , 'Horror', '15+', 0, 0,  94, 7
    UNION ALL SELECT 'Us'                                 , 'Horror', '15+', 0, 0, 116, 7
    UNION ALL SELECT 'Midsommar'                          , 'Horror', '18+', 0, 0, 147, 7
    UNION ALL SELECT 'The Sixth Sense'                    , 'Horror', '15+', 0, 0, 107, 8
    UNION ALL SELECT '28 Days Later'                      , 'Horror', '18+', 0, 0, 113, 8
    UNION ALL SELECT 'The Ring'                           , 'Horror', '15+', 0, 0, 115, 7
    UNION ALL SELECT 'Star Wars: A New Hope'              , 'Sci-Fi', 'U'  , 1, 0, 121, 9
    UNION ALL SELECT 'The Empire Strikes Back'            , 'Sci-Fi', 'U'  , 1, 0, 124, 10
    UNION ALL SELECT 'Back to the Future'                 , 'Sci-Fi', 'PG' , 1, 0, 116, 9
    UNION ALL SELECT 'Blade Runner 2049'                  , 'Sci-Fi', '15+', 1, 0, 164, 8
    UNION ALL SELECT 'E.T. the Extra-Terrestrial'         , 'Sci-Fi', 'U'  , 1, 0, 115, 8
    UNION ALL SELECT 'Jurassic Park'                      , 'Sci-Fi', 'PG' , 1, 0, 127, 9
    UNION ALL SELECT 'Avatar'                             , 'Sci-Fi', '12+', 1, 0, 162, 8
    UNION ALL SELECT 'The Terminator'                     , 'Sci-Fi', '15+', 0, 0, 107, 8
    UNION ALL SELECT 'Arrival'                            , 'Sci-Fi', '12+', 1, 0, 116, 8
    UNION ALL SELECT 'Gravity'                            , 'Sci-Fi', '12+', 1, 0,  91, 8
    UNION ALL SELECT 'The Martian'                        , 'Sci-Fi', '12+', 0, 0, 144, 8
    UNION ALL SELECT 'Ex Machina'                         , 'Sci-Fi', '15+', 1, 0, 108, 8
    UNION ALL SELECT 'Edge of Tomorrow'                   , 'Sci-Fi', '12+', 0, 0, 113, 8
    UNION ALL SELECT 'Everything Everywhere All at Once'  , 'Sci-Fi', '15+', 1, 0, 139, 8
    UNION ALL SELECT 'WALL-E'                             , 'Sci-Fi', 'U'  , 1, 0,  98, 9
    UNION ALL SELECT 'District 9'                         , 'Sci-Fi', '15+', 0, 0, 112, 8
) AS m
JOIN genres g      ON g.Name = m.Genre
JOIN age_ratings a ON a.Name = m.Rating;
