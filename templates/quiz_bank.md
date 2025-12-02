# Quiz Bank Template

## Usage
This document describes the JSON structure for PCI DSS training quiz banks.

---

## Quiz Bank JSON Structure

```json
{
  "metadata": {
    "track": "engineer",
    "version": "1.0",
    "created": "2024-12-01",
    "updated": "2024-12-01",
    "total_questions": 50,
    "passing_score": 70
  },
  "questions": [
    {
      "id": "ENG-001",
      "track": "engineer",
      "module": 1,
      "type": "multiple_choice",
      "difficulty": "easy",
      "question": "Question text here?",
      "options": [
        "A. First option",
        "B. Second option",
        "C. Third option",
        "D. Fourth option"
      ],
      "correct_answer": "B",
      "explanation": "Explanation of why B is correct and why other options are incorrect.",
      "pci_reference": "Requirement 1.1.1",
      "source_url": "https://www.pcisecuritystandards.org/document_library/",
      "tags": ["network", "firewall", "documentation"]
    }
  ]
}
```

---

## Field Definitions

### Metadata Fields

| Field | Type | Description |
|-------|------|-------------|
| `track` | string | Training track: executive, engineer, ops, support |
| `version` | string | Quiz bank version number |
| `created` | string | ISO date of creation |
| `updated` | string | ISO date of last update |
| `total_questions` | integer | Total questions in bank |
| `passing_score` | integer | Percentage required to pass |

### Question Fields

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `id` | string | Yes | Unique identifier (TRACK-###) |
| `track` | string | Yes | Which track this belongs to |
| `module` | integer | Yes | Which module (0 for general) |
| `type` | string | Yes | Question type (see below) |
| `difficulty` | string | Yes | easy, medium, hard |
| `question` | string | Yes | The question text |
| `options` | array | For MC | Answer options |
| `correct_answer` | string | Yes | Correct answer |
| `explanation` | string | Yes | Why answer is correct |
| `pci_reference` | string | Yes | PCI DSS requirement reference |
| `source_url` | string | No | Link to authoritative source |
| `tags` | array | No | Topic tags for filtering |

---

## Question Types

### Multiple Choice (`multiple_choice`)
Standard 4-option question with single correct answer.

```json
{
  "type": "multiple_choice",
  "question": "What is the minimum password length required by PCI DSS v4.0?",
  "options": [
    "A. 7 characters",
    "B. 8 characters",
    "C. 10 characters",
    "D. 12 characters"
  ],
  "correct_answer": "D"
}
```

### Multiple Select (`multiple_select`)
Question with multiple correct answers.

```json
{
  "type": "multiple_select",
  "question": "Which of the following are elements of cardholder data? (Select all that apply)",
  "options": [
    "A. Primary Account Number (PAN)",
    "B. CVV2/CVC2",
    "C. Cardholder Name",
    "D. PIN"
  ],
  "correct_answer": ["A", "C"],
  "explanation": "Cardholder data includes PAN, cardholder name, expiration date, and service code. CVV2 and PIN are Sensitive Authentication Data."
}
```

### True/False (`true_false`)
Binary choice question.

```json
{
  "type": "true_false",
  "question": "PCI DSS allows storage of CVV2/CVC2 after transaction authorization.",
  "correct_answer": "False",
  "explanation": "Sensitive authentication data, including CVV2/CVC2, must never be stored after authorization."
}
```

### Short Answer (`short_answer`)
Free-text response (for manual grading or keyword matching).

```json
{
  "type": "short_answer",
  "question": "Name three types of systems that are typically in scope for PCI DSS.",
  "correct_answer": "Systems that store, process, or transmit cardholder data; systems connected to the CDE; systems that could impact CDE security",
  "keywords": ["store", "process", "transmit", "connected", "security-impacting"]
}
```

### Scenario (`scenario`)
Complex scenario requiring analysis.

```json
{
  "type": "scenario",
  "scenario": "Your company processes credit cards through a web application. The development team wants to log full credit card numbers for debugging purposes in the test environment.",
  "question": "What PCI DSS requirements does this potentially violate, and what would you recommend?",
  "correct_answer": "This violates Requirement 3 (protect stored data) and potentially 6 (secure development). Recommend: use tokenization or masked PANs for testing; if real data needed, apply all production controls to test environment.",
  "rubric": {
    "identifies_req_3": 2,
    "identifies_req_6": 1,
    "recommends_tokenization": 2,
    "mentions_test_env_controls": 2
  }
}
```

---

## Difficulty Guidelines

### Easy
- Definition/recall questions
- Single-concept questions
- Clear, unambiguous answers

### Medium
- Application questions
- Multi-concept integration
- Requires understanding of "why"

### Hard
- Scenario analysis
- Edge cases
- Requires synthesis of multiple requirements

---

## Tag Taxonomy

Use consistent tags for filtering:

**Requirement Areas:**
- `network`, `firewall`, `segmentation`
- `encryption`, `key-management`, `data-protection`
- `access-control`, `authentication`, `mfa`
- `logging`, `monitoring`, `siem`
- `vulnerability`, `patching`, `scanning`
- `policy`, `governance`, `training`
- `incident-response`, `breach`

**Concepts:**
- `scoping`, `cde`, `connected-systems`
- `defined-approach`, `customized-approach`
- `compensating-controls`
- `evidence`, `documentation`

---

## HTML Quiz Presentation

The quiz JSON can be rendered using the standalone quiz HTML file. See `templates/quiz_standalone.html` for the interactive quiz interface.

---

## Validation Rules

Before adding questions:

1. ✅ Question has unique ID
2. ✅ All required fields present
3. ✅ Correct answer matches an option (for MC)
4. ✅ Explanation references PCI DSS
5. ✅ Source URL is valid (if provided)
6. ✅ Difficulty is appropriate for track
7. ✅ No verbatim copied requirement text

---

## Sample Quiz Generation

To generate a quiz from the bank:

1. Select questions by track and/or module
2. Optionally filter by difficulty or tags
3. Randomize question order
4. Randomize option order (for MC)
5. Present to user
6. Score and provide feedback
