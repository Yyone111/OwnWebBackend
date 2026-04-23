# 构建阶段：使用 Maven + JDK 17 镜像
FROM maven:3.9.6-eclipse-temurin-17 AS build

WORKDIR /app

# 复制 pom 和源码
COPY pom.xml .
COPY src ./src

# 打包项目（跳过测试）
RUN mvn clean package -DskipTests

# 运行阶段：使用官方推荐的轻量 JDK 17 镜像
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# 复制构建好的 jar 包
COPY --from=build /app/target/*.jar app.jar

# 启动应用
ENTRYPOINT ["java", "-jar", "app.jar"]