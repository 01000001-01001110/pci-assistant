---
description: Generate PCI DSS policy and procedure templates
allowed-tools: Read, Write, Grep, Glob, Bash
---

# Generate Policy/Procedure Templates

## Usage
`/pci-templates <template_type>`

## Arguments
$ARGUMENTS

Template types:
- `essential` - Minimum policy pack (security policy, AUP, IRP)
- `standard` - Standard policy pack for SAQ-D/ROC
- `full` - Comprehensive documentation pack
- `[specific]` - Individual template:
  - `security-policy`
  - `acceptable-use`
  - `access-control`
  - `network-security`
  - `data-protection`
  - `change-management`
  - `incident-response`
  - `vendor-management`
  - `vulnerability-management`
  - `logging-monitoring`

## Instructions

Use the pci-policy-templater agent to generate templates:

1. Determine requested template(s)
2. Generate customizable templates
3. Include PCI DSS requirement alignment
4. Add customization guidance
5. Save to templates directory

## Output Location

Individual: `out/policies/[template-name]-[timestamp].md`
Pack: `out/policy-pack-[type]-[timestamp]/`

## Template Features

Each template includes:
- Document control section
- Purpose and scope
- Policy statements aligned to PCI DSS
- Roles and responsibilities
- Compliance section
- PCI DSS requirement mapping
- Customization notes
- Review/approval fields

## Pack Contents

### Essential Pack
1. Information Security Policy
2. Acceptable Use Policy
3. Incident Response Plan

### Standard Pack
Everything in Essential, plus:
4. Access Control Policy
5. Network Security Policy
6. Data Protection Policy
7. Change Management Policy
8. Vendor Management Policy

### Full Pack
Everything in Standard, plus:
9. Vulnerability Management Policy
10. Logging and Monitoring Policy
11. Physical Security Policy
12. Secure Development Policy
13. Risk Assessment Procedures
14. Key Management Procedures

## Example Invocations

```
/pci-templates essential
/pci-templates standard
/pci-templates incident-response
/pci-templates access-control,change-management
```
