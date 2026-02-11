class CreateKmdbCastings < ActiveRecord::Migration[8.1]
  def change
    create_table :kmdb_castings do |t|
      t.integer :kmdb_film_id
      t.integer :kmdb_performer_id
      t.string :character_name

      t.timestamps
    end
  end
end
