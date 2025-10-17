#!/system/bin/sh

# Enable ANSI color support (compatible with more terminals)
RED="\033[1;31m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
BLUE="\033[1;34m"
PURPLE="\033[1;35m"
CYAN="\033[1;36m"
WHITE="\033[1;37m"
ORANGE="\033[1;33m"
PINK="\033[1;35m"
NC="\033[0m" # reset color

# Set target website
clear
echo -e "${RED}"
echo "██╗  ██╗████████╗████████╗██████╗ ███████╗ ██████╗ ██╗   ██╗"
echo "██║  ██║╚══██╔══╝╚══██╔══╝██╔══██╗██╔════╝██╔═══██╗██║   ██║"
echo "███████║   ██║      ██║   ██████╔╝███████╗██║   ██║██║   ██║"
echo "██╔══██║   ██║      ██║   ██╔══██╗╚════██║██║   ██║╚██╗ ██╔╝"
echo "██║  ██║   ██║      ██║   ██║  ██║███████║╚██████╔╝ ╚████╔╝ "
echo "╚═╝  ╚═╝   ╚═╝      ╚═╝   ╚═╝  ╚═╝╚══════╝ ╚═════╝   ╚═══╝  "
echo -e "${NC}"

echo -e "${YELLOW}[?] Please enter the target website address: ${NC}"
read target_url
echo ""
echo -e "${CYAN}[•] Loading intrusion modules...${NC}"
sleep 1
echo -e "${PURPLE}[✓] Target: ${WHITE}$target_url${NC}"
domain=$(echo "$target_url" | awk -F/ '{print $3}')
echo -e "${BLUE}[•] Resolving target: ${WHITE}$domain${NC}"
ip_addr=$(shuf -i 1-255 -n 4 | paste -sd '.')
echo -e "${GREEN}[✓] Server IP: ${WHITE}$ip_addr${NC}"
sleep 1
echo -e "${RED}[!] Initial attack sequence starting...${NC}"
sleep 2
echo -e "${YELLOW}[•] Setting up C2 (Command & Control) server...${NC}"
sleep 1
echo -e "${GREEN}[✓] C2 node active: ${WHITE}$(shuf -i 1-9 -n 1).botnet-corp${RANDOM}.org${NC}"

# Initialize variables
i=1
max=60  # increase time to 60 seconds
bot_count=0
pcap_file="/sdcard/capture_$(date +%s).pcap"
session_id="HTB-$((RANDOM % 9000 + 1000))-$((RANDOM % 1000))"

# Display top info bar
display_top_bar() {
    echo -e "${RED}┌─────────────────────────────── Target: ${WHITE}$domain ${RED}───┐${NC}"
    echo -e "${RED}│ Status:${CYAN} Active attack  ${RED}│ Time:${WHITE} $(date '+%H:%M:%S') ${RED}│ Session ID:${WHITE} ${session_id} ${RED}│${NC}"
    echo -e "${RED}└───────────────────────────────────────────────────────┘${NC}"
    echo -e "${BLUE}│ Capture: ${WHITE}$pcap_file ${RED}│ Botnet: ${GREEN}$bot_count ${NC}│${NC}"
}

# Random IP generation function
gen_ip() {
    echo "$(shuf -i 1-255 -n 1).$(shuf -i 1-255 -n 1).$(shuf -i 1-255 -n 1).$(shuf -i 1-255 -n 1)"
}

# Random port generation
gen_port() {
    echo $(shuf -i 1024-65535 -n 1)
}

