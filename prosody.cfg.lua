-- ===================================
-- PROSODY para Fly.io + WebRTC
-- ===================================

admins = { "admin@" .. (os.getenv("XMPP_DOMAIN") or "tu-app.fly.dev") }

-- Módulos comunitarios
plugin_paths = { "/opt/prosody-modules" }

modules_enabled = {
    "roster"; "saslauth"; "tls"; "dialback"; "disco";
    "carbons"; "pep"; "private"; "blocklist";
    "vcard4"; "vcard_legacy";
    "register";          -- Crear cuentas (pruebas)
    "mam";               -- Historial mensajes
    "ping"; "time"; "version"; "uptime";
    "external_services"; -- XEP-0215 → STUN/TURN discovery
    "csi_simple";
}

allow_registration = true
registration_invite_only = false

-- TLS: Fly.io gestiona el cert automáticamente via su proxy
-- Para conexiones directas usamos el cert interno
ssl = {
    protocol = "tlsv1_2+";
    ciphers  = "HIGH:!aNULL:!eNULL";
}

-- ===================================
-- XEP-0215: STUN/TURN — tu app Kotlin
-- los descubrirá automáticamente
-- ===================================
external_services = {
    { type="stun", transport="udp", host="stun.l.google.com",  port=19302 },
    { type="stun", transport="udp", host="stun1.l.google.com", port=19302 },
    { type="stun", transport="udp", host="stun2.l.google.com", port=19302 },
    { type="stun", transport="udp", host="stun3.l.google.com", port=19302 },
    { type="stun", transport="udp", host="stun4.l.google.com", port=19302 },
    -- TURN Metered (pon tus credenciales reales)
    { type="turn",  transport="udp", host="relay.metered.ca", port=80,
      username="TU_TURN_USER", password="TU_TURN_PASS" },
    { type="turns", transport="tcp", host="relay.metered.ca", port=443,
      username="TU_TURN_USER", password="TU_TURN_PASS" },
}

-- ===================================
-- VIRTUAL HOST
-- Lee el dominio desde variable de entorno
-- ===================================
local domain = os.getenv("XMPP_DOMAIN") or "tu-app.fly.dev"

VirtualHost (domain)
    enabled = true
    authentication = "internal_hashed"
    archive_expires_after = "1w"

Component ("conference." .. domain) "muc"
    name = "Salas de conferencia"
    restrict_room_creation = false