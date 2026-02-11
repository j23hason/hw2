class CreateKmdbRepresentations < ActiveRecord::Migration[8.1]
  def change
    create_table :kmdb_representations do |t|
      t.integer :kmdb_performer_id
      t.integer :kmdb_agent_id

      t.timestamps
    end
  end
end
