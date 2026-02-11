# In this assignment, you'll be using the domain model from hw1 (found in the hw1-solution.sql file)
# to create the database structure for "KMDB" (the Kellogg Movie Database).
# The end product will be a report that prints the movies and the top-billed
# cast for each movie in the database.

# To run this file, run the following command at your terminal prompt:
# `rails runner kmdb.rb`

# Requirements/assumptions
#
# - There will only be three movies in the database – the three films
#   that make up Christopher Nolan's Batman trilogy.
# - Movie data includes the movie title, year released, MPAA rating,
#   and studio.
# - There are many studios, and each studio produces many movies, but
#   a movie belongs to a single studio.
# - An actor can be in multiple movies.
# - Everything you need to do in this assignment is marked with TODO!
# - Note rubric explanation for appropriate use of external resources.

# Rubric
#
# There are three deliverables for this assignment, all delivered within
# this repository and submitted via GitHub and Canvas:
# - Generate the models and migration files to match the domain model from hw1.
#   Table and columns should match the domain model. Execute the migration
#   files to create the tables in the database. (5 points)
# - Insert the "Batman" sample data using ruby code. Do not use hard-coded ids.
#   Delete any existing data beforehand so that each run of this script does not
#   create duplicate data. (5 points)
# - Query the data and loop through the results to display output similar to the
#   sample "report" below. (10 points)
# - You are welcome to use external resources for help with the assignment (including
#   colleagues, AI, internet search, etc). However, the solution you submit must
#   utilize the skills and strategies covered in class. Alternate solutions which
#   do not demonstrate an understanding of the approaches used in class will receive
#   significant deductions. Any concern should be raised with faculty prior to the due date.

# Submission
#
# - "Use this template" to create a brand-new "hw2" repository in your
#   personal GitHub account, e.g. https://github.com/<USERNAME>/hw2
# - Do the assignment, committing and syncing often
# - When done, commit and sync a final time before submitting the GitHub
#   URL for the finished "hw2" repository as the "Website URL" for the
#   Homework 2 assignment in Canvas

# Successful sample output is as shown:

# Movies
# ======
# Batman Begins          2005           PG-13  Warner Bros.
# The Dark Knight        2008           PG-13  Warner Bros.
# The Dark Knight Rises  2012           PG-13  Warner Bros.

# Top Cast
# ========
# Batman Begins          Christian Bale        Bruce Wayne
# Batman Begins          Michael Caine         Alfred
# Batman Begins          Liam Neeson           Ra's Al Ghul
# Batman Begins          Katie Holmes          Rachel Dawes
# Batman Begins          Gary Oldman           Commissioner Gordon
# The Dark Knight        Christian Bale        Bruce Wayne
# The Dark Knight        Heath Ledger          Joker
# The Dark Knight        Aaron Eckhart         Harvey Dent
# The Dark Knight        Michael Caine         Alfred
# The Dark Knight        Maggie Gyllenhaal     Rachel Dawes
# The Dark Knight Rises  Christian Bale        Bruce Wayne
# The Dark Knight Rises  Gary Oldman           Commissioner Gordon
# The Dark Knight Rises  Tom Hardy             Bane
# The Dark Knight Rises  Joseph Gordon-Levitt  John Blake
# The Dark Knight Rises  Anne Hathaway         Selina Kyle

# Represented by agent
# ====================
# Christian Bale

# Delete existing data, so you'll start fresh each time this script is run.
# Use `Model.destroy_all` code.
# TODO!

# Generate models and tables, according to the domain model.
# TODO!

# Insert data into the database that reflects the sample data shown above.
# Do not use hard-coded foreign key IDs.
# TODO!

# Prints a header for the movies output
puts "Movies"
puts "======"
puts ""

# Query the movies data and loop through the results to display the movies output.
# TODO!

# Prints a header for the cast output
puts ""
puts "Top Cast"
puts "========"
puts ""

# Query the cast data and loop through the results to display the cast output for each movie.
# TODO!

# Prints a header for the agent's list of represented actors output
puts ""
puts "Represented by agent"
puts "===================="
puts ""

# Query the actor data and loop through the results to display the agent's list of represented actors output.
# TODO!


# kmdb.rb
# Run: rails runner kmdb.rb

