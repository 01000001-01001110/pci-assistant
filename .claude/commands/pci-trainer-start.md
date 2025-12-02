---
description: Start PCI DSS training for a specific role
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Start PCI DSS Training

## Usage
`/pci-trainer-start <role>`

## Arguments
$ARGUMENTS

Available roles:
- `executive` - C-suite, VPs, Directors (60-90 min)
- `engineer` - Developers, DevOps, Security engineers (3-4 hours)
- `ops` - IT Operations, SysAdmins, NOC/SOC (2-3 hours)
- `support` - Product managers, Customer support, Sales (1-2 hours)

## Instructions

Use the pci-trainer agent to:

1. Generate personalized training plan for the role
2. Provide overview of the training track
3. Create first module content
4. Save training plan to output

## Output

Training plan: `out/training/plan-[role]-[timestamp].md`
First module: `out/training/module-[role]-01-[timestamp].md`

## Training Plan Structure

```markdown
# PCI DSS Training Plan: [Role] Track

**Trainee:** [To be filled]
**Track:** [Role]
**Generated:** [Date]
**Estimated Duration:** [Time]

## Track Overview
[Description of what this track covers]

## Learning Objectives
- [Objective 1]
- [Objective 2]

## Curriculum

| # | Module | Topic | Duration | Status |
|---|--------|-------|----------|--------|
| 1 | [Name] | [Topic] | [Time] | ☐ |

## Progress Tracking

### Milestones
- [ ] Complete all modules
- [ ] Pass track quiz (70%+)
- [ ] Complete scenario exercise

## Getting Started
[Instructions to begin]
```

## Track Overviews

### Executive Track
Focus: Risk, governance, business impact, investment decisions
Modules: 5 modules covering PCI business essentials

### Engineer Track
Focus: Technical implementation, secure coding, system security
Modules: 8 modules covering technical requirements

### Ops Track
Focus: Evidence, change management, vulnerability management, IR
Modules: 6 modules covering operational requirements

### Support Track
Focus: Data handling, scope awareness, customer communication
Modules: 5 modules covering general awareness

## Example Invocations

```
/pci-trainer-start executive
/pci-trainer-start engineer
/pci-trainer-start ops
/pci-trainer-start support
```
