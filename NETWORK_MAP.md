# Network Architecture Map

## System Overview Diagram

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                          INFRASTRUCTURE OVERVIEW                             │
└─────────────────────────────────────────────────────────────────────────────┘

                                Internet/Public Access
                                         │
                                         │
                    ┌────────────────────┼────────────────────┐
                    │                    │                    │
                    ▼                    ▼                    ▼
            ┌───────────────┐    ┌───────────────┐    ┌───────────────┐
            │  Web Server   │    │  Web Server   │    │  Web Server   │
            │   (Apache/    │    │   (Apache/    │    │   (Apache/    │
            │    Nginx)     │    │    Nginx)     │    │    Nginx)     │
            └───────┬───────┘    └───────┬───────┘    └───────┬───────┘
                    │                    │                    │
        ┌───────────┼────────────────────┼────────────────────┼───────────┐
        │           │                    │                    │           │
        │           │                    │                    │           │
        ▼           ▼                    ▼                    ▼           ▼
    ┌────────┐ ┌────────┐          ┌────────┐          ┌────────┐ ┌────────┐
    │  MSSA  │ │  COL   │          │  COL   │          │  DZM   │ │EnoPrint│
    │Marketing│ │WordPress│        │Catalog │          │Catalog │ │WooCom  │
    └────┬───┘ └────┬───┘          └────┬───┘          └────┬───┘ └────┬───┘
         │          │                   │                   │          │
         │          │                   │                   │          │
         └──────────┼───────────────────┼───────────────────┼──────────┘
                    │                   │                   │
                    ▼                   ▼                   ▼
            ┌───────────────────────────────────────────────────┐
            │          MariaDB Database Server                  │
            │  ┌──────────┬──────────┬──────────┬──────────┐  │
            │  │hosting1_ │hosting3_ │hosting3_ │hosting3_ │  │
            │  │  mssa    │   col    │  col2    │   dzm    │  │
            │  └──────────┴──────────┴──────────┴──────────┘  │
            └───────────────────────────────────────────────────┘

                    ┌───────────────────────────────────┐
                    │    BoxBilling Hosting Platform    │
                    │      (Billing Management)         │
                    └──────────────┬────────────────────┘
                                   │
                                   ▼
                    ┌───────────────────────────────────┐
                    │     MariaDB Database Server       │
                    │  ┌────────────────────────────┐  │
                    │  │    webhost_bill            │  │
                    │  │  - Client Management       │  │
                    │  │  - Domain Registration     │  │
                    │  │  - Hosting Provisioning    │  │
                    │  │  - Billing & Invoicing     │  │
                    │  │  - Support Tickets         │  │
                    │  └────────────────────────────┘  │
                    └───────────────────────────────────┘
                                   │
                    ┌──────────────┼──────────────┐
                    │              │              │
                    ▼              ▼              ▼
            ┌─────────────┐ ┌─────────────┐ ┌─────────────┐
            │   cPanel    │ │ DirectAdmin │ │   Plesk     │
            │   Servers   │ │   Servers   │ │   Servers   │
            └─────────────┘ └─────────────┘ └─────────────┘

                    ┌───────────────────────────────────┐
                    │   WooCommerce Store Platform      │
                    │     (E-commerce - EnoPrint)       │
                    └──────────────┬────────────────────┘
                                   │
                                   ▼
                    ┌───────────────────────────────────┐
                    │     MariaDB Database Server       │
                    │  ┌────────────────────────────┐  │
                    │  │  webhost_wp_enoprint       │  │
                    │  │  - WordPress Core          │  │
                    │  │  - WooCommerce             │  │
                    │  │  - Product Catalog         │  │
                    │  │  - Orders & Customers      │  │
                    │  │  - Payment Processing      │  │
                    │  └────────────────────────────┘  │
                    └───────────────────────────────────┘
