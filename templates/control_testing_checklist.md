# Control Testing Checklist Template

## Usage
Use this checklist to verify PCI DSS controls are operating effectively before assessment.

---

# PCI DSS Control Testing Checklist

**Assessment Period:** [Start Date] to [End Date]

**Environment:** [CDE/Connected Systems Description]

**Tested By:** [Name]

**Date:** [Date]

---

## Requirement 1: Network Security Controls

### 1.1 Network Security Control Configuration

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| NSC documentation exists and is current | Review | Dated within 12 months | | |
| NSC policies define all connections | Review | All CDE connections documented | | |
| Rule sets restrict traffic to necessary only | Config review | Deny-all default, explicit allows | | |

### 1.2 Network Segmentation

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| CDE is isolated from non-CDE networks | Technical | Segmentation verified | | |
| Segmentation controls tested | Pen test | Cannot access CDE from non-CDE | | |

---

## Requirement 2: Secure Configurations

### 2.1 Configuration Standards

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Hardening standards documented | Review | Standards exist for all system types | | |
| Default credentials changed | Config review | No defaults on sample systems | | |
| Unnecessary services disabled | Config review | Only required services running | | |

---

## Requirement 3: Protect Stored Data

### 3.1 Data Storage

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| PAN storage locations identified | Review | All locations documented | | |
| PAN rendered unreadable | Technical | Encryption/tokenization verified | | |
| SAD not stored post-authorization | Technical | No SAD found | | |

---

## Requirement 4: Encrypt Transmission

### 4.1 Cryptographic Protocols

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Strong cryptography used | Scan | TLS 1.2+ only | | |
| No insecure protocols | Scan | No SSL, early TLS | | |
| Certificates valid | Review | Not expired, trusted CA | | |

---

## Requirement 5: Anti-Malware

### 5.1 Anti-Malware Protection

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Anti-malware deployed | Config review | Installed on all applicable systems | | |
| Signatures current | Config review | Updated within vendor timeframe | | |
| Active scanning enabled | Config review | Real-time protection active | | |

---

## Requirement 6: Secure Systems and Software

### 6.1 Vulnerability Management

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Security patches applied | Config review | Critical patches within 30 days | | |
| Secure development practices | Review | SDLC documented and followed | | |
| Code reviews performed | Review | Evidence of reviews | | |

---

## Requirement 7-8: Access Control

### 7.1 Access Restriction

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Access based on need-to-know | Review | Documented business need | | |
| Role-based access implemented | Config review | Roles defined and assigned | | |

### 8.1 Authentication

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Unique user IDs | Config review | No shared accounts | | |
| MFA implemented | Config review | MFA for CDE and remote access | | |
| Password policy enforced | Config review | 12+ chars, complexity | | |

---

## Requirement 9: Physical Security

### 9.1 Physical Access Controls

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Physical access restricted | Observation | Badge/key required | | |
| Visitor management | Review | Log maintained, escorts required | | |
| Media protected | Observation | Secure storage | | |

---

## Requirement 10: Logging and Monitoring

### 10.1 Audit Logging

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Logging enabled | Config review | All events logged per 10.2 | | |
| Logs protected | Config review | Access restricted | | |
| Log retention | Review | 12 months minimum | | |
| Log review process | Review | Daily review documented | | |

---

## Requirement 11: Security Testing

### 11.1 Vulnerability Scanning

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Internal scans quarterly | Review | 4 passing scans in period | | |
| External ASV scans quarterly | Review | 4 passing ASV scans | | |
| Vulnerabilities remediated | Review | Critical/high addressed | | |

### 11.2 Penetration Testing

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Annual pen test completed | Review | Test within 12 months | | |
| Segmentation tested | Review | Segmentation verified | | |
| Findings remediated | Review | No open critical findings | | |

---

## Requirement 12: Policies and Programs

### 12.1 Security Policy

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| Security policy documented | Review | Policy exists and current | | |
| Annual review performed | Review | Review within 12 months | | |
| Training completed | Review | All personnel trained | | |

### 12.2 Incident Response

| Test | Method | Expected Result | Actual Result | Pass/Fail |
|------|--------|-----------------|---------------|-----------|
| IRP documented | Review | Plan exists | | |
| IRP tested | Review | Test within 12 months | | |
| Roles defined | Review | Responsibilities documented | | |

---

## Summary

| Requirement | Tests | Passed | Failed | Percentage |
|-------------|-------|--------|--------|------------|
| 1 | | | | |
| 2 | | | | |
| ... | | | | |

## Findings Requiring Remediation

| ID | Requirement | Finding | Remediation | Due Date |
|----|-------------|---------|-------------|----------|
| 1 | | | | |
| 2 | | | | |

---

*This checklist is a self-assessment tool. Formal compliance validation requires authorized assessment.*
