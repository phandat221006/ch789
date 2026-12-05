FROM tomcat:9.0-jdk21-temurin

# Xóa các app mặc định của Tomcat và deploy WAR thành ROOT.war để chạy ở "/"
RUN rm -rf /usr/local/tomcat/webapps/*
COPY dist/ch09_ex2_cart.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

# Cập nhật port Tomcat theo biến môi trường PORT do Render cung cấp (mặc định 8080)
CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/g\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