```

---

## Detailed System Architecture

### System 1: Marketing & Portfolio Ecosystem

```
┌─────────────────────────────────────────────────────────────────────┐
│                    MARKETING WEBSITES CLUSTER                        │
└─────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  Website: MSSA Industrial Company                                    │
│  Database: hosting1_mssa                                             │
│  Framework: Custom PHP/MySQL CMS                                     │
│                                                                      │
│  Features:                                                           │
│  ├─ Company Activities & Events Management                          │
│  ├─ Press Releases & Media Center                                   │
│  ├─ Newsletter System                                                │
│  ├─ Notable Projects Portfolio                                      │
│  ├─ Automation & Fabrication Services                               │
│  ├─ Personnel Directory                                              │
│  ├─ Photo & Video Gallery                                           │
│  └─ Work Scope Management                                            │
│                                                                      │
│  Public Endpoints:                                                   │
│  ├─ GET  /activities                                                │
│  ├─ GET  /events                                                    │
│  ├─ GET  /projects                                                  │
│  ├─ GET  /press                                                     │
│  ├─ GET  /team                                                      │
│  └─ POST /newsletter/subscribe                                      │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  Website: COL Industrial Solutions (WordPress)                       │
│  Database: hosting3_col                                              │
│  Platform: WordPress 5.x with Plugins                                │
│                                                                      │
│  Plugins:                                                            │
│  ├─ NextGEN Gallery (Photo Management)                              │
│  ├─ Redirection (URL Management & SEO)                              │
│  └─ Custom Theme                                                     │
│                                                                      │
│  Features:                                                           │
│  ├─ Content Management System                                        │
│  ├─ Photo Gallery (NextGEN)                                         │
│  ├─ Blog/News System                                                 │
│  ├─ SEO & 404 Tracking                                              │
│  └─ Contact Forms                                                    │
│                                                                      │
│  API Endpoints (WordPress REST API):                                 │
│  ├─ GET  /wp-json/wp/v2/posts                                       │
│  ├─ GET  /wp-json/wp/v2/pages                                       │
│  ├─ GET  /wp-json/wp/v2/media                                       │
│  └─ POST /wp-json/wp/v2/comments                                    │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  Website: COL Product Catalog                                        │
│  Database: hosting3_col2                                             │
│  Framework: Custom PHP/MySQL Application                             │
│                                                                      │
│  Product Lines: (12 Categories)                                      │
│  ├─ Transparent V Polycarbonate Roller Shutter                      │
│  ├─ Fire Resistant Roller Shutter                                   │
│  ├─ Perforated Pin Hole Roller Shutter                              │
│  ├─ Light & Heavy Duty Roller Shutter                               │
│  ├─ Tru V Roller Shutter                                            │
│  ├─ Col A Door Roller Shutter                                       │
│  ├─ High Speed Door                                                  │
│  ├─ Aluminium Grille Roller Shutter                                 │
│  ├─ Aluminium Insulated Roller Shutter                              │
│  ├─ Folding Door                                                     │
│  ├─ Safety Guardrail                                                 │
│  └─ Anti Climb Fencing                                               │
│                                                                      │
│  Features:                                                           │
│  ├─ Product Catalog with Technical Specs                            │
│  ├─ PDF Documentation Library                                        │
│  ├─ Project Portfolio (38+ Projects)                                │
│  ├─ Certifications & Recognition                                     │
│  ├─ Company News                                                     │
│  ├─ Career Opportunities                                             │
│  └─ Multi-Photo Product Gallery                                      │
│                                                                      │
│  Public Endpoints:                                                   │
│  ├─ GET  /products                                                   │
│  ├─ GET  /products/{id}                                             │
│  ├─ GET  /categories                                                 │
│  ├─ GET  /projects                                                   │
│  ├─ GET  /pdf/{id}                                                   │
│  └─ GET  /recognition                                                │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  Website: DZM Mosquito Screens & Security Mesh                      │
│  Database: hosting3_dzm                                              │
│  Framework: Custom PHP/MySQL Application                             │
│                                                                      │
│  Product Categories:                                                 │
│  ├─ Anti Mosquito Screen / Insect Screen Doors & Windows           │
│  ├─ Security Mesh Screen for Doors & Windows                        │
│  ├─ Solid Aluminium Grille with Mosquito Netting                   │
│  └─ Others (Invisible Grille, etc.)                                 │
│                                                                      │
│  Product Types: (64 Products)                                        │
│  ├─ 50 Sliding Type Insect Screen                                   │
│  ├─ G4 Anti-Cut Section Screen                                      │
│  ├─ Folding Screen                                                   │
│  ├─ Low Rail Folding Screen                                         │
│  ├─ Rolling Screen                                                   │
│  ├─ Two-Way Folding Screen                                          │
│  ├─ Invisible Grille                                                 │
│  └─ Fix Screen Mosquito Net                                          │
│                                                                      │
│  Features:                                                           │
│  ├─ Multi-Level Product Categories (3 levels)                       │
│  ├─ Video Gallery (YouTube Integration)                             │
│  ├─ International Project Portfolio (28 Projects)                   │
│  ├─ PDF Documentation Library                                        │
│  ├─ Location-Based Project Tracking                                 │
│  ├─ Contact Form System                                              │
│  └─ Multi-Language Support (Chinese names)                           │
│                                                                      │
│  International Projects Include:                                     │
│  ├─ Malaysia: Various shopping malls, hotels, industrial           │
│  ├─ Vietnam: 4 major projects                                       │
│  ├─ Singapore: 2 projects                                           │
│  └─ Pakistan: 1 project                                              │
│                                                                      │
│  Public Endpoints:                                                   │
│  ├─ GET  /products                                                   │
│  ├─ GET  /products/{id}                                             │
│  ├─ GET  /categories/{level}                                         │
│  ├─ GET  /projects                                                   │
│  ├─ GET  /videos                                                     │
│  ├─ POST /contact                                                    │
│  └─ GET  /pdf/{id}                                                   │
└──────────────────────────────────────────────────────────────────────┘
```

---

### System 2: Hosting & Billing Platform

```
┌─────────────────────────────────────────────────────────────────────┐
│                     BOXBILLING HOSTING PLATFORM                      │
│                      Database: webhost_bill                          │
│                      Platform: BoxBilling                            │
└─────────────────────────────────────────────────────────────────────┘

                              ┌──────────────┐
                              │  Web Portal  │
                              │  (Frontend)  │
                              └──────┬───────┘
                                     │
                    ┌────────────────┼────────────────┐
                    │                │                │
                    ▼                ▼                ▼
            ┌──────────────┐  ┌──────────────┐  ┌──────────────┐
            │ Guest/Public │  │    Client    │  │  Admin Panel │
            │  Interface   │  │  Dashboard   │  │   (Staff)    │
            └──────┬───────┘  └──────┬───────┘  └──────┬───────┘
                   │                 │                  │
                   │                 │                  │
                   ▼                 ▼                  ▼
        ┌──────────────────────────────────────────────────────┐
        │              BoxBilling API Layer                     │
        │  ┌────────────┬────────────────┬─────────────────┐  │
        │  │   Guest    │     Client     │     Admin       │  │
        │  │    API     │      API       │      API        │  │
        │  └────────────┴────────────────┴─────────────────┘  │
        └───────────────────┬──────────────────────────────────┘
                            │
                            ▼
        ┌───────────────────────────────────────────────────────┐
        │              Core Modules                              │
        │  ┌──────────┬──────────┬──────────┬──────────────┐   │
        │  │  Client  │ Product  │  Order   │   Invoice    │   │
        │  │   Mgmt   │ Catalog  │  Mgmt    │   & Billing  │   │
        │  └──────────┴──────────┴──────────┴──────────────┘   │
        │  ┌──────────┬──────────┬──────────┬──────────────┐   │
        │  │ Support  │  Domain  │ Hosting  │   Payment    │   │
        │  │  Desk    │ Services │ Services │   Gateway    │   │
        │  └──────────┴──────────┴──────────┴──────────────┘   │
        └───────────────────┬───────────────────────────────────┘
                            │
            ┌───────────────┼───────────────┐
            │               │               │
            ▼               ▼               ▼
    ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
    │   Domain     │ │   Hosting    │ │   Payment    │
    │  Registrars  │ │   Servers    │ │   Gateways   │
    └──────────────┘ └──────────────┘ └──────────────┘
         │                  │                  │
         ▼                  ▼                  ▼
    [External]         [cPanel/Plesk]     [PayPal/Stripe]
    [Registrar         [DirectAdmin]      [Bank Transfer]
     APIs]             [API Integration]   [API Integration]


