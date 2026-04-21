FROM prosody/prosody:0.12

USER root

# Módulos extra para WebRTC
RUN apt-get update && apt-get install -y \
    lua-sec \
    lua-event \
    mercurial \
    && rm -rf /var/lib/apt/lists/*

# Instalar prosody-modules comunitarios (XEP-0215 external_services, etc.)
RUN hg clone https://hg.prosody.im/prosody-modules/ /opt/prosody-modules

# Copiar config
COPY prosody.cfg.lua /etc/prosody/prosody.cfg.lua

# Script de inicio: crea usuarios y arranca
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

USER prosody
EXPOSE 5222 5223 5269

ENTRYPOINT ["/entrypoint.sh"]