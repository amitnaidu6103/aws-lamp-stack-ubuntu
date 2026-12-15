# LAMP Stack on Ubuntu – WordPress on EC2

## What the original PDF documents
EC2 Ubuntu instance (original example: `t2.micro`), Elastic IP, Apache, PHP with MySQL connector, MySQL, WordPress download and installation, Apache document-root change, DNS record and Certbot HTTPS. The PDF does not contain a custom WordPress application source tree; WordPress is downloaded from wordpress.org.

## Architecture
```mermaid
flowchart LR
  U[Browser] -->|HTTP / HTTPS| SG[EC2 Security Group]
  SG --> EC2[EC2 Ubuntu]
  EC2 --> A[Apache HTTP Server]
  A --> P[PHP Runtime / WordPress]
  P --> DB[(MySQL on EC2)]
  DNS[DNS A / CNAME Record] -->|Domain resolves to Elastic IP| EC2
  LE[Let's Encrypt / Certbot] -. TLS certificate .-> A
```

## Run it
1. Launch Ubuntu EC2. Attach an Elastic IP. Allow inbound TCP 22 only from your IP, and TCP 80/443 from the internet.
2. SSH into the instance and run `scripts/install-lamp.sh`.
3. Run `scripts/create-wordpress-db.sql` securely in MySQL after changing the placeholder password.
4. Run `scripts/install-wordpress.sh`.
5. Open `http://YOUR_ELASTIC_IP/` and finish the WordPress browser installer.
6. Point your domain's DNS record to the Elastic IP.
7. Run `sudo certbot --apache -d example.com -d www.example.com` after DNS has propagated.

## Notes / security
The PDF's sample passwords and historical public IP/domain values are intentionally not reused. Do not expose MySQL port 3306 publicly. Use a dedicated database user, strong secret, backups and HTTPS. The installation scripts are for Ubuntu 22.04/24.04; validate package names for your chosen AMI.