┌─────────────────────────────────────────────────────────────────────┐
│  MODULE BREAKDOWN                                                    │
└─────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  CLIENT MANAGEMENT MODULE                                            │
│  Tables: client, client_group, client_balance, client_password_reset│
│                                                                      │
│  Features:                                                           │
│  ├─ Customer Registration & Authentication                           │
│  ├─ Client Groups & Segmentation                                    │
│  ├─ Account Balance Management                                       │
│  ├─ Custom Fields (10 fields)                                       │
│  ├─ Multi-Currency Support                                          │
│  ├─ Tax Management                                                   │
│  └─ Password Reset System                                            │
│                                                                      │
│  API Endpoints:                                                      │
│  ├─ POST /api/guest/client/login                                    │
│  ├─ POST /api/admin/client/create                                   │
│  ├─ POST /api/admin/client/update                                   │
│  ├─ GET  /api/admin/client/get_list                                 │
│  ├─ POST /api/client/profile/update                                 │
│  └─ GET  /api/client/balance/get                                    │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  DOMAIN SERVICES MODULE                                              │
│  Tables: service_domain, tld, tld_registrar                         │
│                                                                      │
│  Features:                                                           │
│  ├─ Domain Availability Check                                        │
│  ├─ Domain Registration                                              │
│  ├─ Domain Transfer                                                  │
│  ├─ Domain Renewal                                                   │
│  ├─ WHOIS Privacy Protection                                         │
│  ├─ Domain Locking                                                   │
│  ├─ Nameserver Management (NS1-NS4)                                 │
│  ├─ EPP Transfer Codes                                              │
│  ├─ Multi-Registrar Support                                         │
│  └─ Contact Information Management                                   │
│                                                                      │
│  Supported TLDs:                                                     │
│  └─ .com, .net, .org, .my, and others                               │
│                                                                      │
│  API Endpoints:                                                      │
│  ├─ GET  /api/guest/servicedomain/check                             │
│  ├─ GET  /api/guest/servicedomain/pricing                           │
│  ├─ POST /api/admin/servicedomain/tld_create                        │
│  ├─ POST /api/admin/servicedomain/tld_update                        │
│  ├─ POST /api/admin/servicedomain/registrar_update                  │
│  └─ GET  /api/client/servicedomain/get_list                         │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  HOSTING SERVICES MODULE                                             │
│  Tables: service_hosting, service_hosting_server,                   │
│          service_hosting_hp                                          │
│                                                                      │
│  Features:                                                           │
│  ├─ Web Hosting Provisioning                                        │
│  ├─ cPanel Integration                                               │
│  ├─ DirectAdmin Integration                                          │
│  ├─ Plesk Integration                                                │
│  ├─ Custom Hosting Plans                                            │
│  ├─ Server Management                                                │
│  ├─ Resource Allocation (Disk, Bandwidth, Databases)               │
│  ├─ Email Account Management                                         │
│  ├─ FTP Account Management                                           │
│  └─ Subdomain Management                                             │
│                                                                      │
│  Server Panel Support:                                               │
│  ├─ cPanel/WHM                                                       │
│  ├─ DirectAdmin                                                      │
│  ├─ Plesk                                                            │
│  └─ Custom API                                                       │
│                                                                      │
│  API Endpoints:                                                      │
│  ├─ GET  /api/client/servicehosting/get_list                        │
│  ├─ POST /api/admin/servicehosting/server_create                    │
│  ├─ POST /api/admin/servicehosting/hp_create                        │
│  └─ POST /api/client/servicehosting/manage                          │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  ORDER & BILLING MODULE                                              │
│  Tables: client_order, invoice, invoice_item, transaction,          │
│          cart, cart_product, product, product_payment               │
│                                                                      │
│  Shopping Cart Flow:                                                 │
│  ┌────────────┐   ┌────────────┐   ┌────────────┐   ┌────────────┐│
│  │   Browse   │──▶│  Add to    │──▶│  Checkout  │──▶│  Payment   ││
│  │  Products  │   │    Cart    │   │   Review   │   │ Processing ││
│  └────────────┘   └────────────┘   └────────────┘   └────────────┘│
│        │                                                     │      │
│        └────────────────────────────────────────────────────┘      │
│                              │                                      │
│                              ▼                                      │
│                      ┌────────────────┐                             │
│                      │  Order Created │                             │
│                      │Invoice Generated│                            │
│                      └────────────────┘                             │
│                                                                      │
│  Features:                                                           │
│  ├─ Product Catalog Management                                      │
│  ├─ Product Categories                                              │
│  ├─ Shopping Cart                                                    │
│  ├─ Order Processing                                                 │
│  ├─ Invoice Generation                                               │
│  ├─ Recurring Billing                                                │
│  ├─ Promo Codes & Discounts                                         │
│  ├─ Multi-Currency Support                                          │
│  ├─ Tax Calculation                                                  │
│  └─ Payment Gateway Integration                                      │
│                                                                      │
│  Product Types:                                                      │
│  ├─ Hosting (Web Hosting Plans)                                     │
│  ├─ Domain (Domain Registration)                                    │
│  ├─ Downloadable (Digital Products)                                 │
│  ├─ License (Software Licenses)                                     │
│  ├─ Membership (Membership Plans)                                   │
│  ├─ SolusVM (VPS Hosting)                                           │
│  └─ Custom (Custom Services)                                         │
│                                                                      │
│  API Endpoints:                                                      │
│  ├─ POST /api/guest/cart/add_item                                   │
│  ├─ GET  /api/client/cart/get                                       │
│  ├─ POST /api/client/cart/checkout                                  │
│  ├─ GET  /api/client/order/get_list                                 │
│  ├─ GET  /api/client/invoice/get_list                               │
│  └─ POST /api/admin/order/delete                                    │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  SUPPORT SYSTEM MODULE                                               │
│  Tables: support_ticket, support_ticket_message,                    │
│          support_ticket_note, support_helpdesk, support_pr,         │
│          kb_article, kb_article_category                            │
│                                                                      │
│  Ticket Workflow:                                                    │
│  ┌────────────┐   ┌────────────┐   ┌────────────┐   ┌────────────┐│
│  │   Client   │──▶│   Create   │──▶│   Staff    │──▶│   Resolve  ││
│  │   Issue    │   │   Ticket   │   │  Response  │   │   & Close  ││
│  └────────────┘   └────────────┘   └────────────┘   └────────────┘│
│                                                                      │
│  Features:                                                           │
│  ├─ Multi-Department Support                                        │
│  ├─ Ticket Priority System                                          │
│  ├─ Ticket Status Tracking                                          │
│  ├─ Internal Notes                                                   │
│  ├─ Predefined Responses                                            │
│  ├─ Knowledge Base                                                   │
│  ├─ Email Integration                                                │
│  └─ Public Ticket System (Guest Support)                            │
│                                                                      │
│  Ticket Statuses:                                                    │
│  ├─ Open                                                             │
│  ├─ On Hold                                                          │
│  └─ Closed                                                           │
│                                                                      │
│  Ticket Priority:                                                    │
│  ├─ Low                                                              │
│  ├─ Normal                                                           │
│  ├─ High                                                             │
│  └─ Emergency                                                        │
│                                                                      │
│  API Endpoints:                                                      │
│  ├─ POST /api/client/support/ticket_create                          │
│  ├─ GET  /api/client/support/ticket_get_list                        │
│  ├─ POST /api/client/support/ticket_reply                           │
│  ├─ GET  /api/guest/kb/article_get_list                             │
│  └─ POST /api/admin/support/ticket_update                           │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  PAYMENT GATEWAY MODULE                                              │
│  Tables: pay_gateway, transaction                                   │
│                                                                      │
│  Payment Flow:                                                       │
│  ┌────────────┐   ┌────────────┐   ┌────────────┐   ┌────────────┐│
│  │  Invoice   │──▶│   Select   │──▶│  Gateway   │──▶│  Payment   ││
│  │  Generated │   │  Gateway   │   │ Processing │   │  Confirmed ││
│  └────────────┘   └────────────┘   └────────────┘   └────────────┘│
│                                                                      │
│  Supported Gateways:                                                 │
│  ├─ PayPal                                                           │
│  ├─ Stripe                                                           │
│  ├─ Bank Transfer                                                    │
│  ├─ Custom Gateway API                                              │
│  └─ Manual Payment                                                   │
│                                                                      │
│  Features:                                                           │
│  ├─ Multi-Gateway Support                                           │
│  ├─ Recurring Payment Support                                       │
│  ├─ Single Payment Support                                          │
│  ├─ Multi-Currency Processing                                       │
│  ├─ IPN/Webhook Validation                                          │
│  ├─ Transaction Logging                                              │
│  └─ Test Mode Support                                                │
│                                                                      │
│  API Endpoints:                                                      │
│  ├─ POST /api/guest/invoice/update                                  │
│  ├─ POST /api/admin/invoice/gateway_update                          │
│  └─ POST /api/gateway/ipn (Webhooks)                                │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  ACTIVITY TRACKING MODULE                                            │
│  Tables: activity_client_history, activity_admin_history,           │
│          activity_client_email, activity_system, api_request        │
│                                                                      │
│  Tracked Activities:                                                 │
│  ├─ Client Logins                                                    │
│  ├─ Admin Actions                                                    │
│  ├─ Email Sent/Received                                             │
│  ├─ System Events                                                    │
│  ├─ API Requests                                                     │
│  ├─ Order Changes                                                    │
│  ├─ Invoice Updates                                                  │
│  └─ Configuration Changes                                            │
│                                                                      │
│  Features:                                                           │
│  └─ Complete audit trail for compliance and debugging               │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  ADDITIONAL MODULES                                                  │
│                                                                      │
│  Forum Module:                                                       │
│  ├─ Forum categories, topics, messages                              │
│  ├─ Client participation                                             │
│  └─ Point system                                                     │
│                                                                      │
│  Blog Module:                                                        │
│  ├─ News & announcements                                             │
│  └─ Admin-authored posts                                             │
│                                                                      │
│  Mass Mailer:                                                        │
│  ├─ Email campaigns                                                  │
│  └─ Client notifications                                             │
│                                                                      │
│  Extension System:                                                   │
│  ├─ Plugin architecture                                              │
│  └─ Custom module development                                        │
└──────────────────────────────────────────────────────────────────────┘
```

---

### System 3: E-commerce Platform

```
┌─────────────────────────────────────────────────────────────────────┐
│                   WOOCOMMERCE E-COMMERCE PLATFORM                    │
│                   Database: webhost_wp_enoprint                      │
│                   Platform: WordPress + WooCommerce                  │
└─────────────────────────────────────────────────────────────────────┘

                        ┌──────────────────┐
                        │  EnoPrint Store  │
                        │    (Frontend)    │
                        └────────┬─────────┘
                                 │
                ┌────────────────┼────────────────┐
                │                │                │
                ▼                ▼                ▼
        ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
        │   Product    │ │  Shopping    │ │   Customer   │
        │   Catalog    │ │     Cart     │ │   Account    │
        └──────┬───────┘ └──────┬───────┘ └──────┬───────┘
               │                │                │
               └────────────────┼────────────────┘
                                │
                                ▼
                ┌────────────────────────────────┐
                │    WooCommerce Core Engine     │
                └────────────────┬───────────────┘
                                 │
        ┌────────────────────────┼────────────────────────┐
        │                        │                        │
        ▼                        ▼                        ▼
