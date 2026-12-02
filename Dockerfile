# ---- Stage 1: build ----
FROM gradle:8.10-jdk17 AS build
WORKDIR /app
COPY . .
RUN gradle installDist --no-daemon -x test

# ---- Stage 2: minimal runtime ----
FROM eclipse-temurin:17-jre
RUN useradd --system --create-home appuser
WORKDIR /opt/app
COPY --from=build /app/build/install/devops-app/ ./
USER appuser
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD bash -c 'exec 3<>/dev/tcp/localhost/8080' || exit 1
ENTRYPOINT ["./bin/devops-app"]
