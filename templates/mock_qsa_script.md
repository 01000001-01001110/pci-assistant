# Mock QSA Interview Script Template

## Usage
Use this template for conducting mock QSA interviews to prepare staff for PCI DSS assessments.

---

# Mock QSA Interview Script

**Interview Type:** [Executive / Technical / Operational]

**Topic Area:** [Requirement focus area]

**Difficulty Mode:** [Gentle / Standard / Rigorous]

**Duration:** [Estimated time]

---

## Interview Setup

### Interviewer Instructions

**For Gentle Mode:**
- Be encouraging and educational
- Explain correct answers after each question
- Provide hints if interviewee struggles
- Focus on learning, not testing

**For Standard Mode:**
- Professional and realistic tone
- Allow interviewee to fully respond
- Ask clarifying follow-ups
- Provide feedback at the end

**For Rigorous Mode:**
- Probe deeply on responses
- Challenge assertions
- Ask for evidence and specifics
- Simulate pressure of real assessment

### Context Setting

Read to interviewee:

> "This is a practice session to help prepare you for a PCI DSS assessment. I'll be asking questions that a QSA might ask during an actual assessment. Please answer as you would in a real interview. [For Gentle: I'll provide guidance as we go.] [For Standard/Rigorous: We'll discuss your responses at the end.]"

---

## Interview Questions

### Opening Question

**QSA:** "Let's start by having you describe your role and how it relates to payment card security in your organization."

**Expected Answer Elements:**
- Role title and responsibilities
- Interaction with cardholder data or CDE
- Security responsibilities

**Follow-up Options:**
- "How long have you been in this role?"
- "Who do you report to regarding security matters?"

---

### Requirement Area: [Requirement X]

#### Question X.1

**QSA:** "[Question text]"

**Expected Answer Elements:**
- [Element 1]
- [Element 2]
- [Element 3]

**Good Answer Indicators:**
- ✅ [What makes a strong answer]

**Red Flag Indicators:**
- ⚠️ [What indicates a gap]

**Follow-up Questions:**
- "[Follow-up if answer is vague]"
- "[Follow-up to probe deeper]"
- "[Follow-up if answer reveals potential gap]"

---

#### Question X.2

**QSA:** "[Question text]"

**Expected Answer Elements:**
- [Element 1]
- [Element 2]

**Evidence Request:**
> "Can you show me documentation/evidence of [specific item]?"

**Follow-up Questions:**
- "[Based on response]"

---

### Scenario Question

**QSA:** "Let me give you a scenario. [Describe realistic situation]. How would you handle this?"

**Expected Response Elements:**
- [What should be mentioned]
- [Process that should be followed]
- [Escalation if appropriate]

**Probing Follow-ups:**
- "What if [variation on scenario]?"
- "Who else would be involved?"
- "How would you document this?"

---

### Evidence Verification

**QSA:** "I'd like to verify some of the controls you've described. Can you walk me through [specific process]?"

**What to Observe:**
- Does interviewee know where to find evidence?
- Can they navigate systems confidently?
- Is the evidence current and complete?

**Follow-up Questions:**
- "How often is this [reviewed/updated/tested]?"
- "Who else has access to this?"
- "What happens if [exception scenario]?"

---

### Wrap-Up Questions

**QSA:** "Is there anything about your PCI DSS compliance that you'd like to highlight or that we haven't covered?"

**Purpose:** Gives interviewee opportunity to demonstrate additional knowledge.

**Final Question:**
"What do you see as the biggest security challenges for your organization regarding payment card data?"

---

## Debrief Template

### Interview Summary

**Interviewee:** [Name]
**Role:** [Role]
**Date:** [Date]
**Duration:** [Time]

### Areas of Strength

1. [Strength 1]
2. [Strength 2]
3. [Strength 3]

### Areas for Improvement

1. **[Area]:** [What was missing or weak]
   - **Recommendation:** [How to improve]

2. **[Area]:** [What was missing or weak]
   - **Recommendation:** [How to improve]

### Knowledge Gaps Identified

| Topic | Gap | Study Resource |
|-------|-----|----------------|
| [Topic] | [What's missing] | [Where to learn] |

### Evidence Gaps Identified

| Requirement | Evidence Needed | Status |
|-------------|-----------------|--------|
| [Req] | [Evidence] | Missing / Incomplete |

### Overall Readiness Assessment

- [ ] Ready for assessment
- [ ] Mostly ready, minor preparation needed
- [ ] Significant preparation needed
- [ ] Not ready, major gaps identified

### Recommended Next Steps

1. [Action item 1]
2. [Action item 2]
3. [Action item 3]

---

## Question Bank by Role

### Executive Questions
1. "How does the board provide oversight of PCI DSS compliance?"
2. "What resources are allocated to maintaining compliance?"
3. "How are you informed of security incidents?"
4. "What is your organization's risk tolerance regarding payment data?"
5. "How do you ensure third-party providers are compliant?"

### Technical Questions
1. "Walk me through your network segmentation."
2. "How is cardholder data encrypted at rest?"
3. "Describe your vulnerability management process."
4. "How is access to the CDE controlled and monitored?"
5. "What happens when a critical vulnerability is discovered?"

### Operational Questions
1. "How do you collect and organize compliance evidence?"
2. "Describe your change management process."
3. "How are logs reviewed and what are you looking for?"
4. "Walk me through your incident response process."
5. "How do you verify vendor PCI compliance?"

### General Awareness Questions
1. "What is cardholder data and how do you recognize it?"
2. "What should you do if you see a suspicious email?"
3. "How do you handle a customer's credit card information?"
4. "What's your role in maintaining PCI compliance?"
5. "Who do you contact if you suspect a security incident?"

---

## Interviewer Notes

[Space for notes during interview]

---

*This is a practice exercise to prepare for assessment. Actual QSA interviews may vary based on the assessor and your specific environment.*
