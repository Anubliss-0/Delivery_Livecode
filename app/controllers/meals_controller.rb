require_relative "../views/meals_view"
require_relative "../models/meal"

class MealsController
  def initialize(meals_repo)
    @meals_repo = meals_repo
    @meals_view = MealsView.new
  end

  def list_meals
    meals = @meals_repo.all
    @meals_view.display_all_meals(meals)
  end

  def add_meal
    input_name = @meals_view.ask_user_for_name
    input_price = @meals_view.ask_user_for_price
    new_meal = Meal.new({name: input_name, price: input_price})
    # use the new meal to call the repo create method
    @meals_repo.create(new_meal)
  end
end