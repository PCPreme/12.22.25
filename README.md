**Week 15 (Console/Terraform Part 8): Adding HTTPS to ASG (Route 53, ACM)**

**What is HTTP and HTTPS:**

HTTP and HTTPS are two related protocols used for loading websites in your browser, but they differ in security. HTTPS is HTTP with encryption and identity verification added.

**What HTTP is:**

- HTTP stands for HyperText Transfer Protocol and defines how web browsers and web servers communicate (requests and responses for pages, images, APIs, etc.).
- Data sent over HTTP is in plain text, so anyone intercepting the traffic can read or modify it, making it insecure for sensitive data like passwords or credit card numbers.

**What HTTPS is**:

- HTTPS stands for HyperText Transfer Protocol Secure and is just HTTP running over an encrypted channel (TLS/SSL).
- With HTTPS, the browser and server establish an encrypted connection using certificates, so data in transit is confidential and protected against tampering or impersonation.

**Main differences:**

- Security: HTTP has no encryption; HTTPS encrypts all traffic between the browser and the server.
- Certificates: HTTPS requires a digital certificate from a trusted authority to prove the server’s identity; HTTP does not use certificates.
- Usage: Modern sites use HTTPS by default, especially for logins, payments, and any user data, while plain HTTP is generally discouraged on the public internet.

**What is Amazon Route 53:**

Amazon Route 53 is a managed Domain Name System (DNS) service from AWS that can be used for domain registration, DNS routing, and health checking of web resources. DNS is a distributed directory that resolves human-readable hostnames into machine-readable IP addresses. DNS translates domain names (the names we type into a browser) into the IP addresses of the web servers that host them.

**Objective:** Set up a custom domain, configure DNS records, provision infrastructure with HTTPS enabled, and connect it to an existing ASG.

**Deliverables:** A repo of notes and Terraform code with updated infrastructure to build both an HTTP and an HTTPS web application.

**Steps in the console:**

1. In the AWS console, create a DNS record in Route 53 by registering a domain name using the Domain Registrar (Route 53, GoDaddy). Select your domain name as well as the record you want it to end in (.com, .click, .io, etc). Keep in mind, there is a yearly fee to pay for this service (optional). 
2. Next, create a hosted zone, which defines a container that specifies how you want to route traffic for a domain and its subdomains (google.com). In the console, enter your newly created domain name, enter a description (optional), and for type, leave as ‘Public hosted zone.’ This indicates whether you want to route traffic on the internet or in an Amazon VPC. You can add tags if you want, then you can create your hosted zone. 
3. When working with domains, you are assigned different record types. Records are the fundamental unit of information in DNS. They define how traffic for a specific domain name is routed. These are the record types to know: 

    - **Address Record (A):** Maps a hostname to an IPv4 address.
    - **Address Record (AAAA):** Maps a hostname to an IPv6 address.
    - **Canonical Name (CNAME):** Maps a hostname to another hostname.
    - **Name Server (NS):** Specifies the Name Servers for the Hosted Zone. 
    - **Start of Authority (SOA):** The SOA record specifies authoritative information about a DNS zone, including the primary name server, the domain administrator's email address, the domain serial number, and timers for refreshing the zone.
    - **Mail Exchange (MX):** MX records specify the mail servers for a domain. 
    - **Text (TXT):** TXT records store arbitrary text.
    - **Pointers (PTR):** A pointer record points to a CNAME and is used to implement reverse DNS lookups (address-to-name translation).
    - **Sender Policy Framework (SPF):** SPF records identify mail servers used for sending emails from your domain and are used for spam protection.
    - **Service (SRV):** SRV records specify the locations of well-known services and are used by newer protocols instead of protocol-specific records.
    - **Name Authority Pointer (NAPTR):** A NAPTR record specifies a regular-expression-based rewrite rule that, when applied to an existing string, produces a new domain label or URL.
    - **Certification Authority Authorization (CAA):** CAA allows the owner of a domain name to authorize designated Certification Authorities (CAs) to issue SSL/TLS certificates for that domain.

