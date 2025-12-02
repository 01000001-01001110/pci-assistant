# PCI DSS v4.0 Overview

> **Standard:** Payment Card Industry Data Security Standard (PCI DSS)  
> **Current Version:** v4.0.1 (released June 11, 2024)  
> **Previous Version:** v4.0 retired December 31, 2024  
> **Governing Body:** PCI Security Standards Council (PCI SSC)

## Official Documentation

- **PCI DSS v4.0.1 Standard:** [PCI SSC Document Library](https://www.pcisecuritystandards.org/document_library/)
- **Resource Hub:** [PCI DSS v4.x Resource Hub](https://blog.pcisecuritystandards.org/pci-dss-v4-0-resource-hub)

> ⚠️ **Copyright Notice:** The PCI DSS standard is copyrighted by the PCI Security Standards Council. This document provides paraphrased guidance only. Always reference the official standard for authoritative requirements.

## Standard Structure

PCI DSS v4.0 contains **12 principal requirements** organized into **6 control objectives**:

### Build and Maintain a Secure Network and Systems

| Req | Title | Focus |
|-----|-------|-------|
| 1 | Install and Maintain Network Security Controls | Firewalls, NSCs, network segmentation |
| 2 | Apply Secure Configurations to All System Components | Hardening, default credential removal |

### Protect Account Data

| Req | Title | Focus |
|-----|-------|-------|
| 3 | Protect Stored Account Data | Encryption, key management, data retention |
| 4 | Protect Cardholder Data with Strong Cryptography During Transmission | TLS, secure protocols |

### Maintain a Vulnerability Management Program

| Req | Title | Focus |
|-----|-------|-------|
| 5 | Protect All Systems and Networks from Malicious Software | Anti-malware, threat detection |
| 6 | Develop and Maintain Secure Systems and Software | Secure SDLC, patching, web app security |

### Implement Strong Access Control Measures

| Req | Title | Focus |
|-----|-------|-------|
| 7 | Restrict Access to System Components and Cardholder Data by Business Need to Know | Role-based access, least privilege |
| 8 | Identify Users and Authenticate Access to System Components | MFA, password policies, identity management |
| 9 | Restrict Physical Access to Cardholder Data | Physical security, visitor management |

### Regularly Monitor and Test Networks

| Req | Title | Focus |
|-----|-------|-------|
| 10 | Log and Monitor All Access to System Components and Cardholder Data | Logging, SIEM, audit trails |
| 11 | Test Security of Systems and Networks Regularly | Vulnerability scanning, penetration testing |

### Maintain an Information Security Policy

| Req | Title | Focus |
|-----|-------|-------|
| 12 | Support Information Security with Organizational Policies and Programs | Policies, training, incident response |

## Key Concepts

### Cardholder Data Environment (CDE)

The CDE includes all people, processes, and technologies that store, process, or transmit cardholder data or sensitive authentication data.

**Account Data Components:**
- **Cardholder Data (CHD):** Primary Account Number (PAN), cardholder name, expiration date, service code
- **Sensitive Authentication Data (SAD):** Full track data, CVV2/CVC2/CAV2, PINs (must never be stored after authorization)

### Scoping

**In-Scope Categories:**
1. **CDE Systems:** Directly store, process, or transmit CHD/SAD
2. **Connected-to Systems:** Connect to or communicate with CDE systems
3. **Security-Impacting Systems:** Could affect CDE security (e.g., authentication servers)

**Segmentation:** Network segmentation can reduce PCI DSS scope by isolating the CDE from other networks. Segmentation must be validated through penetration testing.

### Validation Approaches

#### Defined Approach (Traditional)
- Follows specific stated requirements
- Uses prescribed testing procedures
- Familiar method from previous PCI DSS versions
- Best for organizations new to PCI DSS or with standard implementations

#### Customized Approach (New in v4.0)
- Focuses on meeting the security objective (Customized Approach Objective)
- Allows innovative or alternative controls
- Requires comprehensive documentation:
  - Controls Matrix
  - Targeted Risk Analysis (TRA)
  - Testing procedures developed by assessor
- Best for risk-mature organizations with innovative security controls
- **Not available for SAQ merchants** - requires ROC assessment

#### Compensating Controls
- Used when a specific requirement cannot be met due to legitimate constraints
- Must meet the intent and rigor of the original requirement
- Requires documented business/technical justification
- Only available within the Defined Approach

### Assessment Types

| Type | Who | Description |
|------|-----|-------------|
| **ROC** | QSA or ISA | Report on Compliance - detailed assessment for Level 1 merchants/service providers |
| **SAQ** | Self | Self-Assessment Questionnaire - for eligible lower-level merchants |
| **AOC** | Both | Attestation of Compliance - summary document accompanying ROC or SAQ |

### Merchant Levels (Visa Example)

| Level | Annual Transactions | Validation Requirements |
|-------|---------------------|------------------------|
| 1 | >6 million | Annual ROC by QSA, quarterly ASV scans |
| 2 | 1-6 million | Annual SAQ, quarterly ASV scans |
| 3 | 20,000-1 million (e-commerce) | Annual SAQ, quarterly ASV scans |
| 4 | <20,000 (e-commerce) or <1 million (other) | Annual SAQ, quarterly ASV scans recommended |

## Testing Procedures

Each requirement includes testing procedures that assessors must follow:

1. **Examine** - Review documentation, configurations, policies
2. **Observe** - Witness processes, physical controls, system behavior
3. **Interview** - Speak with personnel about practices and knowledge

## Evidence Types

Common evidence categories for demonstrating compliance:

| Category | Examples |
|----------|----------|
| **Policies & Procedures** | Security policy, change management procedures, incident response plan |
| **Configuration Evidence** | System hardening docs, firewall rules, encryption settings |
| **Technical Output** | Scan reports, log samples, access control lists |
| **Process Evidence** | Training records, risk assessments, vendor agreements |
| **Physical Evidence** | Data center photos, visitor logs, badge system reports |
| **Attestations** | AOCs from service providers, compliance certificates |

## Key Changes in v4.0

### Immediate Requirements (Effective Now)
- Formal documentation of roles/responsibilities for each requirement
- Annual PCI DSS scope confirmation and documentation
- Enhanced password requirements (12+ characters)
- Targeted risk analysis for frequency-based requirements

### Future-Dated Requirements (Effective March 31, 2025)
- Automated technical solution for public-facing web applications
- Change/tamper detection for payment page scripts and HTTP headers
- Enhanced MFA requirements for all access into CDE
- Security awareness training covering phishing and social engineering
- Automated log review mechanisms

## Applicability by Environment

### E-commerce Merchants
- Focus: Requirement 6 (secure development), Requirement 11.6.1 (payment page script management)
- Key controls: WAF, script integrity monitoring, strong authentication

### Retail POS Merchants
- Focus: Requirements 9 (physical security), 4 (transmission security)
- Key controls: Device tamper detection, network segmentation, end-to-end encryption

### Cloud Service Providers
- Focus: Shared responsibility model documentation
- Key controls: Multi-tenant isolation, customer data segregation, access logging
- Must provide AOC/compliance documentation to customers

## References

- [PCI SSC Official Site](https://www.pcisecuritystandards.org/)
- [PCI DSS v4.0 Quick Reference Guide](https://www.pcisecuritystandards.org/document_library/)
- [Prioritized Approach for PCI DSS](https://www.pcisecuritystandards.org/document_library/)
- [PCI DSS Scoping and Network Segmentation Guidance](https://www.pcisecuritystandards.org/document_library/)
