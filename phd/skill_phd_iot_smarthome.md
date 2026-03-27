---
name: Top 10 University PhD-Level IoT & Smart Home Knowledge
description: Top 10 uni PhD — Thread/Matter/Zigbee, HA, ESPHome, WLED, lighting, HVAC, security, CEDIA
type: feedback
---

# Top 10 University PhD-Level IoT & Smart Home Knowledge Base

**Curriculum internalized from:** MIT, Stanford, CMU, Berkeley, Georgia Tech, ETH Zurich, Imperial College London, TU Munich, University of Michigan, KAIST

## 1. Wireless Protocols

### 1.1 Thread (IEEE 802.15.4)
- **PHY/MAC**: 802.15.4 at 2.4 GHz, 250 kbps, 16 channels (11-26)
- **Mesh topology**: self-healing, no single point of failure, up to 250+ nodes per network
- **Device roles**:
  - **Router** (FTD — Full Thread Device): mains-powered, forwards packets, participates in routing
  - **REED** (Router-Eligible End Device): can be promoted to Router by Thread Leader
  - **SED** (Sleepy End Device): battery-powered, polls parent for messages
  - **SSED** (Synchronized Sleepy End Device): CSL (Coordinated Sampled Listening) for lower latency wake
  - **Leader**: single elected router that manages router ID assignment, responds to Address Solicit
  - **Border Router**: bridges Thread mesh to IP networks (WiFi/Ethernet), provides:
    - ND proxy, DHCPv6 prefix delegation
    - DNS-SD service registration (SRP)
    - NAT64 for IPv4 interop
    - External route advertisement via MLE
- **Addressing**: IPv6 native — mesh-local (fd::/64), link-local (fe80::/10), global unicast via BR prefix
- **Routing**: MLE (Mesh Link Establishment) for neighbor discovery, distance-vector routing
- **Security**: Network Master Key (rotating), DTLS 1.2 for commissioning, AES-CCM at MAC layer
- **Commissioning**: Commissioner/Joiner model, PSKd (device credential), out-of-band (QR/NFC) or in-band
- **OpenThread**: Google's open-source Thread implementation, reference for most silicon (Nordic nRF, Silicon Labs EFR32, TI CC26xx)
- **Thread 1.3+**: adds Service Registration Protocol (SRP), DNS-SD discovery proxy, multicast improvements
- **Multiprotocol RCP** (Radio Co-Processor): single 802.15.4 radio shared between Thread + Zigbee via multipan/multi-protocol firmware (Silicon Labs multiprotocol, Nordic multiprotocol)
  - Host CPU runs OTBR (OpenThread Border Router) + zigbeed in parallel
  - RCP firmware on EFR32/nRF handles MAC-layer multiplexing
  - Limitations: shared channel (both must use same 802.15.4 channel), slight throughput reduction

### 1.2 Matter (CSA / Project CHIP)
- **Application layer** over Thread, WiFi, Ethernet (bridged for BLE, Zigbee, Z-Wave devices)
- **Data model**:
  - **Nodes**: physical devices on the fabric
  - **Endpoints**: logical sub-devices within a node (EP0 = Root Node, EP1+ = application)
  - **Clusters**: functional blocks (e.g., OnOff 0x0006, LevelControl 0x0008, ColorControl 0x0300)
  - **Attributes**: state (e.g., OnOff.onOff, boolean)
  - **Commands**: actions (e.g., OnOff.Toggle)
  - **Events**: asynchronous notifications (e.g., DoorLock.DoorLockAlarm)
- **Device types** (each is a set of required/optional clusters):
  - Lighting: On/Off Light, Dimmable, Color Temperature, Extended Color
  - Switches: On/Off Switch, Dimmer Switch, Color Dimmer Switch
  - Sensors: Temperature, Humidity, Occupancy, Light, Pressure, Flow, Contact
  - HVAC: Thermostat, Fan
  - Closures: Door Lock, Window Covering
  - Media: TV, Content App, Speaker, Casting Video Player
  - Energy: EVSE, Device Energy Management, Electrical Sensor
  - Other: Air Quality, Smoke/CO Alarm, Robot Vacuum, Refrigerator, Laundry Washer
- **Commissioning flow**:
  1. Device advertises via BLE (WiFi/Thread devices) or mDNS (Ethernet)
  2. Commissioner scans QR code / manual pairing code → extracts discriminator + setup PIN
  3. PASE (Passcode-Authenticated Session Establishment) using SPAKE2+ with setup PIN
  4. Commissioner provisions operational credentials: NOC (Node Operational Certificate), signed by fabric CA
  5. For Thread devices: Commissioner sends Thread dataset (network key, PAN ID, channel)
  6. For WiFi devices: Commissioner sends WiFi SSID + credentials
  7. Device joins network, advertises operational discovery via DNS-SD (Thread) or mDNS (WiFi/ETH)
  8. CASE (Certificate-Authenticated Session Establishment) for all subsequent secure sessions
- **Fabric**: trust domain with shared root CA; all nodes hold NOCs from this CA
- **Multi-admin**: device can belong to multiple fabrics simultaneously (up to 5 typically)
  - Each fabric has independent ACLs, bindings, subscriptions
  - Enables: Apple Home + Google Home + Alexa controlling same device
  - Enhanced Setup Flow Code window: existing admin opens commissioning window for new fabric
- **ACL (Access Control List)**: per-fabric, defines which nodes can read/write/invoke on which endpoints/clusters
- **Groups**: multicast addressing via IPv6 multicast (Thread) or application-level groupcast (WiFi)
- **Subscriptions**: attribute/event reporting with min/max intervals, replaces polling
- **OTA**: standard OTA Provider/Requestor clusters for firmware updates
- **Bridged devices**: Bridge device (endpoint 0 = Aggregator) exposes non-Matter devices as Matter endpoints
  - Zigbee/Z-Wave/BLE devices appear as first-class Matter devices
  - Hue Bridge, SkyConnect, deCONZ can bridge legacy devices into Matter fabrics

### 1.3 Zigbee 3.0 (IEEE 802.15.4 + ZCL)
- **Stack**: 802.15.4 PHY/MAC → Zigbee NWK → Zigbee APS → ZCL (Zigbee Cluster Library)
- **Device roles**:
  - **Coordinator**: forms network, assigns PAN ID, distributes network key, trust center
  - **Router**: mains-powered, extends mesh, relays packets (every mains device should route)
  - **End Device**: may sleep, communicates only via parent router, polls for queued messages
- **Network formation**: coordinator selects channel (energy scan + active scan), assigns 16-bit short addresses
- **Security**:
  - Network key (NWK layer encryption, AES-128-CCM), distributed by Trust Center
  - Link key (APS layer, per-device unique key) — Install Code method preferred for security
  - Zigbee 3.0 mandates Install Code-based joining for certified devices
  - **Green Power**: energy-harvesting devices (switches) use pre-shared key, no battery
- **ZCL Clusters** (selected):
  - Basic (0x0000), Power Configuration (0x0001), Identify (0x0003)
  - OnOff (0x0006), Level Control (0x0008), Color Control (0x0300)
  - Temperature Measurement (0x0402), Occupancy Sensing (0x0406)
  - IAS Zone (0x0500) — Intruder Alarm System, door/window, motion, smoke
  - Metering (0x0702), Electrical Measurement (0x0B04)
  - Window Covering (0x0102), Door Lock (0x0101)
  - Scenes (0x0005), Groups (0x0004) — multicast control
- **Touchlink commissioning**: proximity-based (NFC-range RF), factory reset + join without coordinator, used by Philips Hue for initial bulb pairing
- **Zigbee2MQTT**: popular open-source bridge, supports 3000+ devices, TI CC2652/EFR32 coordinators
- **ZHA (Zigbee Home Automation)**: Home Assistant native integration using zigpy library
- **Key silicon**: TI CC2652P/R (best range with PA), Silicon Labs EFR32MG21/24, NXP JN5189
- **Limitations**: 65K address space, ~200 devices practical per mesh, requires coordinator always on, no native IP

### 1.4 Z-Wave (700/800 Series)
- **Sub-GHz**: 868.42 MHz (EU), 908.42 MHz (US), 921.42 MHz (ANZ) — better wall penetration than 2.4 GHz
- **Topology**: source-routed mesh, up to 232 nodes, 4 hops max
- **700 series** (SDK 7.x):
  - Chipset: ZGM130S (Silicon Labs EFR32ZG14)
  - S2 security mandatory, SmartStart (QR-code provisioning)
  - 100 kbps (9.6/40/100 kbps backwards compatible)
  - Z-Wave Long Range (ZWLR): star topology, up to 1.6 km, 100 kbps, 2000 nodes (separate from mesh)
- **800 series** (SDK 7.19+):
  - Chipset: ZGM230S (EFR32ZG23)
  - 50% lower power, hardware crypto acceleration
  - Long Range improved, coexistence with mesh
  - SmartStart + S2 mandatory
- **S2 Security framework**:
  - S2 Unauthenticated: ECDH key exchange, no PIN verification
  - S2 Authenticated: ECDH + 5-digit DSK PIN verification
  - S2 Access Control: highest level, for door locks, separate network key
  - Each security class has its own network key — compromising one doesn't affect others
- **Command Classes**: Binary Switch, Multilevel Switch, Meter, Notification, Battery, Wake Up, Association, Multi Channel, Central Scene, Sound Switch, etc.
- **Z-Wave JS**: modern open-source driver, replaces OpenZWave, used by Z-Wave JS UI and Home Assistant Z-Wave integration
- **Certification**: mandatory for all Z-Wave devices (Silicon Labs controls), ensures interoperability