┌───────────────┐      ┌─────────────────┐      ┌───────────────┐
│   Product     │      │     Order       │      │   Customer    │
│  Management   │      │   Processing    │      │  Management   │
└───────┬───────┘      └────────┬────────┘      └───────┬───────┘
        │                       │                        │
        ▼                       ▼                        ▼
┌───────────────┐      ┌─────────────────┐      ┌───────────────┐
│  Inventory    │      │    Payment      │      │   Analytics   │
│  Management   │      │   Processing    │      │  & Reporting  │
└───────────────┘      └────────┬────────┘      └───────────────┘
                                │
                ┌───────────────┼───────────────┐
                │               │               │
                ▼               ▼               ▼
        ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
        │   PayPal     │ │   Stripe     │ │    Bank      │
        │   Gateway    │ │   Gateway    │ │   Transfer   │
        └──────────────┘ └──────────────┘ └──────────────┘


┌─────────────────────────────────────────────────────────────────────┐
│  ENOPRINT WOOCOMMERCE MODULES                                        │
└─────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  PRODUCT MANAGEMENT                                                  │
│  Tables: enoprint_posts (type=product), enoprint_postmeta,          │
│          enoprint_wc_product_meta_lookup,                           │
│          enoprint_wc_product_attributes_lookup                      │
│                                                                      │
│  Product Types:                                                      │
│  ├─ Simple Products                                                  │
│  ├─ Variable Products (with variations)                             │
│  ├─ Grouped Products                                                 │
│  ├─ External/Affiliate Products                                      │
│  └─ Downloadable Products                                            │
│                                                                      │
│  Features:                                                           │
│  ├─ SKU Management                                                   │
│  ├─ Stock Management                                                 │
│  ├─ Pricing (Regular & Sale)                                        │
│  ├─ Product Categories & Tags                                       │
│  ├─ Product Attributes                                              │
│  ├─ Product Images & Gallery                                        │
│  ├─ Product Reviews & Ratings                                       │
│  ├─ Product Variations                                              │
│  └─ Related Products                                                 │
│                                                                      │
│  REST API Endpoints:                                                 │
│  ├─ GET    /wp-json/wc/v3/products                                  │
│  ├─ GET    /wp-json/wc/v3/products/{id}                             │
│  ├─ POST   /wp-json/wc/v3/products                                  │
│  ├─ PUT    /wp-json/wc/v3/products/{id}                             │
│  ├─ DELETE /wp-json/wc/v3/products/{id}                             │
│  └─ GET    /wp-json/wc/v3/products/categories                       │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  ORDER MANAGEMENT (HPOS - High Performance Order Storage)            │
│  Tables: enoprint_wc_orders, enoprint_wc_orders_meta,               │
│          enoprint_wc_order_addresses, enoprint_wc_order_stats,      │
│          enoprint_woocommerce_order_items                           │
│                                                                      │
│  Order Lifecycle:                                                    │
│  ┌─────────┐  ┌──────────┐  ┌─────────┐  ┌──────────┐  ┌────────┐ │
│  │ Pending │─▶│Processing│─▶│ On-Hold │─▶│Completed │─▶│Archived│ │
│  └─────────┘  └──────────┘  └─────────┘  └──────────┘  └────────┘ │
│       │            │              │                                 │
│       │            └──────────────┼─────────┐                       │
│       └───────────────────────────┼─────────┼─────────┐            │
│                                   ▼         ▼         ▼            │
│                             ┌──────────┐ ┌────────┐ ┌──────┐      │
│                             │ Refunded │ │Cancelled│ │Failed│      │
│                             └──────────┘ └────────┘ └──────┘      │
│                                                                      │
│  Order Statuses:                                                     │
│  ├─ Pending Payment                                                  │
│  ├─ Processing                                                       │
│  ├─ On Hold                                                          │
│  ├─ Completed                                                        │
│  ├─ Cancelled                                                        │
│  ├─ Refunded                                                         │
│  └─ Failed                                                           │
│                                                                      │
│  Order Components:                                                   │
│  ├─ Line Items (Products)                                           │
│  ├─ Shipping                                                         │
│  ├─ Taxes                                                            │
│  ├─ Fees                                                             │
│  └─ Coupons                                                          │
│                                                                      │
│  Features:                                                           │
│  ├─ Order Notes                                                      │
│  ├─ Order Tracking                                                   │
│  ├─ Billing & Shipping Addresses                                    │
│  ├─ Customer Information                                             │
│  ├─ Payment Information                                              │
│  ├─ Order Timestamps                                                 │
│  └─ Order Analytics                                                  │
│                                                                      │
│  REST API Endpoints:                                                 │
│  ├─ GET  /wp-json/wc/v3/orders                                      │
│  ├─ GET  /wp-json/wc/v3/orders/{id}                                 │
│  ├─ POST /wp-json/wc/v3/orders                                      │
│  ├─ PUT  /wp-json/wc/v3/orders/{id}                                 │
│  └─ DELETE /wp-json/wc/v3/orders/{id}                               │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  CUSTOMER MANAGEMENT                                                 │
│  Tables: enoprint_users, enoprint_usermeta,                         │
│          enoprint_wc_customer_lookup                                │
│                                                                      │
│  Features:                                                           │
│  ├─ Customer Registration                                            │
│  ├─ Customer Profiles                                                │
│  ├─ Order History                                                    │
│  ├─ Billing & Shipping Addresses                                    │
│  ├─ Saved Payment Methods                                           │
│  ├─ Customer Analytics                                               │
│  ├─ Customer Segmentation                                            │
│  └─ Lifetime Value Tracking                                          │
│                                                                      │
│  Customer Data:                                                      │
│  ├─ Contact Information                                              │
│  ├─ Purchase History                                                 │
│  ├─ Date Last Active                                                 │
│  ├─ Total Spent                                                      │
│  ├─ Order Count                                                      │
│  └─ Average Order Value                                              │
│                                                                      │
│  REST API Endpoints:                                                 │
│  ├─ GET  /wp-json/wc/v3/customers                                   │
│  ├─ GET  /wp-json/wc/v3/customers/{id}                              │
│  ├─ POST /wp-json/wc/v3/customers                                   │
│  └─ PUT  /wp-json/wc/v3/customers/{id}                              │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  INVENTORY MANAGEMENT                                                │
│  Tables: enoprint_wc_product_meta_lookup,                           │
│          enoprint_wc_reserved_stock                                 │
│                                                                      │
│  Features:                                                           │
│  ├─ Stock Quantity Tracking                                         │
│  ├─ Stock Status (In Stock, Out of Stock, On Backorder)            │
│  ├─ Low Stock Alerts                                                │
│  ├─ Reserved Stock (During Checkout)                                │
│  ├─ Stock Management per Variation                                  │
│  └─ Stock Synchronization                                            │
│                                                                      │
│  Stock Statuses:                                                     │
│  ├─ instock                                                          │
│  ├─ outofstock                                                       │
│  └─ onbackorder                                                      │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  SHOPPING CART & CHECKOUT                                            │
│  Tables: enoprint_woocommerce_sessions                              │
│                                                                      │
│  Checkout Flow:                                                      │
│  ┌─────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌────────┐│
│  │ Browse  │─▶│  Add to  │─▶│   Cart   │─▶│ Checkout │─▶│Payment │││
│  │Products │  │   Cart   │  │  Review  │  │  Form    │  │Process │││
│  └─────────┘  └──────────┘  └──────────┘  └──────────┘  └────────┘││
│                                                                      │
│  Features:                                                           │
│  ├─ Guest Checkout                                                   │
│  ├─ Registered Customer Checkout                                    │
│  ├─ Cart Calculations (Subtotal, Tax, Shipping, Total)             │
│  ├─ Coupon Application                                              │
│  ├─ Address Validation                                              │
│  ├─ Shipping Method Selection                                       │
│  ├─ Payment Method Selection                                        │
│  └─ Order Review                                                     │
│                                                                      │
│  Store API Endpoints:                                                │
│  ├─ GET  /wp-json/wc/store/cart                                     │
│  ├─ POST /wp-json/wc/store/cart/add-item                            │
│  ├─ POST /wp-json/wc/store/cart/update-item                         │
│  ├─ POST /wp-json/wc/store/cart/remove-item                         │
│  ├─ POST /wp-json/wc/store/cart/apply-coupon                        │
│  └─ POST /wp-json/wc/store/checkout                                 │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  PAYMENT PROCESSING                                                  │
│  Tables: enoprint_woocommerce_payment_tokens,                       │
│          enoprint_woocommerce_payment_tokenmeta                     │
│                                                                      │
│  Supported Gateways:                                                 │
│  ├─ PayPal Standard                                                  │
│  ├─ PayPal Express Checkout                                         │
│  ├─ Stripe (Credit Card)                                            │
│  ├─ Bank Transfer (BACS)                                            │
│  ├─ Cash on Delivery                                                 │
│  ├─ Check Payment                                                    │
│  └─ Custom Gateways                                                  │
│                                                                      │
│  Features:                                                           │
│  ├─ Saved Payment Methods                                           │
│  ├─ Tokenized Payments                                              │
│  ├─ Recurring Payments                                              │
│  ├─ Payment Gateway Webhooks                                        │
│  ├─ Refund Processing                                               │
│  └─ Multi-Currency Support                                          │
│                                                                      │
│  Webhook Endpoints:                                                  │
│  ├─ POST /wc-api/WC_Gateway_Paypal (PayPal IPN)                    │
│  ├─ POST /wc-api/WC_Stripe (Stripe Webhooks)                       │
│  └─ Custom gateway webhooks                                         │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  SHIPPING MANAGEMENT                                                 │
│  Tables: enoprint_woocommerce_shipping_zones,                       │
│          enoprint_woocommerce_shipping_zone_locations,              │
│          enoprint_woocommerce_shipping_zone_methods                 │
│                                                                      │
│  Features:                                                           │
│  ├─ Shipping Zones (by Country, State, Postcode)                   │
│  ├─ Flat Rate Shipping                                              │
│  ├─ Free Shipping                                                    │
│  ├─ Local Pickup                                                     │
│  ├─ Table Rate Shipping                                             │
│  ├─ Weight-Based Shipping                                           │
│  └─ Carrier Integration (UPS, FedEx, etc.)                          │
│                                                                      │
│  REST API Endpoints:                                                 │
│  ├─ GET  /wp-json/wc/v3/shipping/zones                              │
│  ├─ GET  /wp-json/wc/v3/shipping/zones/{id}/methods                 │
│  └─ POST /wp-json/wc/v3/shipping/zones/{id}/methods                 │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  TAX MANAGEMENT                                                      │
│  Tables: enoprint_woocommerce_tax_rates,                            │
│          enoprint_woocommerce_tax_rate_locations,                   │
│          enoprint_wc_tax_rate_classes                               │
│                                                                      │
│  Features:                                                           │
│  ├─ Tax Rates by Location                                           │
│  ├─ Tax Classes                                                      │
│  ├─ Compound Tax Support                                            │
│  ├─ Shipping Tax                                                     │
│  ├─ Tax Display Options                                             │
│  └─ Tax Reports                                                      │
│                                                                      │
│  REST API Endpoints:                                                 │
│  ├─ GET  /wp-json/wc/v3/taxes                                       │
│  ├─ GET  /wp-json/wc/v3/taxes/classes                               │
│  └─ POST /wp-json/wc/v3/taxes                                       │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  ANALYTICS & REPORTING                                               │
│  Tables: enoprint_wc_order_stats, enoprint_wc_order_product_lookup, │
│          enoprint_wc_order_coupon_lookup, enoprint_wc_order_tax_lookup│
│                                                                      │
│  Available Reports:                                                  │
│  ├─ Sales by Date                                                    │
│  ├─ Sales by Product                                                 │
│  ├─ Sales by Category                                                │
│  ├─ Customer Analytics                                               │
│  ├─ Tax Reports                                                      │
│  ├─ Coupon Usage                                                     │
│  ├─ Stock Reports                                                    │
│  └─ Revenue Analytics                                                │
│                                                                      │
│  Metrics Tracked:                                                    │
│  ├─ Total Sales                                                      │
│  ├─ Net Sales                                                        │
│  ├─ Number of Orders                                                 │
│  ├─ Average Order Value                                              │
│  ├─ Products Sold                                                    │
│  ├─ Refunds                                                          │
│  ├─ Tax Collected                                                    │
│  └─ Shipping Costs                                                   │
│                                                                      │
│  REST API Endpoints:                                                 │
│  ├─ GET /wp-json/wc-analytics/reports/orders                        │
│  ├─ GET /wp-json/wc-analytics/reports/products                      │
│  ├─ GET /wp-json/wc-analytics/reports/revenue/stats                 │
│  └─ GET /wp-json/wc-analytics/reports/customers                     │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  COUPON SYSTEM                                                       │
│  Tables: enoprint_posts (type=shop_coupon), enoprint_postmeta       │
│                                                                      │
│  Coupon Types:                                                       │
│  ├─ Percentage Discount                                             │
│  ├─ Fixed Cart Discount                                             │
│  └─ Fixed Product Discount                                          │
│                                                                      │
│  Features:                                                           │
│  ├─ Usage Restrictions (min/max amounts, products, categories)     │
│  ├─ Usage Limits (per coupon, per user)                            │
│  ├─ Expiry Dates                                                     │
│  ├─ Free Shipping                                                    │
│  └─ Individual Use Only                                              │
│                                                                      │
│  REST API Endpoints:                                                 │
│  ├─ GET  /wp-json/wc/v3/coupons                                     │
│  ├─ POST /wp-json/wc/v3/coupons                                     │
│  └─ PUT  /wp-json/wc/v3/coupons/{id}                                │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  WEBHOOKS & INTEGRATIONS                                             │
│  Tables: enoprint_wc_webhooks                                       │
│                                                                      │
│  Webhook Topics:                                                     │
│  ├─ Order Created                                                    │
│  ├─ Order Updated                                                    │
│  ├─ Order Deleted                                                    │
│  ├─ Product Created                                                  │
│  ├─ Product Updated                                                  │
│  ├─ Product Deleted                                                  │
│  ├─ Customer Created                                                 │
│  ├─ Customer Updated                                                 │
│  └─ Customer Deleted                                                 │
│                                                                      │
│  REST API Endpoints:                                                 │
│  ├─ GET  /wp-json/wc/v3/webhooks                                    │
│  ├─ POST /wp-json/wc/v3/webhooks                                    │
│  └─ PUT  /wp-json/wc/v3/webhooks/{id}                               │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  ADDITIONAL FEATURES                                                 │
│                                                                      │
│  Revolution Slider:                                                  │
│  ├─ Homepage sliders                                                 │
│  ├─ Product showcase sliders                                        │
│  └─ Promotional banners                                              │
│                                                                      │
│  Events Calendar (The Events Calendar):                              │
│  ├─ Event management                                                 │
│  ├─ Event tickets                                                    │
│  └─ Event calendar display                                           │
│                                                                      │
│  Background Jobs (Action Scheduler):                                 │
│  ├─ Scheduled tasks                                                  │
│  ├─ Email sending                                                    │
│  ├─ Data synchronization                                             │
│  └─ Report generation                                                │
└──────────────────────────────────────────────────────────────────────┘
```

---

## Data Flow Diagrams

### Customer Order Flow (E-commerce)

```
┌──────────────────────────────────────────────────────────────────────┐
│  CUSTOMER ORDER PROCESSING FLOW                                      │
└──────────────────────────────────────────────────────────────────────┘

