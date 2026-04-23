# 基础镜像
FROM maven:3.8.6-openjdk-17 AS build

# 工作目录
WORKDIR /app

# 复制 pom 和代码
COPY pom.xml .
COPY src ./src

# 打包
RUN mvn clean package -DskipTests

# 运行阶段
FROM openjdk:17-jdk-slim

WORKDIR /app

# 复制 jar
COPY --from=build /app/target/*.jar app.jar

# 启动
ENTRYPOINT ["java", "-jar", "app.jar"]