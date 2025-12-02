---
description: Practice QSA interview questions for a role
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Mock QSA Interview

## Usage
`/pci-trainer-mock-qsa <role> [mode]`

## Arguments
$ARGUMENTS

Role:
- `executive` - Questions for leadership
- `engineer` - Technical implementation questions
- `ops` - Operational process questions
- `support` - General awareness questions

Mode (optional):
- `gentle` (default) - Educational, explains correct answers
- `standard` - Realistic QSA questioning style
- `rigorous` - Challenging with probing follow-ups

## Instructions

Use the pci-trainer agent to simulate QSA interview:

1. Set up interview context (role, mode)
2. Ask questions appropriate to role
3. Generate realistic follow-up questions based on responses
4. Provide feedback after each question (gentle mode) or at end (other modes)
5. Summarize strengths and areas for improvement
6. Save interview transcript

## Interview Flow

### Setup
Explain the scenario and interview context.

### Questions
Ask 5-10 questions typical for the role:
- "Walk me through how..."
- "Can you show me evidence of..."
- "What happens when..."
- "Who is responsible for..."
- "How do you verify..."

### Follow-ups
Based on answers, probe deeper:
- Clarifying questions
- Evidence requests
- Edge case scenarios

### Debrief
Summarize performance and provide guidance.

## Output

Interview transcript: `out/training/interview-[role]-[timestamp].md`

## Transcript Structure

```markdown
# Mock QSA Interview Transcript

**Role:** [Role being interviewed]
**Mode:** [Gentle/Standard/Rigorous]
**Date:** [Timestamp]
**Topic Areas:** [Requirements covered]

## Interview Transcript

**QSA:** [Question 1]

**Response:** [User's answer]

**QSA:** [Follow-up or next question]

[...]

## Interview Summary

### Areas of Strength
- [What was handled well]

### Areas for Improvement
- [Where answers could be stronger]

### Topics to Review
- [Specific requirements/concepts]

### Recommended Preparation
- [Actions to take before real assessment]

## Assessment Readiness
[Overall readiness assessment for this role]

---
*This is a practice exercise. Actual QSA interviews may vary.*
```

## Question Types by Role

### Executive
- Governance and oversight
- Risk awareness
- Resource allocation
- Policy approval
- Incident escalation

### Engineer
- Technical implementations
- Configuration details
- Security controls
- Code security practices
- System architecture

### Ops
- Operational procedures
- Evidence availability
- Change management
- Incident response
- Monitoring practices

### Support
- Data handling practices
- Scope awareness
- Customer communication
- Escalation procedures

## Guardrails

- If user is unsure, advise consulting QSA/compliance team
- Don't make actual compliance determinations
- Explain this is practice, not real assessment
- Provide constructive feedback, not just criticism

## Example Invocations

```
/pci-trainer-mock-qsa executive
/pci-trainer-mock-qsa engineer standard
/pci-trainer-mock-qsa ops rigorous
```
