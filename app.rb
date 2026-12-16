require_relative "app/repositories/meal_repository"
require_relative "app/controllers/meals_controller"
require_relative "router"


meals_repo_csv_file = File.join(__dir__, "data/meals.csv")

meals_repo = MealRepository.new(meals_repo_csv_file)
meals_controller = MealsController.new(meals_repo)


router = Router.new(meals_controller)

router.run
