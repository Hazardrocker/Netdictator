# NetDictator

A Linux CLI security tool designed for system administrators and security professionals. Built for Arch Linux and Garuda Linux distributions.

## Features

- System command execution: `netdictator check`
- No virtual environment dependency
- System-wide installation via pacman and pip
- Clean, professional CLI interface
- Extensible command structure

## Requirements

- Arch Linux or Garuda Linux
- Python 3.7 or higher
- Root access for installation

## Installation

### Quick Install

Clone the repository and run the install script:

```bash
git clone https://github.com/yourusername/netdictator.git
cd netdictator
sudo bash install.sh
```

The install script will:
- Update pacman package cache
- Install Python 3 and pip (if needed)
- Install required Python dependencies system-wide
- Install NetDictator as a system command

### Manual Installation

If you prefer manual setup:

```bash
# Install dependencies
sudo pacman -Sy python python-pip

# Install Python packages system-wide
sudo pip install --break-system-packages requests

# Install NetDictator
sudo pip install --break-system-packages .
```

## Usage

### Run Security Checks

```bash
netdictator check
```

### Verbose Mode

```bash
netdictator check -v
```

### Display Version

```bash
netdictator --version
```

### Display Help

```bash
netdictator --help
```

## Uninstallation

To remove NetDictator from your system:

```bash
sudo bash uninstall.sh
```

Or manually:

```bash
sudo pip uninstall netdictator
```

## Project Structure

```
netdictator/
├── netdictator/
│   ├── __init__.py          # Package metadata
│   └── main.py              # CLI entry point
├── setup.py                 # Package configuration
├── install.sh               # Installation script
├── uninstall.sh             # Uninstallation script
├── README.md                # This file
├── LICENSE                  # MIT License
└── .gitignore               # Git ignore rules
```

## Development

To develop locally:

```bash
# Install in development mode
pip install -e .

# Run tests (when available)
pytest
```

## License

MIT License - See LICENSE file for details

## Contributing

Contributions are welcome. Please ensure code follows Python PEP 8 standards.

## Support

For issues or questions, please open an issue on GitHub.
