# DevOps Learning: Cloud Networking

Hands-on cloud networking deployment connecting a custom domain (`sayub.co.uk`), DNS routing, AWS EC2, firewall rules, and NGINX, completed as part of my DevOps training with CoderCo.

## What I Built

- **Domain Registration:** Registered `sayub.co.uk` on Cloudflare (`IND` UK Individual) and enabled AWS root MFA + a zero-spend billing alert. *(Completed)*
- **AWS EC2 & Firewall Setup:** Provisioned an Amazon Linux 2023 `t3.micro` instance in `eu-west-2` (London) with Security Group rules allowing HTTP (`80`) from `0.0.0.0/0` and SSH (`22`) restricted to my IP. *(Completed)*
- **NGINX Web Server:** Connected via SSH, installed `nginx`, started the service, and enabled it on boot. *(Completed)*
- **DNS A Record Routing:** Created an `@` `A` record in Cloudflare pointing `sayub.co.uk` (`DNS only`) to the EC2 public IPv4 (`3.10.224.69`) and verified live HTTP delivery. *(Completed)*

## Key Concepts & Notes

- **IP Addressing:** Separated internal VPC routing (`172.31.28.233` private IPv4) from external internet reachability (`3.10.224.69` public IPv4).
- **DNS Resolution:** Mapped a human-readable apex domain (`@`) directly to an IPv4 address using an `A` record.
- **Stateful Firewalls:** Applied least privilege in AWS Security Groups by exposing only required ports (`22` for admin access, `80` for public web traffic).
- **HTTP vs. HTTPS:** Served traffic over unencrypted **Port 80** since SSL/TLS certificates on Port 443 were outside the baseline scope.

## Commands Used

```bash
# Restrict private key permissions and connect via SSH
chmod 400 coderco-nginx-key.pem
ssh -i coderco-nginx-key.pem ec2-user@3.10.224.69

# Install, start, verify, and enable NGINX on boot
sudo yum install -y nginx
sudo systemctl start nginx
sudo systemctl status nginx
sudo systemctl enable nginx
```

## Challenges & How I Solved Them

- **Nominet `.uk` Registrant Types:** Only Non-UK options initially appeared on Cloudflare until changing the contact country to **United Kingdom** to unlock **UK Individual (`IND`)**.
- **Cloudflare Proxy vs. HTTP Origin:** Kept the `A` record in **DNS only (grey cloud)** mode so requests hit EC2 port 80 directly without triggering SSL handshake errors on unconfigured port 443.
- **Boot Persistence:** Spotted `disabled` in `systemctl status nginx` and ran `sudo systemctl enable nginx` so the web server auto-starts after reboots.

## Screenshots

- **AWS EC2 & Security Group:**

  ![AWS EC2 and Security Group](./screenshots/01-ec2-security-group.png)

- **Cloudflare DNS A Record:**

  ![Cloudflare DNS A Record](./screenshots/02-cloudflare-dns.png)

- **NGINX Setup & Status:**

  ![NGINX Terminal Output](./screenshots/03-nginx-terminal.png)

- **Live Domain Verification:**

  ![Live Domain Page](./screenshots/04-live-domain.png)