### 1.5 KNX
- **Physical media**: TP (twisted pair, 9600 baud), PL (powerline), RF (868 MHz), IP (UDP multicast 3671)
- **Topology**: areas → lines → devices, up to 57,000 devices per installation
- **Addressing**: individual (area.line.device) and group addresses (main/middle/sub)
- **Configuration**: ETS (Engineering Tool Software), licensed per project, parameterizes every device
- **Datapoint types**: standardized (DPT 1.001 = switch, DPT 5.001 = scaling 0-100%, DPT 9.001 = temperature)
- **Strengths**: rock-solid reliability, 30+ year backward compatibility, ideal for commercial/luxury residential
- **KNX Secure**: AES-128-CCM at both Data Link and Application layer (IP Secure + Data Secure)
- **Typical use**: European high-end installs, office buildings, hotels — often combined with DALI for lighting

### 1.6 DALI (Digital Addressable Lighting Interface)
- **DALI-2**: IEC 62386, bidirectional, 64 addresses per bus, 16 groups, 16 scenes
- **Topology**: bus wiring (2-wire, polarity-independent, max 300m), dedicated controller/gateway
- **Addressing**: individual (0-63), group, broadcast
- **Commands**: Arc Power (direct level), DALI commands (RECALL MAX, OFF, UP, DOWN, GO TO SCENE)
- **Device types**: DT0 (fluorescent), DT6 (LED), DT8 (color/tunable white, RGBWAF)
- **DALI-2 additions**: standardized application controller, push-button input devices, sensors (occupancy, light level), multi-master, diagnostics
- **D4i**: DALI driver with integrated power/energy/diagnostics reporting, Zhaga-D4i connector standard
- **Integration**: DALI↔KNX gateway, DALI↔BACnet, DALI↔Home Assistant (via dedicated gateways like Helvar, Tridonic)

### 1.7 BACnet (Building Automation and Control networks)
- **ISO 16484-5**, designed for commercial HVAC, fire, access, lighting
- **Transport**: BACnet/IP (UDP 47808), BACnet MS/TP (RS-485), BACnet SC (TLS/WebSocket, modern secure)
- **Object model**: Analog Input/Output/Value, Binary I/O/V, Multi-State, Schedule, Trend Log, Notification Class, Calendar, Program, Loop (PID)
- **Services**: ReadProperty, WriteProperty, SubscribeCOV (Change of Value), WhoIs/IAm, WhoHas/IHave, ConfirmedEventNotification
- **Priority array**: 16 levels, level 1 (highest, manual life safety) to 16 (lowest, default)
- **BACnet SC** (Secure Connect): TLS 1.3 over WebSocket, certificate-based auth, hub-and-spoke topology, NAT-friendly — future-proofing BACnet for modern networks

---

## 2. Networking & Transport

### 2.1 IPv6 / 6LoWPAN
- **6LoWPAN** (RFC 4944, RFC 6282): IPv6 over Low-Power Wireless Personal Area Networks
  - Header compression (IPHC): reduces 40-byte IPv6 header to ~2-7 bytes
  - Fragmentation: 802.15.4 MTU is 127 bytes, fragments/reassembles IPv6 packets
  - Mesh addressing header: enables multi-hop at adaptation layer
- **Thread uses 6LoWPAN** as its adaptation layer between 802.15.4 MAC and IPv6
- **Addressing in IoT**: link-local (fe80::), mesh-local (fd::/64 ULA), global unicast (from border router RA/DHCPv6-PD)
- **SLAAC**: Stateless Address Autoconfiguration using EUI-64 or random IID

### 2.2 Service Discovery: mDNS / DNS-SD
- **mDNS** (RFC 6762): multicast DNS, resolves .local hostnames without DNS server, 224.0.0.251 (IPv4) / ff02::fb (IPv6), port 5353
- **DNS-SD** (RFC 6763): service discovery using DNS record types (PTR, SRV, TXT)
  - PTR record: `_matter._tcp.local` → lists service instances
  - SRV record: `DeviceName._matter._tcp.local` → host + port
  - TXT record: key-value pairs (vendor ID, product ID, discriminator, etc.)
- **Matter uses DNS-SD** for operational discovery (both mDNS on WiFi/ETH and SRP on Thread via border router)
- **Thread SRP** (Service Registration Protocol): Thread devices register services with border router, which proxies DNS-SD to WiFi/ETH side
- **Avahi**: open-source mDNS/DNS-SD implementation on Linux (used by Home Assistant, Raspberry Pi)

### 2.3 CoAP (Constrained Application Protocol)
- **RFC 7252**: UDP-based, REST-like (GET/PUT/POST/DELETE), designed for constrained devices
- **Message types**: Confirmable (CON), Non-confirmable (NON), Acknowledgement (ACK), Reset (RST)
- **Observe** (RFC 7641): subscribe to resource changes (server pushes updates)
- **Block-wise transfer** (RFC 7959): chunked transfer for large payloads
- **DTLS 1.2**: security layer for CoAP (CoAPS, port 5684)
- **Content formats**: CBOR (Concise Binary Object Representation), JSON, link-format
- **Used by**: Thread/Matter (underlying protocol), LwM2M (device management), OCF (Open Connectivity Foundation)

### 2.4 MQTT (Message Queuing Telemetry Transport)
- **Broker-based pub/sub**: lightweight, TCP port 1883 (plain), 8883 (TLS)
- **QoS levels**:
  - **QoS 0** (At most once): fire-and-forget, no ack — use for frequent sensor data where occasional loss is OK
  - **QoS 1** (At least once): PUBACK, may duplicate — use for commands, state updates
  - **QoS 2** (Exactly once): 4-step handshake (PUBLISH→PUBREC→PUBREL→PUBCOMP) — use for billing/critical events, rarely needed in home automation
- **Retained messages**: broker stores last message per topic, delivers to new subscribers immediately — essential for state topics (e.g., `home/livingroom/light/state`)
- **LWT (Last Will and Testament)**: client registers a will message on connect; broker publishes it if client disconnects ungracefully — used for availability topics (`home/device/availability` → "offline")
- **Topic structure**: hierarchical (`home/floor1/room1/temperature`), wildcards (`+` single level, `#` multi-level)
- **MQTT 5.0 additions**: shared subscriptions (load balancing), message expiry, topic alias, user properties, request/response correlation
- **Brokers**: Mosquitto (C, lightweight, ideal for home), EMQX (Erlang, scalable), HiveMQ (Java, enterprise)
- **Home Assistant + MQTT**: native integration, auto-discovery via `homeassistant/` topic prefix, JSON payloads with device/entity metadata
- **Zigbee2MQTT / Tasmota / ESPHome** all use MQTT as primary transport to Home Assistant

### 2.5 AMQP (Advanced Message Queuing Protocol)
- **ISO 19464**: full-featured message broker protocol, TCP port 5672 (plain), 5671 (TLS)
- **Exchange types**: direct, fanout, topic, headers
- **Queues**: durable, exclusive, auto-delete, with TTL, dead-letter exchange
- **Ack modes**: auto, manual (ack/nack/reject)
- **Use in IoT**: Azure IoT Hub (AMQP native), enterprise-grade telemetry, rarely used in residential smart home
- **RabbitMQ**: primary open-source implementation, also supports MQTT plugin

### 2.6 WebSocket
- **RFC 6455**: full-duplex over single TCP connection, upgrade from HTTP
- **Use in smart home**: real-time dashboards (Home Assistant frontend uses WebSocket API), WLED control, live camera feeds
- **Home Assistant WebSocket API**: `ws://ha:8123/api/websocket` — auth with long-lived access token, subscribe to state changes, call services, full bidirectional
- **Socket.IO**: WebSocket with auto-reconnect, rooms, namespaces — common in custom IoT dashboards

### 2.7 Thread Border Router Details
- **Hardware**: requires 802.15.4 radio (USB dongle: SkyConnect, ConBee II; built-in: Apple TV 4K, HomePod Mini, Google Nest Hub 2nd gen, Echo 4th gen)
- **Software stack**: OTBR (OpenThread Border Router) — runs on Linux, includes:
  - `otbr-agent`: Thread interface, mDNS publisher, SRP server
  - `ot-ctl`: CLI for Thread network management
  - NAT64 (via tayga/jool): allows Thread devices to reach IPv4 services
  - DNS64: translates AAAA queries for Thread devices accessing IPv4 DNS
- **Multi-BR**: Thread supports multiple border routers on same network for redundancy
  - Leader election among BRs for prefix/route management
  - If one BR fails, others take over seamlessly
- **Home Assistant**: Silicon Labs Multiprotocol add-on or dedicated OTBR add-on, SkyConnect dongle recommended

---

## 3. Home Assistant

### 3.1 Architecture
- **Home Assistant Core**: Python 3.12+, asyncio-based event loop, the automation engine
- **Home Assistant Supervisor**: Docker-based add-on manager, handles updates, snapshots/backups, DNS, audio
- **Home Assistant OS (HAOS)**: minimal Linux (buildroot), runs Supervisor + Core, manages host hardware, full-disk encryption support
  - Best for dedicated appliance (RPi 4/5, Intel NUC, ODROID, Yellow, Green)
- **Container install**: just Core in Docker, no Supervisor, no add-ons (use separate containers manually)
- **Core install**: Python venv, manual everything, for advanced users
- **Database**: SQLite (default) or MariaDB/PostgreSQL (recorder component), stores state history
- **Event bus**: central pub/sub, all state changes + service calls + automations fire events

### 3.2 Integrations
- **Native integrations**: 2500+, cover devices, services, platforms
- **Config flow**: UI-based setup (preferred over YAML for most integrations since 2023+)
- **Entity model**:
  - Domain: `light`, `switch`, `sensor`, `climate`, `cover`, `lock`, `media_player`, `camera`, etc.
  - Entity ID: `light.living_room_ceiling` (domain.object_id)
  - State: single string value (e.g., "on", "off", "22.5", "playing")
  - Attributes: dict of extra info (brightness, color_temp, friendly_name, device_class, unit_of_measurement)
