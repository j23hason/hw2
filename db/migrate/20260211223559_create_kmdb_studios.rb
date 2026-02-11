class CreateKmdbStudios < ActiveRecord::Migration[8.1]
  def change
    create_table :kmdb_studios do |t|
      t.string :name

      t.timestamps
    end
  end
end
