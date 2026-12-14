FROM ghcr.io/jamezrin/lurkloot-cli:latest

LABEL org.opencontainers.image.source="https://github.com/cain27k/lurkloot-falix"

# Use persistent Falix storage
WORKDIR /home/container

# Run as unprivileged user
USER 1000:1000

# Web interface
EXPOSE 8420

# Start Lurkloot
CMD ["serve", "--host", "0.0.0.0", "--config", "/home/container/config.json"]
