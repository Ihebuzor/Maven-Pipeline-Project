FROM tomcat:10.0-jdk17-openjdk
COPY ./target/mavenproject.war /usr/local/tomcat/webapps
EXPOSE 8080
CMD ["catalina.sh","run"]
