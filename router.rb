require "tty-prompt"

# TODO: implement the router of your app.
class Router
  def initialize(meals_controller)
    @running = true
    @meals_controller = meals_controller
    @prompt = TTY::Prompt.new
  end

  def run
    while @running
      choice = print_menu
      route_action(choice)
    end
  end

  private

  def print_menu
    @prompt.select("What size?") do |menu|
      menu.choice name: "list meals",  value: 1
      menu.choice name: "add meal", value: 2
      menu.choice name: "quit",  value: 8
    end
  end

  def route_action(choice)
    case choice
    # 1. List all Meals
    when 1 then @meals_controller.list_meals
    # 2. Add new Meal
    when 2 then @meals_controller.add_meal
    when 8 then stop!
    else puts "Try again..."
    end
  end

  def stop!
    @running = false
  end
end