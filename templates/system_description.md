# System Description Template

## Usage
Use this template to document systems within PCI DSS scope for assessment purposes.

---

# PCI DSS System Description Document

**Document Version:** [X.X]

**Last Updated:** [Date]

**Author:** [Name]

**Approved By:** [Name]

---

## 1. Executive Summary

[Brief overview of the organization's payment card environment and this document's purpose]

---

## 2. Business Overview

### 2.1 Organization Information

| Field | Value |
|-------|-------|
| Organization Name | [Name] |
| Business Type | Merchant / Service Provider |
| Merchant Level | 1 / 2 / 3 / 4 |
| Annual Transaction Volume | [Approximate number] |
| Card Brands Accepted | Visa / Mastercard / Amex / Discover / JCB |

### 2.2 Payment Channels

| Channel | Description | In Scope |
|---------|-------------|----------|
| E-commerce | [Description] | Yes / No |
| Retail POS | [Description] | Yes / No |
| MOTO | [Description] | Yes / No |
| Mobile | [Description] | Yes / No |

---

## 3. Cardholder Data Environment (CDE)

### 3.1 Data Flow Summary

[Description of how cardholder data flows through the environment]

### 3.2 Data Flow Diagram

[Include or reference data flow diagram]

### 3.3 Cardholder Data Storage

| Data Element | Stored | Location | Protection Method |
|--------------|--------|----------|-------------------|
| PAN | Yes / No | [System/Location] | Encrypted / Tokenized / Truncated |
| Cardholder Name | Yes / No | [System/Location] | [Method] |
| Expiration Date | Yes / No | [System/Location] | [Method] |
| Service Code | Yes / No | [System/Location] | [Method] |
| Full Track Data | No (not permitted) | N/A | N/A |
| CVV2/CVC2 | No (not permitted) | N/A | N/A |
| PIN/PIN Block | No (not permitted) | N/A | N/A |

---

## 4. Network Architecture

### 4.1 Network Diagram

[Include or reference network diagram showing CDE and connected networks]

### 4.2 Network Zones

| Zone | Purpose | Security Level | Connected To |
|------|---------|----------------|--------------|
| CDE | Card processing | Highest | [Zones] |
| DMZ | Public-facing services | High | Internet, CDE |
| Corporate | General business | Medium | DMZ |
| [Other] | [Purpose] | [Level] | [Connections] |

### 4.3 Network Segmentation

[Description of how CDE is segmented from other networks]

---

## 5. System Inventory

### 5.1 In-Scope Systems

| System Name | Function | OS/Platform | Location | Owner |
|-------------|----------|-------------|----------|-------|
| [Name] | [Function] | [OS] | [DC/Cloud] | [Team] |
| [Name] | [Function] | [OS] | [DC/Cloud] | [Team] |

### 5.2 In-Scope Applications

| Application | Function | Vendor | Version | Owner |
|-------------|----------|--------|---------|-------|
| [Name] | [Function] | [Vendor] | [Ver] | [Team] |

### 5.3 Security Systems

| System | Function | Vendor | Scope |
|--------|----------|--------|-------|
| Firewall | Network security | [Vendor] | CDE perimeter |
| IDS/IPS | Intrusion detection | [Vendor] | CDE network |
| SIEM | Log management | [Vendor] | All in-scope |
| AV/EDR | Endpoint protection | [Vendor] | All in-scope |

---

## 6. Third-Party Service Providers

### 6.1 Service Provider List

| Provider | Service | Data Access | PCI Status | AOC Date |
|----------|---------|-------------|------------|----------|
| [Name] | [Service] | [What data] | Compliant | [Date] |
| [Name] | [Service] | [What data] | Compliant | [Date] |

### 6.2 Shared Responsibilities

[Document which requirements are shared with each service provider]

---

## 7. Personnel

### 7.1 Roles with CDE Access

| Role | Access Type | Business Justification |
|------|-------------|------------------------|
| [Role] | [Access level] | [Why needed] |
| [Role] | [Access level] | [Why needed] |

### 7.2 Security Team

| Role | Responsibility | Contact |
|------|----------------|---------|
| [Role] | [Responsibility] | [Email] |

---

## 8. Physical Locations

### 8.1 Data Center / Hosting

| Location | Type | Security Level | Systems Hosted |
|----------|------|----------------|----------------|
| [Location] | Owned / Colo / Cloud | [Level] | [Systems] |

### 8.2 Physical Security Controls

[Description of physical security at each location]

---

## 9. Scope Exclusions

### 9.1 Out-of-Scope Systems

| System/Area | Reason for Exclusion |
|-------------|----------------------|
| [System] | [Reason - e.g., no CHD access, segmented] |

### 9.2 Scope Reduction Technologies

| Technology | How It Reduces Scope |
|------------|---------------------|
| [e.g., P2PE] | [Explanation] |
| [e.g., Tokenization] | [Explanation] |

---

## 10. Document Control

### 10.1 Revision History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | [Date] | [Name] | Initial version |

### 10.2 Annual Review

| Review Date | Reviewer | Changes Made |
|-------------|----------|--------------|
| [Date] | [Name] | [Summary] |

---

## Appendices

### Appendix A: Network Diagram
[Full network diagram]

### Appendix B: Data Flow Diagram
[Detailed data flow diagram]

### Appendix C: System Inventory Export
[Link to detailed inventory]

---

*This document should be reviewed and updated annually or upon significant changes to the environment.*
