# Assignment 02: Deploy a Multi-Tier Web Stack with Terraform and Nginx

## 1. Project Overview

This project demonstrates the deployment of a multi-tier web infrastructure on AWS using Terraform and Nginx. The infrastructure contains one Nginx reverse proxy server and three Apache backend servers.

The purpose is to implement infrastructure as code, secure communication, load balancing, caching, backup failover, rate limiting, custom error pages, and backend health monitoring.

## 2. Architecture

The project consists of:

- **Nginx Proxy:** Receives client HTTP/HTTPS requests and forwards them to backend servers.
- **Web-1:** Primary Apache backend server.
- **Web-2:** Primary Apache backend server.
- **Web-3:** Backup Apache backend server.
- **AWS VPC:** Provides an isolated network for the infrastructure.
- **Security Groups:** Control network access to the instances.

## 3. Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Amazon Linux 2023
- Nginx
- Apache HTTP Server
- Bash scripting
- OpenSSL
- Git and GitHub

## 4. Infrastructure Deployment

Terraform was used to create and manage the AWS infrastructure.

The project includes separate modules for:

- Networking
- Security
- Web servers

The main Terraform workflow:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Terraform outputs provide the public and private IP addresses of the deployed instances.

## 5. Nginx Configuration

Nginx is configured as a reverse proxy with HTTPS support.

Implemented features:

- SSL/TLS termination using a self-signed certificate.
- HTTP to HTTPS redirection.
- Reverse proxy to Apache backend servers.
- Load balancing between primary backend servers.
- Backup backend configuration.
- Response caching.
- Custom error pages.
- Security response headers.
- Request rate limiting.

## 6. Load Balancing and Failover

Web-1 and Web-2 are configured as primary backend servers, while Web-3 is configured as a backup server.

When the primary backend servers become unavailable, Nginx can forward requests to the backup backend.

Failover was tested by temporarily stopping the Apache services on Web-1 and Web-2. Web-3 successfully served the request.

The primary backend services were then restored.

## 7. Caching

Nginx proxy caching is enabled to reduce repeated requests to backend servers.

The cache was verified using the `X-Cache-Status` response header:

- MISS: Content was not available in cache.
- HIT: Content was served from cache.

## 8. Custom Error Pages

Custom error pages were configured for:

- HTTP 404: Page Not Found
- HTTP 502: Bad Gateway
- HTTP 503: Service Unavailable

The `proxy_intercept_errors` directive enables Nginx to serve the configured custom error pages.

## 9. Rate Limiting

Nginx request rate limiting was configured using:

```nginx
limit_req_zone $binary_remote_addr zone=assignment_limit:10m rate=5r/s;
```

The request limit was applied to the proxy locations with a controlled burst allowance.

HTTP status code 429 was configured for excessive requests.

Parallel requests were tested, and HTTP 429 responses confirmed that rate limiting was working.

## 10. Backend Health Monitoring

A Bash script named `health-check.sh` was created in the `scripts` directory.

The script checks all three backend servers every 30 seconds.

It records:

- HEALTHY status when a backend responds successfully.
- ALERT status when a backend is unavailable.

Health-check results are stored in `backend-health.log`.

## 11. Testing and Verification

The following tests were performed:

1. Terraform initialization and validation.
2. AWS infrastructure deployment.
3. Apache backend webpage verification.
4. Nginx HTTP and HTTPS verification.
5. HTTP to HTTPS redirection.
6. Load balancing verification.
7. Cache MISS and HIT verification.
8. Backup backend failover verification.
9. SSL certificate and security header verification.
10. Custom 404 and 502 error page verification.
11. Rate limiting verification using HTTP 429.
12. Backend health monitoring verification.

## 12. Cleanup

After completing the tests, Terraform destroy is used to remove the deployed AWS infrastructure and avoid unnecessary AWS charges.

```bash
terraform destroy
```

## 13. Conclusion

This project successfully demonstrates the deployment and testing of a multi-tier web infrastructure using Terraform, AWS, Nginx, and Apache.

The implementation covers infrastructure automation, reverse proxying, HTTPS, load balancing, caching, failover, custom error handling, rate limiting, and backend health monitoring.
