## Deluge docker setup

Instructions adapted from https://www.linuxserver.io/blog/routing-docker-host-and-container-traffic-through-wireguard#routing-docker-container-traffic-through-wireguard

- Download a Wireguard config from Mullvad, extract the zip, and copy the `.conf` files to the `./config/` folder
- Choose the config file to use and copy it to use as `./config/wg0.conf`
- Open the `./config/wg0.conf` file and add the following to the `[Interface]` section, to setup the container as a forwarder of network traffic

```conf
PostUp = iptables -t nat -A POSTROUTING -o wg+ -j MASQUERADE
PreDown = iptables -t nat -D POSTROUTING -o wg+ -j MASQUERADE
```
- Start the containers with the up script: `./up.sh` - this will start the containers and setup routing for the deluge container to go through the wireguard container. It will also print the connection status. Consult the guide linked above if it says "You're not connected to Mullvad" or the command times out.

- The deluge webui URL will be printed. Open this in a browser and login with username: admin, password: deluge.

- Setup downloads to go to `/downloads/Deluge/Downloading` and completed downloads to `/downloads/Deluge/Complete`. The `/downloads` folder is a persistent volume that can be accessed from the host.

- Open the Jackett webui and add the indexers to search using "Add indexer" button. The Pirate Bay, BitSearch, etc seem to be a public ones that work.

- Run a torrent search directly from the Jackett web ui using the "Manual search" button. Copy the magnet links in the "Download" column and add to the Deluge web UI to download. The Pirate Bay is one indexer that provides magnet links.

- When done, shut down with `./down.sh`

