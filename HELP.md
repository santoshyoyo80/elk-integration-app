# Getting Started

## Quick Setup

### Prerequisites
- Java 17 or higher
- Gradle 8.0 or higher (or use `./gradlew` for the included wrapper)
- Docker & Docker Compose (optional, for running with ELK stack)

### Configuration

**For local development:**
Copy `.env.example` to `.env` and update credentials as needed:
```bash
cp .env.example .env
# Edit .env with your desired values (default test/test is fine for dev)
```

⚠️ **Important:** `.env` is in `.gitignore` and should never be committed. Actual credentials are kept local.

### Build the Project
```bash
# Using Gradle wrapper (macOS/Linux)
./gradlew build

# Or using Gradle directly
gradle build
```

### Run the Application

#### Option 1: Run Locally
```bash
./gradlew bootRun
```

#### Option 2: Run with Docker Compose (includes Elasticsearch, Logstash, Kibana)
```bash
# Standard run
docker-compose up

# Run in detached mode with rebuild
docker-compose up -d --build
```

The application will start on `http://localhost:8080` by default.

### Logstash Configuration
The `pipeline/logstash.conf` file is crucial for the ELK (Elasticsearch, Logstash, Kibana) integration:

**Input:**
- Listens on **TCP port 5044** for incoming logs
- Uses **JSON Lines codec** to parse structured log events from the Spring Boot application

**Output:**
- **Stdout**: Logs are printed to console (useful for debugging)
- **Elasticsearch**: Logs are indexed into Elasticsearch at `http://elasticsearch:9200`
- **Index**: Logs are stored with index name `springboot-logs` for easy searching and analysis in Kibana

The Spring Boot application sends structured logging data to Logstash, which then processes and stores it in Elasticsearch for visualization in Kibana.

### Setup Database (Optional)
If you need to initialize the database with sample data:
```bash
bash src/main/resources/scripts/insert-employees.sh
```

---

## Reference Documentation
For further reference, please consider the following sections:

* [Official Gradle documentation](https://docs.gradle.org)
* [Spring Boot Gradle Plugin Reference Guide](https://docs.spring.io/spring-boot/3.4.10/gradle-plugin)
* [Create an OCI image](https://docs.spring.io/spring-boot/3.4.10/gradle-plugin/packaging-oci-image.html)
* [Spring Web](https://docs.spring.io/spring-boot/3.4.10/reference/web/servlet.html)
* [Spring for GraphQL](https://docs.spring.io/spring-boot/3.4.10/reference/web/spring-graphql.html)

## Guides
The following guides illustrate how to use some features concretely:

* [Building a RESTful Web Service](https://spring.io/guides/gs/rest-service/)
* [Serving Web Content with Spring MVC](https://spring.io/guides/gs/serving-web-content/)
* [Building REST services with Spring](https://spring.io/guides/tutorials/rest/)
* [Building a GraphQL service](https://spring.io/guides/gs/graphql-server/)

## Additional Links
These additional references should also help you:

* [Gradle Build Scans – insights for your project's build](https://scans.gradle.com#gradle)

