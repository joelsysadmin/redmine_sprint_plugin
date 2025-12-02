class CreateSprints < ActiveRecord::Migration[7.0]
  def change
    create_table :sprints do |t|
      t.integer :project_id, null: false
      t.string :name, null: false
      t.date :start_date
      t.date :end_date
      t.timestamps
    end
    add_index :sprints, :project_id
  end
end
