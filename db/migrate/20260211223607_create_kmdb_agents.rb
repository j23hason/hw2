class CreateKmdbAgents < ActiveRecord::Migration[8.1]
  def change
    create_table :kmdb_agents do |t|
      t.string :name

      t.timestamps
    end
  end
end
