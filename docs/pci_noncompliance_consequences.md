# PCI DSS Non-Compliance Consequences

> **Disclaimer:** Consequences vary significantly by acquirer agreement, card brand, merchant level, and jurisdiction. This document provides general guidance and should not be construed as legal or financial advice. Consult your acquirer, legal counsel, and a Qualified Security Assessor (QSA) for situation-specific guidance.

## Overview

PCI DSS is not a law but a contractual standard enforced through merchant agreements with payment processors and card brands. Non-compliance can trigger a cascade of operational, financial, and reputational consequences.

## Categories of Consequences

### 1. Operational Consequences

| Consequence | Description |
|-------------|-------------|
| **Increased Audit Requirements** | Mandatory ROC assessment (even for SAQ-eligible merchants) |
| **Enhanced Reporting** | More frequent compliance validation, monthly status reports |
| **Processing Restrictions** | Limits on transaction volume or types |
| **Merchant Account Termination** | Loss of ability to accept card payments |
| **MATCH Listing** | Inclusion on Mastercard's terminated merchant database |

### 2. Financial Consequences

**Monthly Non-Compliance Fees (Typical Ranges):**

| Duration | Small Business | Large Business |
|----------|---------------|----------------|
| 1-3 months | $5,000-$10,000/month | $10,000-$25,000/month |
| 4-6 months | $25,000-$50,000/month | $50,000-$75,000/month |
| 7+ months | $50,000-$100,000/month | $100,000+/month |

> **Source:** Industry reports and compliance guidance. Actual fees vary by acquirer and card brand agreements.

**Breach-Related Costs:**
- **Per-Card Penalties:** Commonly $50-$90 per compromised card
- **Forensic Investigation:** $20,000-$500,000+ (PFI engagement)
- **Card Reissuance:** Liability for costs of replacing compromised cards
- **Fraud Liability:** Responsibility for fraudulent transactions
- **Legal Settlements:** Class action and individual lawsuits

### 3. Contractual Consequences

| Consequence | Details |
|-------------|---------|
| **Increased Transaction Fees** | Higher processing rates as risk premium |
| **Reserve Requirements** | Mandatory holdback of transaction funds |
| **Insurance Premium Increases** | Higher cyber liability insurance costs |
| **Contract Modifications** | Stricter terms, shorter notice periods |
| **Indemnification Obligations** | Liability for card brand and acquirer losses |

### 4. Reputational Consequences

- Loss of customer trust and business
- Negative media coverage
- Damage to brand value
- Loss of business partnerships
- Difficulty obtaining new merchant accounts

## Enforcement Hierarchy

```
Card Brands (Visa, Mastercard, etc.)
    ↓ Fine/penalize
Acquiring Banks (Merchant Banks)
    ↓ Pass through fines, add penalties
Payment Processors
    ↓ Enforce, terminate
Merchants / Service Providers
```

Card brands fine acquiring banks, who then pass costs to merchants per their agreements. Merchants typically have no direct relationship with card brands for enforcement purposes.

## Typical Breach + Non-Compliance Sequence

### Phase 1: Detection (Days 1-7)
1. Card brand identifies Common Point of Purchase (CPP) through fraud pattern analysis
2. Acquirer notified of potential compromise
3. Acquirer notifies merchant
4. 24-48 hour breach notification requirement to card brands triggered

### Phase 2: Investigation (Weeks 1-8)
1. PCI Forensic Investigator (PFI) engagement required
2. Evidence preservation critical - do not reboot or wipe systems
3. Scope determination by PFI
4. Preliminary incident report to card brands
5. Monthly status reports to card brands

### Phase 3: Containment & Remediation (Weeks 2-12)
1. Immediate security controls implementation
2. Vulnerability remediation
3. Network segmentation verification
4. System hardening and patching

### Phase 4: Post-Breach Validation (Months 2-6)
1. Final PFI report delivered
2. Mandatory ROC assessment (even for previously SAQ-eligible merchants)
3. Quarterly ASV scans
4. Annual penetration testing
5. Ongoing monitoring requirements

