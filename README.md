# Production architecture
Layer	                        Technology	                    Responsibility
DNS	                          Cloudflare	                    Domain resolution
CDN	                          Fastly	                        Edge delivery and caching
TLS                          	Fastly-managed certificate	    Public HTTPS
Origin	                      AWS EC2	                        Hosts website
Web server	                  NGINX	                          Serves website content
Infrastructure as Code	      Terraform	                      Manages Fastly resources
Administration	              PowerShell	                    Deployment and API verification
