ARG JDK_IMAGE=eclipse-temurin:25-jdk-noble
ARG JRE_IMAGE=eclipse-temurin:25-jre-noble

# 빌드: bootJar를 만들고 레이어별로 푼다
FROM ${JDK_IMAGE} AS build
WORKDIR /workspace

COPY gradlew settings.gradle.kts build.gradle.kts ./
COPY gradle/wrapper/ gradle/wrapper/
COPY src/main/ src/main/

RUN --mount=type=cache,target=/root/.gradle,sharing=locked \
    ./gradlew bootJar --no-daemon \
 && cp build/libs/*.jar application.jar \
 && java -Djarmode=tools -jar application.jar extract --layers --destination /extracted

# 실행: JRE에 자주 안 바뀌는 레이어부터 쌓는다
FROM ${JRE_IMAGE}

# K8s runAsNonRoot는 숫자 UID가 있어야 검사할 수 있다
ARG APP_UID=10001
RUN groupadd --system --gid ${APP_UID} app \
 && useradd --system --uid ${APP_UID} --gid app --no-create-home --shell /usr/sbin/nologin app

WORKDIR /app
COPY --from=build /extracted/dependencies/ ./
COPY --from=build /extracted/spring-boot-loader/ ./
COPY --from=build /extracted/snapshot-dependencies/ ./
COPY --from=build /extracted/application/ ./

USER ${APP_UID}:${APP_UID}
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "application.jar"]
