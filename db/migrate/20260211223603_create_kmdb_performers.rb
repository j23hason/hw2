class CreateKmdbPerformers < ActiveRecord::Migration[8.1]
  def change
    create_table :kmdb_performers do |t|
      t.string :name

      t.timestamps
    end
  end
end
