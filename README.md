# server

This project was created using the [Ktor Project Generator](https://start.ktor.io).

Here are some useful links to get you started:

- [Ktor Documentation](https://ktor.io/docs/home.html)
- [Ktor GitHub page](https://github.com/ktorio/ktor)
- The [Ktor Slack chat](https://app.slack.com/client/T09229ZC6/C0A974TJ9). You'll need
  to [request an invite](https://surveys.jetbrains.com/s3/kotlin-slack-sign-up) to join.

## Features

Here's a list of features included in this project:

| Name                                                                   | Description                                                                        |
|------------------------------------------------------------------------|------------------------------------------------------------------------------------|
| [Routing](https://start.ktor.io/p/routing)                             | Provides a structured routing DSL                                                  |
| [kotlinx.serialization](https://start.ktor.io/p/kotlinx-serialization) | Handles JSON serialization using kotlinx.serialization library                     |
| [Content Negotiation](https://start.ktor.io/p/content-negotiation)     | Provides automatic content conversion according to Content-Type and Accept headers |
| [Postgres](https://start.ktor.io/p/postgres)                           | Adds Postgres database to your application                                         |
| [Exposed](https://start.ktor.io/p/exposed)                             | Adds Exposed database to your application                                          |
| [Status Pages](https://start.ktor.io/p/status-pages)                   | Provides exception handling for routes                                             |
| [Static Content](https://start.ktor.io/p/static-content)               | Serves static files from defined locations                                         |

## Building & Running

To build or run the project, use one of the following tasks:

| Task                          | Description                                                          |
|-------------------------------|----------------------------------------------------------------------|
| `./gradlew test`              | Run the tests                                                        |
| `./gradlew build`             | Build everything                                                     |
| `buildFatJar`                 | Build an executable JAR of the server with all dependencies included |
| `buildImage`                  | Build the docker image to use with the fat JAR                       |
| `publishImageToLocalRegistry` | Publish the docker image locally                                     |
| `run`                         | Run the server                                                       |
| `runDocker`                   | Run using the local docker image                                     |

If the server starts successfully, you'll see the following output:

```
2024-12-04 14:32:45.584 [main] INFO  Application - Application started in 0.303 seconds.
2024-12-04 14:32:45.682 [main] INFO  Application - Responding at http://0.0.0.0:8080
```


### Toolchain and database

Use JDK 25 (LTS) and the checked-in Gradle wrapper. CI and the container
build use the same Java major version. Run `./gradlew build buildFatJar`
to test and package the server.

Compose pins PostgreSQL 19.0. If `./tmp/db` already contains data from a
previous PostgreSQL major release, back it up and plan a PostgreSQL major
upgrade (for example, by dumping from the old server and restoring into a
new PostgreSQL 19 cluster) before switching images. Do not delete the old
volume or expect the new image to upgrade it in place.

### Publishing a release image

After merging, push a version tag matching the Gradle project version (for
example, `v1.1` for `version = "1.1"`). GitHub Actions runs the server
tests and builds on native Linux ARM64 and x86-64 runners. Once both
builds succeed, it publishes one multi-architecture tag,
`ghcr.io/<owner>/recipeserver:1.1`, using the repository's GitHub Actions token. On the upstream repo the image is
`ghcr.io/liadnac/recipeserver:1.1`. Branch pushes and pull requests do not
publish, and the workflow does not update Kubernetes.
