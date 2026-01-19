# FedRAMP Machine Readable (FRMR) Documentation

## Human-readable versions of this documentation are now hosted at https://fedramp.gov/docs!


This repository contains:

1. Machine-readable FedRAMP documentation for 20x
2. Tools and templates to convert FRMR JSON into enriched markdown
3. A [Zensical](https://zensical.org/about)-based static site renderer for viewing 

> **Please Note:** This repository previously contained basic markdown for direct viewing but moving forward FedRAMP will focus on enriched markdown for increased viewability.

## Using the JSON Data

The public is strongly encouraged to develop supporting systems that read FRMR docs directly, especially for integration in tools. Nothing beyond the JSON files in the root directory are necessary to begin leveraging these files.

FedRAMP is actively and aggressively developing and improving the JSON structure and associated metadata to improve the value of FRMR docs and may occasionally make breaking changes during the 20x pilots. FedRAMP will be seeking feedback during Phase Two and Phase Three for opportunities to improve and may open this repository up to public contribution.

## Building the Static Site

This is very much a work in progress.

### Quick Start (Automated Setup)

The easiest way to set up the development environment is to use the automated setup script:

```bash
chmod +x tools/setup.sh
./tools/setup.sh
```

This will:
- Verify Python 3.10+ is installed
- Create and configure a Python virtual environment
- Install Python dependencies (zensical, json-schema-for-humans)
- Verify Bun is installed
- Install all Node/Bun dependencies
- Run tests to verify the setup

### Manual Installation

If you prefer to install dependencies manually:

#### Step 1: Set up Python environment (Python >= 3.10 required)

```bash
python3 -m venv .venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate
pip install -r tools/requirements.txt
```

#### Step 2: Install Bun

```bash
curl -fsSL https://bun.com/install | bash
# Restart your terminal or run: source ~/.bashrc
```

#### Step 3: Install Node/Bun dependencies

```bash
cd tools
bun install
```

#### Step 4: Verify installation

```bash
# From tools/ directory
bun test
```

### Testing

There is a simple test suite that validates the FRMR JSON files in the root folder against the schema in `tools/templates/FedRAMP.schema.json`.

```bash
cd tools
bun test
```

### Preview

To preview the documentation site locally:

```bash
cd tools/site
zensical serve
```

Then open https://localhost:8000/docs/ in your browser.



#### Generate documentation for the JSON Schema
If you are trying to understand the FRMR JSON Schema it might be helpfull to review the documentation generated using [json-schema-for-humans](https://github.com/coveooss/json-schema-for-humans). To generate documentation for the FRMR JSON schema.

    pip install json-schema-for-humans 
    generate-schema-doc --config-file tools/templates/jsfh-config.yaml tools/templates/FedRAMP.schema.json FedRAMP.schema.html

Then open the `FedRAMP.schema.html` file in your browser.

### Building

```bash
cd tools
bun run build
```

## Development Setup

For contributors working on this project:

1. Clone the repository
2. Run the automated setup:
   ```bash
   chmod +x tools/setup.sh
   ./tools/setup.sh
   ```
3. Activate the Python environment for each new terminal session:
   ```bash
   source .venv/bin/activate
   ```

### Available Commands

From the `tools/` directory:

- `bun test` - Run JSON schema validation tests
- `bun run build` - Build the static site
- `bun run clean` - Clean generated markdown files
- `bun run watch` - Watch for changes and rebuild automatically

From the `tools/site/` directory:

- `zensical serve` - Preview the site locally at https://localhost:8000/docs/
- `zensical build --clean` - Build the static site

## Troubleshooting

### "Module not found" errors when running `bun test`

**Problem:** Error messages about missing modules like `ajv`, `ajv-formats`, `glob`, etc.

**Solution:** Run `bun install` in the `tools/` directory first:
```bash
cd tools
bun install
```

### Python version errors

**Problem:** Error message about Python version requirements.

**Solution:** Ensure Python 3.10+ is installed:
```bash
python3 --version
```

If you need to install a newer Python version, visit https://www.python.org/downloads/

### "zensical: command not found"

**Problem:** The `zensical` command is not recognized.

**Solution:** Activate the virtual environment:
```bash
source .venv/bin/activate
```

### Bun installation issues

**Problem:** Bun is not installed or not found in PATH.

**Solution:** Install Bun and ensure it's in your PATH:
```bash
curl -fsSL https://bun.com/install | bash
# Restart your terminal or run:
source ~/.bashrc  # or ~/.zshrc on macOS
```

Visit https://bun.sh/docs/installation for platform-specific instructions.

### Setup script fails with permission denied

**Problem:** `./tools/setup.sh: Permission denied`

**Solution:** Make the script executable:
```bash
chmod +x tools/setup.sh
```