### Phase 5: Financial Resolution (Months 3-18+)
1. Account Data Compromise (ADC) penalties calculated
2. Card reissuance costs assessed
3. Fraud liability determined
4. Settlement negotiations with card brands
5. Ongoing compliance monitoring fees

## PCI Forensic Investigation (PFI)

When a breach occurs or is suspected, card brands often require engagement of a PCI Forensic Investigator.

**Key Points:**
- PFIs must be independent (cannot be your QSA or ASV)
- PFI determines investigation scope, not the merchant
- Reports go to card brands, acquirer, and merchant
- PFI findings may identify PCI DSS deficiencies that contributed to breach
- Failure to engage PFI when required can increase penalties

**PFI Program Resources:**
- [PCI SSC PFI List](https://www.pcisecuritystandards.org/assessors_and_solutions/pci_forensic_investigators)
- [Responding to a Data Breach Guide](https://listings.pcisecuritystandards.org/documents/Responding_to_a_Cardholder_Data_Breach.pdf)

## Historical Case Examples

> These examples illustrate the scale of potential consequences. Specific circumstances vary significantly.

### Major Retailer Breaches

**Target (2013)**
- 40 million cards compromised
- $18.5 million multi-state settlement
- Total breach cost estimated at $292 million

**TJX Companies (2007)**
- 94 million accounts affected
- $41 million to Visa, $24 million to Mastercard
- Total cost estimated at $256 million

**Heartland Payment Systems (2008)**
- 130 million cards compromised
- Millions in fines and legal fees
- Banned from processing for 14 months

### Compliance vs. Non-Compliance at Time of Breach

Card brands may reduce or eliminate fines if a merchant was demonstrably PCI DSS compliant at the time of a breach. This provides strong incentive for maintaining validated compliance rather than treating it as a checkbox exercise.

## Risk Mitigation Strategies

### Before a Breach

1. **Maintain Validated Compliance** - Current AOC/ROC demonstrates due diligence
2. **Document Everything** - Policies, procedures, evidence of controls
3. **Cyber Insurance** - Ensure PCI-related coverage is adequate
4. **Incident Response Plan** - Tested and current per Requirement 12.10
5. **Third-Party Risk Management** - AOCs from all service providers

### If a Breach Occurs

1. **Preserve Evidence** - Do not reboot, wipe, or modify systems
2. **Notify Acquirer Immediately** - Within 24 hours per most agreements
3. **Engage Legal Counsel** - Before making public statements
4. **Cooperate Fully** - With card brands, acquirer, and PFI
5. **Document Actions** - Timeline of detection and response

## Reducing Consequence Exposure

| Strategy | Benefit |
|----------|---------|
| Maintain current compliance | May reduce/eliminate fines if breached |
| Quarterly ASV scans | Demonstrates ongoing security monitoring |
| Annual penetration testing | Shows proactive security validation |
| Service provider management | Shifts some liability to compliant providers |
| Network segmentation | Reduces scope of potential compromise |
| P2PE/tokenization | Removes card data from environment |

## References

### Official Sources
- [PCI SSC - Responding to a Data Breach](https://listings.pcisecuritystandards.org/documents/Responding_to_a_Cardholder_Data_Breach.pdf)
- [PCI SSC - PFI Program Guide](https://www.pcisecuritystandards.org/document_library/)
- [Visa Global Registry](https://www.visa.com/splisting/)

### Card Brand Programs
- [Visa Cardholder Information Security Program (CISP)](https://www.visa.com/cisp)
- [Mastercard Site Data Protection](https://www.mastercard.us/en-us/business/overview/safety-and-security/security-recommendations/site-data-protection-PCI.html)

### Industry Guidance
- [Verizon Payment Security Report](https://www.verizon.com/business/resources/reports/payment-security-report/)
- [PCI Perspectives Blog](https://blog.pcisecuritystandards.org/)

---

*This document is for educational purposes only. Actual consequences depend on specific contractual agreements, jurisdiction, breach circumstances, and other factors. Always consult qualified legal and compliance professionals for guidance specific to your situation.*
