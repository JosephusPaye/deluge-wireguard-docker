# Exit on error
set -e

# Start services, route `deluge` container network traffic through wireguard container, test connection
docker-compose up -d \
  && docker exec --privileged deluge ip route del default \
  && docker exec --privileged deluge ip route add default via 172.20.0.50 \
  && docker exec --privileged jackett ip route del default \
  && docker exec --privileged jackett ip route add default via 172.20.0.50 \
  && echo "Awaiting full startup to test connection to Mullvad from deluge and jackett containers" \
  && sleep 5 \
  && echo "Deluge container connection status:" \
  && docker exec deluge curl -s https://am.i.mullvad.net/connected \
  && echo "Jackett container connection status:" \
  && docker exec jackett curl -s https://am.i.mullvad.net/connected \
  && echo "" \
  && echo "Deluge web UI: http://localhost:8112" \
  && echo "Jackett web UI: http://localhost:9117"
