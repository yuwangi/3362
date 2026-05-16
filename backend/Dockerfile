# 构建阶段 (使用层缓存加速)
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

COPY settings.xml .
COPY pom.xml .
RUN mvn -s settings.xml dependency:go-offline -B

COPY src ./src
RUN mvn -s settings.xml package -DskipTests

# 运行阶段
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENV JAVA_OPTS=""
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]

