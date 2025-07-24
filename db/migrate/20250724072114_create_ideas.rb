class CreateIdeas < ActiveRecord::Migration[8.0]
  def change
    create_table :ideas do |t|
      t.string :title
      t.text :summary
      t.integer :difficulty_score
      t.integer :market_potential
      t.string :reddit_post_id
      t.string :extracted_tags
      t.float :sentiment_score
      t.boolean :recurring
      t.string :category
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