- **Device registry**: groups entities by physical device, tracks manufacturer, model, SW version, connections
- **Area registry**: rooms/zones, used in voice assistants and dashboards
- **Key integrations for smart home**:
  - Zigbee: ZHA (native) or Zigbee2MQTT (via MQTT)
  - Z-Wave: Z-Wave JS (via Z-Wave JS UI add-on)
  - Thread/Matter: native Matter integration (beta→stable)
  - WiFi devices: Shelly, Tasmota, ESPHome (all local, no cloud)
  - Cloud: Hue, IKEA, Tuya, Google, Alexa (bridge mode)

### 3.3 Automations
- **Triggers** (what starts the automation):
  - State trigger: entity changes state (from/to/for duration)
  - Numeric state: crosses above/below threshold
  - Time: specific time, time pattern (every N minutes)
  - Sun: sunrise/sunset with offset
  - Zone: device enters/leaves zone
  - MQTT: message on topic
  - Webhook: HTTP POST to HA
  - Device trigger: device-specific (button press, motion detected)
  - Calendar: event start/end
  - Template: Jinja2 expression becomes truthy
  - Tag: NFC tag scanned
  - Persistent notification, Conversation (voice)
- **Conditions** (gate execution):
  - State, Numeric state, Time, Zone, Template, Sun, Device
  - Logical: AND (default), OR, NOT
  - Can be nested for complex logic
- **Actions** (what to do):
  - Service call: `light.turn_on`, `climate.set_temperature`, etc.
  - Delay, Wait for trigger, Wait for template
  - Choose (if/elif/else), Repeat (while/until/count)
  - Variables, Stop, Parallel (run multiple action sequences simultaneously)
  - Fire event, Set state (via template)
- **Modes**: single (default, ignore new triggers while running), restart, queued, parallel
- **Traces**: last 5 execution traces stored for debugging, shows each step's evaluation

### 3.4 Scripts, Scenes, Helpers
- **Scripts**: reusable action sequences, callable as services, support fields (parameters)
- **Scenes**: snapshot of entity states, restore all at once (e.g., "Movie Night" dims lights, closes blinds, sets TV input)
- **Helpers** (input entities):
  - `input_boolean`: virtual switch
  - `input_number`: slider/box
  - `input_select`: dropdown
  - `input_text`: text field
  - `input_datetime`: date/time picker
  - `input_button`: trigger-only
  - `timer`: countdown/count-up
  - `counter`: increment/decrement
  - `schedule`: weekly schedule blocks
  - Template sensors/binary sensors: derived entities from Jinja2

### 3.5 Templates (Jinja2)
- **Syntax**: `{{ state_attr('light.living_room', 'brightness') }}`, `{% if ... %}`, `{% for ... %}`
- **Key functions**:
  - `states('sensor.temperature')` — entity state value
  - `state_attr(entity_id, attr)` — attribute value
  - `is_state(entity_id, 'on')` — boolean check
  - `now()`, `utcnow()`, `as_timestamp()`, `as_datetime()` — time functions
  - `distance()`, `closest()` — proximity
  - `expand('group.lights')` — expand group to entity list
  - `area_entities('Living Room')` — all entities in area
  - `device_entities(device_id)` — all entities for device
  - `integration_entities('mqtt')` — all entities from integration
- **Filters**: `| float`, `| int`, `| round(1)`, `| default(0)`, `| timestamp_custom('%H:%M')`, `| regex_search`, `| to_json`, `| from_json`
- **Namespace**: `{% set ns = namespace(total=0) %}` for mutable variables in loops

### 3.6 Custom Components & HACS
- **Custom components**: Python packages in `config/custom_components/`, same API as built-in integrations
- **HACS** (Home Assistant Community Store): manages custom integrations, frontend cards, themes, automations
  - Installed as integration, uses GitHub repos as source
  - Popular: adaptive_lighting, browser_mod, spotcast, thermal_comfort, waste_collection_schedule
- **Frontend**: Lovelace dashboard, YAML or UI editor, custom cards via HACS (mushroom, bubble-card, mini-graph-card, apexcharts-card, layout-card, auto-entities)
- **Custom card development**: LitElement/Lit web components, loaded as JS modules

### 3.7 Energy Dashboard
- **Grid consumption/return**: from smart meter (P1 port, Shelly EM, Emporia Vue, Sense)
- **Solar production**: inverter integration (Enphase, SolarEdge, Fronius, SMA, Huawei)
- **Battery**: charge/discharge state, SoC
- **Individual device consumption**: per-device energy tracking (smart plugs with metering)
- **Gas/Water**: pulse counter or utility meter integration
- **Cost tracking**: energy price entity (fixed or dynamic tariff from Nordpool, Amber, Octopus, etc.)
- **Statistics**: long-term statistics (hourly/daily/monthly), separate from short-term state history

### 3.8 Voice Assistants
- **Assist**: HA's native voice pipeline
  - STT: Whisper (local via Piper add-on, or OpenAI Whisper API)
  - NLU: built-in intent matching + conversation agent (can use LLM: OpenAI, local Llama via Ollama)
  - TTS: Piper (local, fast, multiple voices/languages), Google, Amazon
- **Wyoming protocol**: standard for connecting voice satellite hardware (ESP32-S3-BOX, Atom Echo, RPi + ReSpeaker)
- **Hardware**: $13 Atom Echo satellite → HA Assist pipeline → full local voice control
- **Expose entities**: control which entities are visible to voice assistants
- **Intent scripts**: custom voice commands mapped to scripts/automations

---

## 4. ESPHome

### 4.1 Architecture & YAML Config
- **Declarative YAML**: describe desired device behavior, ESPHome generates C++ → PlatformIO → firmware binary
- **Supported platforms**: ESP8266, ESP32 (S2/S3/C3/C6/H2), RP2040, BK72xx (Beken/LibreTuya), RTL87xx (Realtek)
- **Core config**:
  ```yaml
  esphome:
    name: living-room-sensor
    friendly_name: Living Room Sensor
    platform: ESP32
    board: esp32dev

  wifi:
    ssid: !secret wifi_ssid
    password: !secret wifi_password
    ap:  # fallback hotspot
      ssid: "Sensor-Fallback"

  api:
    encryption:
      key: !secret api_key

  ota:
    platform: esphome
    password: !secret ota_password

  logger:
    level: DEBUG
  ```
- **Secrets**: `!secret` references to `secrets.yaml`, never hardcode credentials

### 4.2 Sensors
- **Temperature/Humidity**: DHT22, BME280/680, SHT3x, AHT20, Dallas DS18B20 (1-Wire)
- **Air quality**: SDS011/SDS018 (PM2.5), SEN55 (PM/VOC/NOx/RH/T), MH-Z19 (CO2 NDIR), SGP30/40 (VOC), CCS811
- **Light**: BH1750, TSL2561, VEML7700 (lux), VEML6075 (UV)
- **Distance**: VL53L0X/VL53L1X (ToF laser), HC-SR04 (ultrasonic), LD2410/LD2450 (mmWave presence)
- **Power**: HLW8012 (Sonoff POW), CSE7766, BL0937, ATM90E32 (split-phase), CT clamp + ADC
- **ADC**: analog sensors via built-in ADC, ADS1115 (16-bit I2C ADC) for precision
- **Pulse counter**: water meter, gas meter, energy meter pulse output
- **Binary sensors**: GPIO, touch (ESP32 capacitive), template, BLE presence

### 4.3 Actuators & Output
- **Switch**: GPIO relay, template, UART command
- **Light**:
  - Monochromatic (single PWM), RGBW, RGBWW, RGBCT
  - Addressable: WS2812B (NeoPixel), SK6812, APA102, WS2801 via FastLED/NeoPixelBus
  - Effects: pulse, rainbow, color wipe, strobe, addressable effects, lambda-based custom effects
- **Fan**: speed, oscillation, direction
- **Cover**: position, tilt (motorized blinds/curtains via relay + timing or encoder feedback)
- **Climate**: thermostat (PID or bang-bang), IR-based AC control via remote_transmitter
- **Servo**: via ledc PWM output
- **Stepper motor**: A4988, ULN2003, TMC2209 drivers

### 4.4 Lambda Functions
- **Inline C++** in YAML for custom logic:
  ```yaml
  sensor:
    - platform: template
      name: "Comfort Index"
      lambda: |-
        float temp = id(temperature).state;
        float hum = id(humidity).state;
        return (temp + 0.5 * hum) / 2.0;
      update_interval: 60s
  ```
- **Access**: `id(entity)` to reference other components, `App.get_name()`, ESP-IDF/Arduino APIs
- **Global variables**: `globals:` section for persistent state across reboots (RTC memory or flash)

### 4.5 Advanced Features
- **OTA updates**: over WiFi from ESPHome dashboard or HA, with safe-mode fallback boot
- **Deep sleep**: ESP32/ESP8266 deep sleep with configurable wake sources (timer, GPIO, touch, ULP)
  - Run duration → deep sleep duration cycle, optimized for battery operation
  - Wake causes reported as binary sensor
- **Bluetooth proxy**: ESP32 as BLE proxy for Home Assistant (Shelly BLU, Xiaomi sensors, iBeacon)
  - Active (connects to devices) or passive (advertisements only)
- **Custom components**: C++ classes inheriting from `Component`, `PollingComponent`, `Sensor`, etc.
  - Placed in `esphome/custom_components/` or inline via `external_components`
- **External components**: load from GitHub repos or local directories
- **UART/I2C/SPI**: full bus configuration for custom hardware interfacing
- **CAN bus**: ESP32 TWAI (Two-Wire Automotive Interface) for vehicle/industrial integration
- **Improv WiFi**: BLE-based WiFi provisioning (no hardcoded credentials)
- **Packages**: YAML inheritance/includes for shared configs across multiple devices

---

## 5. WLED

