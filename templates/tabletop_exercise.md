# Tabletop Exercise Template

## Usage
Use this template to conduct tabletop exercises for PCI DSS incident response and breach scenarios.

---

# PCI DSS Tabletop Exercise

## Exercise: [Scenario Name]

**Exercise Type:** Breach Response / Incident Management / Compliance Crisis

**Date:** [Date]

**Duration:** [1.5 - 3 hours]

**Facilitator:** [Name]

---

## Pre-Exercise Information

### Exercise Objectives

1. [Objective 1 - e.g., Test incident response procedures]
2. [Objective 2 - e.g., Validate communication channels]
3. [Objective 3 - e.g., Identify gaps in response capabilities]

### Participants

| Name | Role | Exercise Role |
|------|------|---------------|
| [Name] | [Actual Role] | [Role in exercise] |
| [Name] | [Actual Role] | [Role in exercise] |

### Ground Rules

1. This is a learning exercise, not a test
2. All responses should reflect actual capabilities, not aspirations
3. "I don't know" is a valid answer - it identifies gaps
4. Stay in your role unless facilitator directs otherwise
5. Take notes on improvement opportunities
6. No cell phones except for realistic scenario response

### Materials Needed

- [ ] Incident Response Plan
- [ ] Contact lists
- [ ] Network diagrams
- [ ] [Other relevant documentation]

---

## Scenario Background

### Organization Profile

- **Company:** [Fictional or anonymized name]
- **Industry:** [Retail / E-commerce / Service Provider]
- **Size:** [Employees, locations, transaction volume]
- **Payment Environment:** [Description of payment systems]
- **Current PCI Status:** [Compliant / Assessment pending]

### Starting Situation

[Describe the normal state before the incident begins]

---

## Exercise Flow

### Inject 1: Initial Detection
**Time: T+0**

**Scenario:**
> [Describe the triggering event - e.g., "On Monday morning at 9:15 AM, the SOC receives an alert from the SIEM indicating unusual database queries against the payment processing database. The queries are coming from an internal IP address and are requesting full credit card numbers."]

**Discussion Questions:**

1. What is your immediate response to this alert?
2. Who needs to be notified at this stage?
3. What additional information do you need?
4. What tools/resources would you use?

**Expected Actions:**
- [ ] Alert acknowledged and triaged
- [ ] Initial assessment performed
- [ ] Relevant parties notified per IRP
- [ ] Evidence preservation initiated

**Facilitator Notes:**
[Hints or guidance for facilitator]

---

### Inject 2: Escalation
**Time: T+2 hours**

**Scenario:**
> [Describe escalation - e.g., "Investigation reveals the queries came from a compromised service account. Log analysis shows the account has been making these queries for the past 72 hours. You estimate approximately 50,000 card records may have been accessed."]

**Discussion Questions:**

1. How does this change your response?
2. At what point do you notify your acquirer?
3. What is your communication plan - internal and external?
4. What containment actions do you take?
5. How do you balance investigation with containment?

**Expected Actions:**
- [ ] Incident classified as potential breach
- [ ] Containment measures implemented
- [ ] Executive notification
- [ ] Legal counsel engaged
- [ ] Acquirer notification timeline initiated

---

### Inject 3: External Pressure
**Time: T+24 hours**

**Scenario:**
> [Describe external pressure - e.g., "Your acquirer calls demanding an update. They've received fraud reports from card issuers indicating a common point of purchase at your company. They're asking about your PCI compliance status and whether you need to engage a PFI."]

**Discussion Questions:**

1. What information can you share with the acquirer?
2. How do you respond to the PFI question?
3. What is your communication strategy with card brands?
4. Who speaks for the organization?

**Expected Actions:**
- [ ] Acquirer communication handled appropriately
- [ ] PFI engagement decision made
- [ ] Evidence preserved for investigation
- [ ] Communication plan executed

---

### Inject 4: Media Attention
**Time: T+48 hours**

**Scenario:**
> [Describe media/public attention - e.g., "A security researcher posts on Twitter that they've found customer payment data from your company on a dark web marketplace. A reporter from a major publication calls your PR team for comment."]

**Discussion Questions:**

1. What is your public response strategy?
2. How do you notify affected customers?
3. What regulatory notifications are required?
4. How do you balance transparency with investigation integrity?

**Expected Actions:**
- [ ] Public statement prepared and approved
- [ ] Customer notification plan activated
- [ ] Regulatory notification requirements identified
- [ ] Media inquiries handled per plan

---

### Inject 5: Recovery and Remediation
**Time: T+7 days**

**Scenario:**
> [Describe recovery phase - e.g., "The PFI has completed their preliminary investigation. They've identified the attack vector as a SQL injection vulnerability in a legacy application. The breach window is confirmed as 72 hours, with approximately 45,000 unique cards at risk. Card brands are asking for a remediation plan and timeline for revalidation."]

**Discussion Questions:**

1. What are your immediate remediation priorities?
2. How do you prevent recurrence?
3. What is your revalidation plan?
4. How do you restore customer and partner trust?

**Expected Actions:**
- [ ] Remediation plan developed
- [ ] Root cause addressed
- [ ] Revalidation timeline established
- [ ] Stakeholder communications continued

---

## Exercise Conclusion

### Hotwash (Immediate Debrief)

**What went well?**
- [Capture responses]

**What could be improved?**
- [Capture responses]

**What surprised us?**
- [Capture responses]

**What resources were missing?**
- [Capture responses]

---

## Post-Exercise Analysis

### Gap Analysis

| Gap Identified | Impact | Remediation | Owner | Due Date |
|----------------|--------|-------------|-------|----------|
| [Gap] | High/Med/Low | [Action] | [Name] | [Date] |

### Plan Updates Required

| Document | Update Needed | Owner | Due Date |
|----------|---------------|-------|----------|
| Incident Response Plan | [Update] | [Name] | [Date] |
| Communication Plan | [Update] | [Name] | [Date] |
| [Other] | [Update] | [Name] | [Date] |

### Training Needs Identified

| Topic | Audience | Priority |
|-------|----------|----------|
| [Topic] | [Who needs training] | High/Med/Low |

### Process Improvements

| Current Process | Improvement | Benefit |
|-----------------|-------------|---------|
| [Process] | [Change] | [Why better] |

---

## Lessons Learned Summary

### Key Takeaways

1. [Lesson 1]
2. [Lesson 2]
3. [Lesson 3]

### Strengths Demonstrated

1. [Strength 1]
2. [Strength 2]

### Critical Improvements Needed

1. [Improvement 1]
2. [Improvement 2]

---

## Action Items

| # | Action | Owner | Due Date | Status |
|---|--------|-------|----------|--------|
| 1 | [Action] | [Name] | [Date] | Open |
| 2 | [Action] | [Name] | [Date] | Open |

---

## Exercise Evaluation

### Participant Feedback

Rate the exercise (1-5):
- Realism: ___
- Engagement: ___
- Learning Value: ___
- Organization: ___

Comments: _______________________________________________

### Facilitator Assessment

- Exercise objectives met: Yes / Partial / No
- Participant engagement: High / Medium / Low
- Recommended for repeat: Yes / No
- Suggested scenario modifications: [Notes]

---

## Next Exercise

**Recommended Topic:** [Based on gaps identified]

**Recommended Timing:** [Date range]

**Participants to Include:** [Roles/teams]

---

*This exercise is for preparedness purposes. Actual incidents require following your organization's documented incident response procedures and engaging appropriate authorities and professional resources.*
