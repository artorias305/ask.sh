A simple command-line utility to query AI models about specific files and quick searches using the OpenRouter API.

## Setup

1. Sign up at [OpenRouter](https://openrouter.ai) to get an API key
2. Set the `OPENROUTER_API_KEY` environment variable:
   ```bash
   export OPENROUTER_API_KEY="your-api-key-here"
   ```
3. Make the script executable:
   ```bash
   chmod +x ask.sh
   ```

## Usage

```bash
./ask.sh [options] "Your question here"

# Analyze a specific file
./ask.sh -f main.c "How does this function work?"

# Show which model was used
./ask.sh -m "Explain recursion"

# Combine options
./ask.sh -f config.json -m "Parse this configuration file"
```

## Options

- `-f <file>`: Include the content of a file in the query
- `-m`: Show the model name in the output

## Dependencies

- `curl`: HTTP client
- `jq`: JSON processor

## Notes

- Uses the free model from OpenRouter by default
- File content is included verbatim in the prompt, don't include files with sensitive information