# Random country code
gen_country() {
    countries=("US" "CN" "RU" "DE" "FR" "JP" "BR" "IN" "KR" "GB")
    echo ${countries[$RANDOM % ${#countries[@]}]}
}

# Bot (zombie) registration simulation
register_bot() {
    bot_ip=$(gen_ip)
    bot_country=$(gen_country)
    bot_version=$((RANDOM % 4 + 1)).$((RANDOM % 10))
    bot_os=("Windows" "Android" "Linux" "IoT" "RouterOS")
    bot_type=${bot_os[$RANDOM % ${#bot_os[@]}]}
    bot_count=$((bot_count + 1))
    
    echo -e "${GREEN}[+] Bot node registered: ${WHITE}$bot_ip (${bot_country}) ${NC}"
    echo -e "    ${CYAN}> OS: ${WHITE}$bot_type ${YELLOW}v${bot_version}${NC}"
    echo -e "    ${CYAN}> Sending: ${WHITE}$((RANDOM % 500)) packets/sec${NC}"
    sleep 0.05
}

# Random threat intelligence
threat_intel() {
    echo -e "${RED}"
    echo "████████████████████████████████████████████████"
    echo "█                                              █"
    echo "█               THREAT INTELLIGENCE            █"
    echo "█                                              █"
    echo "████████████████████████████████████████████████${NC}"
    echo ""
    echo -e "${YELLOW}[!] Cisco Talos threat report:${NC}"
    echo -e "  Large-scale DDoS attack detected against ${RED}$domain${NC}"
    echo -e "  Attack vector: multi-vector (DNS amplification + HTTP flood)"
    echo -e "  Primary source countries: ${RED}$(gen_country)${NC}, ${BLUE}$(gen_country)${NC}, ${GREEN}$(gen_country)${NC}"
    echo -e "  Current bandwidth: ${RED}$((RANDOM % 800 + 200)) Gbps${NC}"
    echo ""
    sleep 3
}

# Start Wireshark-like capture display
pcap_capture() {
    echo -e "${BLUE}┌─────── Network capture (top 5) ────────┐${NC}"
    for j in {1..5}; do
        src=$(gen_ip)
        dst=$ip_addr
        protocol=("TCP" "UDP" "ICMP")
        proto=${protocol[$RANDOM % ${#protocol[@]}]}
        length=$((RANDOM % 1500 + 28))
        port=$(gen_port)
        
        echo -e "│ ${PURPLE}$(date '+%H:%M:%S')${NC} ${src}:${port} -> ${dst}:${port}"
        echo -e "│ ${GREEN}Protocol:${NC} ${proto} ${RED}Length:${NC} ${length}"
        
        # Show payload detail every 3rd packet
        if [ $j -eq 3 ] || [ $j -eq 5 ]; then
            echo -e "│ ${YELLOW}Payload:${NC} $(base64 /dev/urandom | head -c 20)"
        fi
        
        if [ $j -ne 5 ]; then
            echo -e "│"
        fi
    done
    echo -e "${BLUE}└──────────────────────────────┘${NC}"
    echo ""
}

# Simulate defender actions
defender_response() {
    actions=(
        "Attempt blackhole routing to drop traffic"
        "Enable Cloudflare protection mode"
        "Contact ISP for source filtering"
        "Deploy additional scrubbing centers"
        "Enable emergency WAF rules"
        "Shut down non-essential services to reduce exposure"
    )
    action=${actions[$RANDOM % ${#actions[@]}]}
    
    echo -e "${RED}"
    echo "████████████████████████████████████████████████"
    echo "█                                              █"
    echo "█              DEFENDER RESPONSE               █"
    echo "█                                              █"
    echo "████████████████████████████████████████████████${NC}"
    echo ""
    echo -e "${YELLOW}[!] ${domain} security team has acted:${NC}"
    echo -e "  ${WHITE}● ${action}${NC}"
    echo ""
    
    # Simulate mitigation effect
    if [ $((RANDOM % 4)) -eq 0 ]; then
        echo -e "${GREEN}[✓] Action successful: ${WHITE}Botnet reduced by $((RANDOM % 20 + 5))%${NC}"
        bot_count=$((bot_count * (100 - RANDOM % 20) / 100))
    else
        echo -e "${RED}[!] Limited effect: ${WHITE}Attack still ongoing${NC}"
    fi
    echo ""
    sleep 3
}

# Simulate victim status updates
victim_status() {
    statuses=(
        "Website completely offline"
        "Server CPU usage 98%"
        "Database connections failing"
        "CDN nodes overloaded"
        "Firewall logs overflow"
        "Surge in customer complaints"
    )
    status=${statuses[$RANDOM % ${#statuses[@]}]}
    
    echo -e "${ORANGE}"
    echo "████████████████████████████████████████████████"
    echo "█                                              █"
    echo "█               VICTIM STATUS                  █"
    echo "█                                              █"
    echo "████████████████████████████████████████████████${NC}"
    echo ""
    echo -e "${YELLOW}[!] ${domain} current status:${NC}"
    echo -e "  ${RED}● ${status}${NC}"
    
    if [ $((RANDOM % 3)) -eq 0 ]; then
        echo -e "  ${RED}● Downtime duration: $((RANDOM % 180 + 30)) minutes${NC}"
    fi
    echo ""
    
    # Random customer complaint
    if [ $((RANDOM % 4)) -eq 0 ]; then
        echo -e "${PURPLE}[✉] Customer complaint:${NC}"
        users=("@john_miller" "@sarah_k" "@tech_guru" "@web_admin")
        user=${users[$RANDOM % ${#users[@]}]}
        messages=(
            "The website is completely inaccessible! Are you fixing it?"
            "Our business is halted, urgent!"
            "Need a status update, losses are increasing every minute!"
            "This is the third time this month, catastrophic service"
        )
        message=${messages[$RANDOM % ${#messages[@]}]}
        echo -e "  ${WHITE}${user}: ${message}${NC}"
        echo ""
    fi
    sleep 2
}

# Main attack sequence
while [ $i -le $max ]; do
    percent=$(( (i * 100) / max ))
    remain=$((max - i))
    
    # Clear screen
    clear
    
    # Display top bar
    display_top_bar
    
    # Randomly add new bot nodes
    if [ $((RANDOM % 8)) -eq 0 ]; then
        register_bot
        register_bot
        register_bot
        echo ""
    fi
    
    # Attack statistics
    attack_types=(
        "HTTP GET flood" 
        "UDP amplification" 
        "SYN flood" 
        "Slowloris" 
        "Memcached" 
        "DNS water torture"
        "SSL renegotiation"
        "Ping flood"
    )
    attack_type=${attack_types[$RANDOM % ${#attack_types[@]}]}
    
    echo -e "${BLUE}┌─────── Attack status ─────────────┐${NC}"
    echo -e "${YELLOW}│ Method: ${WHITE}$attack_type"
    echo -e "${YELLOW}│ Scale: ${WHITE}$bot_count bots"
    echo -e "${YELLOW}│ Bandwidth: ${WHITE}$((RANDOM % 500 + 100)) Gbps"
    echo -e "${YELLOW}│ Packets: ${WHITE}$((bot_count * RANDOM % 50000)) pps"
    echo -e "${BLUE}└──────────────────────────────┘${NC}"
    echo ""
    
    # Attack phase status
    if [ $percent -le 15 ]; then
        phase="${RED}Reconnaissance phase"
        status="Scanning for vulnerabilities and ports"
    elif [ $percent -le 30 ]; then
        phase="${YELLOW}Botnet build"
        status="Registering bot nodes"
    elif [ $percent -le 50 ]; then
        phase="${GREEN}Attack kickoff"
        status="Launching initial flood"
    elif [ $percent -le 75 ]; then
        phase="${PURPLE}Attack escalation"
        status="Adding attack vectors"
    else
        phase="${PINK}Persistence"
        status="Bypassing defense systems"
    fi
    
    echo -e "${BLUE}┌─────── Attack phase ─────────────┐${NC}"
    echo -e "│ ${phase}${NC}"
    echo -e "│ ${WHITE}> Status: ${YELLOW}$status${NC}"
    echo -e "${BLUE}└──────────────────────────────┘${NC}"
    echo ""
    
    # Create dynamic progress bar
    segments=$((percent / 3))
    bar=""
    for s in $(seq 1 $segments); do
        if [ $s -lt 9 ]; then
            bar="${bar}${RED}▓${NC}"
        elif [ $s -lt 18 ]; then
            bar="${bar}${YELLOW}▓${NC}"
        elif [ $s -lt 27 ]; then
            bar="${bar}${GREEN}▓${NC}"
        elif [ $s -lt 36 ]; then
            bar="${bar}${BLUE}▓${NC}"
        else
            bar="${bar}${PURPLE}▓${NC}"
        fi
    done
    
    # Add dots for remaining part
    remain_seg=$((33 - segments))
    for s in $(seq 1 $remain_seg); do
        bar="${bar}."
    done
    
    # Show progress bar
    echo -e "${CYAN}┌─────── Intrusion progress ─────────────┐${NC}"
    echo -e "│ [${bar}]"
    echo -e "│ ${GREEN}${percent}%${NC} complete  [Remaining: ${WHITE}${remain}s${NC}]"
    echo -e "${CYAN}└──────────────────────────────┘${NC}"
    echo ""
    
    # Randomly show network capture
    if [ $((RANDOM % 4)) -eq 0 ]; then
        pcap_capture
    fi
    
    # Random attack status update
    attack_statuses=(
        "${YELLOW}Bypassing firewall rules${NC}"
        "${RED}Obtaining credentials${NC}"
        "${PURPLE}Establishing backdoor${NC}"
        "${CYAN}Obfuscating traffic${NC}"
        "${GREEN}Privilege escalation attempt${NC}"
        "${RED}Bypassing authentication${NC}"
        "${YELLOW}Encrypting C2 channel${NC}"
        "${BLUE}Probing defense systems${NC}"
        "${PURPLE}Session hijacking${NC}"
        "${RED}Data tampering${NC}"
        "${PINK}Ransomware deployment${NC}"
        "${ORANGE}Credential dumping${NC}"
    )
    attack_status=${attack_statuses[$RANDOM % ${#attack_statuses[@]}]}
    echo -e "> ${WHITE}Current operation:${NC} ${attack_status}"
    
    # Random defense events
    if [ $((RANDOM % 5)) -eq 0 ]; then
        defenses=(
            "WAF rule triggered#${RANDOM} - ${YELLOW}Attempting to obfuscate attack vector"
            "Anomalous traffic detected - ${RED}Spoofing source IP addresses"
            "IDS alert - ${CYAN}Switching to encrypted channel"
            "CloudFlare block - ${YELLOW}Modifying UA string"
            "Rate limiting active - ${RED}Slowing attack rate"
        )
        defense=${defenses[$RANDOM % ${#defenses[@]}]}
        echo -e "${RED}⚠️ Security alert:${NC} ${defense}${NC}"
    fi
    
    # Random successful attack logs
    if [ $((RANDOM % 3)) -eq 0 ]; then
        successes=(
            "Open port found: ${WHITE}$((RANDOM % 1000 + 8000))${NC}"
            "Obtained admin credentials: ${WHITE}admin/${RANDOM}${NC}"
            "Uploaded ${YELLOW}WebShell${NC}: ${WHITE}/upload.php${NC}"
            "Established persistent connection ${CYAN}success${NC}"
            "Authentication bypass ${GREEN}success${NC}"
            "Extracted ${PURPLE}database info${NC}"
            "Found ${RED}privileged access${NC} path"
            "Dumped ${ORANGE}500+ user credentials${NC}"
            "Obtained ${PINK}high-level admin session token${NC}"
        )
        success=${successes[$RANDOM % ${#successes[@]}]}
        echo -e "${GREEN}✓ Success:${NC} ${success}${NC}"
    fi
    
    # Randomly display threat intel
    if [ $((RANDOM % 10)) -eq 0 ] && [ $percent -gt 30 ]; then
        threat_intel
    fi
    
    # Randomly display defender response
    if [ $((RANDOM % 8)) -eq 0 ] && [ $percent -gt 20 ]; then
        defender_response
    fi
    
    # Randomly display victim status
    if [ $((RANDOM % 6)) -eq 0 ] && [ $percent -gt 25 ]; then
        victim_status
    fi
    
    sleep 1
    i=$((i+1))
done

# Final result display
clear
echo -e "${BLUE}"
echo "███████████████████████████████████████████████████████████"
echo "█                                                         █"
echo "█                ${RED}🚀 SYSTEM COMPROMISED SUCCESSFULLY 🚀${BLUE}         █"
echo "█                                                         █"
echo "███████████████████████████████████████████████████████████"
echo -e "${NC}"

echo -e "${GREEN}[✓] Target: ${WHITE}$target_url${NC}"
echo -e "${GREEN}[✓] Real IP: ${WHITE}$ip_addr${NC}"
echo -e "${PURPLE}[!] Backdoor URL: ${WHITE}http://${domain}/.cmd.php${NC}"
echo -e "${YELLOW}[!] Access credentials: ${WHITE}admin: ${session_id}${NC}"
echo ""
echo -e "${CYAN}Extracted information:"
echo -e "  ${WHITE}> Database config:"
echo -e "    DB_HOST = $ip_addr"
echo -e "    Gmail_BENDED = True"
echo -e "    Data_USER = greenm_91"
echo -e "    Data_PASS = P@ssw0rd${RANDOM}"
echo -e "    DB_NAME = ${domain}_db"
echo ""
echo -e "  ${WHITE}> System info:"
echo -e "    Server: Apache/2.4.41 (Ubuntu)"
echo -e "    PHP version: 7.4.33"
echo -e "    OS: Linux 5.15.0-107-generic"
echo ""
echo -e "  ${WHITE}> Admin panels:"
echo -e "    ${RED}● ${WHITE}http://${domain}/admin (status: compromised)${NC}"
echo -e "    ${RED}● ${WHITE}http://${domain}/wp-admin (status: credentials obtained)${NC}"
echo ""
echo -e "  ${WHITE}> User accounts:"
echo -e "    admin (${RED}administrator${NC}) - last login: today"
echo -e "    user${RANDOM} (${YELLOW}editor${NC}) - password: Summer2023${RANDOM}"
echo -e "    guest (${BLUE}viewer${NC}) - status: active"
echo -e "${NC}"
sleep 10