### 5.1 Core Concepts
- **Firmware** for ESP8266/ESP32 dedicated to addressable LED control
- **Segments**: divide LED strip into independent sections, each with own effect/color/brightness
  - Segment grouping: repeat pattern every N LEDs
  - Segment spacing: skip every N LEDs
  - Segment bounds: start/stop pixel indices, can overlap
- **Presets**: saved combinations of segments + effects + colors, numbered 1-250
  - Preset cycling: automatic rotation through preset list
  - Default preset (boot): set preset 0 or use boot preset setting
- **Effects**: 180+ built-in effects (solid, breath, rainbow, fire, meteor, rain, aurora, twinkle, palette-based, noise-based, 2D effects)
- **Palettes**: 50+ built-in color palettes, custom palettes (up to 10), palette blending
- **2D matrix**: XY mapping for LED panels/matrices, serpentine layout, 2D effects (game of life, metaballs, plasma, etc.)

### 5.2 Protocols & Integration
- **DMX/Art-Net**: receive Art-Net (UDP 6454) or E1.31 (sACN) for professional lighting control
  - Map universe(s) to LED segments
  - DMX offset, multi-universe spanning for large installations
- **Sound reactive**:
  - WLED-SR fork (now merged into main): microphone input (analog/I2S/line-in) for audio-reactive effects
  - FFT analysis, frequency bands, volume-based triggering
  - I2S digital mic (INMP441, ICS-43434) preferred over analog MAX9814
  - Audio sync: UDP broadcast from one WLED instance to others for synchronized effects
- **Usermods**: compiled extensions — Rotary Encoder, PIR sensor, Temperature, Battery, Auto Save, Multi-relay, 4-line display
- **API**: HTTP JSON API (`/json/state`, `/json/info`), WebSocket, MQTT, Alexa emulation (Hue), Blynk
- **Sync**: UDP real-time sync between multiple WLED instances (same effects across multiple controllers)
- **Home Assistant**: native WLED integration (auto-discovery via mDNS), per-segment control, effect/palette selection, preset activation

### 5.3 Hardware Recommendations
- **Controllers**: ESP32 (preferred — dual core, more RAM for 2D/sound), ESP32-S3 (USB, more GPIO), QuinLED-Dig-Uno/Quad, DigUno32-ETH (Ethernet)
- **LED types**: WS2812B (5V, most common), SK6812 (RGBW), WS2815 (12V, backup data), APA102/SK9822 (SPI, high refresh, best for POV)
- **Level shifter**: critical for reliable data signal (3.3V→5V), SN74HCT125 or 74AHCT125
- **Power**: 60 mA per LED at full white (WS2812B), power injection every 100-150 LEDs, fused appropriately

---

## 6. Lighting (Professional)

### 6.1 DMX512
- **EIA-485** (RS-485) physical layer, 250 kbps, daisy-chain topology
- **512 channels** per universe, each 8-bit (0-255)
- **Channel assignment**: fixture start address, e.g., RGB fixture = 3 channels, RGBW = 4, moving head = 16+
- **Refresh rate**: ~44 Hz for full 512 channels (11-bit slot: 1 start + 8 data + 2 stop = 44 us per slot)
- **RDM** (Remote Device Management, E1.20): bidirectional extension, discover/configure fixtures over DMX cable
- **Limitations**: unidirectional (unless RDM), 512 channels per universe, no error correction, galvanic isolation recommended

### 6.2 sACN (E1.31) / Streaming ACN
- **ANSI E1.31**: DMX over Ethernet (UDP multicast), 63,999 universes
- **Multicast**: 239.255.x.x (universe mapped to IP), efficient for large installations
- **Priority levels**: 0-200, higher priority wins per-slot, enables backup/override sources
- **Synchronization**: E1.31 sync universe ensures all receivers update simultaneously
- **Typical use**: LED pixel mapping (thousands of pixels), architectural lighting, xLights/Vixen for Christmas shows

### 6.3 Art-Net
- **UDP port 6454**, up to 32,768 universes (Art-Net 4)
- **Broadcast or unicast**: subnet/universe/net addressing
- **ArtPoll/ArtPollReply**: node discovery
- **Art-Net 4**: OEM-specific features, RDM over Art-Net (ArtRDM)
- **vs sACN**: Art-Net is proprietary (but free to implement), sACN is ANSI standard; sACN has priority system, Art-Net has merge modes (HTP/LTP)

### 6.4 DALI-2 (Detailed)
- **Manchester encoding**, 1200 baud, 2-wire bus (polarity independent)
- **Power supply**: DALI bus PS (typ. 16V, 250 mA max), powers bus communication (not LED drivers)
- **Forward frame**: 16-bit (8-bit address + 8-bit command) or 24-bit (DT8 extended)
- **Backward frame**: 8-bit response from addressed device
- **Application controllers**: multi-master capable in DALI-2, priority-based arbitration
- **Input devices** (DALI-2 Part 301-304): push buttons, occupancy sensors, light sensors — all on same bus
- **Event-based**: push-button → event message → application controller → command to drivers
- **Diagnostics**: query lamp failure, LED module power, thermal status, operating hours, energy — via device type-specific commands

### 6.5 LED Driver Design
- **Constant Current (CC)**: required for LED arrays, typical: 350 mA, 700 mA, 1050 mA, 1400 mA
  - Buck/boost/buck-boost topologies
  - Efficiency: >90% for quality drivers
  - Dimming: PWM (1-10 kHz, may cause flicker at low freq), analog (0-10V or DALI), phase-cut (leading/trailing edge — TRIAC compatibility)
  - Flicker: IEEE 1789 standard, < 8% modulation at 100 Hz recommended, DALI/PWM at >1 kHz preferred
- **Constant Voltage (CV)**: 12V or 24V for LED strips (strip has onboard current-limiting resistors)
  - 24V preferred: lower current = thinner wires, longer runs before voltage drop
  - Power injection: every 5m for typical 60 LED/m strips to maintain uniform brightness
- **Dimming curves**: linear, logarithmic (perceived linear), S-curve, DALI standard curve (logarithmic, 0.1% minimum)
- **Zhaga connectors**: standardized LED module/driver interface (Book 18 for drivers, Book 11/12 for modules)
  - Zhaga-D4i: smart driver connector with DALI-2, power metering, sensor port, NFC for configuration

### 6.6 Color Science for Lighting
- **CRI** (Color Rendering Index): Ra (average of R1-R8), max 100, >90 required for residential quality, >95 for art/retail
  - Limitation: only 8 test color samples, biased toward pastels
- **TM-30** (IES): modern color rendering metric
  - **Rf** (fidelity): similar to CRI but 99 color samples, more accurate
  - **Rg** (gamut): >100 = colors appear more saturated, <100 = less saturated
  - Color vector graphic: shows which hues are shifted and in which direction
- **CCT** (Correlated Color Temperature): 2700K (warm) → 4000K (neutral) → 5000K (daylight) → 6500K (cool)
- **Duv**: distance from Planckian locus, positive = green tint, negative = magenta. |Duv| < 0.003 is excellent
- **Tunable White**: 2-channel (warm + cool) LED mixing, 2700-6500K range, requires driver with 2 CC channels or DALI DT8
- **RGBW/RGBWW**: full color mixing, dedicated white channel for better CRI at neutral tones
- **Circadian lighting / Human-Centric Lighting**:
  - Melanopic EDI (Equivalent Daylight Illuminance): IEC standard, measures non-visual light impact
  - Morning: high CCT (5000K+), high melanopic ratio to suppress melatonin
  - Evening: low CCT (2700K-), dim, minimal blue content
  - WELL Building Standard V2: requires circadian lighting plan in certified spaces (L03 Circadian Lighting Design)
  - Integration: Home Assistant + adaptive_lighting custom component → auto-adjusts CCT/brightness by time of day

### 6.7 Thermal Design
- **LED thermal management**: critical for lifetime and color stability
- **Aluminium extrusion profiles**: heat sink for LED strips, surface-mount or recessed
  - Thermal resistance: profile Rth (K/W) × power dissipated = temperature rise above ambient
  - Rule of thumb: >2 cm wide profile for >15W/m LED strips
- **Junction temperature**: LED Tj max typically 120-150C, derate above 85C ambient
  - Every 10C above rated Tj halves LED lifetime (Arrhenius approximation)
- **Thermal interface**: thermal paste/pad between LED PCB (MCPCB — metal core PCB) and heat sink
- **Forced convection**: fans for high-power architectural/stage fixtures, rarely needed for residential LED strips

---

## 7. Audio/Video

### 7.1 HDMI-CEC (Consumer Electronics Control)
- **Single-wire protocol** on HDMI pin 13, 400 bps
- **Capabilities**: One Touch Play (auto-switch input), System Standby, Routing Control, Volume passthrough to AVR
- **Vendor names**: SimpLink (LG), Anynet+ (Samsung), Bravia Sync (Sony), VIERA Link (Panasonic)
- **Limitations**: buggy cross-vendor, incomplete implementations, timeout issues
- **HA integration**: HDMI-CEC add-on (requires USB-CEC adapter: Pulse-Eight), can send/receive CEC commands, trigger automations on TV on/off

### 7.2 ARC / eARC
- **ARC** (Audio Return Channel): HDMI 1.4+, up to 5.1 compressed (DD/DTS) over standard HDMI cable
- **eARC** (Enhanced ARC): HDMI 2.1, supports:
  - Uncompressed 7.1 PCM (up to 192 kHz/24-bit)
  - Dolby TrueHD, DTS-HD MA, Dolby Atmos (TrueHD-based)
  - Lip sync correction
  - Requires HDMI 2.1 cable (48 Gbps Ultra High Speed)
- **Setup**: TV eARC port → soundbar/AVR eARC input, TV passes audio from all HDMI inputs and internal apps

