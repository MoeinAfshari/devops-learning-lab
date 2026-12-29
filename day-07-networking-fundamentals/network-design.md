## DevOps Infrastructure Network Design

**Scenario**
Suppose a small company has a Web Application Service and its infrastructure consists of the following components: 
- One Nginx Reverse Proxy.
- Two Application Servers.
- One PostgreSQL Database Server.
- One Prometheus/Grafana Monitoring Server.
- One Linux Management Server.

We want to design this infrastructure so that the servers are located in separate logical networks.
Design Requirements 
You should consider the following: 
1. Network Segmentation 
Design at least four subnets: 
| Section | Equipment |
| :-----: | :-------: |
| DMZ | Nginx |
| Application | Two Application Servers |
| Database | PostgreSQL |
| Management | Prometheus, Grafana, and Management Server |
2. IP Addressing Use the private space 10.40.0.0/16 for design. 
For each Subnet: 
- Network Address. 
- CIDR.
- Subnet Mask.
- Default Gateway.
- Device IP. 
Specify. 
Not all networks need to be /24; choose the appropriate Prefix according to the needs of each section.
3. Network Communication
Answer the following questions: 
- Should Nginx be able to connect to the application servers? 
- Should the database be directly accessible from the internet? 
- Should the monitoring server be able to check the status of all services? 
- Should the management server have access to all networks? 
- What is the function of the default gateway for each subnet?
4. NAT and Internet Access
Explain how servers with private IPs can access the Internet through a public IP. 
Also specify which services should be accessible from the outside.

### Answer

1. I created four subnets, first usable IP of each subnet is default gateway.
Main networks:
| Network | CIDR | Subnet Mask | Network Address | First Usable IP | Last Usable IP | Default Gateway | Broadcast Address |
| :-----: | :--: | :---------: | :-------------: | :-------------: | :------------: | :-------------: | :---------------: |
| DMZ | 10.40.1.0/24 | 255.255.255.0 | 10.40.1.0 | 10.40.1.1 | 10.40.1.254 | 10.40.1.1 | 10.40.1.255 |
| Management | 10.40.2.0/24 | 255.255.255.0 | 10.40.2.0 | 10.40.2.1 | 10.40.2.254 | 10.40.2.1 | 10.40.2.255 |
| Application | 10.40.3.0/25 | 255.255.255.128 | 10.40.3.0 | 10.40.3.1 | 10.40.3.126 | 10.40.3.1 | 10.40.3.127 |
| Database | 10.40.3.128/26 | 255.255.255.192 | 10.40.3.128 | 10.40.3.129 | 10.40.3.190 | 10.40.3.129 | 10.40.3.191 |

Devices:
| Parent Network | Device Name | IP Address |
| :------------: | :---------: | :--------: |
| DMZ | Nginx | 10.40.1.10 |
| Management | Management Server | 10.40.2.10 |
| Management | Prometheus | 10.40.2.20 |
| Management | Grafana | 10.40.2.30 |
| Application | Application Server 1 | 10.40.3.10 |
| Application | Application Server 2 | 10.40.3.11 |
| Database | PostgreSQL database | 10.40.3.130 |

**Network Communication Answers:**
- Nginx needs to communicate with your Application Servers. That's the entire point of using it as a Reverse Proxy.
```Plain text
Internet Client
      |
      v
    Nginx
      |
      | HTTP request
      |
      +-----------> Application Server 1
      |
      +-----------> Application Server 2
                         |
                         |
                         v
                     PostgreSQL
```
- No, It shouldn't. Both application servers can access PostgreSQL, provided they're authorized. But one of them connection is enough. for example only application server 2.
- Prometheus needs to scrape metrics from the relevant services or their exporters. It doesn't need unrestricted access to all database data. Grafana typically queries Prometheus to display dashboards.
- For administrative access from the Internet, I'd recommend VPN access rather than exposing SSH, Grafana or other management interfaces publicly.
- The first usable IP is the default gateway for each subnet.

**NAT and Internet Access Answers:**
There are two important NAT concepts:
1. SNAT / PAT – Outbound traffic
A private server wants to communicate with the Internet.
```Plain text
Private Server
10.40.3.10
      |
      v
Router / NAT
      |
      v
Public IP
```
The router translates the private source IP into a public source IP, often using Port Address Translation (PAT).
2. DNAT – Inbound traffic
An external user wants to reach your Nginx server.
```Plain text
Internet Client
      |
      v
Public IP:443
      |
      v
Firewall / DNAT
      |
      v
    Nginx
10.40.1.10:443
```
This allows the external user to reach Nginx without making the Nginx server itself use a public IP address.

only Nginx needs to be publicly accessible for this architecture. Administrative access should use a separate protected route, such as VPN.

**A good firewall rules for this architecture:**
| Source | Destination | Port | Action |
| :----: | :---------: | :--: | :----: |
| Internet | Nginx | TCP 443 | Allow |
| Internet | Nginx | TCP 80 | Allow (redirect to HTTPS) |
| Nginx | App Servers | Application port | Allow |
| App Servers | PostgreSQL | TCP 5432 | Allow |
| Internet | PostgreSQL | TCP 5432 | Deny |
| Internet | Management | Any | Deny direct access |
| Management / Prometheus | Metrics endpoints | Configured metrics ports | Allow |
| Grafana | Prometheus | TCP 9090 | Allow |
| Admin VPN | Management | Restricted ports	| Allow |

#### Network Topology Diagram

I created a [topology diagram](topology.txt) for a better understanding of architecture.
