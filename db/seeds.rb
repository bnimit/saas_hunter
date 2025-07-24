%w[FinTech HealthTech EdTech Productivity Social Gaming AI].each do |cat|
  Category.find_or_create_by!(name: cat)
end