# -------------------------
# Delete existing data
# -------------------------
KmdbRepresentation.destroy_all
KmdbCasting.destroy_all
KmdbFilm.destroy_all
KmdbPerformer.destroy_all
KmdbAgent.destroy_all
KmdbStudio.destroy_all

# -------------------------
# Insert sample data
# -------------------------

# Studio
warner = KmdbStudio.new
warner["name"] = "Warner Bros."
warner.save

# Films (movies)
bb = KmdbFilm.new
bb["title"] = "Batman Begins"
bb["year_released"] = 2005
bb["mpaa_rating"] = "PG-13"
bb["kmdb_studio_id"] = warner["id"]
bb.save

tdk = KmdbFilm.new
tdk["title"] = "The Dark Knight"
tdk["year_released"] = 2008
tdk["mpaa_rating"] = "PG-13"
tdk["kmdb_studio_id"] = warner["id"]
tdk.save

tdkr = KmdbFilm.new
tdkr["title"] = "The Dark Knight Rises"
tdkr["year_released"] = 2012
tdkr["mpaa_rating"] = "PG-13"
tdkr["kmdb_studio_id"] = warner["id"]
tdkr.save

# Helper to create performers (actors)
def create_performer(name)
  performer = KmdbPerformer.new
  performer["name"] = name
  performer.save
  performer
end

bale = create_performer("Christian Bale")
caine = create_performer("Michael Caine")
neeson = create_performer("Liam Neeson")
holmes = create_performer("Katie Holmes")
oldman = create_performer("Gary Oldman")

ledger = create_performer("Heath Ledger")
eckhart = create_performer("Aaron Eckhart")
gyllenhaal = create_performer("Maggie Gyllenhaal")

hardy = create_performer("Tom Hardy")
jgl = create_performer("Joseph Gordon-Levitt")
hathaway = create_performer("Anne Hathaway")

# Helper to create castings (roles)
def create_casting(film, performer, character_name)
  casting = KmdbCasting.new
  casting["kmdb_film_id"] = film["id"]
  casting["kmdb_performer_id"] = performer["id"]
  casting["character_name"] = character_name
  casting.save
end

# Batman Begins cast 
create_casting(bb, bale,   "Bruce Wayne")
create_casting(bb, caine,  "Alfred")
create_casting(bb, neeson, "Ra's Al Ghul")
create_casting(bb, holmes, "Rachel Dawes")
create_casting(bb, oldman, "Commissioner Gordon")

# The Dark Knight cast
create_casting(tdk, bale,       "Bruce Wayne")
create_casting(tdk, ledger,     "Joker")
create_casting(tdk, eckhart,    "Harvey Dent")
create_casting(tdk, caine,      "Alfred")
create_casting(tdk, gyllenhaal, "Rachel Dawes")

# The Dark Knight Rises cast
create_casting(tdkr, bale,     "Bruce Wayne")
create_casting(tdkr, oldman,   "Commissioner Gordon")
create_casting(tdkr, hardy,    "Bane")
create_casting(tdkr, jgl,      "John Blake")
create_casting(tdkr, hathaway, "Selina Kyle")

# Agent + representation (sample output expects Christian Bale listed)
agent = KmdbAgent.new
agent["name"] = "KMDB Talent"
agent.save

rep = KmdbRepresentation.new
rep["kmdb_performer_id"] = bale["id"]
rep["kmdb_agent_id"] = agent["id"]
rep.save

# -------------------------
# Report Output
# -------------------------

puts "Movies"
puts "======"
puts ""

films = KmdbFilm.all
for film in films
  studio = KmdbStudio.find_by({ "id" => film["kmdb_studio_id"] })
  puts "#{film["title"].ljust(22)} #{film["year_released"].to_s.ljust(14)} #{film["mpaa_rating"].ljust(5)} #{studio["name"]}"
end

puts ""
puts "Top Cast"
puts "========"
puts ""

for film in films
  castings = KmdbCasting.where({ "kmdb_film_id" => film["id"] })
  for casting in castings
    performer = KmdbPerformer.find_by({ "id" => casting["kmdb_performer_id"] })
    puts "#{film["title"].ljust(22)} #{performer["name"].ljust(20)} #{casting["character_name"]}"
  end
end

puts ""
puts "Represented by agent"
puts "===================="
puts ""

representations = KmdbRepresentation.all
for representation in representations
  performer = KmdbPerformer.find_by({ "id" => representation["kmdb_performer_id"] })
  puts performer["name"]
end