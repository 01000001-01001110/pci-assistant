---
description: Conduct a PCI DSS gap analysis through targeted questions
allowed-tools: Read, Write, Grep, Glob, Bash
---

# PCI DSS Gap Analysis

## Usage
`/pci-gap [mode]`

## Arguments
$ARGUMENTS

Modes:
- `interactive` (default) - Guided Q&A session
- `quick` - High-level assessment (10-15 questions)
- `detailed` - Comprehensive assessment (50+ questions)
- `[requirement]` - Focus on specific requirement area (e.g., `8` for access control)

## Instructions

Use the pci-gap-analysis agent to conduct structured gap assessment:

### Interactive Mode
1. Ask discovery questions one at a time
2. Build understanding of environment
3. Probe deeper based on responses
4. Identify gaps as they emerge
5. Generate final gap analysis report

### Quick Mode
1. Ask 10-15 high-impact questions
2. Focus on most common gap areas
3. Generate summary report

### Detailed Mode
1. Comprehensive question set by requirement
2. Technical and process questions
3. Generate detailed findings

## Question Categories

1. **Environment** - Business type, payment channels, data flows
2. **Technical** - Network, systems, encryption, access
3. **Process** - Policies, change management, incident response
4. **Evidence** - Documentation, logs, testing records

## Output

Generate gap analysis report at: `out/gap-analysis-[timestamp].md`

## Report Structure

```markdown
# PCI DSS Gap Analysis Report

**Date:** [Timestamp]
**Scope:** [Description]
**Assessment Mode:** [Quick/Detailed/Interactive]

## Executive Summary
[High-level findings]

## Environment Overview
[Based on discovery]

## Gap Summary

| Priority | Req | Gap Description | Remediation | Effort |
|----------|-----|-----------------|-------------|--------|
| 🔴 | X.X | [Description] | [Action] | [Est.] |

## Detailed Findings

### Requirement 1: Network Security
[Findings for this area]

### Requirement 2: Secure Configurations
[...]

## Recommended Remediation Roadmap
[Prioritized action plan]

## Next Steps
[Recommendations]

---
*This analysis is based on information provided and should be validated.*
```

## Example Invocations

```
/pci-gap
/pci-gap quick
/pci-gap detailed
/pci-gap 8
```
