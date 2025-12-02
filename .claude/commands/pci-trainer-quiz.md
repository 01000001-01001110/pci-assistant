---
description: Take a PCI DSS training quiz
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Take Training Quiz

## Usage
`/pci-trainer-quiz <role_or_module>`

## Arguments
$ARGUMENTS

Options:
- `executive` - Full executive track quiz
- `engineer` - Full engineer track quiz
- `ops` - Full operations track quiz
- `support` - Full support track quiz
- `[track]-[module]` - Module-specific quiz (e.g., `engineer-3`)

## Instructions

Use the pci-trainer agent with quiz bank from `quizzes/`:

1. Load appropriate quiz bank JSON
2. Select questions based on scope
3. Present questions interactively OR generate quiz document
4. Track answers
5. Score and provide feedback
6. Save results

## Quiz Modes

### Interactive Mode
Present questions one at a time, provide immediate feedback.

### Document Mode
Generate complete quiz document for offline completion.
Use: `/pci-trainer-quiz [role] --document`

## Quiz Bank Location

Quiz banks stored in: `quizzes/[track]-quiz-bank.json`

## Output

Quiz results: `out/training/quiz-[scope]-[timestamp].md`

## Results Structure

```markdown
# Quiz Results: [Scope]

**Date:** [Timestamp]
**Track:** [Role/Module]
**Questions:** [Count]

## Score

**Result:** [X] / [Total] ([Percentage]%)
**Status:** [PASS/FAIL] (70% required)

## Question Review

### Question 1 ✓
[Question text]
- Your answer: [Answer]
- Correct answer: [Answer]
- Explanation: [Why]

### Question 2 ✗
[...]

## Areas for Review
[Topics where answers were incorrect]

## Recommended Next Steps
[Based on performance]

---
*Quiz for educational purposes. Passing does not constitute compliance certification.*
```

## Example Invocations

```
/pci-trainer-quiz executive
/pci-trainer-quiz engineer
/pci-trainer-quiz engineer-3
/pci-trainer-quiz ops --document
```
