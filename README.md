# Commercial Print Center IT & Ops CRM

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-print-center-it-ops)

**Category:** Industry Vertical (Retail Print-Center IT Operations)  
**Salesforce API Version:** 68.0 (Winter '27)

## Overview
Retail print-center technology support CRM managing self-serve kiosks, commercial printers, workstation troubleshooting cases, and staff tech enablement.

## Architecture & Included Components
- **Custom Objects & Fields:**
- **`Store_Tech_Asset__c`** (Store Tech Asset): 3 custom fields
- **`IT_Support_Case__c`** (IT Support Case): 3 custom fields
- **Lightning App & Tabs:** Custom Lightning App (`Commercial Print Center IT & Ops CRM`) with dedicated tabs and a Lightning Record Page (`FlexiPage`)
- **Apex Automation & Tests:** `ITSupportCaseTrigger`, `ITSupportCaseTriggerHandler`, and `ITSupportCaseTriggerTest` (Ensures every IT Support Case is linked to a Store Tech Asset before closure.)
- **Record-Triggered Flow:** Automated after-save Flow on `Store_Tech_Asset__c` (Flags Store Tech Assets when Operational Status changes to Offline - Maintenance.)
- **Synthetic Sample Data:** Relational JSON data tree in `data/sample-data-plan.json`

## Data Model (Entity-Relationship Diagram)
```mermaid
erDiagram
    Store_Tech_Asset {
        string Name
        picklist Asset_Type
        picklist Operational_Status
        text Store_Location_Code
    }
    IT_Support_Case {
        string Name
        lookup Store_Tech_Asset
        picklist Issue_Category
        checkbox Resolved
    }
    Store_Tech_Asset ||--o{ IT_Support_Case : "Store Tech Asset"
```

## Quick Deploy, Seed & Test in a Scratch Org
```bash
git clone https://github.com/clvya-lang/sf-crm-print-center-it-ops.git
cd sf-crm-print-center-it-ops
sf org create scratch -f config/project-scratch-def.json -a sf-crm-print-center-it-ops -d 14
sf project deploy start -o sf-crm-print-center-it-ops
sf org assign permset -n sf_crm_print_center_it_ops_Admin -o sf-crm-print-center-it-ops
sf data import tree -p data/sample-data-plan.json -o sf-crm-print-center-it-ops
sf apex run test -n ITSupportCaseTriggerTest -r human -o sf-crm-print-center-it-ops
sf org open -o sf-crm-print-center-it-ops
```
