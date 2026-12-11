
FROM tomcat:11-jdk21-temurin

# Remove Tomcat's default homepage
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy your JSP, HTML and WEB-INF files
COPY src/main/webapp/ /usr/local/tomcat/webapps/ROOT/

# Copy Java source files
COPY src/main/java/ /tmp/java-src/

# Compile Java Servlet
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes && \
    javac -cp "/usr/local/tomcat/lib/*:/usr/local/tomcat/webapps/ROOT/WEB-INF/lib/*" \
    -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
    /tmp/java-src/MyPackage/MyServelet.java

# Render uses its assigned PORT
EXPOSE 8080

CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/\" \"$CATALINA_HOME/conf/server.xml\" && catalina.sh run"]
