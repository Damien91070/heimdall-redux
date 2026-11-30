ARG HEIMDALL_IMAGE=lscr.io/linuxserver/heimdall:latest
FROM ${HEIMDALL_IMAGE}
COPY multiweb.css multiweb.js patch.sh sync.php /tmp/multiweb/
COPY LICENSE-Heimdall /usr/share/doc/multiweb/LICENSE-Heimdall
RUN sh /tmp/multiweb/patch.sh && rm -rf /tmp/multiweb
