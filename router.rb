require "tty-prompt"

# TODO: implement the router of your app.
class Router
  def initialize(meals_controller)
    @running = true
    # To call meal feature/actions, will need access to the controller here!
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
    # 2. Add new Meal
    when 8 then stop!
    else puts "Try again..."
    end
  end

  def stop!
    @running = false
  end
end