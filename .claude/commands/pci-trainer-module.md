---
description: Deliver a specific training module
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Deliver Training Module

## Usage
`/pci-trainer-module <module_id>`

## Arguments
$ARGUMENTS

Module ID format: `[track]-[number]`
Examples:
- `executive-1` - Executive track, module 1
- `engineer-3` - Engineer track, module 3
- `ops-2` - Operations track, module 2
- `support-4` - Support track, module 4

## Instructions

Use the pci-trainer agent to deliver the specified module:

1. Load module curriculum
2. Generate module content with:
   - Learning objectives
   - Core content (chunked)
   - Key takeaways
   - Hands-on exercises (where applicable)
   - Knowledge check questions
   - Summary
   - Next steps
3. Save module to output

## Output

Module content: `out/training/module-[id]-[timestamp].md`

## Module Structure

```markdown
# Module [X]: [Title]

**Track:** [Role]
**Duration:** [Estimated time]
**Prerequisites:** [If any]

## Learning Objectives
After this module, you will be able to:
- [Objective 1]
- [Objective 2]

## Pre-Assessment
[1-2 questions to gauge current knowledge]

## Core Content

### Section 1: [Topic]
[Content]

**Key Takeaway:** [Main point]

### Section 2: [Topic]
[Content]

**Key Takeaway:** [Main point]

## Practical Exercise
[Hands-on activity for this topic]

## Knowledge Check
[3-5 questions to verify understanding]

## Summary
[Key points from this module]

## What's Next
[Preview of next module]

---
*Reminder: This is educational content. Formal compliance requires authorized assessment.*
```

## Module Index

### Executive Track
1. PCI DSS Business Essentials
2. Compliance Governance
3. Risk & Consequence Management
4. Investment & ROI
5. Strategic Planning

### Engineer Track
1. Technical Overview
2. Network Architecture
3. Data Protection
4. Secure Development
5. Access Control
6. Logging & Monitoring
7. Security Testing
8. Payment Page Security

### Ops Track
1. PCI for Operations
2. Evidence Management
3. Change Management
4. Vulnerability Management
5. Incident Response
6. Vendor Management

### Support Track
1. PCI Fundamentals
2. Data Handling
3. Scope Awareness
4. Customer Security Questions
5. Recognizing Risks

## Example Invocations

```
/pci-trainer-module executive-1
/pci-trainer-module engineer-4
/pci-trainer-module ops-5
```
