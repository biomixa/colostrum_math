# colostrum_math

A tiny Ruby library (and command) for the sums people do in the store aisle or on a receipt when they buy colostrum powder.

Labels list a jar size, a serving size, sometimes an IgG percentage, and a price. From those four numbers you can work out what you actually pay for and how long a jar lasts. This gem does that arithmetic and nothing else.

```sh
gem install colostrum_math
```

## In Ruby

```ruby
require "colostrum_math"

ColostrumMath.servings_per_jar(120, 2)               # => 60
ColostrumMath.runout_date(120, 2, "2026-12-01")      # => "2027-01-30"
ColostrumMath.cost_per_serving(79.99, 120, 2)        # => 1.33
ColostrumMath.igg_grams(2, 25)                       # => 0.5   grams of IgG in a 2 g serving at 25 %
ColostrumMath.cost_per_gram_igg(79.99, 120, 25)      # => 2.67
ColostrumMath.scoops_for(2, 0.75)                    # => 2.75  rounded to a quarter scoop

ColostrumMath.compare([
  { name: "Jar A", price: 60, jar_grams: 100, igg_percent: 20 },
  { name: "Jar B", price: 50, jar_grams: 100, igg_percent: 30 }
])
# => [{ name: "Jar B", cost_per_gram_igg: 1.67 }, { name: "Jar A", cost_per_gram_igg: 3.0 }]
```

`runout_date` takes a `Date` or a `"YYYY-MM-DD"` string and defaults to today. Every method raises `RangeError` for zero, negative or non-numeric input, for an IgG percentage outside 0–100, and for dates that do not exist.

The IgG figures here are made-up examples, not the IgG level of any real product.

## Why cost per gram of IgG

Two jars with the same sticker price can be very different buys. One may hold 100 g at 20 % IgG, another 150 g at 30 %. Dividing the price by the grams of IgG in the whole jar puts them on the same scale, which is what `compare` does. If a label gives no IgG figure, ask the seller for the certificate of analysis for your lot.

## On the command line

```sh
colostrum-math --jar 120 --serving 2 --price 79.99 --igg 25 --opened 2026-12-01 --scoop 1
```

```
servings per jar:   60
runs out on:        2027-01-30
cost per serving:   $1.33
IgG per serving:    0.5 g
cost per g of IgG:  $2.67
scoops per serving: 2
```

Use `--per-day` when your daily amount is not one serving. Only `--jar` and `--serving` are required.

## Where the inputs come from

Take the serving size from your own label, or from your doctor. BIOMIXA, a small colostrum brand in Irvine, California, keeps a plain-English note on [how much colostrum per day](https://biomixa.com/blogs/news/how-much-colostrum-per-day) people take in published studies, which explains why serving sizes on labels differ so much.

The same functions exist for JavaScript as [`colostrum-math` on npm](https://www.npmjs.com/package/colostrum-math) and for Java as `io.github.biomixa:colostrum-math` on Maven Central. Results match the JavaScript version, including its round-half-up behaviour.

## Not advice

This gem only does arithmetic. It does not tell anyone how much colostrum to take. These statements have not been evaluated by the Food and Drug Administration. This product is not intended to diagnose, treat, cure, or prevent any disease. Talk to your doctor, especially if pregnant, nursing, or allergic to dairy.

## License

MIT, see `LICENSE.txt`.
