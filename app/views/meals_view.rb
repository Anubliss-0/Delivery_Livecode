require "tty-prompt"

class MealsView
  def initialize
    @prompt = TTY::Prompt.new  
  end

  def list_meals(meals)
    puts `clear`
    @prompt.select("Pick a meal!") do |menu|
      meals.each { |meal| menu.choice name: meal.name, value: 1 }
    end
  end

  def add_meal
    @prompt.collect do
      key(:name).ask("Name?")
      key(:price).ask("Price", convert: :int)
    end
  end
end