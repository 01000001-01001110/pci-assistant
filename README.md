# PCI DSS v4.0 Assistant Pack

A comprehensive Claude Code CLI configuration for PCI DSS v4.0 compliance automation. This pack provides specialized agents, commands, templates, and training materials to help organizations understand and work toward PCI DSS compliance.

> **⚠️ Important Disclaimer:** This assistant pack provides educational guidance and automation tools. It does NOT constitute legal or compliance advice, and does NOT determine actual PCI DSS compliance. Always consult with a Qualified Security Assessor (QSA) and legal counsel for compliance decisions.

## Table of Contents

- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Quick Start](#quick-start)
- [Commands Reference](#commands-reference)
- [Agents Reference](#agents-reference)
- [Templates](#templates)
- [Training & Quizzes](#training--quizzes)
- [Example Outputs](#example-outputs)
- [Updating PCI Sources](#updating-pci-sources)
- [Limitations & Verification](#limitations--verification)
- [Packaging](#packaging)

---

## Prerequisites

### Required

1. **Claude Code CLI** - Install from Anthropic
   ```bash
   # Check if installed
   claude --version
   ```
   
2. **Anthropic API Key** - Set as environment variable
   ```bash
   # Linux/Mac
   export ANTHROPIC_API_KEY="your-api-key"
   
   # Windows PowerShell
   $env:ANTHROPIC_API_KEY = "your-api-key"
   
   # Windows CMD
   set ANTHROPIC_API_KEY=your-api-key
   ```

### Optional

- **Web browser** - For viewing HTML quiz interface
- **Spreadsheet application** - For CSV evidence matrices
- **Word processor** - For policy templates (if exporting to DOCX)

---

## Installation

### Option 1: Extract from ZIP

1. Download or build the `pci-assistant-pack-x.x.x.zip`
2. Extract to your project directory:
   ```bash
   unzip pci-assistant-pack-1.0.0.zip -d /path/to/your/project/
   ```

### Option 2: Copy Directory

Copy the entire `pci-assistant-pack` directory to your project root.

### Verify Installation

```bash
# Navigate to your project
cd /path/to/your/project/pci-assistant-pack

# Check structure
ls -la .claude/agents/
ls -la .claude/commands/

# Start Claude Code CLI
claude
```

---

## Quick Start

### 1. Get a PCI DSS Overview
```
/project:pci-overview structure
```

### 2. Explain a Specific Requirement
```
/project:pci-req 8.3.6
```

### 3. Generate an Evidence Matrix
```
/project:pci-matrix full
```

### 4. Start Training
```
/project:pci-trainer-start engineer
```

---

## Commands Reference

All commands output timestamped files to the `out/` directory.

### Information Commands

#### `/project:pci-overview`
Get an overview of PCI DSS concepts.

```
/project:pci-overview structure    # 12 requirements and 6 control objectives
/project:pci-overview scoping      # CDE, connected systems, scope reduction
/project:pci-overview approaches   # Defined vs Customized approach
/project:pci-overview assessment   # ROC, SAQ, AOC explained
/project:pci-overview timeline     # v4.0 transition dates
/project:pci-overview changes      # Key v4.0 changes from v3.2.1
```

#### `/project:pci-req`
Deep-dive into a specific requirement.

```
/project:pci-req 1.1.1            # Specific sub-requirement
/project:pci-req 8                # All of Requirement 8
/project:pci-req 8.3.6            # Password length requirement
/project:pci-req 11.6.1           # Payment page tamper detection
```

### Evidence & Assessment Commands

#### `/project:pci-evidence`
Generate evidence requirements for specific requirements.

```
/project:pci-evidence 3           # Evidence for Requirement 3
/project:pci-evidence 8.3         # Evidence for Req 8.3.x
/project:pci-evidence 1,2,3 csv   # Multiple requirements, CSV output
```

#### `/project:pci-matrix`
Generate a full evidence collection matrix.

```
/project:pci-matrix full                    # Complete matrix all requirements
/project:pci-matrix saq-a                   # SAQ A scope only
/project:pci-matrix saq-d-merchant          # SAQ D Merchant scope
/project:pci-matrix req1-req6               # Requirements 1-6 only
/project:pci-matrix custom 3,8,10,11        # Custom requirement set
```

### Gap Analysis & Planning Commands

#### `/project:pci-gap`
Conduct an interactive gap analysis.

```
/project:pci-gap interactive      # Full interactive assessment
/project:pci-gap quick            # Rapid 10-question assessment
/project:pci-gap detailed         # Comprehensive deep-dive
/project:pci-gap requirement 8    # Focus on specific requirement
```

#### `/project:pci-roadmap`
Generate a remediation roadmap from gap analysis.

```
/project:pci-roadmap              # Generate from recent gap analysis
```

### Template Commands

#### `/project:pci-templates`
Generate policy and procedure templates.

```
/project:pci-templates essential           # 3 core policies
/project:pci-templates standard            # 8 common policies
/project:pci-templates full                # All 14 policies
/project:pci-templates security-policy     # Single specific template
/project:pci-templates incident-response   # Incident response template
```

### Consequence Analysis

#### `/project:pci-consequences`
Analyze non-compliance consequences.

```
/project:pci-consequences non-compliant         # General non-compliance
/project:pci-consequences breach                # Breach while non-compliant
/project:pci-consequences executive-brief       # Executive risk narrative
```

### Training Commands

#### `/project:pci-trainer-start`
Start a training track.

```
/project:pci-trainer-start executive    # 60-90 min executive track
/project:pci-trainer-start engineer     # 3-4 hour technical track
/project:pci-trainer-start ops          # 2-3 hour operations track
/project:pci-trainer-start support      # 1-2 hour support staff track
```

#### `/project:pci-trainer-module`
Deliver a specific training module.

```
/project:pci-trainer-module executive-1    # Executive Module 1
/project:pci-trainer-module engineer-3     # Engineer Module 3
```

#### `/project:pci-trainer-quiz`
Take a training quiz.

```
/project:pci-trainer-quiz executive         # Full executive quiz
/project:pci-trainer-quiz engineer module-2 # Module-specific quiz
/project:pci-trainer-quiz ops document      # Output to document
```

#### `/project:pci-trainer-mock-qsa`
Practice QSA interview scenarios.

```
/project:pci-trainer-mock-qsa executive gentle    # Gentle mode
/project:pci-trainer-mock-qsa engineer standard   # Realistic mode
/project:pci-trainer-mock-qsa ops rigorous        # Challenging mode
```

#### `/project:pci-trainer-roadmap`
Generate a training roadmap.

```
/project:pci-trainer-roadmap engineer           # Individual roadmap
/project:pci-trainer-roadmap organization       # Org-wide plan
```

---

## Agents Reference

Agents provide deeper, more conversational interactions. Invoke by name in Claude Code.

| Agent | Purpose |
|-------|---------|
| `pci-overview` | General PCI DSS education and guidance |
| `pci-requirement-explainer` | Deep dives into specific requirements |
| `pci-evidence-matrix-builder` | Creates evidence collection matrices |
| `pci-gap-analysis` | Conducts interactive gap assessments |
| `pci-compensating-customized-approach` | Drafts compensating controls and customized approach docs |
| `pci-policy-templater` | Generates policy and procedure templates |
| `pci-ticket-writer` | Converts gaps to Jira-ready tickets |
| `pci-noncompliance-advisor` | Explains non-compliance consequences |
| `pci-trainer` | Interactive training and quiz delivery |

---

## Templates

Pre-built templates in `templates/` directory:

| Template | Description |
|----------|-------------|
| `evidence_request_email.md` | Email template for requesting evidence |
| `evidence_matrix_csv_template.md` | CSV structure for evidence tracking |
| `control_testing_checklist.md` | Pre-assessment control validation |
| `system_description.md` | Document systems in PCI scope |
| `network_segmentation_checklist.md` | Validate segmentation controls |
| `training_plan.md` | Role-specific training curriculum |
| `lesson_module.md` | Training module structure |
| `quiz_bank.md` | Quiz JSON format documentation |
| `quiz_standalone.html` | Interactive HTML quiz interface |
| `mock_qsa_script.md` | Mock QSA interview guide |
| `tabletop_exercise.md` | Incident response tabletop template |
| `noncompliance_risk_brief.md` | Executive risk communication |

---

## Training & Quizzes

### Quiz Banks

JSON quiz banks in `quizzes/` directory:

- `executive-quiz-bank.json` - 55 questions for executives
- `engineer-quiz-bank.json` - 55 technical questions
- `ops-quiz-bank.json` - 50 operations questions
- `support-quiz-bank.json` - 50 general awareness questions

### Using the Quiz Interface

1. Open `templates/quiz_standalone.html` in a web browser
2. Click "Select Quiz Bank File" and choose a JSON quiz bank
3. Configure quiz settings (number of questions, difficulty, shuffle)
4. Click "Start Quiz"
5. Answer questions and review explanations
6. View results and download JSON output

The JSON output can be fed back to the `pci-trainer` agent for personalized feedback.

---

## Example Outputs

### Evidence Matrix (Markdown)

```markdown
| Req ID | Requirement | Evidence Type | Evidence Description | Owner | Status |
|--------|-------------|---------------|---------------------|-------|--------|
| 1.1.1 | Processes defined for firewall configuration | Documentation | Network security policy | Network Team | Pending |
| 1.1.2 | Network diagram current and accurate | Documentation | Current network diagram | Architecture | Pending |
```

### Gap Analysis Summary

```markdown
## Gap Analysis Summary - 2024-12-01

### Critical Gaps (Immediate Action Required)
1. **Requirement 8.3.6**: Passwords less than 12 characters
   - Current State: 8-character minimum
   - Risk Level: High
   - Remediation: Update password policy and technical controls

### Remediation Roadmap
| Priority | Gap | Timeline | Estimated Effort |
|----------|-----|----------|------------------|
| Critical | Password length | 0-30 days | 2-3 days |
```

### Quiz Results JSON

```json
{
  "quiz_metadata": {
    "track": "engineer",
    "completed_at": "2024-12-01T15:30:00Z",
    "passing_score": 70
  },
  "summary": {
    "total_questions": 20,
    "correct_answers": 17,
    "score_percentage": 85,
    "passed": true
  },
  "weak_areas": [
    { "topic": "encryption", "missed_count": 2 }
  ]
}
```

---

## Updating PCI Sources

### Official PCI DSS Documents

The pack references but does NOT bundle official PCI documents. To ensure accuracy:

1. **Download Latest Documents**
   - Visit: https://www.pcisecuritystandards.org/document_library/
   - Download: PCI DSS v4.0.1 (or latest)
   - Download: Supporting guidance documents

2. **Update Reference Links**
   - Edit `docs/pci_dss_4_overview.md`
   - Update version numbers and dates
   - Verify requirement numbering hasn't changed

3. **Verify Future-Dated Requirements**
   - Check if dates have passed (March 31, 2025)
   - Update agent guidance accordingly

### Recommended Update Schedule

| Item | Frequency | Source |
|------|-----------|--------|
| PCI DSS version | On release | PCI SSC |
| Future-dated status | Quarterly | PCI SSC |
| Guidance documents | Semi-annually | PCI SSC |
| Quiz questions | Annually | Internal review |

---

## Limitations & Verification

### What This Pack DOES

✅ Provides educational explanations of PCI DSS requirements  
✅ Generates templates and checklists to assist compliance efforts  
✅ Helps organize evidence collection and gap tracking  
✅ Offers training materials for security awareness  
✅ Produces documentation drafts for review  

### What This Pack DOES NOT

❌ Determine actual PCI DSS compliance status  
❌ Replace Qualified Security Assessor (QSA) judgment  
❌ Provide legal advice  
❌ Guarantee accuracy of all PCI DSS interpretations  
❌ Automatically satisfy any PCI DSS requirement  

### Verification Checklist

Before using outputs for compliance activities:

- [ ] Have outputs reviewed by QSA or qualified compliance professional
- [ ] Verify requirement references against official PCI DSS document
- [ ] Confirm version numbers match your assessment scope
- [ ] Update any organization-specific placeholders
- [ ] Obtain legal review for policies and procedures
- [ ] Test technical controls actually function as documented

### Known Limitations

1. **Requirement Interpretation**: AI interpretations may differ from QSA opinions
2. **Organization-Specific Context**: Templates need customization
3. **Currency**: PCI DSS may be updated; verify against latest version
4. **Evidence Sufficiency**: What constitutes "sufficient" evidence varies by assessor
5. **Compensating Controls**: Require QSA approval; drafts are starting points only

---

## Packaging

### Build Distribution Package

**Windows (PowerShell):**
```powershell
cd scripts
.\package.ps1 -Version "1.0.0"
```

**Mac/Linux (Bash):**
```bash
cd scripts
chmod +x package.sh
./package.sh -v "1.0.0"
```

### Package Contents

The zip/archive includes:
- `CLAUDE.md` - Project context file
- `.claude/agents/` - 9 specialized agents
- `.claude/commands/` - 13 commands
- `docs/` - Reference documentation
- `templates/` - All templates
- `quizzes/` - JSON quiz banks
- `out/` - Output directory placeholder

### Excluded from Package

- `*.pdf` - Downloaded PCI documents
- `*.pyc`, `__pycache__` - Python cache
- `.git` - Version control
- `node_modules` - Node dependencies
- Generated outputs in `out/`

---

## Support & Contributing

### Reporting Issues

If you encounter issues:

1. Check the limitations section
2. Verify PCI DSS version alignment
3. Review agent/command documentation
4. Consult official PCI SSC resources

### Providing Feedback

Use thumbs down/up in Claude interface to provide feedback on responses.

### Updating Quiz Banks

To add questions:
1. Follow the format in `templates/quiz_bank.md`
2. Ensure questions have valid source URLs
3. Verify PCI DSS references are accurate
4. Test with the quiz interface

---

## License & Disclaimer

This assistant pack is provided for educational purposes. PCI DSS is a trademark of the PCI Security Standards Council.

**DISCLAIMER**: This tool provides guidance only. It does not constitute compliance advice, legal advice, or any form of professional certification. Organizations must engage qualified assessors and legal counsel for compliance determinations. The creators and distributors of this pack accept no liability for compliance outcomes based on its use.

---

## Quick Reference Card

```
┌─────────────────────────────────────────────────────────────┐
│                   PCI DSS Assistant Pack                     │
├─────────────────────────────────────────────────────────────┤
│ LEARN                                                        │
│   /project:pci-overview [topic]                             │
│   /project:pci-req [requirement-id]                         │
│                                                              │
│ ASSESS                                                       │
│   /project:pci-gap [mode]                                   │
│   /project:pci-evidence [requirements]                      │
│   /project:pci-matrix [scope]                               │
│                                                              │
│ PLAN                                                         │
│   /project:pci-roadmap                                      │
│   /project:pci-templates [pack]                             │
│   /project:pci-consequences [scenario]                      │
│                                                              │
│ TRAIN                                                        │
│   /project:pci-trainer-start [track]                        │
│   /project:pci-trainer-quiz [track]                         │
│   /project:pci-trainer-mock-qsa [role] [mode]               │
└─────────────────────────────────────────────────────────────┘
```
