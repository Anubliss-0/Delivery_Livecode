require_relative "app/repositories/meal_repository"
require_relative "app/controllers/meals_controller"
require_relative "router"

######### All of this stuff is setup for the router to run ########### 
meals_repo = MealRepository.new(File.join(__dir__, "data/meals.csv"))
meals_controller = MealsController.new(meals_repo)

router = Router.new()


# Where the app is run via router
router.run

# As a user I can add a meal