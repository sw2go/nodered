# 2024-01-09 Initially alpine:3.13   and nodered/node-red:2.2.2-minimal
# 2025-08-15 Update to alpine:3.22.1 and nodered/node-red:4.1.0-22-minimal

FROM alpine:3.22.1 AS base

# install node and entrypoint.sh
COPY entrypoint.sh /entrypoint.sh
RUN apk add --no-cache \
            nodejs \
            npm && \
    mkdir -p /usr/src/node-red /home && \
    adduser -h /usr/src/node-red -D -H node-red -u 1000 && \
    chown -R node-red:node-red /home && \
	chmod +x /entrypoint.sh
	
# install openssh with sshd_config (required by azure ssh shell)
COPY sshd_config   /etc/ssh/sshd_config
RUN apk add --no-cache openssh sudo \
 && echo "root:Docker!" | chpasswd \
 && cd /etc/ssh/ \
 && ssh-keygen -A \
 && echo "node-red ALL=NOPASSWD: /usr/sbin/sshd" > /etc/sudoers.d/node-red \
 && chmod 0440 /etc/sudoers.d/node-red

FROM nodered/node-red:4.1.0-22-minimal AS build

# install node-red stuff and copy settings.js
COPY package.json .
COPY settings.js ./settings-from-image.js
RUN npm install \
        --unsafe-perm --no-update-notifier \ 
        --no-audit --only=production

FROM base as prod

# we want user-data to be in /home (persisted when azure container is down)  
COPY --from=build --chown=node-red:node-red /data/ /home/

WORKDIR /usr/src/node-red

# COPY flows.json  /home/flows.json
# COPY gaggi.json  /home/gaggi.json

COPY --from=build --chown=node-red:node-red /usr/src/node-red/  /usr/src/node-red/

USER node-red

EXPOSE 1880 2222

ENTRYPOINT [ "/entrypoint.sh" ]