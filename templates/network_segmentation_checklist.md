# Network Segmentation Validation Checklist

## Usage
Use this checklist to validate PCI DSS network segmentation controls.

---

# Network Segmentation Validation Checklist

**Assessment Date:** [Date]

**Assessor:** [Name]

**Environment:** [Description]

---

## 1. Segmentation Documentation

| Item | Verified | Notes |
|------|----------|-------|
| Network diagram shows CDE boundaries | ☐ | |
| All entry/exit points documented | ☐ | |
| Segmentation controls identified | ☐ | |
| Diagram dated within 12 months | ☐ | |

---

## 2. Segmentation Controls Inventory

### 2.1 Network Security Controls at CDE Boundary

| Control | Location | Type | Owner |
|---------|----------|------|-------|
| [Device name] | [Between X and Y] | Firewall / Router ACL | [Team] |
| [Device name] | [Between X and Y] | Firewall / Router ACL | [Team] |

### 2.2 Control Configuration Review

| Control | Default Deny | Justified Allows Only | Reviewed |
|---------|--------------|----------------------|----------|
| [Device] | ☐ | ☐ | ☐ |
| [Device] | ☐ | ☐ | ☐ |

---

## 3. Segmentation Testing

### 3.1 Test Scope

| Source Network | Target Network | Expected Result |
|----------------|----------------|-----------------|
| Corporate LAN | CDE | Blocked |
| Guest WiFi | CDE | Blocked |
| DMZ | CDE | Limited - [specific ports] |
| [Other] | CDE | [Expected] |

### 3.2 Test Results

| Test ID | Source | Target | Method | Result | Pass/Fail |
|---------|--------|--------|--------|--------|-----------|
| SEG-001 | Corporate (10.1.0.0/16) | CDE (10.2.0.0/24) | Port scan | | |
| SEG-002 | Guest (10.3.0.0/24) | CDE (10.2.0.0/24) | Port scan | | |
| SEG-003 | DMZ (10.4.0.0/24) | CDE (10.2.0.0/24) | Port scan | | |
| SEG-004 | Internet | CDE | Port scan | | |

### 3.3 Test Details

**Test SEG-001:**
- **Source IP:** [IP used for testing]
- **Target Range:** [CDE IP range]
- **Tool Used:** [nmap/other]
- **Command:** [Exact command]
- **Expected:** All ports blocked
- **Actual:** [Results]
- **Evidence:** [Screenshot/log reference]

[Repeat for each test]

---

## 4. Inbound Traffic Analysis

### 4.1 Allowed Inbound to CDE

| Source | Destination | Port/Protocol | Business Justification |
|--------|-------------|---------------|------------------------|
| [Source] | [Dest] | [Port] | [Why needed] |

### 4.2 Inbound Review

- [ ] All allowed traffic has documented business justification
- [ ] No unnecessary ports/protocols allowed
- [ ] Source restrictions in place (not "any")

---

## 5. Outbound Traffic Analysis

### 5.1 Allowed Outbound from CDE

| Source | Destination | Port/Protocol | Business Justification |
|--------|-------------|---------------|------------------------|
| [Source] | [Dest] | [Port] | [Why needed] |

### 5.2 Outbound Review

- [ ] All allowed traffic has documented business justification
- [ ] Egress filtering implemented
- [ ] No unrestricted outbound access

---

## 6. Connected System Analysis

### 6.1 Systems Connecting to CDE

| System | Purpose | Ports Used | In Scope? |
|--------|---------|------------|-----------|
| [System] | [Purpose] | [Ports] | Yes / No |

### 6.2 Scope Determination

For each connected system:
- [ ] Determine if system stores/processes/transmits CHD
- [ ] Determine if system can impact CDE security
- [ ] Document scope determination

---

## 7. Penetration Testing Results

### 7.1 Segmentation Penetration Test

| Test Date | Vendor/Tester | Scope | Result |
|-----------|---------------|-------|--------|
| [Date] | [Vendor] | Segmentation validation | Pass / Findings |

### 7.2 Findings (if any)

| Finding | Severity | Status | Remediation |
|---------|----------|--------|-------------|
| [Finding] | High/Med/Low | Open/Closed | [Action] |

---

## 8. Validation Summary

### 8.1 Segmentation Effectiveness

| Criteria | Met | Notes |
|----------|-----|-------|
| CDE isolated from untrusted networks | ☐ | |
| Only necessary traffic allowed | ☐ | |
| Controls properly configured | ☐ | |
| Penetration testing validates segmentation | ☐ | |
| Documentation current and accurate | ☐ | |

### 8.2 Overall Assessment

- [ ] **PASS** - Segmentation controls are effective
- [ ] **FAIL** - Segmentation deficiencies identified

### 8.3 Findings Requiring Remediation

| ID | Finding | Risk | Remediation | Due Date |
|----|---------|------|-------------|----------|
| 1 | | | | |

---

## 9. Sign-Off

| Role | Name | Signature | Date |
|------|------|-----------|------|
| Assessor | | | |
| Network Team | | | |
| Security Team | | | |

---

*Segmentation testing should be performed at least annually and after any significant changes to segmentation controls.*
