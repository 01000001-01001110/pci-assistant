---
description: Analyze PCI DSS non-compliance consequences for a given scenario
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Analyze Non-Compliance Consequences

## Usage
`/pci-consequences <scenario>`

## Arguments
$ARGUMENTS

Scenario description or type:
- `merchant-noncompliant` - Non-compliant merchant, no breach
- `merchant-breach` - Merchant with data breach
- `sp-noncompliant` - Non-compliant service provider
- `sp-breach` - Service provider with breach
- Custom scenario description

## Instructions

Use the pci-noncompliance-advisor agent to analyze consequences:

1. Gather scenario details (entity type, level, breach status)
2. Reference `docs/pci_noncompliance_consequences.md`
3. Analyze applicable consequences
4. Generate risk narrative
5. Propose mitigation strategies

## Information to Gather

- Entity type: Merchant or Service Provider
- Transaction volume / Merchant level
- Current compliance status
- Breach status (suspected/confirmed/none)
- Environment type

## Output

Save to: `out/consequence-analysis-[timestamp].md`

## Output Structure

```markdown
# PCI DSS Non-Compliance Consequence Analysis

**Scenario:** [Description]
**Date:** [Timestamp]

## Scenario Details
[Input parameters]

## Potential Consequences

### Operational Impact
[Processing restrictions, audit requirements, etc.]

### Financial Exposure
[Fee ranges, liability categories - with appropriate caveats]

### Contractual Implications
[Agreement impacts, relationship risks]

### Reputational Risk
[Trust, brand, market implications]

## Sequence of Events
[Typical timeline if scenario plays out]

## Risk Mitigation Options
[Actions to reduce exposure]

## Recommended Next Steps
1. [Action]
2. [Action]

---
*Disclaimer: Consequences vary by agreement, card brand, and jurisdiction.
This is general guidance, not legal or financial advice.*
```

## Important Guardrails

- Do NOT cite specific fine amounts without verified sources
- Use qualifiers: "commonly," "typically," "may vary"
- Recommend consulting acquirer, legal counsel
- Never make definitive contractual claims

## Example Invocations

```
/pci-consequences merchant-noncompliant
/pci-consequences merchant-breach
/pci-consequences we are a level 2 merchant, suspected breach
/pci-consequences service provider, lapsed validation
```
