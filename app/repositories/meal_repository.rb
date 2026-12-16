require "csv"
require_relative "../models/meal"

class MealRepository
  def initialize(csv_file)
    @csv_file = csv_file
    @meals = []
    @next_id = 1
    load_csv
  end

  def all
    @meals
  end

  def create(meal)
    meal.id = @next_id
    @meals << meal
    save_csv
  end

  private

  def load_csv
    # Iterate over each row of the csv file, and build an instance of Meal
    CSV.foreach(@csv_file, headers: :first_row, header_converters: :symbol) do |row|
      row[:id] = row[:id].to_i
      row[:price] = row[:price].to_i
      @meals << Meal.new(row)
    end
    # This is the auto incriment!!!!
    @next_id = @meals.last.id + 1
  end

  # Opening and re-writing the entire file!
  def save_csv
    CSV.open(@csv_file, "wb") do |csv|
      # Create a row which will hold the headers
      csv << %w[id name price]
      # Iterating over the meals array, and writing to the CSV file
      @meals.each do |meal|
        csv << [meal.id, meal.name, meal.price]
      end
    end
  end
end 