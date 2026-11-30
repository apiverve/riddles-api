# Riddles API - Ruby Gem

Riddles returns a random riddle with its answer from a hand-curated collection of about 500 classic riddles, puns and word puzzles. Filter by category (animals, food, words, nature, music, places and more) and difficulty, or fetch a riddle by its id. Paid plans add the pun explanation behind the answer, the book each riddle comes from, and up to 20 riddles per call.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_riddles'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_riddles
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_riddles'

# Initialize the client
client = APIVerve::Riddles::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  category: "animals",
  difficulty: "easy",
  id: "rdl-0042",
  count: 5
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ category: "animals", difficulty: "easy", id: "rdl-0042", count: 5 })
  puts response["data"]
rescue APIVerve::Riddles::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Riddles::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Riddles::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "matching": 1,
    "count": 1,
    "riddles": [
      {
        "id": "rdl-0002",
        "riddle": "What flowers can be found between the nose and chin?",
        "answer": "Tulips.",
        "explanation": "two lips",
        "category": "body",
        "difficulty": "easy",
        "source": {
          "title": "Conundrums, Riddles and Puzzles",
          "author": "Dean Rivers",
          "year": 1903
        }
      }
    ]
  }
}
```

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/riddles?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/riddles?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/riddles?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
