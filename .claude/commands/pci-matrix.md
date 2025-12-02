---
description: Generate a full evidence matrix for a defined scope
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Generate Evidence Matrix

## Usage
`/pci-matrix <scope>`

## Arguments
$ARGUMENTS

Scope options:
- `full` - All 12 requirements
- `saq-a` - SAQ A applicable requirements
- `saq-d` - SAQ D applicable requirements
- `network` - Requirements 1-2 (network security)
- `data` - Requirements 3-4 (data protection)
- `vuln` - Requirements 5-6, 11 (vulnerability management)
- `access` - Requirements 7-8-9 (access control)
- `monitoring` - Requirement 10 (logging)
- `governance` - Requirement 12 (policies)
- Custom requirement list separated by commas

## Instructions

Use the pci-evidence-matrix-builder agent to create comprehensive evidence matrices:

1. Determine scope from arguments
2. Generate complete evidence matrix including:
   - Requirement ID
   - Requirement summary (paraphrased)
   - Evidence type
   - Specific artifacts
   - Collection method
   - Suggested owner
   - Status tracking columns
3. Output in requested format

## Output Formats

Add format flag to arguments:
- Default: Markdown table
- `--csv`: CSV export
- `--json`: JSON structure

## Output Location

Save to: `out/evidence-matrix-[scope]-[timestamp].[format]`

## Matrix Structure

```markdown
# PCI DSS Evidence Matrix

**Scope:** [Description]
**Generated:** [Timestamp]
**Target Assessment:** [If specified]

| Req | Summary | Evidence Type | Artifact | Method | Owner | Status |
|-----|---------|---------------|----------|--------|-------|--------|
| 1.1.1 | [Summary] | Policy | [Item] | [How] | [Role] | ☐ |
```

## Example Invocations

```
/pci-matrix full
/pci-matrix saq-d --csv
/pci-matrix network,access
/pci-matrix 1,2,3,4 --json
```
