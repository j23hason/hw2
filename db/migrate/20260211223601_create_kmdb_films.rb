class CreateKmdbFilms < ActiveRecord::Migration[8.1]
  def change
    create_table :kmdb_films do |t|
      t.string :title
      t.integer :year_released
      t.string :mpaa_rating
      t.integer :kmdb_studio_id

      t.timestamps
    end
  end
end
