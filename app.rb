require_relative "app/repositories/meal_repository"
require_relative "app/controllers/meals_controller"
require_relative "router"

# CSV file ready to go!
meals_repo_csv_file = File.join(__dir__, "data/meals.csv")

# Given the CSV file, this is where meals are retreived or written to the DB
meals_repo = MealRepository.new(meals_repo_csv_file)

# Actions/features for the meals. This is the bridge between repo,view and router(user action)
meals_controller = MealsController.new(meals_repo)

# Will need a meals_controller to call Meal actions
router = Router.new(meals_controller)

router.run
