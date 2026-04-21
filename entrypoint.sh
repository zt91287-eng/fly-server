#!/bin/bash
set -e

# Crear usuarios de prueba automáticamente al iniciar
prosodyctl register user1 $XMPP_DOMAIN ${USER1_PASS:-testpass1} 2>/dev/null || true
prosodyctl register user2 $XMPP_DOMAIN ${USER2_PASS:-testpass2} 2>/dev/null || true
prosodyctl register user3 $XMPP_DOMAIN ${USER3_PASS:-testpass3} 2>/dev/null || true
prosodyctl register user4 $XMPP_DOMAIN ${USER4_PASS:-testpass4} 2>/dev/null || true
prosodyctl register user5 $XMPP_DOMAIN ${USER5_PASS:-testpass5} 2>/dev/null || true

echo "✓ Usuarios de prueba creados en $XMPP_DOMAIN"

# Iniciar Prosody
exec prosodyctl start --foreground