# frozen_string_literal: true

require "date"
require_relative "colostrum_math/version"

# Small, dependency-free arithmetic for colostrum powder labels:
# servings per jar, the day a jar runs out, cost per serving and
# cost per gram of IgG. No health claims and no dosing advice: take the
# serving size from your label or from your doctor.
module ColostrumMath
  module_function

  def positive(name, value)
    n = Float(value)
    raise RangeError, "#{name} must be a positive number, got #{value.inspect}" unless n.finite? && n.positive?

    n
  rescue ArgumentError, TypeError
    raise RangeError, "#{name} must be a positive number, got #{value.inspect}"
  end

  def percent(value)
    n = positive("igg_percent", value)
    raise RangeError, "igg_percent must be above 0 and at most 100" if n > 100

    n
  rescue RangeError
    raise RangeError, "igg_percent must be above 0 and at most 100"
  end

  # Half-up rounding like JavaScript's Math.round, so results match the npm package.
  def round_to(x, digits)
    f = 10.0**digits
    (x * f + 0.5).floor / f
  end
  private_class_method :positive, :percent, :round_to

  # Whole servings in a jar (a partial last serving is dropped).
  def servings_per_jar(jar_grams, serving_grams)
    (positive("jar_grams", jar_grams) / positive("serving_grams", serving_grams)).floor
  end

  # Expected empty date if you use grams_per_day every day.
  # +opened+ is a Date or "YYYY-MM-DD" (default: today). Returns "YYYY-MM-DD".
  def runout_date(jar_grams, grams_per_day, opened = nil)
    days = (positive("jar_grams", jar_grams) / positive("grams_per_day", grams_per_day)).floor
    start =
      case opened
      when nil then Date.today
      when Date then opened
      when String
        raise RangeError, "opened must look like YYYY-MM-DD" unless opened.match?(/\A\d{4}-\d{2}-\d{2}\z/)

        Date.strptime(opened, "%Y-%m-%d")
      else raise RangeError, "opened must be a Date or a YYYY-MM-DD string"
      end
    (start + days).strftime("%Y-%m-%d")
  rescue ArgumentError
    raise RangeError, "opened must be a real calendar date"
  end

  # Price of one serving, rounded to cents.
  def cost_per_serving(price, jar_grams, serving_grams)
    round_to(positive("price", price) * positive("serving_grams", serving_grams) / positive("jar_grams", jar_grams), 2)
  end

  # Grams of IgG in one serving from the label's IgG percentage (0-100).
  def igg_grams(serving_grams, igg_percent)
    round_to(positive("serving_grams", serving_grams) * percent(igg_percent) / 100, 3)
  end

  # Price per gram of IgG in the whole jar. Handy for comparing two labels.
  def cost_per_gram_igg(price, jar_grams, igg_percent)
    round_to(positive("price", price) / (positive("jar_grams", jar_grams) * percent(igg_percent) / 100), 2)
  end

  # Scoops needed for a serving, rounded to a quarter scoop.
  def scoops_for(serving_grams, scoop_grams)
    (positive("serving_grams", serving_grams) / positive("scoop_grams", scoop_grams) * 4 + 0.5).floor / 4.0
  end

  # Rank products by cost per gram of IgG, cheapest first.
  # products: [{ name:, price:, jar_grams:, igg_percent: }]
  def compare(products)
    products.map { |p| { name: p[:name], cost_per_gram_igg: cost_per_gram_igg(p[:price], p[:jar_grams], p[:igg_percent]) } }
            .sort_by { |r| r[:cost_per_gram_igg] }
  end
end
