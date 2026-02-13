#Use official OpenJDK image as a base image
FROM eclipse-temurin:17-jdk-alpine

#Set the working directory inside the container
WORKDIR /app

#copy project files
COPY . .

#Build the application using Maven Wrapper
RUN ./mvnw clean package -DskipTests

#Expose the application port
EXPOSE 8080

#Run the application
CMD ["java", "-jar", "target/*.jar"]