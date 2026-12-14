FROM ghcr.io/jamezrin/lurkloot-cli:latest

LABEL org.opencontainers.image.source="https://github.com/cain27k/lurkloot-falix"

WORKDIR /home/container

USER 1000:1000

EXPOSE 21867

CMD ["serve", "--host", "0.0.0.0", "--port", "21867", "--config", "/home/container/config.json"]