Customer                    EnoPrint Store              Payment Gateway
   │                              │                            │
   │  1. Browse Products          │                            │
   │─────────────────────────────▶│                            │
   │                              │                            │
   │  2. Add to Cart              │                            │
   │─────────────────────────────▶│                            │
   │                              │                            │
   │  3. View Cart                │                            │
   │─────────────────────────────▶│                            │
   │                              │                            │
   │  4. Proceed to Checkout      │                            │
   │─────────────────────────────▶│                            │
   │                              │                            │
   │  5. Enter Billing Info       │                            │
   │─────────────────────────────▶│                            │
   │                              │                            │
   │  6. Select Payment Method    │                            │
   │─────────────────────────────▶│                            │
   │                              │                            │
   │  7. Place Order              │                            │
   │─────────────────────────────▶│                            │
   │                              │  8. Process Payment        │
   │                              │───────────────────────────▶│
   │                              │                            │
   │                              │  9. Payment Confirmation   │
   │                              │◀───────────────────────────│
   │                              │                            │
   │  10. Order Confirmation      │                            │
   │◀─────────────────────────────│                            │
   │                              │                            │
   │  11. Email Confirmation      │                            │
   │◀─────────────────────────────│                            │
   │                              │                            │

Database Updates:
├─ enoprint_wc_orders (New order created)
├─ enoprint_woocommerce_order_items (Line items added)
├─ enoprint_wc_order_stats (Analytics updated)
├─ enoprint_wc_customer_lookup (Customer stats updated)
└─ enoprint_wc_product_meta_lookup (Stock quantities updated)
```

### Domain Registration Flow (BoxBilling)

```
┌──────────────────────────────────────────────────────────────────────┐
│  DOMAIN REGISTRATION WORKFLOW                                        │
└──────────────────────────────────────────────────────────────────────┘