### 7.3 Multi-Room Audio
- **Sonos**: proprietary mesh (WiFi + SonosNet 2.4 GHz), grouped playback, Trueplay room correction, supports AirPlay 2
- **AirPlay 2**: Apple protocol, multi-room sync, available on Sonos, HomePod, many AVRs
- **Chromecast (Google Cast)**: WiFi-based, multi-room groups via Google Home, available on speakers + Chromecast devices
- **Squeezebox/LMS**: Logitech Media Server, open-source, ESP32-based players (SqueezeESP32), bit-perfect, excellent HA integration
- **Snapcast**: open-source synchronous multi-room audio, server/client architecture, ~microsecond sync, works with MPD/Mopidy/LMS
- **HA integration**: media_player entities for all platforms, HA script can group/ungroup, set volumes, play TTS announcements to specific rooms

### 7.4 Video Distribution
- **HDMI over IP**:
  - H.264/H.265 encoders/decoders: 1080p/4K streams over gigabit Ethernet, multicast (1-to-many)
  - Manufacturers: Just Add Power, Binary, SnapAV/WyreStorm
  - Latency: 16-100ms depending on encoding, acceptable for most non-gaming
- **HDBaseT**: Cat6/6A up to 100m, uncompressed 4K60, PoH (Power over HDBaseT), IR/RS-232 passthrough
- **Matrix switches**: HDMI matrix (e.g., 8x8) for distributing any source to any display
  - With downscaling: 4K source to 1080p display
  - Audio de-embedding: extract audio for separate zone amplifier
- **Home Assistant**: can control matrix switches via RS-232/IP, automation-triggered source switching

---

## 8. Security Systems

### 8.1 IP Cameras
- **ONVIF**: open standard for IP camera interoperability
  - Profile S: streaming (H.264/H.265, RTSP)
  - Profile T: advanced streaming (H.265, imaging settings, metadata)
  - Profile G: recording, storage, replay
  - Profile M: metadata, analytics, classification
- **RTSP** (Real-Time Streaming Protocol): `rtsp://camera:554/stream1`, TCP/UDP, H.264/H.265 streams
- **RTMP**: for streaming to services, less common for local viewing
- **Codec selection**:
  - H.264: universal compatibility, moderate bandwidth (4-8 Mbps for 1080p)
  - H.265: 50% bandwidth reduction, requires hardware decode support
  - H.265+/Smart codec: I-frame optimization, further reduces bandwidth/storage for surveillance
- **Resolution**: 2MP (1080p), 4MP (1440p), 5MP (2560x1920), 4K/8MP — diminishing returns above 4MP for most residential
- **PoE cameras**: single Cat6 cable for power + data, simplifies installation enormously

### 8.2 NVR / Video Management
- **Frigate** (open-source):
  - Real-time object detection on camera streams
  - Hardware acceleration: Coral TPU (USB/PCIe/M.2), NVIDIA GPU, Intel iGPU (VAAPI), Raspberry Pi (V4L2)
  - Features: zones, masks, motion detection → object detection pipeline (saves CPU), snapshots, clips, 24/7 recording
  - Event-based: fires MQTT events / HA events on detection, enables automations (person detected → turn on lights)
  - go2rtc: built-in RTSP relay/proxy, WebRTC for low-latency viewing
  - Storage: continuous recording (low-res detect + high-res record), event clips, configurable retention
- **Scrypted** (alternative):
  - HomeKit Secure Video integration (records to iCloud, on-device detection)
  - Plugin architecture, ONVIF/RTSP support, Coral TPU plugin
  - Good for Apple-centric homes
- **Storage calculation**: 1080p H.265 @ 2 Mbps = ~21 GB/day per camera. 8 cameras × 30 days = ~5 TB

### 8.3 Object Detection & AI
- **YOLO** (You Only Look Once):
  - YOLOv8/v9/v10: real-time object detection, person/car/animal classification
  - TensorRT optimization for NVIDIA GPUs, ~100+ FPS on modern GPU
  - Custom training: fine-tune on your specific camera angles/objects for better accuracy
- **Google Coral TPU**:
  - Edge TPU: 4 TOPS, dedicated ML accelerator
  - Form factors: USB Accelerator, M.2 (A+E or B+M key), PCIe (single/dual)
  - Supports TFLite models (SSD MobileNet, EfficientDet)
  - Inference: ~10ms per frame, multiple cameras per TPU
  - Frigate recommended: USB Coral handles 4-6 cameras comfortably
- **Facial recognition**:
  - CompreFace: open-source face recognition API (Docker), REST API
  - Double Take: HA-integrated, connects Frigate + CompreFace/DeepStack/CodeProject.AI
  - Privacy considerations: local-only processing essential, no cloud upload
- **License plate recognition (LPR/ANPR)**:
  - CodeProject.AI, Plate Recognizer (cloud/local), OpenALPR
  - IR camera recommended for night visibility

### 8.4 Access Control
- **Smart locks**:
  - BLE: August, Yale, Schlage (phone proximity unlock)
  - Thread/Matter: Yale, Schlage (future-proof, local, multi-admin)
  - WiFi: Nuki, direct HA integration
  - Z-Wave: Schlage BE469, Yale YRD256 (S2 Access Control security class)
  - Zigbee: Yale (some models), less common
- **RFID/NFC**:
  - 13.56 MHz (MIFARE/DESFire): keycards, fobs
  - ESP32 + RC522/PN532: DIY reader, integration via ESPHome
  - HA tag scanning: NFC tags trigger automations
- **Fingerprint**:
  - R503/R307 capacitive sensor + ESP32 via ESPHome
  - Match-on-sensor: stores templates locally (better security than host-matching)
- **Video doorbell**: Reolink, Amcrest (local RTSP), UniFi Protect (closed ecosystem), Ring/Nest (cloud-dependent)

### 8.5 Alarm Panels
- **Traditional**: DSC, Honeywell Vista, Paradox — RS-232/IP interface to HA via Envisalink or ser2net
- **Hybrid**: Konnected.io — converts wired alarm zones to WiFi/ESP-based sensors for HA
- **HA Alarm panel**: `alarm_control_panel` entity, states: armed_home/armed_away/armed_night/disarmed/triggered/pending
  - Automations: arm on departure (presence detection), arm_night on bedtime, trigger → siren + notification + camera snapshot
- **Alarmo** (HACS custom integration): full alarm panel with HA entities, zones, delays, MQTT, notification integration

---

## 9. Power & Energy

### 9.1 Energy Monitoring
- **CT (Current Transformer) clamps**: non-invasive, clip around conductor
  - Split-core: easy install without disconnecting, typical: SCT-013 (30A/50A/100A)
  - Accuracy: 1-2% typical for consumer-grade
  - Paired with ADC: Shelly EM, Emporia Vue, IoTaWatt, CircuitSetup (ESP32-based)
- **Shelly EM/3EM**: WiFi, 2/3 channels, CT clamp input, local API, HA integration, 1% accuracy
- **Emporia Vue**: 16-circuit monitoring, WiFi, cloud + local API (hacked), good whole-home overview
- **IoTaWatt**: open-source, ESP8266, 14 CT inputs, local web server, direct HA integration, 0.5% accuracy
- **Smart meter interfaces**: P1 port (Netherlands, Belgium), DSMR protocol, ESPHome or dedicated reader

### 9.2 Smart Panels
- **Span Panel**: smart electrical panel, per-circuit monitoring + control
  - 32 circuits, 400A service
  - Per-circuit on/off relay (for load management)
  - Energy monitoring per circuit, solar/battery integration
  - Load prioritization during outage (battery backup)
  - HA integration via local API
- **Leviton Smart Load Center**: per-circuit monitoring (no switching), AFCI/GFCI breakers with smart features
- **Lumin**: smart panel add-on for backup power management

### 9.3 Solar & Battery
- **Inverter integration**:
  - SolarEdge: Modbus TCP, SetApp, HA integration (local or cloud)
  - Enphase: local API (Envoy-S metered), HA Enphase Envoy integration
  - Fronius: SolarAPI (local HTTP JSON), Modbus
  - Huawei: Modbus TCP (FusionSolar), iSolarCloud
  - SMA: Modbus, SunnyPortal
  - GoodWe: UDP local discovery, SEMS portal
- **Battery systems**:
  - Tesla Powerwall: local API (gateway), HA Tesla Powerwall integration
  - Enphase IQ Battery: via Envoy
  - BYD Battery-Box, LG RESU: typically via hybrid inverter Modbus
  - DIY: LiFePO4 cells + BMS (JK BMS with BLE → ESPHome)
- **Self-consumption optimization**: HA automations shift loads to solar excess hours
  - Excess solar → EV charging, hot water, battery
  - Time-of-use tariff optimization: charge battery at off-peak, discharge at peak

### 9.4 EV Charging
- **OCPP** (Open Charge Point Protocol): standard for charger↔management communication
  - OCPP 1.6 (JSON/SOAP): widely implemented, basic features
  - OCPP 2.0.1: device management, security profiles, smart charging, ISO 15118 (Plug & Charge)
- **Smart charging**:
  - Load balancing: limit total site power (prevent main breaker trip)
  - Solar surplus charging: match charge rate to solar excess (requires dynamic adjustment)
  - Scheduled charging: charge during off-peak tariff hours
- **Charger hardware (HA-compatible)**:
  - OpenEVSE: open-source, ESP32/WiFi, MQTT, energy monitoring, solar divert mode
  - go-e Charger: local HTTP API, excellent HA integration
  - Wallbox Pulsar Plus: WiFi, HA integration, OCPP
  - Easee: cloud-based but HA integration via API
- **HA integration**: `number` entity for current limit, `sensor` for energy/power, automations for solar surplus charging

### 9.5 Load Management
- **Demand response**: shed non-critical loads when grid demand peaks
- **Priority-based**: hot water heater > EV charger > pool pump > battery charging (adjustable)
- **Phase balancing**: for 3-phase systems, distribute loads to minimize phase imbalance
- **HA automations**: monitor total power (CT clamps) → if exceeding threshold → reduce EV charging current or turn off deferrable loads

