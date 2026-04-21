# dual

Crystal port of a [ruby dual number library](https://github.com/tomstuart/dual_number)

## Installation

Add this to your application's `shard.yml`:

```yaml
dependencies:
  dual:
    github: [your-github-name]/dual
```

## Usage

```crystal
require "dual"

x = Dual::Number.new(3.0, 1.0)
y = Dual::Number.new(2.0, 4.0)

sum = x + y
# => Dual::Number(@real=5.0, @dual=5.0)

product = x * y
# => Dual::Number(@real=6.0, @dual=14.0)

squared = x ** 2.0
# => Dual::Number(@real=9.0, @dual=6.0)
```

## Development

Install dependencies with `shards install`, then run the test suite:

```bash
crystal spec
```

## Contributing

1. Fork it ( https://github.com/[your-github-name]/dual/fork )
2. Create your feature branch (git checkout -b my-new-feature)
3. Commit your changes (git commit -am 'Add some feature')
4. Push to the branch (git push origin my-new-feature)
5. Create a new Pull Request

## Contributors

- [[your-github-name]](https://github.com/[your-github-name]) Adam Rainsby - creator, maintainer
