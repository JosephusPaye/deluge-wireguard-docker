docker-compose up -d \
  && docker exec --privileged deluge ip route del default \
  && docker exec --privileged deluge ip route add default via 172.20.0.50 \
  && echo "Deluge container connection status:" \
  && docker exec deluge curl -s https://am.i.mullvad.net/connected \
  && echo "" \
  && echo "Deluge web UI: http://localhost:8112"