Customer          BoxBilling         Domain Registrar       Payment
   │                  │                      │                 │
   │  1. Search       │                      │                 │
   │    Domain        │                      │                 │
   │─────────────────▶│                      │                 │
   │                  │  2. Check            │                 │
   │                  │    Availability      │                 │
   │                  │─────────────────────▶│                 │
   │                  │                      │                 │
   │                  │  3. Available        │                 │
   │                  │◀─────────────────────│                 │
   │  4. Available    │                      │                 │
   │◀─────────────────│                      │                 │
   │                  │                      │                 │
   │  5. Add to Cart  │                      │                 │
   │─────────────────▶│                      │                 │
   │                  │                      │                 │
   │  6. Checkout     │                      │                 │
   │─────────────────▶│                      │                 │
   │                  │  7. Process          │                 │
   │                  │    Payment           │                 │
   │                  │─────────────────────────────────────▶ │
   │                  │                      │                 │
   │                  │  8. Payment OK       │                 │
   │                  │◀─────────────────────────────────────│
   │                  │  9. Register         │                 │
   │                  │    Domain            │                 │
   │                  │─────────────────────▶│                 │
   │                  │                      │                 │
   │                  │  10. Registered      │                 │
   │                  │◀─────────────────────│                 │
   │  11. Confirmation│                      │                 │
   │◀─────────────────│                      │                 │
   │                  │                      │                 │

