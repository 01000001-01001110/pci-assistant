# Evidence Matrix CSV Template

## Usage
Import this template into a spreadsheet for tracking PCI DSS evidence collection.

## CSV Format

```csv
Requirement_ID,Requirement_Summary,Evidence_Type,Artifact_Description,Collection_Method,Owner,Status,Date_Collected,Location,Notes
1.1.1,Network security policy documented,Policy,Information Security Policy covering NSC management,Export from policy repository,Security Team,Not Started,,,
1.1.2,Network diagram current,Diagram,Network diagram showing all connections to/from CDE,Export from Visio/Lucidchart,Network Team,Not Started,,,
1.2.1,NSC configs restrict CDE traffic,Configuration,Firewall rule exports for CDE-facing firewalls,Export from firewall management,Network Team,Not Started,,,
2.1.1,Secure configuration standards documented,Policy,System hardening standards document,Export from policy repository,Security Team,Not Started,,,
2.2.1,Configuration standards implemented,Configuration,Evidence of hardening on sample systems,Screenshots or config exports,IT Operations,Not Started,,,
3.1.1,Data retention policy documented,Policy,Data retention and disposal policy,Export from policy repository,Compliance Team,Not Started,,,
3.5.1,PAN rendered unreadable,Configuration,Encryption configuration evidence,Database/file encryption settings,DBA/Security Team,Not Started,,,
4.2.1,Strong cryptography for transmission,Configuration,TLS configuration evidence,SSL/TLS scan reports,Security Team,Not Started,,,
5.2.1,Anti-malware deployed,Technical,Anti-malware deployment report,Export from AV console,IT Operations,Not Started,,,
6.3.1,Security vulnerabilities identified and addressed,Process,Vulnerability management records,Export from vuln scanner,Security Team,Not Started,,,
7.1.1,Access control policy documented,Policy,Access control policy,Export from policy repository,Security Team,Not Started,,,
8.2.1,User identification,Configuration,User account list for in-scope systems,User list exports,IT Operations,Not Started,,,
8.3.1,MFA implemented,Configuration,MFA configuration evidence,Screenshots of MFA settings,Security Team,Not Started,,,
9.1.1,Physical access controls,Physical,Badge access reports and visitor logs,Export from access control system,Facilities,Not Started,,,
10.2.1,Audit logs enabled,Configuration,Log configuration settings,Screenshots of log settings,IT Operations,Not Started,,,
10.4.1,Logs reviewed,Process,Log review records,Log review tickets/reports,Security Team,Not Started,,,
11.3.1,Vulnerability scans performed,Technical,ASV scan reports,Export from ASV portal,Security Team,Not Started,,,
11.4.1,Penetration testing performed,Technical,Penetration test report,Report from pen test vendor,Security Team,Not Started,,,
12.1.1,Security policy established,Policy,Information Security Policy,Export from policy repository,Security Team,Not Started,,,
12.10.1,Incident response plan documented,Policy,Incident Response Plan,Export from policy repository,Security Team,Not Started,,,
```

## Column Definitions

| Column | Description |
|--------|-------------|
| Requirement_ID | PCI DSS requirement number |
| Requirement_Summary | Brief description of requirement |
| Evidence_Type | Category: Policy, Configuration, Technical, Process, Physical |
| Artifact_Description | Specific evidence item needed |
| Collection_Method | How to obtain the evidence |
| Owner | Person/team responsible |
| Status | Not Started, In Progress, Collected, Verified |
| Date_Collected | When evidence was gathered |
| Location | Where evidence is stored |
| Notes | Additional context |

## Status Values

- **Not Started** - Evidence not yet collected
- **In Progress** - Collection underway
- **Collected** - Evidence gathered, not yet verified
- **Verified** - Evidence reviewed and confirmed adequate
- **Gap** - Evidence shows non-compliance (requires remediation)
- **N/A** - Requirement not applicable to environment

## Import Instructions

### Excel
1. Save content between ``` markers as `.csv` file
2. Open Excel → Data → From Text/CSV
3. Select the file and import

### Google Sheets
1. Save content as `.csv` file
2. File → Import → Upload → Select file
3. Choose "Replace current sheet" or "Insert new sheet"

## Customization

Add rows for:
- Sub-requirements (e.g., 1.1.1.a, 1.1.1.b)
- Environment-specific evidence
- Additional artifact types per requirement
