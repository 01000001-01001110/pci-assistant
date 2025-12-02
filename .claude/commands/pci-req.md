---
description: Explain a specific PCI DSS requirement in depth
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Explain PCI DSS Requirement

## Usage
`/pci-req <requirement_id>`

## Arguments
$ARGUMENTS

The requirement ID should be in format: X.X.X (e.g., 8.3.6, 11.6.1, 3.5.1)

## Instructions

Use the pci-requirement-explainer agent to provide comprehensive explanation:

1. Parse the requirement ID from arguments
2. Provide:
   - Requirement intent (security objective)
   - Plain language explanation
   - Implementation examples
   - Common pitfalls
   - Evidence expectations
   - Related requirements
3. Note if this is new/changed in v4.0
4. Note if this is future-dated (effective March 31, 2025)
5. Save detailed output to file

## Validation

If requirement ID is invalid or not provided:
- Ask user to specify a valid requirement ID
- Provide examples of valid formats

## Output

Save to: `out/requirement-[req_id]-[timestamp].md`

## Output Format

```markdown
# PCI DSS Requirement [X.X.X]

Generated: [timestamp]

## Requirement Summary
[Paraphrased summary - not verbatim]

## Intent
[Why this requirement exists]

## Plain Language Explanation
[What it means in practice]

## Implementation Examples
[How organizations typically comply]

## Common Pitfalls
[Where organizations struggle]

## Evidence Checklist
- [ ] Evidence item 1
- [ ] Evidence item 2

## Related Requirements
- X.X.X - [Connection]

## v4.0 Notes
[New/changed/future-dated status]

---
*Refer to official PCI DSS documentation for authoritative requirement text.*
```

## Example Invocations

```
/pci-req 8.3.6
/pci-req 11.6.1
/pci-req 3.5.1.1
```
