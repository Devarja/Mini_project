
FROM centos:latest
RUN  yum install -y httpd \
zip\
unzip
WORKDIR /var/www/html/
RUN unzip phtogenic.zip
RUN cp -rvf phtogenic/* .
RUN rm -rf photogenic photogenic.zip
CMD ["/usr/sbin/httpd","-D","FOREGROUND"]
EXPOSE 80