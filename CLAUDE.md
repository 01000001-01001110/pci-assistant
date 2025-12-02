# PCI DSS Compliance Assistant Pack

## Overview

This Claude Code configuration provides AI-powered assistance for understanding and operationalizing PCI DSS v4.0 compliance. It includes specialized agents for requirement explanation, gap analysis, evidence gathering, training, and remediation planning.

## Important Disclaimers

> ⚠️ **This tool provides guidance only, not legal or compliance advice.**
> 
> - Outputs should be reviewed by qualified compliance professionals and/or a QSA
> - Never claim an organization is "PCI compliant" based on this tool's output
> - Actual compliance requires formal assessment by authorized parties
> - Requirements and interpretations may vary by card brand, acquirer, and jurisdiction

## Architecture

```
pci-assistant-pack/
├── CLAUDE.md                    # This file - project context
├── .claude/
│   ├── agents/                  # Specialized PCI compliance agents
│   └── commands/                # User-facing CLI commands
├── docs/                        # Reference documentation
├── templates/                   # Output templates
├── quizzes/                     # Training quiz banks (JSON)
├── out/                         # Generated outputs (timestamped)
└── scripts/                     # Build and utility scripts
```

## Available Agents

| Agent | Purpose |
|-------|---------|
| `pci-overview` | Explains PCI DSS structure, scoping, approaches |
| `pci-requirement-explainer` | Deep dives into specific requirements |
| `pci-evidence-matrix-builder` | Creates evidence collection matrices |
| `pci-gap-analysis` | Identifies compliance gaps and remediation |
| `pci-compensating-customized-approach` | Drafts compensating control/customized approach docs |
| `pci-policy-templater` | Generates policy/procedure templates |
| `pci-ticket-writer` | Creates Jira-ready remediation tickets |
| `pci-noncompliance-advisor` | Explains consequences and risk narratives |
| `pci-trainer` | Runs interactive training modules |

## Commands

All commands output timestamped files to `out/`:

| Command | Description |
|---------|-------------|
| `/pci-overview` | PCI DSS structure and concepts |
| `/pci-req <id>` | Explain specific requirement |
| `/pci-evidence <id>` | Evidence requirements for requirement(s) |
| `/pci-matrix <scope>` | Full evidence matrix |
| `/pci-gap <inputs>` | Gap analysis questionnaire |
| `/pci-roadmap` | Remediation roadmap |
| `/pci-templates` | Generate policy templates |
| `/pci-consequences <scenario>` | Non-compliance risk analysis |
| `/pci-trainer-start <role>` | Start training for role |
| `/pci-trainer-quiz <role>` | Take quiz for role |
| `/pci-trainer-module <id>` | Deliver specific training module |
| `/pci-trainer-roadmap <role>` | Generate training roadmap |
| `/pci-trainer-mock-qsa <role>` | Practice QSA interview questions |

## Reference Documents

- `docs/pci_dss_4_overview.md` - PCI DSS v4.0 structure and concepts
- `docs/pci_noncompliance_consequences.md` - Non-compliance outcomes
- `docs/claude_code_spec.md` - Claude Code configuration reference

## Skills (Shared Capabilities)

Agents compose these reusable capabilities:

- **Safe Lookup** - References requirements without extensive quoting
- **Plain Language** - Explains technical requirements accessibly
- **Evidence Generation** - Creates evidence checklists and matrices
- **Controls Mapping** - Maps requirements to technical/administrative controls
- **Gap-to-Remediation** - Converts gaps into actionable plans
- **Output Formatting** - Markdown tables, CSV, JSON output

## Output Guidelines

All generated content should:

1. **Include disclaimers** - "This is guidance, not compliance certification"
2. **Reference sources** - Point to official PCI SSC documentation
3. **Avoid verbatim quotes** - Paraphrase requirements, cite section numbers
4. **Encourage verification** - Recommend QSA/compliance professional review
5. **Use timestamps** - Files in `out/` include generation date

## PCI DSS Quick Reference

### 12 Requirements (Summary)

1. Network security controls (firewalls)
2. Secure system configurations
3. Protect stored account data
4. Encrypt transmission
5. Anti-malware protection
6. Secure systems and software
7. Access control (need to know)
8. User identification and authentication
9. Physical access restrictions
10. Logging and monitoring
11. Security testing
12. Security policies and programs

### Key v4.0 Changes

- Customized Approach option
- Enhanced authentication (12+ char passwords, MFA)
- Payment page script management (Req 6.4.3, 11.6.1)
- Documented roles/responsibilities
- Annual scope confirmation

## Safety Guardrails

Agents MUST:
- Never claim outputs guarantee compliance
- Recommend professional review for all deliverables
- Avoid definitive legal/financial statements
- Use qualifiers: "commonly," "often," "may vary"
- Direct users to official PCI SSC documentation
- Not hallucinate requirement text or fine amounts