4. Next in the console, request a certificate manager for your newly created domain name. You can go to the AWS Certificate Manager (ACM). This service is a regional service (cannot be in us-east-1 and eu-west-2 at the same time). Next, create a request for the public certificate and attach your newly created domain name. Disable export for use of integrated AWS services. Under the Validation method, leave the default ‘DNS validation’ option selected. Keep the default ‘RSA 2048’ option for the Key algorithm chosen. The tag can be optional if you want to attach files. Once your ACM is recorded, make sure you select ‘Create records in Route 53’ with the domain names you attached to the ACM.
5. Next, in your security groups, connect your certificates to your load balancer for your application. Modify your load balancer to add an inbound for port 443. Next, create a second security group with inbound rules for ports 22 (SSH), 443 (HTTPS), and 80 (HTTP), source to anywhere. 
6. Create a launch template for your port 443; no key pair is needed for your security group. Make sure you add your 443 group. Then add your ‘user script’ into the advanced details section. Then create your launch template. 
7. Create a target group to connect to your launch template, and name it (your name tg 443) so you can connect to it via port 80 using the HTTP protocol. Make sure you change your VPC away from your default. Leave the remaining options at their defaults and create the target group. 
8. Edit the listeners in the load balancer, and add port 443 attachment to your 443 target group. For the ‘secure listener settings,’  leave the ‘security policy’ options as default, and the ‘Default SSL/TLS server certificate’, the source is ‘From ACM’, and select your ACM that was recently created. Everything below can be left as the default. Now you can add the listener. Double-check your resource map for your load balancer.
9. Next, create an auto scaling group (private) and give it a custom name, with port 443 attached. Select your launch template, select your VPC with the private subnets selected. Make sure you attach to an existing load balancer and select a target group (443) from it (balanced best effort). Enable your health checks, set the grace period to 300, and, for scaling, use limits of 3, 6, and 9. Select ‘target tracking scaling policy’, leave the options below as the default. Double-check your settings before selecting Create auto scaling group.
10. Go back to Route 53 on the console and create a new record for your IPv4 (A record) in the ‘hosted zones’. This must be attached to the IP address. Select a simple routing policy and an ‘A’ record type. Turn on the alias switch so you can select where to ‘Route traffic to’. Pick the ‘Alias to Application and Classic Load Balancer’ option, as well as the region of your ‘ALB’. Next, you can create the record. **Note that the CNAME record will always come from the ACM**.



**Steps in Terraform:**

1. 1. Upload your previous files from classes before starting from files ‘00-10, A, and user_data.sh’. Once that is completed, you can submit your I(V)PAD to build your infrastructure on Terraform. 
2. A few steps need to be taken on the console for Terraform to work. Make sure a domain is purchased and verified. Ensure that your hosted zone exists, request an ACM certification, enter your ‘domain name’, add a CNAME record to validate your certification, and make sure your certification is issued.
3. In Terraform, in a new file folder ‘11-dns.tf’, add a locals block to make it easier for the resource to pull data (make your job easier). Example code: “locals { domain_name = “example.com”}”, where you’ll embed your domain name. Next, go to the Terraform registry and search for ‘**Data Source: aws_route53_zone’.** Copy the first example usage and paste it under your ‘locals resource’. Edit the data block with your information (check your repo for reference). 
4. Next, go to the Terraform registry and search for ‘**Data Source: aws_acm_certificate’.** Copy only the first curly bracket resource. In the argument reference copy, the ‘most_recent’ (turn to true) with your ACM reference. Edit the data block with your information (check your repo for reference). Make sure to I(V)PAD into Terraform. 
5. In your '06-sg.tf’ file, copy lines 35-45 and double-tap ‘Enter’ to paste the code again. Edit the resource to use ‘HTTPS’ on port 443, and update the necessary values within the resource block.  Make sure to I(V)PAD into Terraform and check your repo for reference. 
6. Next, go back to your ‘11-dns.tf’ file and edit the ‘aws_route53_record’ resource. Make the necessary changes to the values and names, since your ‘Route 53’ is an ‘A record’, you can get rid of the ‘ttl and records’ attributes. In the Terraform registry, copy the last curly braces resource in the ‘Alias record’ and paste it within your ‘aws_route53_record’. **Make sure you enter your load balancer name in both the attributes below and leave the health check ‘true’.**
7. In your ‘09-lb.tf’ copy lines 22-31 and double-tap ‘Enter’ to paste the code again. Edit the resource to use ‘HTTPS’ on port 443, and update the necessary names and values within the resource block. Under ‘protocol’, add the next steps into the resource block. In the Terraform registry, add the final curly braces data block, but include only lines 5 and 6 (`ssl_policy and certificate_arn`). Leave the policy as the default and change the certificate_arn to your Terraform-named ACM.
8. Next, in your ‘A-output.tf’ file, copy lines 1-4 and double-tap ‘Enter’ to paste the code again. Edit the necessary values and add two more attributes ‘http and https’ in a similar style as the copied block above, however, with your ‘local.domain_name’. 
9. In your ‘09-lb.tf’ edit the ‘default_action block under protocol’, go into the Terraform Registry and copy the **‘****aws_lb_listener section redirect action**’, the third curly braces, and paste it under the protocol for the HTTP listener. Leave the options as the default. 

I used AI for my user_data.sh because I was horsing around with Claude to see if it could replicate what I had in my head. 
