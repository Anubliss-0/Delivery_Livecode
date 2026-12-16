require "tty-prompt"

# TODO: implement the router of your app.
class Router
  def initialize(meals_controller)
    @meals_controller = meals_controller
    @running = true
  end

  def run
    while @running
      print_menu
      choice = gets.chomp.to_i
      print `clear`
      route_action(choice)
    end
  end

  private

  def print_menu
    puts "--------------------"
    puts "------- MENU -------"
    puts "--------------------"
    puts "1. List all meals"
    puts "2. Add new meal"
    puts "8. Exit"
    print "> "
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