require "csv"
require_relative "../models/meal"

class MealRepository
  def initialize(csv_file)
    @meals = []
    @csv_file = csv_file
    @next_id = 1
    load_csv
  end

  def all
    @meals
  end

  def find(id)
    @meals.select do |meal|
      meal.id == id
    end
  end

  def create(meal)
    meal.id = @next_id
    @meals << meal
    @next_id += 1 if save_csv!
  end

  private

  def save_csv!
    CSV.open(@csv_file, "wb") do |csv|
      csv << %w[id name price]
      @meals.each do |meal|
        csv << [meal.id, meal.name, meal.price]
      end
    end
  end
  
  def load_csv
    CSV.foreach(@csv_file, headers: :first_row, header_converters: :symbol) do |row|
      row[:id] = row[:id].to_i
      row[:price] = row[:price].to_i
      @meals << Meal.new(row)
    end
    @next_id = @meals.last.id + 1
  end
end 