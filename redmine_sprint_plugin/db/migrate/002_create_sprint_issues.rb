class CreateSprintIssues < ActiveRecord::Migration[7.0]
  def change
    create_table :sprint_issues do |t|
      t.integer :sprint_id, null: false
      t.integer :issue_id, null: false
      t.timestamps
    end
    add_index :sprint_issues, [:sprint_id, :issue_id], unique: true
  end
end