Database Updates:
├─ service_domain (New domain record)
├─ client_order (Order created)
├─ invoice (Invoice generated)
├─ invoice_item (Domain charge)
└─ transaction (Payment recorded)
```

---

## Security Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│  SECURITY LAYERS                                                     │
└─────────────────────────────────────────────────────────────────────┘

                           ┌──────────────┐
                           │   Internet   │
                           └──────┬───────┘
                                  │
                           ┌──────▼───────┐
                           │   Firewall   │
                           │   (iptables) │
                           └──────┬───────┘
                                  │
                           ┌──────▼───────┐
                           │  SSL/TLS     │
                           │  (HTTPS)     │
                           └──────┬───────┘
                                  │
                  ┌───────────────┼───────────────┐
                  │               │               │
                  ▼               ▼               ▼
          ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
          │  Web Server  │ │  Web Server  │ │  Web Server  │
          │  (Apache/    │ │  (Apache/    │ │  (Apache/    │
          │   Nginx)     │ │   Nginx)     │ │   Nginx)     │
          └──────┬───────┘ └──────┬───────┘ └──────┬───────┘
                 │                │                │
          ┌──────▼────────────────▼────────────────▼───────┐
          │     Application Security Layer                  │
          │  ├─ Input Validation                            │
          │  ├─ SQL Injection Prevention                    │
          │  ├─ XSS Protection                              │
          │  ├─ CSRF Tokens                                 │
          │  ├─ Rate Limiting                               │
          │  └─ Authentication & Authorization              │
          └──────────────────┬─────────────────────────────┘
                             │
          ┌──────────────────▼─────────────────────────────┐
          │     Database Security Layer                     │
          │  ├─ User Permissions                            │
          │  ├─ Encrypted Connections                       │
          │  ├─ Query Parameterization                      │
          │  └─ Audit Logging                               │
          └──────────────────┬─────────────────────────────┘
                             │
                             ▼
                  ┌─────────────────┐
                  │ MariaDB Database│
                  │    Servers      │
                  └─────────────────┘


Authentication Methods by System:

┌──────────────────────────────────────────────────────────────────────┐
│  BoxBilling (webhost_bill)                                           │
│  ├─ Password: bcrypt ($2y$10$...)                                    │
│  ├─ API Token: 128-char random string                               │
│  ├─ Session: PHP sessions                                            │
│  └─ Two-Factor: Plugin support                                       │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  WordPress (hosting3_col, webhost_wp_enoprint)                       │
│  ├─ Password: phpass (portable PHP password hashing)                │
│  ├─ Cookies: Authentication cookies                                  │
│  ├─ API Keys: WooCommerce REST API                                   │
│  └─ Application Passwords: WordPress 5.6+                            │
└──────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────────┐
│  Custom CMS (hosting3_col2, hosting3_dzm, hosting1_mssa)            │
│  ├─ Password: MD5 (WEAK - NEEDS UPGRADE)                            │
│  ├─ Token: Random numeric token                                      │
│  └─ Session: PHP sessions                                            │
│                                                                      │
│  ⚠️  SECURITY RECOMMENDATION:                                        │
│  Upgrade password hashing from MD5 to bcrypt or Argon2              │
└──────────────────────────────────────────────────────────────────────┘
```

