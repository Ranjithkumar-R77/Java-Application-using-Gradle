# devops-app — Java + Gradle + CI/CD

A small Java 17 HTTP service demonstrating automated builds, dependency management, and a CI/CD pipeline.

## Quick start
```bash
gradle wrapper --gradle-version 8.10.2   # once; then commit gradlew + gradle/wrapper/
./gradlew build          # compile + test + coverage gate
./gradlew run            # http://localhost:8080/greet?name=Alice
./gradlew installDist    # runnable distribution in build/install/devops-app
./gradlew dependencies   # inspect the dependency tree
```
Endpoints: `GET /health`, `GET /greet?name=...`

## Docker
```bash
docker build -t devops-app .
docker run -p 8080:8080 devops-app
```

## How the task goals are met

| Goal | Where |
|---|---|
| Automate builds | `build.gradle.kts` (compile, test, jar, install, jacoco) |
| Dependency management | `gradle/libs.versions.toml` version catalog; `implementation` / `runtimeOnly` / `testImplementation` scopes; Maven Central |
| CI/CD | `.github/workflows/ci-cd.yml`: build+test → publish image to GHCR → gated deploy |
| Streamlined build/deploy | Multi-stage `Dockerfile`, Gradle build cache (`gradle.properties`), `setup-gradle` caching |
| DevOps principles | See below |

## DevOps principles demonstrated
- **Automation**: every push builds, tests, and packages without manual steps.
- **Continuous Integration**: PRs must pass `gradle build` including tests and a 60% coverage gate.
- **Continuous Delivery**: every main-branch commit yields a versioned, immutable Docker image (tagged by commit SHA).
- **Infrastructure/Build as code**: pipeline, Dockerfile, and build logic all live in version control.
- **Reproducibility**: pinned dependency versions, Java toolchain, and containerised runtime.
- **Fast feedback**: test and coverage reports uploaded as artifacts; health check endpoint for monitoring.
- **Security**: non-root container user, no secrets in code (uses `GITHUB_TOKEN`).
- **Controlled release**: `production` environment can require manual approval.

## Release
Tag with `git tag v1.0.0 && git push --tags` to publish an image tagged `v1.0.0`.
