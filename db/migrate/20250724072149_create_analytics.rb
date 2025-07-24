class CreateAnalytics < ActiveRecord::Migration[8.0]
  def change
    create_table :analytics do |t|
      t.references :idea, null: false, foreign_key: true
      t.integer :views
      t.integer :upvotes
      t.integer :bookmarks

      t.timestamps
    end
  end
end
