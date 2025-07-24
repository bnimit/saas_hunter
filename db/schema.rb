# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_07_24_072334) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "analytics", force: :cascade do |t|
    t.bigint "idea_id", null: false
    t.integer "views"
    t.integer "upvotes"
    t.integer "bookmarks"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["idea_id"], name: "index_analytics_on_idea_id"
  end

  create_table "bookmarks", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "idea_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["idea_id"], name: "index_bookmarks_on_idea_id"
    t.index ["user_id"], name: "index_bookmarks_on_user_id"
  end

  create_table "categories", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "idea_tags", force: :cascade do |t|
    t.bigint "idea_id", null: false
    t.bigint "tag_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["idea_id"], name: "index_idea_tags_on_idea_id"
    t.index ["tag_id"], name: "index_idea_tags_on_tag_id"
  end

  create_table "ideas", force: :cascade do |t|
    t.string "title"
    t.text "summary"
    t.integer "difficulty_score"
    t.integer "market_potential"
    t.string "reddit_post_id"
    t.string "extracted_tags"
    t.float "sentiment_score"
    t.boolean "recurring"
    t.string "category"
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "category_id", null: false
    t.index ["category_id"], name: "index_ideas_on_category_id"
    t.index ["user_id"], name: "index_ideas_on_user_id"
  end

  create_table "posts", force: :cascade do |t|
    t.bigint "idea_id", null: false
    t.text "content"
    t.string "post_url"
    t.datetime "posted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["idea_id"], name: "index_posts_on_idea_id"
  end

  create_table "tags", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email"
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "analytics", "ideas"
  add_foreign_key "bookmarks", "ideas"
  add_foreign_key "bookmarks", "users"
  add_foreign_key "idea_tags", "ideas"
  add_foreign_key "idea_tags", "tags"
  add_foreign_key "ideas", "categories"
  add_foreign_key "ideas", "users"
  add_foreign_key "posts", "ideas"
end
