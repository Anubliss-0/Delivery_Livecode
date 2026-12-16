class MealsView
  def display_all_meals(meals)
    meals.each do |meal|
      puts "Name - #{meal.name}, Price - #{meal.price}"
    end
  end

  def ask_user_for_name
    puts "Name of meal"
    return gets.chomp
  end

  def ask_user_for_price
    puts "Enter a price"
    return gets.chomp
  end
end