---
description: Generate a PCI DSS remediation roadmap from gap analysis
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Generate Remediation Roadmap

## Usage
`/pci-roadmap [source]`

## Arguments
$ARGUMENTS

Source options:
- No argument: Start from scratch with questions
- File path to existing gap analysis
- `latest`: Use most recent gap analysis from `out/`

## Instructions

Use the pci-gap-analysis agent to create remediation roadmap:

1. Load or conduct gap analysis
2. Prioritize gaps by risk level
3. Estimate effort for each remediation
4. Create phased timeline
5. Identify dependencies
6. Generate roadmap document

## Roadmap Phases

### Phase 1: Critical (Immediate)
- Address blockers and critical security gaps
- Timeline: 0-30 days

### Phase 2: High Priority
- Close high-risk gaps
- Timeline: 30-60 days

### Phase 3: Medium Priority
- Address remaining significant gaps
- Timeline: 60-90 days

### Phase 4: Refinement
- Documentation, optimization, validation
- Timeline: 90-120 days

### Phase 5: Pre-Assessment
- Evidence preparation, final testing
- Timeline: Assessment - 30 days

## Output

Save to: `out/remediation-roadmap-[timestamp].md`

## Roadmap Structure

```markdown
# PCI DSS Remediation Roadmap

**Generated:** [Timestamp]
**Target Assessment Date:** [Date]
**Source:** [Gap analysis reference]

## Executive Summary
[Overview of remediation effort]

## Timeline Overview

| Phase | Timeline | Focus | Key Deliverables |
|-------|----------|-------|------------------|
| 1 | Week 1-4 | Critical | [Items] |
| 2 | Week 5-8 | High | [Items] |

## Phase 1: Critical Remediation

### Week 1
- [ ] Task 1 - [Owner]
- [ ] Task 2 - [Owner]

### Week 2
[...]

## Dependencies
[What must happen in order]

## Resource Requirements
[People, tools, budget estimates]

## Risk Factors
[What could delay the timeline]

## Success Criteria
[How to know phases are complete]

## Milestone Checkpoints
[Review points]

---
*Timeline estimates assume dedicated resources. Adjust based on availability.*
```

## Example Invocations

```
/pci-roadmap
/pci-roadmap latest
/pci-roadmap out/gap-analysis-2024-12-01.md
```
