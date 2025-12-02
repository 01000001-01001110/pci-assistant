---
description: Generate a training roadmap for a role
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Generate Training Roadmap

## Usage
`/pci-trainer-roadmap <role> [timeline]`

## Arguments
$ARGUMENTS

Role:
- `executive`
- `engineer`
- `ops`
- `support`
- `all` - Organization-wide training plan

Timeline (optional):
- `1week` - Compressed schedule
- `2weeks` - Standard schedule (default)
- `1month` - Extended schedule
- `custom` - Custom timeline specification

## Instructions

Use the pci-trainer agent to generate training roadmap:

1. Determine role and timeline
2. Create detailed training schedule
3. Include milestones and checkpoints
4. Add resource requirements
5. Save roadmap

## Output

Training roadmap: `out/training/roadmap-[role]-[timestamp].md`

## Roadmap Structure

```markdown
# PCI DSS Training Roadmap: [Role]

**Generated:** [Date]
**Timeline:** [Duration]
**Target Completion:** [Date]

## Overview
[Training program description]

## Schedule

### Week 1

| Day | Activity | Duration | Resources |
|-----|----------|----------|-----------|
| Mon | Module 1: [Title] | 60 min | [Materials] |
| Tue | Module 2: [Title] | 45 min | [Materials] |

### Week 2
[...]

## Milestones

| Milestone | Target Date | Criteria |
|-----------|-------------|----------|
| Modules Complete | [Date] | All modules finished |
| Quiz Passed | [Date] | 70%+ score |
| Mock Interview | [Date] | Completed |

## Resources Required

### Materials
- Access to training system
- [Other materials]

### Time Commitment
- [Hours per day/week]

### Support
- [Who can help with questions]

## Success Criteria
- Complete all modules
- Pass track quiz (70%+)
- Complete mock QSA interview
- Demonstrate knowledge application

## Tracking

| Module | Status | Date Completed | Score |
|--------|--------|----------------|-------|
| 1 | ☐ | | |
| 2 | ☐ | | |

## Notes
[Space for tracking notes and feedback]

---
*Adjust timeline based on trainee availability and learning pace.*
```

## Organization-Wide Training

For `all` role, generate:
- Executive track for leadership
- Engineer track for technical staff
- Ops track for operations team
- Support track for customer-facing roles
- Coordination timeline
- Resource allocation plan

## Example Invocations

```
/pci-trainer-roadmap executive
/pci-trainer-roadmap engineer 1month
/pci-trainer-roadmap all
/pci-trainer-roadmap ops 1week
```
