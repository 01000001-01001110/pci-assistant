---
description: Generate evidence requirements for specific PCI DSS requirement(s)
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Generate Evidence Requirements

## Usage
`/pci-evidence <requirement_id or range>`

## Arguments
$ARGUMENTS

Accepts:
- Single requirement: `8.3.6`
- Requirement area: `8` (all of Requirement 8)
- Range: `8.1-8.3`
- Multiple: `8.3.6,10.2.1,11.6.1`

## Instructions

Use the pci-evidence-matrix-builder agent to create evidence checklists:

1. Parse the requirement scope from arguments
2. For each requirement, identify:
   - Required evidence types
   - Specific artifacts needed
   - Collection methods
   - Evidence quality criteria
3. Generate checklist format
4. Save to output file

## Output Formats

### Markdown Checklist (default)
```markdown
# Evidence Requirements: [Scope]

## Requirement X.X.X
### Required Evidence
- [ ] **[Evidence Type]**: [Description]
  - Artifact: [Specific item]
  - Collection: [How to collect]
  - Quality: [Criteria]
```

### CSV (add `--csv` to arguments)
Generates CSV suitable for spreadsheet tracking.

### JSON (add `--json` to arguments)
Generates structured JSON for automation.

## Output Location

Save to: `out/evidence-[scope]-[timestamp].[format]`

## Example Invocations

```
/pci-evidence 8.3.6
/pci-evidence 10
/pci-evidence 8.1-8.3
/pci-evidence 8.3.6,10.2.1 --csv
```
