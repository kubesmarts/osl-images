# Emulates the "remote source" layer that OSBS (Cachito) injects into the operator builder image.
# Cekit's local Docker builder does not provide it, but the builder module expects the sources in
# $REMOTE_SOURCE_DIR/app and an environment file in $CACHITO_ENV_FILE.
#
# The resulting image is handed to the Cekit build as a replacement for the builder base image
# (docker build --build-context <base image>=docker-image://<this image>).
ARG BASE
FROM ${BASE}

USER root

COPY remote-source /remote-source

# Cekit renders "COPY $REMOTE_SOURCE $REMOTE_SOURCE_DIR" in the builder stage. OSBS points REMOTE_SOURCE to the
# injected source archive, here it points to the (harmless) modules folder that is always part of the Cekit context.
ENV REMOTE_SOURCE=modules \
    REMOTE_SOURCE_DIR=/remote-source \
    CACHITO_ENV_FILE=/remote-source/cachito.env

RUN : > "${CACHITO_ENV_FILE}"
