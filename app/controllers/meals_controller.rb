require_relative "../views/meals_view"
require_relative "../models/meal"

class MealsController
  def initialize(meals_repo)
    @meals_view = MealsView.new
    @meals_repo = meals_repo
  end

  def list_meals
    @meals_view.list_meals(@meals_repo.all)
  end

  def add_meal
    new_meal = Meal.new(@meals_view.add_meal)
    @meals_repo.create(new_meal)
  end
end