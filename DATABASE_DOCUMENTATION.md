# Database Systems Documentation

## Overview
This documentation maps all database systems, endpoints, and features across 6 SQL databases.

**Last Updated:** 2025-10-02

---

## Table of Contents
1. [Database Systems Overview](#database-systems-overview)
2. [Database 1: hosting1_mssa - MSSA Marketing Platform](#database-1-hosting1_mssa---mssa-marketing-platform)
3. [Database 2: hosting3_col - COL WordPress Site](#database-2-hosting3_col---col-wordpress-site)
4. [Database 3: hosting3_col2 - COL Product Catalog](#database-3-hosting3_col2---col-product-catalog)
5. [Database 4: hosting3_dzm - DZM Product Catalog](#database-4-hosting3_dzm---dzm-product-catalog)
6. [Database 5: webhost_bill - BoxBilling Hosting Platform](#database-5-webhost_bill---boxbilling-hosting-platform)
7. [Database 6: webhost_wp_enoprint - EnoPrint E-commerce](#database-6-webhost_wp_enoprint---enoprint-e-commerce)
8. [API Endpoints Reference](#api-endpoints-reference)
9. [Cross-Database Relationships](#cross-database-relationships)

---

## Database Systems Overview

| Database Name | Type | Purpose | Tables Count | Primary Technology |
|--------------|------|---------|--------------|-------------------|
| hosting1_mssa | Marketing/Portfolio | Industrial company website | 19 | Custom CMS |
| hosting3_col | WordPress | WordPress CMS for COL company | 19 | WordPress |
| hosting3_col2 | Product Catalog | COL product showcase & management | 15 | Custom CMS |
| hosting3_dzm | Product Catalog | DZM mosquito screen products | 14 | Custom CMS |
| webhost_bill | Billing Platform | Web hosting billing & management | 62 | BoxBilling |
| webhost_wp_enoprint | E-commerce | WordPress WooCommerce store | 58 | WordPress + WooCommerce |

---

## Database 1: hosting1_mssa - MSSA Marketing Platform

### Purpose
Industrial company marketing and portfolio management system.

### Database Tables

#### Core Content Tables

##### `activity`
Company activities and events management
- **Columns:** id, activity_id, title, date, description, featured
- **Purpose:** Track company activities and news
- **Related Tables:** activity_photos

##### `activity_photos`
Photo gallery for activities
- **Columns:** id, activity_id, photo_id, main
- **Relationships:** activity.activity_id → activity_photos.activity_id

##### `events`
Event management system
- **Columns:** id, event_id, title, date, description, location, featured
- **Related Tables:** events_photos

##### `events_photos`
Event image gallery
- **Relationships:** events.event_id → events_photos.event_id

##### `newsletter`
Newsletter management
- **Columns:** id, newsletter_id, title, date, content
- **Related Tables:** newsletter_photos

##### `press`
Press releases and media
- **Columns:** id, press_id, title, date, description, featured
- **Related Tables:** press_photos

##### `notable_projects`
Showcase of company projects
- **Columns:** id, project_id, name, description, location, completion_date, client, value

#### Business Process Tables

##### `automation`
Automation systems and solutions offered
- **Columns:** id, automation_id, name, description, specifications

##### `fabrication`
Fabrication services and capabilities
- **Columns:** id, fabrication_id, type, description, materials

##### `workscope`
Work scope definitions
- **Columns:** id, workscope_id, title, description

##### `scope`
Project scope management
- **Columns:** id, scope_id, title, description, category

##### `listing`
General listings/directory
- **Columns:** id, listing_id, title, description, category

#### Media & Personnel

##### `photos`
Central photo repository
- **Columns:** id, product_id, photo_id, main

##### `videos`
Video content management
- **Columns:** id, video_id, name, url

##### `personnel`
Team/staff management
- **Columns:** id, personnel_id, name, position, department, bio, photo_id

#### Configuration

##### `sub_colors`
Color scheme configuration
- **Columns:** id, parent_id, color_code

##### `users`
Administrative users
- **Columns:** id, user_name, password, token, role, status
- **Security:** Password hashing, token-based authentication

---

## Database 2: hosting3_col - COL WordPress Site

### Purpose
Standard WordPress installation for COL company website.

### Key WordPress Tables

#### Core WordPress

##### `wp_posts`
All content (posts, pages, custom post types)
- **Post Types:** post, page, attachment, revision, nav_menu_item
- **Columns:** ID, post_author, post_date, post_content, post_title, post_status, post_type

##### `wp_postmeta`
Post metadata (custom fields)
- **Relationships:** wp_posts.ID → wp_postmeta.post_id

##### `wp_comments`
Comment system
- **Columns:** comment_ID, comment_post_ID, comment_author, comment_content, comment_date

##### `wp_users`
User accounts
- **Columns:** ID, user_login, user_pass, user_email, user_registered

##### `wp_usermeta`
User metadata
- **Relationships:** wp_users.ID → wp_usermeta.user_id

#### Taxonomy System

##### `wp_terms`
Taxonomy terms (categories, tags)
- **Columns:** term_id, name, slug

##### `wp_term_taxonomy`
Taxonomy classification
- **Columns:** term_taxonomy_id, term_id, taxonomy, description, parent

##### `wp_term_relationships`
Content-to-term relationships
- **Relationships:** wp_posts.ID → wp_term_relationships.object_id

#### Gallery Plugin

##### `wp_ngg_gallery`
NextGEN Gallery galleries
- **Columns:** gid, name, path, title, description

##### `wp_ngg_pictures`
Gallery images
- **Columns:** pid, galleryid, filename, description, alttext

##### `wp_ngg_album`
Gallery albums
- **Columns:** id, name, sortorder, albumdesc

#### Redirection Plugin

##### `wp_redirection_items`
URL redirects
- **Columns:** id, url, match_url, action_code, action_data

##### `wp_redirection_logs`
Redirect access logs

##### `wp_redirection_404`
404 error tracking

#### Configuration

##### `wp_options`
Site settings and configuration
- **Key Options:** siteurl, home, blogname, admin_email, active_plugins, theme

##### `wp_links`
Blogroll/link manager

---

## Database 3: hosting3_col2 - COL Product Catalog

### Purpose
Industrial door and shutter product catalog and management system for COL company.

### Database Tables

#### Product Management

##### `products`
Main product catalog
- **Columns:** id, product_id, name, details, additional, description, category_id, featured
- **Key Products:**
  - COL Transparent V Polycarbonate Roller Shutter (product_id: 671646)
  - COL Fire Resistant Roller Shutter (product_id: 387240)
  - COL Perforated Pin Hole Roller Shutter (product_id: 714162)
  - COL Light & Heavy Duty Roller Shutter (product_id: 722793)
  - COL Tru V Roller Shutter (product_id: 987009)
  - COL Col A Door Roller Shutter (product_id: 334607)
  - COL High Speed Door (product_id: 869067)
  - COL Aluminium Grille Roller Shutter (product_id: 134276)
  - COL Aluminium Insulated Roller Shutter (product_id: 801604)
  - COL Folding Door (product_id: 198624)
  - COL Safety Guardrail (product_id: 136285)
  - COL Anti Climb Fencing (product_id: 754075)

##### `photos`
Product images
- **Columns:** id, product_id, photo_id, main
- **Relationships:** products.product_id → photos.product_id
- **Image Count:** 285+ product images

##### `categories`
Product categories
- **Columns:** id, name
- **Categories:**
  - COL Transparent V Polycarbonate Roller Shutter
  - COL Fire Resistant Roller Shutter
  - COL Perforated Pin Hole Roller Shutter
  - COL Light & Heavy Duty Roller Shutter
  - COL Tru V Roller Shutter
  - COL Folding Door
  - COL Aluminium Insulated Roller Shutter
  - COL Aluminium Grille Roller Shutter
  - COL High speed door
  - COL Safety Guardrail
  - COL Anti Climb Fencing
  - COL Col A Door Roller Shutter

##### `category_photos`
Category images
- **Relationships:** categories.id → category_photos.category_id

##### `sub_categories`
Sub-category organization
- **Columns:** id, parent_id, name
- **Relationships:** categories.id → sub_categories.parent_id

#### Documentation

##### `pdf_details`
Product PDF brochures and documentation
- **Columns:** pdf_file_id, product_details_id, pdf_name, pdf_size, date_created
- **Sample PDFs:**
  - AM-850SH-AmView-15.pdf (1.1MB)
  - PICA-DIV12E4-8.pdf (557KB)
  - PICA-DI36A.pdf (387KB)
  - Reply_Form-1.pdf (448KB)

#### Project Showcase

##### `project_references`
Completed projects portfolio
- **Columns:** id, references_id, title, completion, main
- **Notable Projects:**
  - Bank Islam Malaysia Berhad (2019)
  - Sunway Velocity Phase 3A
  - Bank Rakyat Malaysia (2019)
  - MRT Sri Kembangan
  - CIMB Bank HQ, Kuala Lumpur
  - Hong Leong Bank HQ, Kuala Lumpur
  - Ikano Power Center, Mutiara Damansara
  - Bank Simpanan Nasional Malaysia
  - Menara Dayabumi, Kuala Lumpur

#### News & Media

##### `news`
Company news and updates
- **Columns:** id, news_id, name, category, date, description, featured

##### `news_photos`
News article images
- **Relationships:** news.news_id → news_photos.news_id

#### Recognition

##### `recognition`
Company certifications and awards
- **Columns:** id, recognition_id, name, title, featured
- **Types:**
  - Company's Official Certificates
  - ISO Certificates
  - Malaysia Industrial Design Registration Certificates
  - Malaysia Trademark Certificates
  - Fire Resistant Assessment Certificates

##### `recognition_photos`
Certification images
- **Relationships:** recognition.recognition_id → recognition_photos.recognition_id

#### Careers

##### `career`
Job listings
- **Columns:** id, career_id, position, description

##### `career_photos`
Career page images

#### Administration

##### `users`
Admin user accounts
- **Columns:** id, user_name, password, token
- **Security:** MD5 hashed passwords
- **Active User:** admin (token: 7185105)

---

## Database 4: hosting3_dzm - DZM Product Catalog

### Purpose
Product catalog for mosquito screens, security mesh, and window/door protection systems.

### Database Tables

#### Product Management

##### `products`
Product catalog
- **Columns:** id, product_id, code, name, description, category_id, sub_category_id, sub_category_level_2, video_link, featured
- **Product Count:** 64 products
- **Sample Products:**
  - 50 sliding type insect screen (code: 020, 026)
  - G4 anti-cut Section screen (code: 037)
  - Folding Screen (code: 038)
  - Low rail folding screen (code: 042)
  - Rolling Screen (code: 043)
  - Two way folding screen (code: 040)
  - Invisible grille (code: 049)
  - Fix screen mosquito net (code: 027)

##### `photos`
Product images
- **Columns:** id, product_id, photo_id, main, image_type, popup_flag
- **Image Count:** 157+ images
- **Relationships:** products.product_id → photos.product_id

##### `desc_photos`
Product description images
- **Columns:** id, product_id, photo_id, main

##### `categories`
Product categories
- **Columns:** id, name
- **Main Categories:**
  - Anti Mosquito Screen / Insect Screen Doors & Windows (id: 12)
  - Security Mesh Screen for Doors & Windows (id: 13)
  - Solid Aluminium Grille with Mosquito Netting (id: 14)
  - Others (id: 16)

##### `sub_categories`
Sub-category hierarchy
- **Columns:** id, parent_id, name
- **Levels:** 2-level categorization

##### `sub_categories_level_2`
Third-level categorization
- **Columns:** id, parent_id, name, name_cn (Chinese name support)

#### Project Portfolio

##### `job_references`
Completed installations
- **Columns:** id, job_id, code, name, location, description, category_id, featured
- **Sample Projects:**
  - Desa Parkcity-Adiva (code: 002)
  - Various test projects

##### `job_categories`
Project classification
- **Categories:** Category 1-4

##### `location`
Project locations
- **Columns:** id, location_id, location, city, postcode, state, country
- **Locations:**
  - Sunway Velocity, Cheras
  - Kepong, Kuala Lumpur
  - Various Malaysian locations

##### `projects`
Major project showcase
- **Count:** 28 international projects
- **Notable Projects:**
  - Hitachi Bangi
  - Subang Parade
  - Holiday Inn Johor
  - Aeon Melaka
  - Phillips Singapore
  - Binh Duong Province Administrative Center, Vietnam
  - Vincom Mega Mall Times City, Vietnam
  - Crowne Plaza Vientiane Complex Hotel, Vietnam
  - Wheelock Place Singapore
  - Centarus Pakistan

#### Documentation

##### `pdf_details`
Product brochures and technical documentation
- **Columns:** pdf_file_id, product_details_id, news_id, title, pdf_name, pdf_size, date_created
- **Sample Documents:**
  - MT-08022017_FINAL_LO_-1.pdf (1.5MB)
  - MX-12012017_FINAL-FA-RE_LO_.pdf (11.9MB)
  - Brochure-GD-GDS-W_FA-HR.pdf (7.7MB)
  - Genius-GPT-catalogue.pdf (1.6MB)
  - Genius-GPC-catalogue-2015.pdf (2.5MB)

#### Media

##### `videos`
Product demonstration videos
- **Columns:** id, video_id, name
- **Platform:** YouTube embedded videos
- **Sample Videos:**
  - https://www.youtube.com/embed/JGwWNGJdvx8
  - https://www.youtube.com/embed/papuvlVeZg8

#### Customer Interaction

##### `contact`
Contact form submissions
- **Columns:** id, name, email, phone, subject, message, date_created

#### Administration

##### `users`
System administrators
- **Columns:** id, user_name, password, token
- **Users:**
  - dzm_admin
  - dzmadmin
  - admin

---

## Database 5: webhost_bill - BoxBilling Hosting Platform

### Purpose
Complete web hosting billing and management platform (BoxBilling system).

### Database Tables

#### Client Management

##### `client`
Customer accounts
- **Columns:** id, aid, client_group_id, role, auth_type, email, pass, salt, status, email_approved, tax_exempt, type, first_name, last_name, gender, birthday, phone_cc, phone, company, company_vat, company_number, address_1, address_2, city, state, postcode, country, document_type, document_nr, notes, currency, lang, ip, api_token, referred_by, custom_1-10, created_at, updated_at
- **Status Values:** active, suspended, canceled
- **Custom Fields:** 10 custom fields for extensibility
- **Sample Clients:**
  - Jojo Khoo (eang_cool@yahoo.com)
  - Eang Khoo (eang@enovation.my)

##### `client_group`
Customer groups/segments
- **Groups:** Default, Premium, etc.

##### `client_balance`
Client account balance tracking
- **Columns:** id, client_id, type, rel_id, amount, description, created_at, updated_at
- **Transaction Types:** gift, invoice, refund

##### `client_order`
Customer orders
- **Columns:** id, client_id, product_id, form_id, promo_id, promo_recurring, promo_used, group_id, group_master, and more
- **Relationships:**
  - client.id → client_order.client_id
  - product.id → client_order.product_id

##### `client_order_meta`
Order metadata/custom fields

##### `client_order_status`
Order status definitions
- **Status Types:** pending, active, suspended, canceled, completed

##### `client_password_reset`
Password reset tokens
- **Columns:** id, client_id, hash, ip, created_at, updated_at

#### Activity Tracking

##### `activity_client_history`
Client activity logs
- **Purpose:** Track all client actions

##### `activity_admin_history`
Admin activity logs
- **Purpose:** Audit trail for admin actions

##### `activity_client_email`
Client email communications log

##### `activity_system`
System-level activity tracking

#### Product Management

##### `product`
Service products catalog
- **Columns:** id, type, title, slug, description, unit, priority, icon_url, allow_quantity_select, stock_control, quantity_in_stock, setup, pricing, config, form_id, product_category_id, upgrades, addons, status, hidden, created_at, updated_at
- **Product Types:** hosting, domain, downloadable, license, membership, custom, solusvm

##### `product_category`
Product categorization
- **Columns:** id, title, description

##### `product_payment`
Product payment options
- **Columns:** id, product_id, gateway_id, enabled, priority

#### Domain Services

##### `service_domain`
Domain registration services
- **Columns:** id, client_id, tld_registrar_id, sld, tld, ns1, ns2, ns3, ns4, period, privacy, locked, transfer_code, action, contact_email, contact_company, contact_first_name, contact_last_name, contact_address1, contact_address2, contact_city, contact_state, contact_postcode, contact_country, contact_phone_cc, contact_phone, details, synced_at, registered_at, expires_at, created_at, updated_at
- **Sample Domains:** mysticker4u.com
- **Features:**
  - WHOIS privacy
  - Domain locking
  - Transfer codes (EPP)
  - Custom nameservers (NS1-NS4)
  - Contact information management

##### `tld`
Top-level domain configuration
- **Columns:** id, tld, price_registration, price_renew, price_transfer, active, allow_register, allow_transfer, min_years

##### `tld_registrar`
Domain registrar integration
- **Columns:** id, name, registrar, config, test_mode

#### Hosting Services

##### `service_hosting`
Web hosting services
- **Columns:** id, client_id, service_hosting_server_id, service_hosting_hp_id, sld, tld, reseller, username, pass, domain
- **Relationships:**
  - service_hosting_server.id → service_hosting.service_hosting_server_id
  - service_hosting_hp.id → service_hosting.service_hosting_hp_id

##### `service_hosting_server`
Hosting server configuration
- **Columns:** id, name, ip, hostname, ns1, ns2, ns3, ns4, manager, username, password, accesshash, port, config, max_accounts, ns_ips, active, created_at, updated_at
- **Server Managers:** cPanel, DirectAdmin, Plesk, Custom

##### `service_hosting_hp`
Hosting plans
- **Columns:** id, name, quota, bandwidth, max_ftp, max_sql, max_pop, max_sub, max_park, max_addon, config

#### Other Services

##### `service_downloadable`
Downloadable products
- **Columns:** id, client_id, product_download_id, downloads_limit, downloads_count

##### `service_license`
Software licenses
- **Columns:** id, client_id, license_key, validate_ip, validate_host, validate_path, ips, hosts, paths

##### `service_membership`
Membership services

##### `service_custom`
Custom service types
- **Columns:** id, client_id, f_text, f_textarea, f_radio, f_checkbox, f_select, f_file

##### `service_solusvm`
SolusVM VPS integration
- **Columns:** id, client_id, virtualization, node, node_group, vserver_id, type, template, hostname, root_password, username, plan, os, bootstrap, cpu, cpu_units, memory, disk, ips, ipv6, status, config

#### Financial Management

##### `invoice`
Invoices
- **Columns:** id, client_id, form_id, hash, gateway_id, taxrate, tax_name, currency, discount, status, notes, serie_nr, nr, approved, due_at, reminded_at, paid_at, created_at, updated_at
- **Status Types:** unpaid, paid, refunded, canceled

##### `invoice_item`
Invoice line items
- **Columns:** id, invoice_id, type, rel_id, task, status, quantity, unit, price, charged, taxed, description, period

##### `transaction`
Payment transactions
- **Columns:** id, invoice_id, client_id, txn_id, txn_status, gateway, gateway_id, amount, currency, type, status, ip, error, note, validate_ipn, created_at, updated_at
- **Gateway Types:** PayPal, Stripe, Bank Transfer, etc.

#### Payment Gateways

##### `pay_gateway`
Payment gateway configuration
- **Columns:** id, name, gateway, accepted_currencies, enabled, allow_single, allow_recurrent, config, test_mode

#### Shopping Cart

##### `cart`
Shopping carts
- **Columns:** id, client_id, currency_id, promo_id, session_id, created_at, updated_at

##### `cart_product`
Cart items
- **Columns:** id, cart_id, product_id, options

#### Support System

##### `support_ticket`
Support tickets
- **Columns:** id, client_id, support_helpdesk_id, support_pr_id, subject, status, priority, rel_type, rel_id, rel_task, rel_new_value, rel_status, created_at, updated_at
- **Status:** open, on_hold, closed
- **Priority:** low, normal, high, emergency

##### `support_ticket_message`
Ticket messages/replies
- **Columns:** id, support_ticket_id, client_id, admin_id, content, ip, created_at, updated_at

##### `support_ticket_note`
Internal ticket notes
- **Columns:** id, support_ticket_id, admin_id, note, created_at, updated_at

##### `support_helpdesk`
Support departments
- **Columns:** id, name, email, can_open_ticket, signature, created_at, updated_at

##### `support_pr`
Predefined responses
- **Columns:** id, support_pr_category_id, title, content, created_at, updated_at

##### `support_pr_category`
Response categories

#### Public Ticket System

##### `support_p_ticket`
Public/guest tickets

##### `support_p_ticket_message`
Public ticket messages

#### Knowledge Base

##### `kb_article`
Knowledge base articles
- **Columns:** id, kb_article_category_id, status, title, slug, content, views, created_at, updated_at

##### `kb_article_category`
KB categories
- **Columns:** id, title, description, created_at, updated_at

#### Marketing

##### `promo`
Promotional codes
- **Columns:** id, code, type, value, maxuses, used, start_at, end_at, active, freesetup, once_per_client, recurring, products, periods, client_groups, created_at, updated_at
- **Promo Types:** percentage, absolute

##### `subscription`
Recurring subscriptions
- **Columns:** id, client_id, gateway_id, rel_type, rel_id, sid, status, period, amount, currency, created_at, updated_at

#### Forms

##### `form`
Custom forms
- **Columns:** id, name, style, created_at, updated_at

##### `form_field`
Form fields
- **Columns:** id, form_id, name, label, hide_label, description, type, default_value, required, readonly, show_initial, show_middle, show_prefix, show_suffix, text_size, options, created_at, updated_at

#### Communication

##### `email_template`
Email templates
- **Columns:** id, action_code, category, subject, content, description, signature, enabled, vars, created_at, updated_at

##### `mod_email_queue`
Email queue
- **Columns:** id, recipient, sender, subject, content, to_name, from_name, client_id, admin_id, priority, tries, status, created_at, updated_at

##### `mod_massmailer`
Mass email campaigns

#### Forum

##### `forum`
Forum categories
- **Columns:** id, category, priority, slug, status, created_at, updated_at

##### `forum_topic`
Forum topics
- **Columns:** id, forum_id, client_id, title, slug, status, sticky, views, created_at, updated_at

##### `forum_topic_message`
Forum posts
- **Columns:** id, forum_topic_id, client_id, message, ip, points, created_at, updated_at

#### Blog

##### `post`
Blog posts
- **Columns:** id, admin_id, title, slug, status, image, section, content, publish_at, published_at, expires_at, created_at, updated_at

#### Administration

##### `admin`
Admin users
- **Columns:** id, role, admin_group_id, email, pass, salt, name, signature, protected, status, api_token, permissions, created_at, updated_at
- **Roles:** admin, staff
- **Security:** bcrypt password hashing
- **API Access:** api_token field for API authentication

##### `admin_group`
Admin groups/roles
- **Groups:** Administrators, Support

#### Extensions

##### `extension`
Installed extensions/modules
- **Columns:** id, type, name, version, description, manifest, status, created_at, updated_at

##### `extension_meta`
Extension metadata/settings
- **Columns:** id, extension, meta_key, meta_value, created_at, updated_at

#### System Configuration

##### `setting`
System settings
- **Columns:** param, value, public, category, hash, created_at, updated_at
- **Categories:** general, invoice, email, etc.

##### `currency`
Currency configuration
- **Columns:** code, title, conversion_rate, format, price_format, is_default, created_at, updated_at

##### `tax`
Tax rules
- **Columns:** id, level, name, taxrate, country, state, created_at, updated_at

#### Queue System

##### `queue`
Job queue
- **Columns:** id, mod, timeout, iteration, created_at, updated_at

##### `queue_message`
Queued messages
- **Columns:** id, queue_id, handle, handler, status, execute_at, created_at, updated_at

#### API & Sessions

##### `api_request`
API request log
- **Columns:** id, ip, request, created_at
- **Sample Endpoints:**
  - /billing/api/guest/staff/login
  - /billing/api/admin/currency/update
  - /billing/api/admin/client/create
  - /billing/api/guest/servicedomain/check
  - /billing/api/guest/cart/add_item
  - /billing/api/client/cart/checkout
  - /billing/api/admin/invoice/gateway_update

##### `session`
User sessions
- **Columns:** id, modified_at, lifetime, data

---

## Database 6: webhost_wp_enoprint - EnoPrint E-commerce

### Purpose
WordPress + WooCommerce e-commerce platform for EnoPrint business.

### Database Tables

#### WordPress Core

##### `enoprint_posts`
All content
- **Post Types:** post, page, product, shop_order, shop_coupon, attachment
- **Columns:** ID, post_author, post_date, post_content, post_title, post_status, post_type, comment_count

##### `enoprint_postmeta`
Post metadata
- **Relationships:** enoprint_posts.ID → enoprint_postmeta.post_id
- **WooCommerce Fields:** _price, _regular_price, _sale_price, _stock, _sku, etc.

##### `enoprint_users`
User accounts
- **Columns:** ID, user_login, user_pass, user_nicename, user_email, user_url, user_registered, user_status, display_name

##### `enoprint_usermeta`
User metadata
- **Relationships:** enoprint_users.ID → enoprint_usermeta.user_id
- **WooCommerce Fields:** billing_address, shipping_address, customer data

##### `enoprint_comments`
Comments and reviews
- **Product Reviews:** comment_type = 'review'

##### `enoprint_commentmeta`
Comment metadata

##### `enoprint_options`
Site configuration
- **Key Options:**
  - siteurl, home
  - woocommerce_store_address
  - woocommerce_currency
  - active_plugins
  - current_theme

##### `enoprint_links`
Link manager

#### Taxonomy System

##### `enoprint_terms`
Taxonomy terms
- **Taxonomies:** category, post_tag, product_cat, product_tag, product_type, product_visibility

##### `enoprint_term_taxonomy`
Taxonomy definitions

##### `enoprint_termmeta`
Term metadata

##### `enoprint_term_relationships`
Content-term associations

#### WooCommerce Core

##### `enoprint_wc_orders`
Customer orders (HPOS - High Performance Order Storage)
- **Columns:** id, status, currency, type, tax_amount, total_amount, customer_id, billing_email, billing_first_name, billing_last_name, billing_address_1, billing_address_2, billing_city, billing_state, billing_postcode, billing_country, billing_phone, shipping_first_name, shipping_last_name, shipping_address_1, shipping_city, shipping_state, shipping_postcode, shipping_country, date_created_gmt, date_updated_gmt, date_paid_gmt, date_completed_gmt
- **Order Statuses:** pending, processing, on-hold, completed, cancelled, refunded, failed

##### `enoprint_wc_orders_meta`
Order metadata

##### `enoprint_wc_order_addresses`
Order address data (HPOS)
- **Address Types:** billing, shipping

##### `enoprint_wc_order_operational_data`
Order operational data (HPOS)

##### `enoprint_woocommerce_order_items`
Order line items
- **Item Types:** line_item, shipping, tax, coupon, fee

##### `enoprint_woocommerce_order_itemmeta`
Order item metadata
- **Common Fields:** _product_id, _variation_id, _qty, _tax_class, _line_total, _line_tax

#### WooCommerce Analytics

##### `enoprint_wc_order_stats`
Order statistics for analytics
- **Columns:** order_id, parent_id, date_created, num_items_sold, total_sales, tax_total, shipping_total, net_total, returning_customer, status, customer_id

##### `enoprint_wc_order_product_lookup`
Product sales analytics
- **Columns:** order_item_id, order_id, product_id, variation_id, customer_id, date_created, product_qty, product_net_revenue, product_gross_revenue, coupon_amount, tax_amount, refund_amount

##### `enoprint_wc_order_coupon_lookup`
Coupon usage analytics

##### `enoprint_wc_order_tax_lookup`
Tax analytics

##### `enoprint_wc_customer_lookup`
Customer analytics
- **Columns:** customer_id, user_id, username, first_name, last_name, email, date_last_active, date_registered, country, postcode, city, state

#### Product Management

##### `enoprint_wc_product_meta_lookup`
Product metadata lookup table
- **Columns:** product_id, sku, virtual, downloadable, min_price, max_price, onsale, stock_quantity, stock_status, rating_count, average_rating, total_sales

##### `enoprint_wc_product_attributes_lookup`
Product attributes for filtering

##### `enoprint_wc_category_lookup`
Product category relationships

##### `enoprint_woocommerce_attribute_taxonomies`
Custom product attributes
- **Columns:** attribute_id, attribute_name, attribute_label, attribute_type, attribute_orderby, attribute_public

##### `enoprint_woocommerce_downloadable_product_permissions`
Digital download permissions
- **Columns:** permission_id, download_id, product_id, order_id, order_key, user_email, user_id, downloads_remaining, access_granted, access_expires, download_count

##### `enoprint_wc_product_download_directories`
Download directory whitelist

#### Shipping & Tax

##### `enoprint_woocommerce_shipping_zones`
Shipping zones
- **Columns:** zone_id, zone_name, zone_order

##### `enoprint_woocommerce_shipping_zone_locations`
Zone locations (countries, states, postcodes)

##### `enoprint_woocommerce_shipping_zone_methods`
Shipping methods per zone
- **Methods:** flat_rate, free_shipping, local_pickup

##### `enoprint_woocommerce_tax_rates`
Tax rates
- **Columns:** tax_rate_id, tax_rate_country, tax_rate_state, tax_rate, tax_rate_name, tax_rate_priority, tax_rate_compound, tax_rate_shipping, tax_rate_order, tax_rate_class

##### `enoprint_woocommerce_tax_rate_locations`
Tax rate location rules

##### `enoprint_wc_tax_rate_classes`
Tax rate classes

#### Payment & Sessions

##### `enoprint_woocommerce_payment_tokens`
Saved payment methods
- **Columns:** token_id, gateway_id, token, user_id, type, is_default

##### `enoprint_woocommerce_payment_tokenmeta`
Payment token metadata

##### `enoprint_woocommerce_sessions`
Customer sessions
- **Columns:** session_id, session_key, session_value, session_expiry

#### API & Webhooks

##### `enoprint_woocommerce_api_keys`
REST API keys
- **Columns:** key_id, user_id, description, permissions, consumer_key, consumer_secret, truncated_key, last_access

##### `enoprint_wc_webhooks`
Webhook configuration
- **Columns:** webhook_id, status, name, user_id, delivery_url, secret, topic, date_created, date_modified, api_version, failure_count, pending_delivery

#### Rate Limiting & Stock

##### `enoprint_wc_rate_limits`
API rate limiting

##### `enoprint_wc_reserved_stock`
Reserved stock during checkout
- **Columns:** order_id, product_id, stock_quantity, timestamp, expires

#### Admin Features

##### `enoprint_wc_admin_notes`
Admin notifications and notes
- **Columns:** note_id, name, type, locale, title, content, content_data, status, source, date_created, date_reminder, is_snoozable, layout, image, is_deleted, is_read, icon

##### `enoprint_wc_admin_note_actions`
Admin note actions (buttons)

#### Revolution Slider

##### `enoprint_revslider_sliders`
Slider configurations

##### `enoprint_revslider_slides`
Individual slides

##### `enoprint_revslider_static_slides`
Static/default slides

##### `enoprint_revslider_layer_animations`
Slide animations

##### `enoprint_revslider_navigations`
Slider navigation styles

##### `enoprint_revslider_css`
Custom CSS for sliders

##### Backup Tables
- `enoprint_revslider_sliders_bkp`
- `enoprint_revslider_slides_bkp`
- `enoprint_revslider_static_slides_bkp`
- `enoprint_revslider_layer_animations_bkp`
- `enoprint_revslider_navigations_bkp`
- `enoprint_revslider_css_bkp`

#### Background Jobs

##### `enoprint_actionscheduler_actions`
Scheduled actions
- **Columns:** action_id, hook, status, scheduled_date_gmt, scheduled_date_local, args, schedule, group_id, attempts, last_attempt_gmt, last_attempt_local, claim_id, extended_args

##### `enoprint_actionscheduler_claims`
Action scheduler claims (for distributed processing)

##### `enoprint_actionscheduler_groups`
Action groups

##### `enoprint_actionscheduler_logs`
Action execution logs

#### Events Calendar

##### `enoprint_e_events`
Events (The Events Calendar plugin)
- **Columns:** id, post_id, event_start_date, event_end_date, event_all_day, event_show_map, event_show_map_link, event_timezone, event_currency_symbol, event_currency_position, event_cost_description

#### Custom Product Taxonomies

##### `enoprint_categorymeta`
Category metadata

##### `enoprint_product_catmeta`
Product category metadata

##### `enoprint_member_catmeta`
Member category metadata (if membership feature exists)

##### `enoprint_portfolio_catmeta`
Portfolio category metadata (if portfolio feature exists)

#### Logging

##### `enoprint_woocommerce_log`
WooCommerce log entries
- **Columns:** log_id, timestamp, level, source, message, context

---

## API Endpoints Reference

### BoxBilling Platform (webhost_bill)

#### Guest/Public Endpoints

**Authentication:**
- `POST /billing/api/guest/staff/login` - Staff login
- `POST /billing/api/guest/client/login` - Client login

**Domain Services:**
- `GET /billing/api/guest/servicedomain/check` - Check domain availability
- `GET /billing/api/guest/servicedomain/pricing` - Get domain pricing

**Shopping Cart:**
- `POST /billing/api/guest/cart/add_item` - Add item to cart
- `GET /billing/api/guest/cart/get` - Get cart contents

**Invoices:**
- `POST /billing/api/guest/invoice/update` - Update invoice

#### Client Endpoints

**Cart Management:**
- `POST /billing/api/client/cart/checkout` - Process checkout
- `GET /billing/api/client/cart/get` - Get cart
- `POST /billing/api/client/cart/remove_item` - Remove cart item

**Order Management:**
- `GET /billing/api/client/order/get_list` - List orders
- `GET /billing/api/client/order/get` - Get order details

**Service Management:**
- `GET /billing/api/client/servicedomain/get_list` - List domains
- `GET /billing/api/client/servicehosting/get_list` - List hosting services

**Support:**
- `POST /billing/api/client/support/ticket_create` - Create support ticket
- `GET /billing/api/client/support/ticket_get_list` - List tickets
- `POST /billing/api/client/support/ticket_reply` - Reply to ticket

**Account:**
- `POST /billing/api/client/profile/update` - Update profile
- `GET /billing/api/client/invoice/get_list` - List invoices

#### Admin Endpoints

**Client Management:**
- `POST /billing/api/admin/client/create` - Create client
- `POST /billing/api/admin/client/update` - Update client
- `GET /billing/api/admin/client/get_list` - List clients
- `DELETE /billing/api/admin/client/delete` - Delete client

**Product Management:**
- `POST /billing/api/admin/product/update` - Update product
- `POST /billing/api/admin/product/category_update` - Update product category

**Domain Management:**
- `POST /billing/api/admin/servicedomain/tld_create` - Create TLD
- `POST /billing/api/admin/servicedomain/tld_update` - Update TLD
- `POST /billing/api/admin/servicedomain/registrar_update` - Update registrar config
- `POST /billing/api/admin/servicedomain/registrar_copy` - Copy registrar
- `DELETE /billing/api/admin/servicedomain/registrar_delete` - Delete registrar

**Order Management:**
- `GET /billing/api/admin/order/get_list` - List orders
- `DELETE /billing/api/admin/order/delete` - Delete order

**Invoice Management:**
- `POST /billing/api/admin/invoice/gateway_update` - Update payment gateway

**System Configuration:**
- `POST /billing/api/admin/system/update_params` - Update system parameters
- `POST /billing/api/admin/currency/create` - Create currency
- `POST /billing/api/admin/currency/update` - Update currency
- `DELETE /billing/api/admin/currency/delete` - Delete currency
- `POST /billing/api/admin/currency/set_default` - Set default currency

**File Management:**
- `GET /billing/api/admin/filemanager/get_list` - List files
- `POST /billing/api/admin/filemanager/upload` - Upload file

### WooCommerce Platform (webhost_wp_enoprint)

WooCommerce uses WordPress REST API endpoints:

#### Product Endpoints
- `GET /wp-json/wc/v3/products` - List products
- `GET /wp-json/wc/v3/products/{id}` - Get product
- `POST /wp-json/wc/v3/products` - Create product
- `PUT /wp-json/wc/v3/products/{id}` - Update product
- `DELETE /wp-json/wc/v3/products/{id}` - Delete product

#### Order Endpoints
- `GET /wp-json/wc/v3/orders` - List orders
- `GET /wp-json/wc/v3/orders/{id}` - Get order
- `POST /wp-json/wc/v3/orders` - Create order
- `PUT /wp-json/wc/v3/orders/{id}` - Update order

#### Customer Endpoints
- `GET /wp-json/wc/v3/customers` - List customers
- `GET /wp-json/wc/v3/customers/{id}` - Get customer
- `POST /wp-json/wc/v3/customers` - Create customer
- `PUT /wp-json/wc/v3/customers/{id}` - Update customer

#### Cart Endpoints (via WooCommerce Store API)
- `GET /wp-json/wc/store/cart` - Get cart
- `POST /wp-json/wc/store/cart/add-item` - Add to cart
- `POST /wp-json/wc/store/cart/remove-item` - Remove from cart

#### Payment Gateway Webhooks
- Payment gateway webhook endpoints for PayPal, Stripe, etc.

---

## Cross-Database Relationships

### Email Integration
- **webhost_bill** contains client emails that may correspond to:
  - WordPress users in **hosting3_col** (wp_users.user_email)
  - WordPress users in **webhost_wp_enoprint** (enoprint_users.user_email)

### Common User Accounts
Based on email analysis:
- `host@enovation.my` - Admin account in **webhost_bill**
- `eang@enovation.my` - Client in **webhost_bill**, likely admin in WordPress instances
- `eang_cool@yahoo.com` - Client in **webhost_bill**

### Product Cross-Reference
- Products in **webhost_bill** (hosting/domain services)
- Products in **hosting3_col2** (industrial doors/shutters)
- Products in **hosting3_dzm** (mosquito screens)
- Products in **webhost_wp_enoprint** (e-commerce items via WooCommerce)

### Content Relationships
- **hosting3_col** (WordPress) may pull product data from **hosting3_col2** database
- **hosting3_dzm** products may be displayed on other websites

---

## Security Considerations

### Authentication Methods

**BoxBilling (webhost_bill):**
- Password: bcrypt hashing ($2y$10$...)
- API tokens: 128-character tokens
- Session-based authentication

**WordPress Sites (hosting3_col, webhost_wp_enoprint):**
- Password: WordPress password hashing (phpass)
- Cookie-based sessions
- WooCommerce API keys (consumer_key, consumer_secret)

**Custom CMS (hosting3_col2, hosting3_dzm):**
- Password: MD5 hashing (WEAK - should be upgraded)
- Token-based authentication

### Sensitive Data

**Customer Information:**
- Personal data in `client`, `enoprint_users`
- Payment tokens in `enoprint_woocommerce_payment_tokens`
- Addresses, phone numbers, emails

**Financial Data:**
- Invoice details in `invoice`, `invoice_item`
- Transaction records in `transaction`
- Client balances in `client_balance`

**Credentials:**
- Server credentials in `service_hosting_server`
- Domain registrar credentials in `tld_registrar`
- Payment gateway credentials in `pay_gateway`

---

## Feature Summary by Database

### hosting1_mssa
- **Content Management:** Activities, Events, Press Releases, Newsletters
- **Portfolio:** Notable Projects showcase
- **Business Services:** Automation, Fabrication, Work Scope
- **Team:** Personnel management
- **Media:** Photos, Videos

### hosting3_col
- **WordPress CMS:** Standard WordPress features
- **Gallery:** NextGEN Gallery plugin
- **SEO:** URL redirections, 404 tracking
- **Media:** WordPress media library

### hosting3_col2
- **Product Catalog:** 12+ industrial door/shutter product lines
- **Documentation:** PDF brochures, technical specs
- **Portfolio:** 38+ completed projects
- **Certifications:** ISO, industrial design, trademark certificates
- **News:** Company updates
- **Careers:** Job listings

### hosting3_dzm
- **Product Catalog:** 64 mosquito screen/security products
- **Multi-level Categories:** 3-level product organization
- **Documentation:** Product brochures, catalogs
- **Portfolio:** 28 international projects
- **Video Gallery:** Product demonstrations
- **Contact Forms:** Customer inquiries

### webhost_bill
- **Client Management:** Full CRM functionality
- **Product Catalog:** Hosting, domains, downloads, licenses
- **Order Processing:** Shopping cart to invoice workflow
- **Domain Services:** Registration, transfer, renewal, WHOIS management
- **Hosting Services:** cPanel/Plesk/DirectAdmin integration
- **Support System:** Helpdesk, tickets, knowledge base
- **Billing:** Invoicing, payments, transactions, recurring billing
- **Marketing:** Promo codes, subscriptions, mass mailer
- **API:** Full REST API with guest, client, and admin endpoints
- **Forums:** Community discussion boards
- **Blog:** News and announcements

### webhost_wp_enoprint
- **E-commerce:** Full WooCommerce shop
- **Product Management:** Variable products, downloadable products
- **Order Management:** HPOS (High Performance Order Storage)
- **Customer Management:** Customer accounts, addresses
- **Analytics:** Sales reports, customer insights
- **Payment Processing:** Multiple gateway support
- **Shipping:** Zone-based shipping methods
- **Tax Calculation:** Automated tax rates
- **Inventory:** Stock management, reserved stock
- **Marketing:** Coupons, promotional campaigns
- **API:** WooCommerce REST API, webhooks
- **Visual Builder:** Revolution Slider

---

## Integration Points

### Potential Integration Scenarios

1. **Unified Customer Portal**
   - Single sign-on across all platforms
   - Centralized user management from webhost_bill

2. **Product Synchronization**
   - Sync products from col2/dzm to WooCommerce store
   - Centralized product management

3. **Order Consolidation**
   - Combine orders from multiple platforms
   - Unified invoice generation

4. **Content Distribution**
   - Pull WordPress content to other platforms
   - Centralized media library

5. **Analytics Dashboard**
   - Combine data from all platforms
   - Unified reporting

---

## Recommended Next Steps

### Security Improvements
1. Upgrade MD5 password hashing in custom CMS databases (col2, dzm)
2. Implement SSL/TLS for all database connections
3. Review and restrict API access permissions
4. Implement rate limiting on all API endpoints
5. Regular security audits of stored credentials

### Database Optimization
1. Add proper indexes on frequently queried columns
2. Implement caching layer (Redis/Memcached)
3. Archive old transaction/log data
4. Optimize large tables (especially postmeta, options)

### Integration Development
1. Build unified API gateway
2. Implement OAuth 2.0 authentication
3. Create middleware for database synchronization
4. Develop centralized admin dashboard

### Documentation Maintenance
1. Document custom API endpoints
2. Create ERD diagrams for each database
3. Maintain API change log
4. Document integration workflows

---

## Contact & Support

For questions regarding this documentation or the database systems:
- Technical Contact: host@enovation.my
- Admin Access: See individual database user tables

**Document Version:** 1.0
**Last Updated:** 2025-10-02
