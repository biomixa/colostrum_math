# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/colostrum_math"

# Same cases as the JavaScript package's test.js.
class TestColostrumMath < Minitest::Test
  CM = ColostrumMath

  def test_servings
    assert_equal 60, CM.servings_per_jar(120, 2)
    assert_equal 33, CM.servings_per_jar(100, 3)
  end

  def test_runout
    assert_equal "2027-01-30", CM.runout_date(120, 2, "2026-12-01")
    assert_equal "2024-03-01", CM.runout_date(10, 3, "2024-02-27")
    assert_equal "2027-01-30", CM.runout_date(120, 2, Date.new(2026, 12, 1))
  end

  def test_money_and_igg
    assert_equal 1.33, CM.cost_per_serving(79.99, 120, 2)
    assert_equal 0.5, CM.igg_grams(2, 25)
    assert_equal 2.67, CM.cost_per_gram_igg(79.99, 120, 25)
    assert_equal 2.75, CM.scoops_for(2, 0.75)
  end

  def test_compare
    rows = CM.compare([{ name: "A", price: 60, jar_grams: 100, igg_percent: 20 },
                       { name: "B", price: 50, jar_grams: 100, igg_percent: 30 }])
    assert_equal %w[B A], rows.map { |r| r[:name] }
    assert_equal 1.67, rows.first[:cost_per_gram_igg]
  end

  def test_errors
    assert_raises(RangeError) { CM.servings_per_jar(0, 2) }
    assert_raises(RangeError) { CM.servings_per_jar("abc", 2) }
    assert_raises(RangeError) { CM.igg_grams(2, 140) }
    assert_raises(RangeError) { CM.runout_date(10, 1, "12/01/2026") }
    assert_raises(RangeError) { CM.runout_date(10, 1, "2026-02-30") }
  end
end
