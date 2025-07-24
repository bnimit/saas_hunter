class CreatePosts < ActiveRecord::Migration[8.0]
  def change
    create_table :posts do |t|
      t.references :idea, null: false, foreign_key: true
      t.text :content
      t.string :post_url
      t.datetime :posted_at

      t.timestamps
    end
  end
end
