# Claude Code Knowledge Base

PhD-level knowledge (Top 10 University standard) + HK SME Expert Board (20-year experience) for Claude Code memory system.

## Contents

### PhD Knowledge Base (37 domains)
| # | Domain | File |
|---|--------|------|
| 1 | Full Stack Development | `phd/skill_phd_fullstack.md` |
| 2 | Software Engineering | `phd/skill_phd_software_eng.md` |
| 3 | Cybersecurity | `phd/skill_phd_cybersecurity.md` |
| 4 | Embedded Systems | `phd/skill_phd_embedded.md` |
| 5 | Aviation | `phd/skill_phd_aviation.md` |
| 6 | IoT / Smart Home | `phd/skill_phd_iot_smarthome.md` |
| 7 | Networking | `phd/skill_phd_networking.md` |
| 8 | Databases | `phd/skill_phd_databases.md` |
| 9 | ML / Deep Learning | `phd/skill_phd_ml_dl.md` |
| 10 | Signal Processing | `phd/skill_phd_signal_processing.md` |
| 11 | Electronics | `phd/skill_phd_electronics.md` |
| 12 | Electrical Engineering | `phd/skill_phd_electrical_eng.md` |
| 13 | Math / Statistics | `phd/skill_phd_math_stats.md` |
| 14 | NLP / Linguistics | `phd/skill_phd_nlp_linguistics.md` |
| 15 | Mechanical Engineering | `phd/skill_phd_mechanical.md` |
| 16 | Accounting & Law (HK) | `phd/skill_phd_accounting_law.md` |
| 17 | Business Strategy | `phd/skill_phd_business_strategy.md` |
| 18 | Marketing | `phd/skill_phd_marketing.md` |
| 19 | Project Management | `phd/skill_phd_project_mgmt.md` |
| 20 | Real Estate | `phd/skill_phd_real_estate.md` |
| 21 | Crypto / DeFi | `phd/skill_phd_crypto_defi.md` |
| 22 | Product Design / UX | `phd/skill_phd_product_design_ux.md` |
| 23 | Behavioral Finance | `phd/skill_phd_behavioral_finance.md` |
| 24 | Finance | `phd/skill_phd_finance.md` |
| 25 | Quant Trading | `phd/skill_quant_trading.md` |
| 26 | Operations Research | `phd/skill_phd_operations_research.md` |
| 27 | Infrastructure | `phd/skill_phd_infrastructure.md` |
| 28 | Japan Electrical | `phd/skill_phd_japan_electrical.md` |
| 29 | Law (Full-Service) | `phd/skill_phd_law.md` |
| 30 | Food & Beverage / Coffee | `phd/skill_phd_food_beverage.md` |
| 31 | Privacy & Data Protection | `phd/skill_phd_privacy_data_protection.md` |
| 32 | Leadership & Org Design | `phd/skill_phd_leadership.md` |
| 33 | Computer Vision | `phd/skill_phd_computer_vision.md` |
| 34 | Data Engineering | `phd/skill_phd_data_engineering.md` |
| 35 | Automotive Telematics | `phd/skill_phd_automotive_telematics.md` |
| 36 | Procurement | `phd/skill_phd_procurement.md` |
| 37 | Actuarial | `phd/skill_phd_actuarial.md` |

### HK SME Expert Board (12 roles, 20-year experience)
| # | Role | File |
|---|------|------|
| 1 | CEO / MD | `sme/skill_sme_ceo.md` |
| 2 | CFO / Finance Controller | `sme/skill_sme_cfo.md` |
| 3 | COO / Operations | `sme/skill_sme_coo.md` |
| 4 | CTO / IT Director | `sme/skill_sme_cto.md` |
| 5 | Sales Director | `sme/skill_sme_sales.md` |
| 6 | HR / People Director | `sme/skill_sme_hr.md` |
| 7 | Customer Success | `sme/skill_sme_customer_success.md` |
| 8 | Business Development | `sme/skill_sme_bizdev.md` |
| 9 | Product Manager | `sme/skill_sme_product.md` |
| 10 | Company Secretary | `sme/skill_sme_company_secretary.md` |
| 11 | Quality & Risk Manager | `sme/skill_sme_quality_risk.md` |
| 12 | Logistics & Warehouse | `sme/skill_sme_logistics.md` |

## How to Install

### Quick Install (copy to Claude Code memory)

```bash
# Clone the repo
git clone https://github.com/eva001hk/claude-knowledge-base.git
cd claude-knowledge-base

# Run install script (copies files you choose to Claude Code memory)
bash install.sh
```

### Manual Install

1. Find your Claude Code memory directory:
```bash
ls ~/.claude/projects/
# Pick your project directory
```

2. Copy the files you want:
```bash
# Copy all PhD files
cp phd/skill_phd_*.md ~/.claude/projects/<your-project>/memory/

# Copy all SME files
cp sme/skill_sme_*.md ~/.claude/projects/<your-project>/memory/

# Or copy specific ones
cp phd/skill_phd_finance.md ~/.claude/projects/<your-project>/memory/
```

3. Tell Claude Code to learn them:
```
Read all skill_phd_*.md and skill_sme_*.md files in memory and add them to MEMORY.md index.
```

## How to Update

```bash
cd claude-knowledge-base
git pull
bash install.sh
```
