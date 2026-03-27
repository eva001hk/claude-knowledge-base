#!/bin/bash
# Claude Knowledge Base Installer
# Copies selected knowledge files to your Claude Code memory directory

echo "=== Claude Knowledge Base Installer ==="
echo ""

# Find memory directory
CLAUDE_DIR="$HOME/.claude/projects"
if [ ! -d "$CLAUDE_DIR" ]; then
    echo "Error: ~/.claude/projects not found. Is Claude Code installed?"
    exit 1
fi

echo "Available Claude Code project directories:"
echo ""
dirs=()
i=1
for d in "$CLAUDE_DIR"/*/; do
    if [ -d "$d" ]; then
        dirs+=("$d")
        echo "  $i) $(basename "$d")"
        i=$((i + 1))
    fi
done

echo ""
read -p "Select project number: " choice
TARGET_DIR="${dirs[$((choice - 1))]}"

if [ ! -d "$TARGET_DIR" ]; then
    echo "Invalid selection."
    exit 1
fi

MEMORY_DIR="$TARGET_DIR/memory"
mkdir -p "$MEMORY_DIR"

echo ""
echo "Target: $MEMORY_DIR"
echo ""
echo "What do you want to install?"
echo "  1) All PhD + SME files (49 files)"
echo "  2) PhD files only (37 files)"
echo "  3) SME files only (12 files)"
echo "  4) Pick specific domains"
echo ""
read -p "Choice [1-4]: " install_choice

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

case $install_choice in
    1)
        cp "$SCRIPT_DIR"/phd/*.md "$MEMORY_DIR/"
        cp "$SCRIPT_DIR"/sme/*.md "$MEMORY_DIR/"
        echo "Copied all 49 files."
        ;;
    2)
        cp "$SCRIPT_DIR"/phd/*.md "$MEMORY_DIR/"
        echo "Copied 37 PhD files."
        ;;
    3)
        cp "$SCRIPT_DIR"/sme/*.md "$MEMORY_DIR/"
        echo "Copied 12 SME files."
        ;;
    4)
        echo ""
        echo "PhD domains (enter numbers separated by space, or 'all'):"
        echo "  1) Full Stack    2) Software Eng   3) Cybersecurity   4) Embedded"
        echo "  5) Aviation      6) IoT/Smart Home 7) Networking      8) Databases"
        echo "  9) ML/DL        10) Signal Proc   11) Electronics    12) Electrical Eng"
        echo " 13) Math/Stats   14) NLP/Ling      15) Mechanical     16) Accounting/Law"
        echo " 17) Biz Strategy 18) Marketing     19) Project Mgmt   20) Real Estate"
        echo " 21) Crypto/DeFi  22) UX/Design     23) Behav Finance  24) Finance"
        echo " 25) Quant Trading 26) Ops Research 27) Infrastructure 28) Japan EE"
        echo " 29) Law          30) F&B/Coffee    31) Privacy/Data   32) Leadership"
        echo " 33) Computer Vision 34) Data Eng   35) Auto Telematics 36) Procurement"
        echo " 37) Actuarial"
        echo ""

        PHD_FILES=(
            "skill_phd_fullstack.md" "skill_phd_software_eng.md" "skill_phd_cybersecurity.md"
            "skill_phd_embedded.md" "skill_phd_aviation.md" "skill_phd_iot_smarthome.md"
            "skill_phd_networking.md" "skill_phd_databases.md" "skill_phd_ml_dl.md"
            "skill_phd_signal_processing.md" "skill_phd_electronics.md" "skill_phd_electrical_eng.md"
            "skill_phd_math_stats.md" "skill_phd_nlp_linguistics.md" "skill_phd_mechanical.md"
            "skill_phd_accounting_law.md" "skill_phd_business_strategy.md" "skill_phd_marketing.md"
            "skill_phd_project_mgmt.md" "skill_phd_real_estate.md" "skill_phd_crypto_defi.md"
            "skill_phd_product_design_ux.md" "skill_phd_behavioral_finance.md" "skill_phd_finance.md"
            "skill_quant_trading.md" "skill_phd_operations_research.md" "skill_phd_infrastructure.md"
            "skill_phd_japan_electrical.md" "skill_phd_law.md" "skill_phd_food_beverage.md"
            "skill_phd_privacy_data_protection.md" "skill_phd_leadership.md" "skill_phd_computer_vision.md"
            "skill_phd_data_engineering.md" "skill_phd_automotive_telematics.md" "skill_phd_procurement.md"
            "skill_phd_actuarial.md"
        )

        read -p "PhD selections (e.g. '1 5 24' or 'all'): " phd_picks
        if [ "$phd_picks" = "all" ]; then
            cp "$SCRIPT_DIR"/phd/*.md "$MEMORY_DIR/"
            echo "Copied all PhD files."
        else
            for num in $phd_picks; do
                idx=$((num - 1))
                if [ $idx -ge 0 ] && [ $idx -lt ${#PHD_FILES[@]} ]; then
                    cp "$SCRIPT_DIR/phd/${PHD_FILES[$idx]}" "$MEMORY_DIR/"
                    echo "  Copied ${PHD_FILES[$idx]}"
                fi
            done
        fi

        echo ""
        read -p "Also install SME files? (y/n): " sme_pick
        if [ "$sme_pick" = "y" ]; then
            cp "$SCRIPT_DIR"/sme/*.md "$MEMORY_DIR/"
            echo "Copied all SME files."
        fi
        ;;
    *)
        echo "Invalid choice."
        exit 1
        ;;
esac

echo ""
echo "Done! Now open Claude Code and tell it:"
echo ""
echo "  Read all skill_phd_*.md and skill_sme_*.md files in memory"
echo "  and add them to MEMORY.md index."
echo ""