---

## 10. HVAC

### 10.1 VRF (Variable Refrigerant Flow)
- **System**: outdoor unit(s) + multiple indoor units, variable speed compressor(s)
- **Brands**: Daikin VRV, Mitsubishi City Multi, LG Multi V, Samsung DVM, Toshiba, Hitachi
- **Heat recovery**: 3-pipe systems can simultaneously heat some zones and cool others
- **Controls**: proprietary BMS (Daikin BRC/DCS, Mitsubishi MELCloud), integration via:
  - Modbus RTU/TCP (BACnet gateway)
  - WiFi adapter → cloud API → HA integration (MELCloud, Daikin, SmartThings)
  - IR blaster: ESPHome + IR LED for AC remote emulation (broadlink, Switchbot)
  - P1/P2 bus: direct protocol interface (Daikin P1/P2 via ESPHome custom component)
- **COP** (Coefficient of Performance): 3.0-6.0 typical, meaning 1 kW electricity → 3-6 kW heating/cooling

### 10.2 Heat Pumps
- **Air-source (ASHP)**: most common residential, COP 2.5-5.0, works to -25C (modern cold-climate models)
- **Ground-source (GSHP)**: higher COP (3.5-5.5), requires ground loop/borehole, expensive install
- **Water-source**: uses lake/river/well water, high efficiency
- **Refrigerant cycle**: evaporator → compressor → condenser → expansion valve, reversible for heat/cool
- **Defrost cycle**: ASHP reverses periodically in cold weather to melt outdoor coil ice
- **Modulating/Inverter**: variable speed compressor matches load precisely, avoids on/off cycling
- **Integration**: CTA-2045 (US smart grid standard), SG Ready (EU 2-pin interface), Modbus, proprietary WiFi
- **HA**: climate entity, set temperature, mode (heat/cool/auto/off), fan speed, swing, compressor state

### 10.3 ERV / HRV (Energy/Heat Recovery Ventilation)
- **HRV**: heat recovery only (sensible heat), paper/aluminum core, 70-90% efficiency
- **ERV**: heat + moisture recovery (sensible + latent), enthalpy wheel or membrane, 60-85% total efficiency
- **Selection**: ERV for humid climates (retains moisture balance), HRV for cold/dry climates
- **Airflow**: balanced supply + exhaust, 0.35 ACH per ASHRAE 62.2, ducted to bedrooms and living areas, exhaust from kitchens/bathrooms
- **Boost mode**: high-speed ventilation triggered by CO2 sensor, humidity sensor, or occupancy
- **Bypass**: summer free-cooling — bypass heat exchanger when outdoor temp is comfortable
- **Integration**: simple relay (low/high/off), Modbus (Zehnder, Brink, Systemair), WiFi (Panasonic, Mitsubishi Lossnay)

### 10.4 Thermostat Protocols
- **24V HVAC**: standard US residential — R (24V), G (fan), Y (cool), W (heat), C (common), O/B (heat pump reversing valve)
- **OpenTherm**: 2-wire digital protocol, modulating boiler control (set exact water temperature), widely used in EU
  - ESP32 + OpenTherm adapter → ESPHome custom component → HA
- **KNX**: for commercial/luxury, directly controls actuators (valve, damper) via bus
- **BACnet**: commercial BMS, thermostat as BACnet device with analog value objects
- **Modbus**: industrial, many VRF controllers expose Modbus RTU (RS-485) or TCP

### 10.5 Indoor Air Quality (IAQ)
- **CO2 monitoring**:
  - NDIR sensors: SCD40/SCD41 (Sensirion, I2C, accurate), MH-Z19B (UART, cheap but requires calibration)
  - Target: <800 ppm occupied rooms, >1000 ppm = poor ventilation indicator
  - ASHRAE 62.1: ventilation based on occupancy + floor area, CO2 as demand-controlled ventilation (DCV) proxy
- **PM2.5 / PM10**:
  - Laser scattering: SDS011, PMS5003/7003 (Plantower), SEN55 (Sensirion all-in-one)
  - WHO guideline: PM2.5 annual <5 ug/m3, 24-hour <15 ug/m3
  - HA: air_quality entity or individual sensors, trigger ventilation/purifier based on levels
- **VOC (Volatile Organic Compounds)**:
  - MOx sensors: SGP30 (eCO2 + TVOC), SGP40 (VOC Index), BME680/688 (gas resistance)
  - VOC Index (Sensirion algorithm): 1-500 scale, 100 = average, >200 = poor
- **Humidity control**:
  - Target: 40-60% RH for health + building durability
  - Below 30%: dry air, respiratory issues, static electricity
  - Above 60%: mold risk, dust mites
  - Dehumidification: AC dehumidify mode, standalone dehumidifier (smart plug control based on humidity sensor)
  - Humidification: whole-home bypass/fan humidifier, steam humidifier, smart control via HA
- **Radon**: requires continuous monitoring (Airthings Wave, RadonEye), HA integration for alerts
- **Formaldehyde**: SFA30 sensor (Sensirion), especially important in new construction/renovation

---

## 11. Sensors (Detailed)

### 11.1 Presence Detection

#### PIR (Passive Infrared)
- **Principle**: pyroelectric sensor detects change in IR radiation (moving warm body vs. background)
- **Strengths**: cheap ($2-5), low power, binary output, good for motion detection
- **Weaknesses**: requires movement (misses stationary persons), affected by sunlight, pets, HVAC drafts
- **Typical**: HC-SR501 (adjustable sensitivity/delay), AM312 (miniature), Zigbee PIR sensors (Aqara, Sonoff)
- **Fresnel lens**: segments detection area into zones, wider angle lens = wider but less precise detection

#### mmWave Presence (Radar)
- **Principle**: FMCW (Frequency-Modulated Continuous Wave) radar at 24 GHz or 60 GHz
- **Detects**: breathing, micro-movements — true presence detection even for stationary persons
- **Key modules**:
  - **LD2410** (HiLink): 24 GHz, configurable detection gates (distance zones 0-6m), reports distance + energy per gate
    - LD2410B: BLE configuration
    - LD2410C: smaller form factor
    - ESPHome: native `ld2410` component, configure motion/still sensitivity per gate
  - **LD2450**: 24 GHz, multi-target tracking (up to 3 targets), reports X/Y/speed per target
    - Use case: room occupancy counting, not just presence
    - ESPHome: `ld2450` component
  - **LD2412**: long range (up to 12m), similar to LD2410 but extended
  - **DFRobot SEN0395**: 24 GHz, I2C/UART, commercial-grade
  - **Aqara FP2**: 60 GHz mmWave, Zigbee, zone-based presence, multiple targets, Aqara app configuration
- **Zone configuration**: divide room into detection zones, different sensitivity per zone
- **Combination approach**: PIR for fast motion trigger + mmWave for continued presence — best reliability

### 11.2 Environmental Sensors
- **Lux**: BH1750 (I2C, 1-65535 lux), VEML7700 (I2C, 0-120K lux, high dynamic range), TSL2561 (I2C, IR + visible)
  - Use: auto-dim lights based on natural light, close blinds when sun hits room
- **UV index**: VEML6075 (UVA/UVB), LTR390 (ambient light + UV)
- **Soil moisture**: capacitive (corrosion-resistant, preferred) vs. resistive (cheap but corrodes)
  - ESPHome: ADC input + calibration (dry value → wet value mapping)
- **Water leak**: simple conductivity sensor (two probes), Zigbee leak sensors (Aqara, Third Reality)
  - Critical: place near water heater, washing machine, sinks, basement
  - HA automation: detect leak → close motorized valve → send alert
- **Door/window**:
  - Reed switch: magnet + reed contact, most common, Zigbee sensors (Aqara, Sonoff SNZB-04)
  - Hall effect: semiconductor-based, no mechanical contact, longer life, ESP32 built-in hall sensor
  - Tilt sensor: for garage doors (mercury or ball switch)
- **Vibration**: piezoelectric, accelerometer (MPU6050, ADXL345), for washer/dryer done detection, earthquake alert
- **Weight/Force**: HX711 + load cell (1-200 kg), bed occupancy (FSR under mattress), pet scale, plant weight

### 11.3 Air Quality Sensors (Summary)
| Sensor | Parameters | Interface | Price Range | Notes |
|--------|-----------|-----------|-------------|-------|
| SCD41 | CO2, T, RH | I2C | $30-50 | NDIR, photoacoustic, gold standard |
| SEN55 | PM1/2.5/4/10, VOC, NOx, T, RH | I2C | $35-50 | All-in-one, Sensirion |
| BME680 | T, RH, P, Gas (VOC proxy) | I2C/SPI | $10-15 | Gas resistance, not calibrated VOC |
| PMS5003 | PM1/2.5/10 | UART | $15-25 | Laser scattering, widely used |
| SGP40 | VOC Index | I2C | $8-12 | Relative VOC, needs Sensirion algorithm |
| MH-Z19B | CO2 | UART | $15-25 | NDIR, requires ABC calibration |

---

## 12. Actuators

### 12.1 Motorized Blinds/Curtains
- **Protocols**: Zigbee (Aqara, IKEA FYRTUR, Zemismart), Thread/Matter (Eve MotionBlinds), WiFi (Switchbot), RF433 (Somfy RTS)
- **Motor types**:
  - Tubular motor (roller blinds): fits inside tube, quiet, limit switches
  - Track motor (curtains): ceiling/wall track, belt or chain drive
  - Chain motor (retrofit): replaces manual chain, Aqara Roller Shade E1
- **Position control**: 0-100% via HA `cover` entity, set_position service
- **Tilt control**: for venetian blinds, independent tilt angle
- **Somfy RTS**: proprietary RF433 protocol, ESPHome can emulate transmitter (rflink, custom component)
- **Automation ideas**: close blinds at sunset, open at sunrise, close south-facing when sun angle + temperature threshold, close all on "Away" mode

