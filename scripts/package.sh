#!/bin/bash
#
# PCI DSS Assistant Pack Packager
# Creates a distributable zip file of the assistant pack
#
# Usage: ./package.sh [options]
#   -o, --output PATH    Output directory (default: current directory)
#   -v, --version VER    Version string (default: 1.0.0)
#   -h, --help           Show this help message
#

set -e

# Default values
OUTPUT_PATH="."
VERSION="1.0.0"
PACKAGE_NAME="pci-assistant-pack"

# Script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        -o|--output)
            OUTPUT_PATH="$2"
            shift 2
            ;;
        -v|--version)
            VERSION="$2"
            shift 2
            ;;
        -h|--help)
            echo "PCI DSS Assistant Pack Packager"
            echo ""
            echo "Usage: ./package.sh [options]"
            echo ""
            echo "Options:"
            echo "  -o, --output PATH    Output directory (default: current directory)"
            echo "  -v, --version VER    Version string (default: 1.0.0)"
            echo "  -h, --help           Show this help message"
            echo ""
            echo "Example:"
            echo "  ./package.sh -o ~/releases -v 1.0.1"
            exit 0
            ;;
        *)
            echo -e "${RED}Unknown option: $1${NC}"
            exit 1
            ;;
    esac
done

# Output filename
ZIP_FILENAME="${PACKAGE_NAME}-${VERSION}.zip"
ZIP_FILEPATH="${OUTPUT_PATH}/${ZIP_FILENAME}"

echo -e "${CYAN}========================================"
echo "  PCI DSS Assistant Pack Packager"
echo -e "========================================${NC}"
echo ""
echo "Project Root: $PROJECT_ROOT"
echo "Output: $ZIP_FILEPATH"
echo "Version: $VERSION"
echo ""

# Verify project structure
REQUIRED_PATHS=(
    "CLAUDE.md"
    ".claude/agents"
    ".claude/commands"
    "docs"
    "templates"
    "quizzes"
)

echo -e "${YELLOW}Verifying project structure...${NC}"
MISSING=0
for path in "${REQUIRED_PATHS[@]}"; do
    if [[ ! -e "$PROJECT_ROOT/$path" ]]; then
        echo -e "${RED}Missing: $path${NC}"
        MISSING=1
    fi
done

if [[ $MISSING -eq 1 ]]; then
    echo -e "${RED}ERROR: Missing required paths. Aborting.${NC}"
    exit 1
fi

echo -e "${GREEN}All required paths found.${NC}"
echo ""

# Create temp directory for staging
TEMP_DIR=$(mktemp -d)
STAGING_DIR="$TEMP_DIR/$PACKAGE_NAME"
mkdir -p "$STAGING_DIR"

echo -e "${YELLOW}Creating staging directory...${NC}"

# Define exclusion patterns for rsync
EXCLUDE_PATTERNS=(
    "*.pdf"
    "*.PDF"
    "*.pyc"
    "__pycache__"
    "*.pyo"
    ".git"
    ".gitignore"
    "*.log"
    "*.tmp"
    "*.temp"
    "node_modules"
    ".DS_Store"
    "Thumbs.db"
    "*.zip"
    "*.tar.gz"
    "out/*"
)

# Build rsync exclude arguments
EXCLUDE_ARGS=""
for pattern in "${EXCLUDE_PATTERNS[@]}"; do
    EXCLUDE_ARGS="$EXCLUDE_ARGS --exclude=$pattern"
done

# Copy files to staging using rsync (or cp if rsync not available)
echo -e "${YELLOW}Copying files to staging...${NC}"

if command -v rsync &> /dev/null; then
    eval rsync -a $EXCLUDE_ARGS "$PROJECT_ROOT/" "$STAGING_DIR/"
else
    # Fallback to cp (less efficient but works)
    cp -r "$PROJECT_ROOT/"* "$STAGING_DIR/" 2>/dev/null || true
    cp -r "$PROJECT_ROOT/".[!.]* "$STAGING_DIR/" 2>/dev/null || true
    
    # Remove excluded files
    find "$STAGING_DIR" -name "*.pdf" -delete 2>/dev/null || true
    find "$STAGING_DIR" -name "*.PDF" -delete 2>/dev/null || true
    find "$STAGING_DIR" -name "*.pyc" -delete 2>/dev/null || true
    find "$STAGING_DIR" -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
    find "$STAGING_DIR" -name ".git" -type d -exec rm -rf {} + 2>/dev/null || true
    find "$STAGING_DIR" -name "node_modules" -type d -exec rm -rf {} + 2>/dev/null || true
    find "$STAGING_DIR" -name ".DS_Store" -delete 2>/dev/null || true
    find "$STAGING_DIR" -name "*.zip" -delete 2>/dev/null || true
fi

# Ensure out directory exists with placeholder
mkdir -p "$STAGING_DIR/out"
echo "# Placeholder for generated outputs" > "$STAGING_DIR/out/.gitkeep"

# Count files
FILE_COUNT=$(find "$STAGING_DIR" -type f | wc -l | tr -d ' ')
echo -e "${GREEN}Copied $FILE_COUNT files.${NC}"

echo ""
echo -e "${YELLOW}Creating zip archive...${NC}"

# Ensure output directory exists
mkdir -p "$OUTPUT_PATH"

# Remove existing zip if present
rm -f "$ZIP_FILEPATH"

# Create zip archive
cd "$TEMP_DIR"
if command -v zip &> /dev/null; then
    zip -r "$ZIP_FILEPATH" "$PACKAGE_NAME" -x "*.DS_Store" > /dev/null
else
    # Fallback to tar if zip not available
    echo -e "${YELLOW}Note: zip not found, using tar.gz instead${NC}"
    ZIP_FILEPATH="${OUTPUT_PATH}/${PACKAGE_NAME}-${VERSION}.tar.gz"
    tar -czf "$ZIP_FILEPATH" "$PACKAGE_NAME"
fi

echo -e "${GREEN}Archive created successfully!${NC}"

# Cleanup
echo -e "${YELLOW}Cleaning up staging directory...${NC}"
rm -rf "$TEMP_DIR"

# Summary
ZIP_SIZE=$(du -h "$ZIP_FILEPATH" | cut -f1)

echo ""
echo -e "${CYAN}========================================"
echo -e "${GREEN}  Package Complete!"
echo -e "${CYAN}========================================${NC}"
echo ""
echo "Output file: $ZIP_FILEPATH"
echo "File size: $ZIP_SIZE"
echo ""
echo -e "${YELLOW}Contents include:${NC}"
echo "  - CLAUDE.md (project context)"
echo "  - .claude/agents/ (9 specialized agents)"
echo "  - .claude/commands/ (13 commands)"
echo "  - docs/ (reference documentation)"
echo "  - templates/ (policy and evidence templates)"
echo "  - quizzes/ (JSON quiz banks)"
echo "  - out/ (output placeholder)"
echo ""
echo -e "${CYAN}To use: Extract archive to your project directory and use with Claude Code CLI.${NC}"
