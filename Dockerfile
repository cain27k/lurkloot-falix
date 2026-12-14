FROM ghcr.io/jamezrin/lurkloot-cli:latest

LABEL org.opencontainers.image.source="https://github.com/cain27k/lurkloot-falix"

# Run without root privileges
USER 1000:1000

# Lurkloot web interface
EXPOSE 8420

# Start Lurkloot
CMD ["serve", "--host", "0.0.0.0", "--config", "/data/config.json"]
