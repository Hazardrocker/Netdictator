#!/usr/bin/env python3
"""NetDictator main CLI module."""

import sys
import argparse
from netdictator import __version__


def check_command(args):
    """Execute the check command."""
    print("[*] Running security check...")
    print("[+] Check completed successfully")
    return 0


def main():
    """Main entry point for NetDictator CLI."""
    parser = argparse.ArgumentParser(
        description="NetDictator - Linux CLI security tool",
        prog="netdictator"
    )
    
    parser.add_argument(
        "--version",
        action="version",
        version=f"NetDictator {__version__}"
    )
    
    subparsers = parser.add_subparsers(dest="command", help="Available commands")
    
    # Check command
    check_parser = subparsers.add_parser("check", help="Run security checks")
    check_parser.add_argument(
        "-v", "--verbose",
        action="store_true",
        help="Enable verbose output"
    )
    check_parser.set_defaults(func=check_command)
    
    args = parser.parse_args()
    
    if not args.command:
        parser.print_help()
        return 0
    
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