### 12.2 Motorized Valves
- **Ball valve actuator**: 12V/24V motor, rotates ball valve 90 degrees
  - Normally open or normally closed (fail-safe consideration critical)
  - Application: main water shutoff (leak detected → close valve), zone heating control
  - Response time: 3-10 seconds for full travel
- **Zone valves** (HVAC): 24V, spring-return (fail-safe open or closed), used for hydronic heating zones
- **Thermostatic radiator valves (TRV)**: Zigbee (Aqara E1, Sonoff TRVZB, Danfoss Ally), Thread (Eve Thermo), BLE (Xiaomi)
  - HA climate entity, set target temperature, schedule, window-open detection

### 12.3 Smart Locks
- **Deadbolt retrofit**: August (BLE, WiFi bridge), Nuki (BLE, Thread bridge), Yale Assure Lock 2 (multi-protocol)
- **Full replacement**: Schlage Encode Plus (WiFi, HomeKit), Yale Assure Lock SL (Zigbee/Z-Wave)
- **Auto-lock/unlock**: geofence (phone), BLE proximity, NFC tag, fingerprint, keypad code
- **HA integration**: `lock.lock`/`lock.unlock` services, event-based (user X unlocked → personalized welcome scene)
- **Security**: Z-Wave S2 Access Control class (highest), Thread/Matter secure commissioning, BLE encryption (varies by manufacturer)

### 12.4 Relay Modules
- **ESP32 + relay**: 1/2/4/8 channel relay boards, 10A/250VAC typical
- **Shelly**: Shelly 1/1PM (single relay + power monitoring), Shelly 2.5 (dual relay), Shelly Pro (DIN rail, Ethernet)
  - Local HTTP API, MQTT, CoAP, HA native integration
  - Shelly PM Mini: tiny, power monitoring, WiFi
- **Sonoff**: Sonoff Basic/Mini/POWR3 — flashable with Tasmota/ESPHome for local control
- **DIN rail**: Shelly Pro series, Sonoff SPM, for electrical panel installation
- **Safety**: relay rated for load type (resistive vs. inductive), snubber circuit for inductive loads, proper fusing

### 12.5 Servo & Stepper Control
- **Servo**: PWM control (50 Hz, 1-2 ms pulse), SG90 (micro), MG996R (high torque)
  - ESPHome: `servo` component with ledc output
  - Use: vent damper control, camera pan/tilt, physical button pusher (retrofit)
- **Stepper**: 28BYJ-48 (cheap, ULN2003 driver), NEMA17 (A4988/TMC2209 driver)
  - ESPHome: `stepper` component with A4988, ULN2003, or TMC2209
  - Use: motorized blinds (DIY), automated plant watering position, 3D printed mechanisms

---

## 13. Infrastructure

### 13.1 Structured Cabling
- **CAT6**: up to 10 Gbps at 55m, 1 Gbps at 100m, suitable for most residential
- **CAT6A**: 10 Gbps at 100m, shielded (F/UTP or S/FTP), recommended for new construction future-proofing
- **Run topology**: home-run from every outlet to central patch panel (star topology)
- **Best practices**:
  - 2 runs minimum per room (1 data, 1 spare/AP)
  - Conduit for future pulling (flexible conduit in walls, rigid in concrete)
  - Separate from power cables (30 cm parallel, 90-degree crossing)
  - Low-voltage bracket + keystone jacks (no backstab, punch-down only)
  - Test every run (Fluke cable tester)
- **Fiber**: OM3/OM4 (multimode, 10/40/100G short run) or OS2 (single-mode, long run), overkill for most residential but useful for inter-building runs

### 13.2 PoE (Power over Ethernet)
- **802.3af** (PoE): 15.4W per port, 12.95W at device — sufficient for IP cameras, access points, sensors
- **802.3at** (PoE+): 30W per port, 25.5W at device — for PTZ cameras, high-power APs, small displays
- **802.3bt** (PoE++):
  - Type 3: 60W per port — for videophones, multi-radio APs
  - Type 4: 90W per port — for thin clients, LED panels, small TVs
- **PoE switch selection**: total PoE budget matters (sum of all port watts), not just per-port spec
  - Example: 16-port PoE switch with 240W budget → ~15W average per port
- **PoE splitters**: convert PoE to 5V/12V/24V for non-PoE devices (ESP32, LED strips, etc.)
- **PoE injectors**: single-port, add PoE to non-PoE switch port

### 13.3 Network Rack Design
- **Rack size**: 6U-12U wall-mount for residential, 22U-42U floor-standing for enthusiast/commercial
- **Layout (top to bottom)**:
  - Patch panel (CAT6/6A, 24/48 port)
  - PoE switch
  - Router/firewall (pfSense, OPNsense, Ubiquiti, Mikrotik)
  - Server (NAS, Home Assistant, NVR)
  - UPS (bottom, heaviest)
- **Cable management**: 1U horizontal cable managers between patch panel and switch, velcro ties (no zip ties — reusable)
- **Ventilation**: perforated doors, exhaust fan if enclosed, temperature monitoring (ESPHome + DHT22)
- **Labeling**: label both ends of every cable, use systematic numbering (room-port)

### 13.4 UPS (Uninterruptible Power Supply)
- **Line-interactive**: most common residential, AVR (Automatic Voltage Regulation), ~5ms transfer time
- **Online/double-conversion**: zero transfer time, best for sensitive equipment, higher cost/heat
- **Sizing**: calculate total load (VA), multiply by desired runtime
  - Example: NAS (80W) + switch (30W) + HA (15W) + router (20W) = 145W → 600VA UPS ≈ 20-30 min runtime
- **NUT (Network UPS Tools)**: open-source UPS monitoring, HA integration for graceful shutdown automation
- **HA integration**: `sensor.ups_battery_level`, `sensor.ups_status` → automate: on battery → shut down non-essential, send notification

### 13.5 VLANs for IoT Isolation
- **Purpose**: isolate IoT devices from personal devices/NAS/servers, limit blast radius of compromised device
- **Typical VLAN layout**:
  - VLAN 1 (default/management): switches, APs, router admin
  - VLAN 10 (trusted): PCs, phones, tablets
  - VLAN 20 (IoT): smart home devices, ESP32, Zigbee bridge
  - VLAN 30 (cameras): IP cameras, NVR (no internet access)
  - VLAN 40 (guest): guest WiFi
- **Firewall rules**:
  - IoT VLAN: allow established/related, allow mDNS (for HA discovery), allow MQTT to broker, block inter-VLAN unless explicit
  - Camera VLAN: allow to NVR only, block all internet (prevent cloud upload/phone-home)
  - Trusted → IoT: allow (for HA dashboard access)
  - IoT → Trusted: block (prevent IoT device accessing personal files)
- **mDNS reflection**: needed for cross-VLAN discovery (Avahi reflector, Ubiquiti mDNS, igmpproxy)
- **SSID mapping**: WiFi SSID per VLAN ("HomeNet" → VLAN 10, "IoT" → VLAN 20, "Guest" → VLAN 40)

---

## 14. System Design & Standards

### 14.1 CEDIA (Custom Electronic Design and Installation Association)
- **Industry body** for residential technology integrators
- **Certifications**: CEDIA Certified Designer, CEDIA Certified Technician, CEDIA Certified Programmer
- **Design standards**: technical reference documents covering:
  - Network infrastructure design
  - Lighting control design
  - Whole-home audio/video
  - Security and surveillance
  - Climate and energy management
  - Communication and control systems

### 14.2 Seven-Phase Design Process
1. **Discovery / Needs Analysis**: client interview, lifestyle questionnaire, budget discussion, existing infrastructure assessment
2. **Preliminary Design**: system selection, technology recommendations, conceptual diagrams, preliminary budget
3. **Detailed Design / Engineering**:
   - Network topology diagrams
   - Riser diagrams (cable pathways)
   - Equipment rack layouts
   - Electrical coordination (dedicated circuits, low-voltage locations)
   - Lighting plans with control zones
   - Speaker/display placement
   - Control system programming specification
4. **Procurement**: equipment ordering, long-lead items, staging and pre-configuration at warehouse
5. **Installation**:
   - First fix (rough-in): cables, conduit, backboxes, ceiling speaker brackets, in-wall pre-wire
   - Coordination with electrical, HVAC, and builder
   - Second fix: devices, panels, trim, testing
6. **Commissioning**:
   - Full system testing against specification
   - Network verification (cable certification, speed tests, VLAN functionality)
   - Automation testing (every trigger → expected action)
   - Audio calibration (Audyssey/Dirac/Trueplay)
   - Lighting scene programming and adjustment
   - Security system testing (every zone, camera angle, notification)
   - Performance benchmarks documented
7. **Handover & Support**:
   - Client training session (in-person, recorded)
   - Documentation package: as-built drawings, network map, equipment list, login credentials (secured), user guide
   - Maintenance contract: remote monitoring, annual visit, software updates, priority support
   - SLA: response time, coverage hours, included visits

### 14.3 Commissioning Checklist (Key Items)
- Network: cable certification report, speed tests, VLAN isolation verified, DNS resolution, NTP sync
- WiFi: site survey (Ekahau/NetSpot), signal coverage heat map, roaming tests (802.11r/k/v)
- Lighting: all scenes recall correctly, dimming curves smooth, circadian schedule verified, DALI/DMX addressing confirmed
- HVAC: all zones responding, setpoint accuracy within 0.5C, schedule verified, IAQ sensors calibrated
- Security: all zones trigger correctly, camera coverage verified (day/night), recording storage confirmed, notification delivery tested
- Audio: level matching across zones, EQ/room correction applied, source switching verified
- Control: every automation trigger tested, voice commands tested, mobile app verified, WAF (Wife Acceptance Factor) check
- Documentation: IP address spreadsheet, equipment serial numbers, warranty cards, vendor contacts

