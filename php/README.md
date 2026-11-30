# Riddles API - PHP Package

Riddles returns a random riddle with its answer from a hand-curated collection of about 500 classic riddles, puns and word puzzles. Filter by category (animals, food, words, nature, music, places and more) and difficulty, or fetch a riddle by its id. Paid plans add the pun explanation behind the answer, the book each riddle comes from, and up to 20 riddles per call.

## Installation

Install via Composer:

```bash
composer require apiverve/riddles
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Riddles\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'category' => 'animals',
    'difficulty' => 'easy',
    'id' => 'rdl-0042',
    'count' => 5
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Riddles\Client;
use APIVerve\Riddles\Exceptions\APIException;
use APIVerve\Riddles\Exceptions\ValidationException;

try {
    $response = $client->execute(['category' => 'animals', 'difficulty' => 'easy', 'id' => 'rdl-0042', 'count' => 5]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/riddles?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/riddles?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/riddles?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