---

## Deployment Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│  RECOMMENDED PRODUCTION DEPLOYMENT                                   │
└─────────────────────────────────────────────────────────────────────┘

                    ┌─────────────────────────┐
                    │    Load Balancer        │
                    │   (nginx/HAProxy)       │
                    └────────┬────────────────┘
                             │
            ┌────────────────┼────────────────┐
            │                │                │
            ▼                ▼                ▼
    ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
    │  Web Server  │ │  Web Server  │ │  Web Server  │
    │    Node 1    │ │    Node 2    │ │    Node 3    │
    │  Apache/Nginx│ │  Apache/Nginx│ │  Apache/Nginx│
    │  PHP-FPM     │ │  PHP-FPM     │ │  PHP-FPM     │
    └──────┬───────┘ └──────┬───────┘ └──────┬───────┘
           │                │                │
           └────────────────┼────────────────┘
                            │
                            ▼
                ┌───────────────────────┐
                │   Redis/Memcached     │
                │   (Session & Cache)   │
                └───────────────────────┘
                            │
                            ▼
            ┌───────────────────────────────┐
            │    MariaDB Cluster            │
            │  ┌──────────┬──────────────┐  │
            │  │  Master  │  Slave(s)    │  │
            │  │  (R/W)   │  (Read Only) │  │
            │  └──────────┴──────────────┘  │
            └───────────────────────────────┘
                            │
                            ▼
                ┌───────────────────────┐
                │   Backup Storage      │
                │  (Daily Backups)      │
                └───────────────────────┘

Additional Components:
├─ CDN (CloudFlare/AWS CloudFront) for static assets
├─ File Storage (AWS S3/Local NFS) for uploads
├─ Monitoring (Prometheus/Grafana)
├─ Logging (ELK Stack)
└─ Backup (Automated daily backups with 30-day retention)
```

---

## Network Diagram (Mermaid)

```mermaid
graph TB
    Internet[Internet/Users]

    subgraph Frontend
        MSSA[MSSA Website]
        COL_WP[COL WordPress]
        COL_CAT[COL Catalog]
        DZM[DZM Catalog]
        BOXB[BoxBilling Portal]
        ENOP[EnoPrint Store]
    end

    subgraph Database_Layer
        DB1[(hosting1_mssa)]
        DB2[(hosting3_col)]
        DB3[(hosting3_col2)]
        DB4[(hosting3_dzm)]
        DB5[(webhost_bill)]
        DB6[(webhost_wp_enoprint)]
    end

    subgraph External_Services
        REGISTRAR[Domain Registrars]
        CPANEL[cPanel Servers]
        PAYPAL[PayPal]
        STRIPE[Stripe]
    end

    Internet --> MSSA
    Internet --> COL_WP
    Internet --> COL_CAT
    Internet --> DZM
    Internet --> BOXB
    Internet --> ENOP

    MSSA --> DB1
    COL_WP --> DB2
    COL_CAT --> DB3
    DZM --> DB4
    BOXB --> DB5
    ENOP --> DB6

    BOXB --> REGISTRAR
    BOXB --> CPANEL
    BOXB --> PAYPAL
    ENOP --> PAYPAL
    ENOP --> STRIPE
```

---

## Integration Map

```
┌─────────────────────────────────────────────────────────────────────┐
│  CURRENT & POTENTIAL INTEGRATIONS                                    │
└─────────────────────────────────────────────────────────────────────┘

BoxBilling Platform ────────┬────────────┬─────────────┐
                            │            │             │
                            ▼            ▼             ▼
                    Domain Registrar  cPanel      Payment Gateways
                    ├─ Namecheap     ├─ WHM       ├─ PayPal
                    ├─ GoDaddy       └─ API       ├─ Stripe
                    └─ Custom API                 └─ Bank Transfer

EnoPrint WooCommerce ───────┬────────────┬─────────────┐
                            │            │             │
                            ▼            ▼             ▼
                    Payment Gateways Shipping    Email Marketing
                    ├─ PayPal       ├─ FedEx     ├─ MailChimp
                    ├─ Stripe       ├─ UPS       └─ SendGrid
                    └─ Bank         └─ DHL

Potential Integration: Cross-Platform SSO
┌────────────────────────────────────────────────────────────────────┐
│  Unified Authentication Service (OAuth 2.0)                         │
│  ├─ BoxBilling (Primary Identity Provider)                         │
│  ├─ WordPress Sites (OAuth Client)                                 │
│  ├─ Custom CMS Sites (OAuth Client)                                │
│  └─ WooCommerce (OAuth Client)                                     │
└────────────────────────────────────────────────────────────────────┘

Potential Integration: Centralized Product Management
┌────────────────────────────────────────────────────────────────────┐
│  Product API Gateway                                                │
│  ├─ Source: COL Catalog (hosting3_col2)                           │
│  ├─ Source: DZM Catalog (hosting3_dzm)                            │
│  ├─ Destination: EnoPrint WooCommerce                             │
│  ├─ Destination: BoxBilling Product Catalog                       │
│  └─ Destination: WordPress Sites                                   │
└────────────────────────────────────────────────────────────────────┘
```

---

## Conclusion

This network map provides a comprehensive view of all database systems, their interconnections, API endpoints, and data flows. Use this documentation as a reference for:

- System integration planning
- Security audits
- Performance optimization
- Disaster recovery planning
- Development of new features
- API integration

**Document Version:** 1.0
**Last Updated:** 2025-10-02