### 14.4 Maintenance Contracts
- **Tier 1 (Basic)**: remote monitoring, software updates, email support, annual health check
- **Tier 2 (Standard)**: + priority phone support, 2 on-site visits/year, firmware management
- **Tier 3 (Premium)**: + 4-hour response time, proactive monitoring, quarterly visits, hardware replacement coverage
- **Typical pricing**: 8-15% of system value annually (industry standard)
- **Remote monitoring**: HA + WireGuard/Tailscale VPN, Uptime Kuma for service monitoring, automated alerts via Discord/Telegram/push

---

## 15. Edge Computing

### 15.1 Local vs. Cloud Processing
- **Privacy**: all data stays on premises, no cloud dependency, GDPR/privacy compliance
- **Latency**: local processing ~10-50ms vs. cloud ~100-500ms — critical for motion-triggered lights, voice control
- **Reliability**: works during internet outage (critical for security, HVAC, lighting)
- **Cloud advantages**: massive compute (LLM, complex ML), remote access, vendor updates
- **Hybrid approach**: local for real-time control/security, cloud for analytics/voice NLU/remote access

### 15.2 Hardware Accelerators
- **Google Coral TPU**:
  - Edge TPU: 4 TOPS (INT8), 2W, purpose-built for TFLite inference
  - USB: easiest, ~20ms inference, limited by USB bandwidth
  - M.2/PCIe: lower latency (~8ms), higher throughput, multi-model capable (2 TPU on dual PCIe)
  - Best for: object detection (Frigate), classification, pose estimation
  - Models: SSD MobileNet v2 (fast, lower accuracy), EfficientDet (better accuracy, slower)
- **Hailo-8**:
  - 26 TOPS, M.2 form factor, much more capable than Coral
  - Supports complex models (YOLOv8, DETR, SegFormer)
  - Hailo-8L: 13 TOPS, lower power variant for RPi 5 AI Kit
  - Frigate support: emerging, faster than Coral for large models
  - RPi 5 AI Kit: Hailo-8L on RPi 5 M.2 HAT, native Raspberry Pi camera pipeline integration
- **NVIDIA Jetson**:
  - Jetson Nano (472 GFLOPS): legacy, good for learning
  - Jetson Orin Nano (20-40 TOPS): current entry-level, runs YOLOv8 real-time on multiple streams
  - Jetson Orin NX (70-100 TOPS): serious multi-camera NVR + AI
  - Full CUDA/TensorRT stack, runs any ML framework (PyTorch, TF, ONNX)
  - DeepStream SDK: NVIDIA's video analytics pipeline, multi-stream, hardware-accelerated decode→inference→encode
  - Power: 7-25W depending on model and power mode
- **Intel**:
  - iGPU (OpenVINO): Intel NUC/Mini PC with Iris Xe, decent for 2-4 camera inference
  - Movidius Myriad X (NCS2): 1 TOPS, USB stick, deprecated but still used
  - Intel Arc GPU: discrete, full OpenVINO support, good for Frigate VAAPI decode + OpenVINO detect

### 15.3 Edge Software Stacks
- **Frigate + Coral**: gold standard for local NVR + object detection
- **CodeProject.AI**: multi-module AI server (face detection, LPR, object detection), REST API, GPU/CPU
- **Ollama**: local LLM inference (Llama 3, Mistral, etc.) for HA conversation agent
- **Whisper.cpp / Piper**: local STT/TTS for voice assistant pipeline
- **NVIDIA DeepStream**: production video analytics on Jetson
- **OpenCV**: computer vision library, used by many projects for preprocessing
- **TensorFlow Lite / ONNX Runtime**: edge inference runtimes, optimized for ARM/NPU

---

## 16. Key Standards Reference

### 16.1 IEEE 802.15.4
- Low-Rate Wireless Personal Area Networks (LR-WPAN)
- PHY: 2.4 GHz (16 channels, 250 kbps), 868 MHz (1 channel, 20 kbps), 915 MHz (10 channels, 40 kbps)
- MAC: CSMA-CA, beacon-enabled or non-beacon, GTS (Guaranteed Time Slots)
- Foundation for: Zigbee, Thread, 6LoWPAN, WirelessHART, ISA100.11a

### 16.2 CSA Matter Specification
- **Connectivity Standards Alliance** (formerly Zigbee Alliance)
- Current spec: Matter 1.4 (as of early 2026)
- Open-source SDK: `connectedhomeip` on GitHub
- Certification: mandatory for "Works with Matter" branding, via CSA-authorized test labs
- Device type coverage expanding: 1.0 (lights, switches, sensors, locks, HVAC, bridges), 1.1 (robot vacuum, air purifier, smoke/CO alarm), 1.2 (refrigerator, laundry, dishwasher, microwave, oven, energy management), 1.3 (water management, electric vehicle supply equipment), 1.4 (expanded energy, network infrastructure)

### 16.3 WELL Building Standard (v2)
- **IWBI** (International WELL Building Institute) certification
- **Relevant IoT concepts**:
  - **Air (A)**: ventilation monitoring, air filtration, CO2/VOC monitoring, automatic ventilation control
  - **Water (W)**: quality monitoring, leak detection, smart metering
  - **Light (L)**: circadian lighting design (L03), glare control, electric light quality (CRI>90)
  - **Thermal Comfort (T)**: individual thermal control, monitoring and display of conditions
  - **Sound (S)**: background noise limits, sound masking systems
  - **Mind (M)**: biophilic design integration, restorative spaces
- **Smart building synergy**: IoT sensors + HA automations can implement many WELL features automatically

### 16.4 Other Relevant Standards
- **IEC 62386**: DALI-2 standard (complete set of parts covering control gear, control devices, application controllers)
- **ANSI/ASHRAE 62.1/62.2**: ventilation for acceptable indoor air quality (commercial/residential)
- **IEEE 1789**: LED flicker/health, recommended modulation limits per frequency
- **IEC 62443**: industrial cybersecurity, applicable to building automation systems
- **EN 50491**: smart home general requirements (EU)
- **UL 2900**: software cybersecurity for network-connectable products
- **NFPA 72**: fire alarm and signaling code (integration with smart home)
- **IEC 60929 / IEC 62384**: LED driver performance/safety standards

---

## 17. Quick Reference: Protocol Comparison

| Feature | Thread | Zigbee 3.0 | Z-Wave | WiFi | BLE |
|---------|--------|------------|--------|------|-----|
| Frequency | 2.4 GHz | 2.4 GHz | Sub-GHz | 2.4/5/6 GHz | 2.4 GHz |
| Range | 10-30m | 10-30m | 30-100m | 30-50m | 10-30m |
| Mesh | Yes (IP) | Yes | Yes (source-routed) | No | No (BLE Mesh limited) |
| Max nodes | 250+ | ~200 | 232 | ~50 practical | ~7 per piconet |
| Power | Low (SED/SSED) | Low (end device) | Low (FLiRS) | High | Very low |
| IP native | Yes (IPv6) | No | No | Yes | No |
| Matter support | Yes (native) | Via bridge | Via bridge | Yes (native) | Commissioning only |
| Coordinator req. | Border router | Yes (coordinator) | Yes (controller) | Router/AP | No |
| Bandwidth | 250 kbps | 250 kbps | 100 kbps | 100+ Mbps | 1-2 Mbps |

---

## 18. Design Patterns & Best Practices

### 18.1 Reliability
- **Local-first**: all critical automations must work without internet (lighting, HVAC, security)
- **Fallback**: physical switches always work (smart switches, not smart bulbs for primary lighting)
- **Watchdog**: HA + systemd watchdog, ESPHome safe mode, Z-Wave/Zigbee mesh self-healing
- **Backup**: HA snapshots (automated, daily to NAS/cloud), configuration in git (gitops)
- **Redundancy**: dual border routers (Thread), multiple Zigbee routers, dual HA instances (advanced)

### 18.2 Naming Conventions
- **Entity IDs**: `{domain}.{area}_{device}_{function}` — e.g., `light.living_room_ceiling_main`
- **Areas**: match physical rooms, consistent naming across all systems
- **Labels/tags**: use HA labels for cross-cutting concerns (e.g., "circadian", "away-mode", "guest-accessible")
- **Automation naming**: `{trigger_area}_{action}` — e.g., "living_room_motion_lights_on"

### 18.3 Security
- **Network segmentation**: IoT on separate VLAN (see 13.5)
- **Firmware updates**: regular schedule, ESPHome OTA, HA updates, device firmware
- **Credential management**: HA secrets.yaml, no hardcoded passwords, unique passwords per device
- **Access control**: HA user accounts with appropriate permissions, 2FA, Tailscale for remote access (no port forwarding)
- **Camera privacy**: local NVR only (Frigate), no cloud cameras in bedrooms/private areas, physical camera covers where appropriate
- **Audit trail**: HA logbook, persistent event log, security-relevant automations logged

### 18.4 Performance
- **Database optimization**: exclude high-frequency sensors from recorder (e.g., mmWave energy values updating 10x/sec)
- **Template optimization**: avoid complex templates in frequently-evaluated conditions, use trigger-based template sensors
- **Zigbee mesh health**: ensure adequate routers (1 per 6-8 end devices), avoid WiFi channel overlap (Zigbee channel 25 avoids WiFi)
- **Thread mesh**: multiple border routers for coverage and redundancy, monitor via OTBR web interface
- **MQTT optimization**: appropriate QoS per topic, retain for state topics, no retain for commands

---

*This knowledge base covers PhD-level depth across IoT protocols, smart home platforms, professional lighting, HVAC, security, infrastructure design, and industry standards. Apply this knowledge when designing, troubleshooting, or advising on residential and commercial smart building projects.*
