# db/migrate/..._create_tasks.rb
class CreateTasks < ActiveRecord::Migration[7.0]
  def change
    create_table :tasks do |t|
      t.string :title
      t.text :description
      t.datetime :due_date
      t.integer :status, default: 0
      t.integer :priority, default: 1
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
