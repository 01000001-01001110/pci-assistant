---
description: Get an overview of PCI DSS structure, concepts, and compliance approaches
allowed-tools: Read, Grep, Glob
---

# PCI DSS Overview

## Usage
`/pci-overview [topic]`

## Arguments
$ARGUMENTS

If a specific topic is provided, focus on that area. Otherwise, provide a general overview.

## Topics (optional)
- `structure` - 12 requirements and 6 control objectives
- `scoping` - CDE, connected systems, segmentation
- `approaches` - Defined vs customized approach
- `assessment` - ROC, SAQ, AOC, merchant levels
- `timeline` - v4.0 transition and future-dated requirements
- `changes` - Key changes from v3.2.1 to v4.0

## Instructions

Use the pci-overview agent to explain PCI DSS concepts in an accessible way.

1. Read `docs/pci_dss_4_overview.md` for reference context
2. Provide clear, educational explanations
3. Use analogies where helpful
4. Reference requirement numbers (don't quote extensively)
5. Include disclaimer about professional guidance

## Output

Save detailed responses to: `out/pci-overview-[timestamp].md`

For quick questions, respond directly in conversation.

## Example Invocations

```
/pci-overview
/pci-overview scoping
/pci-overview customized approach
/pci-overview what does a QSA look for
```

## Disclaimer
Always include reminder that this is educational guidance, not compliance advice.
