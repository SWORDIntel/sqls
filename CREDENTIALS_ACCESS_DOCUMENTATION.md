# Credentials & Access Control Documentation

## ⚠️ SECURITY NOTICE
**This document contains sensitive credential information. Store securely and restrict access.**

- **Classification:** CONFIDENTIAL
- **Last Updated:** 2025-10-02
- **Access Level:** System Administrators Only

---

## Table of Contents
1. [Overview](#overview)
2. [Database 1: webhost_bill - BoxBilling Platform](#database-1-webhost_bill---boxbilling-platform)
3. [Database 2: webhost_wp_enoprint - EnoPrint WooCommerce](#database-2-webhost_wp_enoprint---enoprint-woocommerce)
4. [Database 3: hosting3_col - COL WordPress](#database-3-hosting3_col---col-wordpress)
5. [Database 4: hosting3_col2 - COL Catalog](#database-4-hosting3_col2---col-catalog)
6. [Database 5: hosting3_dzm - DZM Catalog](#database-5-hosting3_dzm---dzm-catalog)
7. [Database 6: hosting1_mssa - MSSA Marketing](#database-6-hosting1_mssa---mssa-marketing)
8. [Password Security Analysis](#password-security-analysis)
9. [API Authentication Methods](#api-authentication-methods)
10. [Access Level Matrix](#access-level-matrix)
11. [Security Recommendations](#security-recommendations)

---

## Overview

### Summary Statistics

| Database | Admin Users | Client Users | Total Accounts | Password Method | Security Rating |
|----------|-------------|--------------|----------------|-----------------|-----------------|
| webhost_bill | 2 | 2 | 4 | bcrypt | ✅ Strong |
| webhost_wp_enoprint | 1 | 0 | 1 | phpass | ✅ Strong |
| hosting3_col | 1 | 0 | 1 | phpass | ✅ Strong |
| hosting3_col2 | 1 | 0 | 1 | MD5 | ⚠️ WEAK |
| hosting3_dzm | 3 | 0 | 3 | MD5 | ⚠️ WEAK |
| hosting1_mssa | 1 | 0 | 1 | MD5 | ⚠️ WEAK |

### Password Hashing Methods

#### Strong Methods
- **bcrypt** (`$2y$10$...`): Used by BoxBilling
  - Industry standard
  - Adaptive cost factor
  - Salt built-in
  - **Status:** ✅ Secure

- **phpass** (`$P$...`): Used by WordPress
  - WordPress standard
  - Portable password hashing
  - Built-in salting
  - **Status:** ✅ Secure

#### Weak Methods
- **MD5**: Used by Custom CMS platforms
  - **Status:** ⚠️ CRITICAL - MUST UPGRADE
  - Vulnerable to rainbow table attacks
  - No salting
  - Fast computation (easy to brute force)

---

## Database 1: webhost_bill - BoxBilling Platform

### Database Details
- **Database Name:** webhost_bill
- **Platform:** BoxBilling (Web Hosting Billing & Automation)
- **Password Hashing:** bcrypt ($2y$10$)
- **Security Status:** ✅ Strong

### Admin Accounts

#### Account 1: Primary Administrator
```
ID:              1
Role:            admin
Admin Group:     Administrators (ID: 1)
Username:        N/A (email login)
Email:           host@enovation.my
Name:            Admin
Password Hash:   $2y$10$AzxjS8b8CxOJ/q.J7t6F3ulG28rRF92iaqExPGNFs9/44FZTr.dCi
Status:          active
Protected:       Yes (cannot be deleted)
API Token:       NULL (not set)
Permissions:     NULL (full admin access)
Created:         2022-08-01 10:40:14
Last Updated:    2022-08-01 10:40:14
```

**Access Level:** FULL SYSTEM ACCESS
- Complete administrative control
- All modules accessible
- Client management
- Product/service configuration
- Payment gateway management
- System settings
- Server management
- Domain registrar configuration

**Capabilities:**
- ✅ Create/Edit/Delete Clients
- ✅ Create/Edit/Delete Products
- ✅ Manage Orders & Invoices
- ✅ Configure Payment Gateways
- ✅ Manage Domain Registrars
- ✅ Configure Hosting Servers
- ✅ Access API
- ✅ View Activity Logs
- ✅ Manage Support Tickets
- ✅ System Configuration
- ✅ Extension Management

---

#### Account 2: System Cron Job
```
ID:              2
Role:            cron
Admin Group:     Administrators (ID: 1)
Username:        N/A
Email:           h6qLkiz4@9fauuqVy.com
Name:            System Cron Job
Password Hash:   $2y$10$dzb0U38c22G0fsy6kGn3deQcdjre2HT0hWV6QYTlSZaq2hsJ2d6a.
Signature:       [empty]
Status:          active
Protected:       Yes
API Token:       NULL
Permissions:     NULL
Created:         2022-08-01 09:18:46
Last Updated:    2022-08-01 09:18:46
```

**Access Level:** AUTOMATED SYSTEM TASKS
- Scheduled task execution
- Background job processing
- Email queue processing
- Invoice generation
- Domain renewals
- Subscription processing

**Purpose:** Automated system account for cron job execution

---

### Admin Groups

#### Group 1: Administrators
```
ID:              1
Name:            Administrators
Created:         2020-01-01 12:00:00
Description:     Full system access
```

#### Group 2: Support
```
ID:              2
Name:            Support
Created:         2020-01-01 12:00:00
Description:     Support staff access
```

---

### Client Accounts

#### Client 1: Jojo Khoo
```
ID:              1
Client Group:    Default (ID: 1)
Role:            client
Email:           eang_cool@yahoo.com
Password Hash:   $2y$10$JdaI2mL.BpsJkJMl3.3AK.NifSFAPsWEeYML5ZMWW.lryMlBjtc7O
Status:          active
First Name:      Jojo
Last Name:       Khoo
Company:         Test email
Phone:           +12 34567890
Address:         123, jalan 123, Ipoh, Perak 31650, MY
Currency:        MYR
API Token:       NULL
Email Approved:  NULL
Tax Exempt:      No
Created:         2022-08-01 08:59:27
Last Updated:    2022-08-01 08:59:27
```

**Access Level:** CLIENT PORTAL
- View own orders
- View own invoices
- Manage own services (domains, hosting)
- Create support tickets
- Update profile
- View knowledge base

**Services Owned:**
- Domain: mysticker4u.com (registered 2022-08-04)

---

#### Client 2: Eang Khoo
```
ID:              2
Client Group:    Default (ID: 1)
Role:            client
Email:           eang@enovation.my
Password Hash:   $2y$10$/GudiZsuTUAdrOQvUB59Jerbue7u9IlC4oY57TDRbHag0AUU0Kc2S
Status:          active
First Name:      Eang
Last Name:       Khoo
Company:         Goodest
Phone:           +12 2555555
Address:         55, Jalan 12, Petaling Jaya, Selangor 47820, MY
Document Type:   passport
Currency:        MYR
API Token:       NULL
Email Approved:  NULL
Tax Exempt:      No
Created:         2022-08-04 07:48:34
Last Updated:    2022-08-04 08:02:01
```

**Access Level:** CLIENT PORTAL
- Same capabilities as Client 1

---

### Client Groups

#### Default Group
```
ID:              1
Title:           Default
Created:         2020-01-01 12:00:00
Description:     Standard client access
```

---

### API Authentication

**Method:** Token-based or Session-based
**API Token Field:** `api_token` (128 characters max)
**Current Status:** No API tokens configured for any account

**API Endpoint Structure:**
- Guest API: `/billing/api/guest/{module}/{method}`
- Client API: `/billing/api/client/{module}/{method}`
- Admin API: `/billing/api/admin/{module}/{method}`

**Authentication Methods:**
1. **Session-based:** After login via `/api/guest/staff/login` or `/api/guest/client/login`
2. **API Token:** Include token in request headers (not currently configured)

---

### Payment Gateway Configuration

#### Bank Transfer Gateway
```
ID:              1
Name:            Bank Transfer
Gateway:         Custom
Currencies:      ["MYR"]
Enabled:         Yes
Single Payment:  Yes
Recurring:       Yes
Test Mode:       No

Bank Details:
  Receiving Bank:        Maybank Berhad
  Beneficiary Name:      Enovation Solution
  Account Number:        512763603141
  Contact Email:         billing@enovation.my
```

---

## Database 2: webhost_wp_enoprint - EnoPrint WooCommerce

### Database Details
- **Database Name:** webhost_wp_enoprint
- **Platform:** WordPress 5.x + WooCommerce
- **Password Hashing:** phpass (WordPress portable password hashing)
- **Security Status:** ✅ Strong

### WordPress Admin Accounts

#### Account 1: Master Administrator
```
ID:              1
Username:        master
Password Hash:   $P$Bbkuh7yxDFHgjo4/O06a9/naSlFJZ9.
Nicename:        master
Email:           webdesign@enovation.my
URL:             https://webhosting2u.com/enoprint
Registered:      2022-08-08 10:17:08
Display Name:    admin
Status:          0 (active)
```

**WordPress Role:** Administrator

**Access Level:** FULL WORDPRESS & WOOCOMMERCE ACCESS

**WordPress Capabilities:**
- ✅ Manage all posts, pages, media
- ✅ Manage plugins and themes
- ✅ Manage users
- ✅ Manage settings
- ✅ Edit theme files
- ✅ Update core, plugins, themes
- ✅ Import/export content

**WooCommerce Capabilities:**
- ✅ Manage products
- ✅ Manage orders
- ✅ Manage customers
- ✅ View reports and analytics
- ✅ Manage coupons
- ✅ Configure shipping and tax
- ✅ Manage payment gateways
- ✅ Configure WooCommerce settings
- ✅ Manage inventory
- ✅ Process refunds

---

### WordPress User Roles & Capabilities

WordPress uses a capability-based permission system:

#### Administrator (Level 10)
```
Role:            administrator
Capabilities:    All capabilities (full access)
User Level:      10
```

**Full System Access:**
- Content management
- User management
- Theme/plugin management
- WooCommerce full access
- System configuration

---

### WooCommerce API Keys

**Table:** `enoprint_woocommerce_api_keys`

**Fields:**
- `key_id`: Unique identifier
- `user_id`: Associated WordPress user
- `description`: API key description
- `permissions`: read, write, read_write
- `consumer_key`: 64-character key
- `consumer_secret`: 43-character secret
- `truncated_key`: Last 7 characters for display
- `last_access`: Last API access timestamp

**Current Status:** No API keys configured in database dump

**API Endpoint:** `/wp-json/wc/v3/{endpoint}`

**Authentication:** HTTP Basic Auth
```
Username: consumer_key
Password: consumer_secret
```

---

### Payment Gateway Access

WooCommerce supports multiple payment gateways. Configuration stored in `enoprint_options` table.

**Common Gateways:**
- PayPal Standard
- PayPal Express
- Stripe
- Bank Transfer (BACS)
- Cash on Delivery
- Check Payment

**Gateway Credentials:** Stored in `enoprint_options` with option_name like:
- `woocommerce_paypal_settings`
- `woocommerce_stripe_settings`

---

## Database 3: hosting3_col - COL WordPress

### Database Details
- **Database Name:** hosting3_col
- **Platform:** WordPress 5.x
- **Password Hashing:** phpass (WordPress portable password hashing)
- **Security Status:** ✅ Strong

### WordPress Admin Accounts

#### Account 1: Admin
```
ID:              1
Username:        fqucfo
Password Hash:   $P$B5sYbicsTCtn4SNAe.r9MX4vyRTy6w0
Nicename:        admin
Email:           desmondkhoocs@hotmail.com
URL:             [empty]
Registered:      2015-06-04 16:30:27
Activation Key:  [empty]
Status:          0 (active)
Display Name:    admin
```

**WordPress Role:** Administrator (Level 10)

**Access Level:** FULL WORDPRESS ACCESS

**Capabilities:**
- ✅ Manage all posts, pages, media
- ✅ Manage plugins and themes
- ✅ Manage users
- ✅ Manage settings
- ✅ Edit theme files
- ✅ Update core, plugins, themes
- ✅ NextGEN Gallery management
- ✅ Redirection plugin management

---

### User Metadata (wp_usermeta)

**User ID 1 Capabilities:**
```
meta_key:        wp_capabilities
meta_value:      a:1:{s:13:"administrator";s:1:"1";}
                 (Serialized PHP: Administrator role = true)

meta_key:        wp_user_level
meta_value:      10
```

**User Level Breakdown:**
- **Level 10:** Administrator (full access)
- **Level 7:** Editor
- **Level 4:** Author
- **Level 2:** Contributor
- **Level 1:** Subscriber
- **Level 0:** No privileges

---

## Database 4: hosting3_col2 - COL Catalog

### Database Details
- **Database Name:** hosting3_col2
- **Platform:** Custom PHP/MySQL CMS
- **Password Hashing:** MD5 (NO SALT)
- **Security Status:** ⚠️ CRITICAL - WEAK SECURITY

### ⚠️ SECURITY WARNING
**This system uses MD5 password hashing without salting. This is HIGHLY INSECURE and vulnerable to:**
- Rainbow table attacks
- Dictionary attacks
- Brute force attacks
- Password cracking tools

**IMMEDIATE ACTION REQUIRED:** Upgrade to bcrypt or Argon2

---

### Admin Accounts

#### Account 1: Admin
```
ID:              19
Username:        admin
Password Hash:   21232f297a57a5a743894a0e4a801fc3
Token:           7185105
```

**Password Analysis:**
- Hash: `21232f297a57a5a743894a0e4a801fc3`
- **PLAINTEXT PASSWORD:** `admin` (MD5 hash of "admin")
- ⚠️ **CRITICAL:** This is using the default password "admin"

**Access Level:** FULL CMS ACCESS

**Capabilities:**
- ✅ Manage products
- ✅ Manage categories
- ✅ Upload photos
- ✅ Manage PDF documents
- ✅ Manage projects
- ✅ Manage news
- ✅ Manage recognition/certifications
- ✅ Manage career listings
- ✅ System configuration

**Token-based Authentication:**
- Token: `7185105`
- Used for session validation
- Numeric token (7 digits)

---

## Database 5: hosting3_dzm - DZM Catalog

### Database Details
- **Database Name:** hosting3_dzm
- **Platform:** Custom PHP/MySQL CMS
- **Password Hashing:** MD5 (NO SALT)
- **Security Status:** ⚠️ CRITICAL - WEAK SECURITY

### Admin Accounts

#### Account 1: DZM Admin
```
ID:              4
Username:        dzm_admin
Password Hash:   042943120ff37f0c43b0a98f150ece5d
Token:           7180561
```

**Password Analysis:**
- Hash: `042943120ff37f0c43b0a98f150ece5d`
- **Note:** Not a common default password hash
- Still vulnerable due to MD5

**Access Level:** FULL CMS ACCESS

---

#### Account 2: Admin (Test Account)
```
ID:              5
Username:        admin
Password:        admin (PLAINTEXT!)
Token:           4869319
```

**⚠️ CRITICAL SECURITY ISSUE:**
- Password stored in PLAINTEXT: "admin"
- No hashing at all
- Extremely vulnerable
- Should be deleted or fixed immediately

---

#### Account 3: Admin (Alternative)
```
ID:              6
Username:        admin
Password Hash:   c80e999bdba0e8956428491050529392
Token:           4869319
```

**Password Analysis:**
- Hash: `c80e999bdba0e8956428491050529392`
- Same token as Account 2
- Likely duplicate/test account

---

#### Account 4: DZM Admin (Alternative)
```
ID:              7
Username:        admin
Password Hash:   6c9b8b27dea1ddb845f96aa2567c6754
Token:           4869319
```

#### Account 5: DZM Admin User
```
ID:              8
Username:        dzmadmin
Password Hash:   89c82c46b0c013f1a07b0e204c946c64
Token:           1042230
```

---

### Account Summary for DZM
**Total Accounts:** 5 (including duplicates and test accounts)

**Recommendations:**
1. Delete all duplicate/test accounts (IDs: 5, 6, 7)
2. Keep only active admin accounts
3. **URGENT:** Upgrade password hashing to bcrypt
4. Reset all passwords
5. Implement proper authentication system

---

## Database 6: hosting1_mssa - MSSA Marketing

### Database Details
- **Database Name:** hosting1_mssa
- **Platform:** Custom PHP/MySQL CMS
- **Password Hashing:** MD5 (NO SALT)
- **Security Status:** ⚠️ CRITICAL - WEAK SECURITY

### Admin Accounts

#### Account 1: MSSA Admin
```
ID:              3
Username:        adminmssa
Password Hash:   d4c4909c55e7c7ea022f8eb0fdbb6bda
Token:           8903714
```

**Password Analysis:**
- Hash: `d4c4909c55e7c7ea022f8eb0fdbb6bda`
- MD5 hashed (vulnerable)
- Not a common default password

**Access Level:** FULL CMS ACCESS

**Capabilities:**
- ✅ Manage activities
- ✅ Manage events
- ✅ Manage press releases
- ✅ Manage newsletters
- ✅ Manage notable projects
- ✅ Manage automation content
- ✅ Manage fabrication content
- ✅ Manage work scope
- ✅ Manage personnel
- ✅ Media management (photos, videos)
- ✅ System configuration

---

## Password Security Analysis

### Security Comparison Table

| Database | Method | Salt | Cost Factor | Rainbow Table Resistant | Brute Force Resistant | Rating |
|----------|--------|------|-------------|------------------------|----------------------|--------|
| webhost_bill | bcrypt | ✅ Built-in | ✅ Adjustable (10) | ✅ Yes | ✅ Yes | A+ |
| webhost_wp_enoprint | phpass | ✅ Built-in | ✅ Yes | ✅ Yes | ✅ Yes | A |
| hosting3_col | phpass | ✅ Built-in | ✅ Yes | ✅ Yes | ✅ Yes | A |
| hosting3_col2 | MD5 | ❌ No | ❌ No | ❌ No | ❌ No | F |
| hosting3_dzm | MD5/Plaintext | ❌ No | ❌ No | ❌ No | ❌ No | F |
| hosting1_mssa | MD5 | ❌ No | ❌ No | ❌ No | ❌ No | F |

---

### MD5 Hash Cracking Risk

MD5 hashes found in databases can be cracked using:

1. **Rainbow Tables**
   - Pre-computed hash databases
   - Instant lookup for common passwords
   - Example: "admin" hash is instantly recognizable

2. **Online MD5 Crackers**
   - Free services available
   - Can crack simple passwords in seconds

3. **Brute Force Tools**
   - hashcat
   - John the Ripper
   - Can test millions of passwords per second

**Known Compromised Passwords:**
- `21232f297a57a5a743894a0e4a801fc3` = "admin" (hosting3_col2)

---

## API Authentication Methods

### BoxBilling (webhost_bill)

#### Session-Based Authentication
```
POST /billing/api/guest/staff/login
POST /billing/api/guest/client/login

Request Body:
{
  "email": "user@example.com",
  "password": "password"
}

Response:
{
  "result": {
    "session_id": "...",
    "api_token": "..."
  }
}
```

#### API Token Authentication
```
Headers:
  Authorization: Bearer {api_token}
```

**Current Status:** No API tokens configured

---

### WooCommerce (webhost_wp_enoprint)

#### REST API Authentication

**Method:** HTTP Basic Authentication

```
Headers:
  Authorization: Basic base64(consumer_key:consumer_secret)
```

**Endpoint Format:**
```
GET /wp-json/wc/v3/products
GET /wp-json/wc/v3/orders
POST /wp-json/wc/v3/customers
```

**Current Status:** No API keys configured in database

**To Generate API Keys:**
1. WordPress Admin → WooCommerce → Settings → Advanced → REST API
2. Click "Add Key"
3. Select user and permissions (read, write, read/write)

---

### WordPress (hosting3_col, webhost_wp_enoprint)

#### Application Passwords (WordPress 5.6+)

**Method:** HTTP Basic Authentication

```
Headers:
  Authorization: Basic base64(username:application_password)
```

**Endpoint Format:**
```
GET /wp-json/wp/v2/posts
POST /wp-json/wp/v2/pages
```

---

### Custom CMS (col2, dzm, mssa)

#### Token-Based Session Authentication

**Method:** Session token validation

**Login Flow:**
1. User submits username + password
2. System validates against MD5 hash
3. System generates session token
4. Token stored in session/cookie
5. Subsequent requests include token

**Token Format:** Numeric (7 digits)

**Examples:**
- `7185105` (col2)
- `7180561` (dzm)
- `8903714` (mssa)

---

## Access Level Matrix

### Permission Levels Summary

| System | Super Admin | Admin | Staff | Client | Guest |
|--------|-------------|-------|-------|--------|-------|
| **BoxBilling** | ✅ | ✅ | ✅ | ✅ | Limited |
| **EnoPrint WooCommerce** | ✅ | ✅ | ❌ | Customer | Visitor |
| **COL WordPress** | ✅ | ✅ | ❌ | ❌ | Visitor |
| **COL Catalog** | ✅ | ❌ | ❌ | ❌ | Visitor |
| **DZM Catalog** | ✅ | ❌ | ❌ | ❌ | Visitor |
| **MSSA Marketing** | ✅ | ❌ | ❌ | ❌ | Visitor |

---

### BoxBilling Detailed Permissions

#### Administrator Role
```json
{
  "client": ["create", "read", "update", "delete"],
  "order": ["create", "read", "update", "delete", "approve"],
  "invoice": ["create", "read", "update", "delete", "mark_paid"],
  "product": ["create", "read", "update", "delete"],
  "domain": ["register", "transfer", "renew", "manage"],
  "hosting": ["provision", "suspend", "unsuspend", "terminate"],
  "support": ["read", "reply", "close", "assign"],
  "settings": ["read", "update"],
  "extensions": ["install", "activate", "configure"],
  "api": ["full_access"]
}
```

#### Staff Role
```json
{
  "client": ["read", "update"],
  "order": ["read", "update"],
  "invoice": ["read"],
  "product": ["read"],
  "support": ["read", "reply"],
  "settings": ["read"],
  "api": ["limited_access"]
}
```

#### Client Role
```json
{
  "profile": ["read", "update"],
  "orders": ["read_own", "create"],
  "invoices": ["read_own", "pay"],
  "services": ["read_own", "manage_own"],
  "support": ["create_ticket", "read_own", "reply_own"],
  "kb": ["read"]
}
```

---

### WordPress Role Capabilities

#### Administrator (Level 10)
- All capabilities (unrestricted)

#### Editor (Level 7)
- Publish and manage posts/pages (own and others)
- Upload files
- Moderate comments

#### Author (Level 4)
- Publish and manage own posts
- Upload files

#### Contributor (Level 2)
- Create and edit own posts
- Cannot publish

#### Subscriber (Level 1)
- Read content
- Manage own profile

---

### WooCommerce Additional Capabilities

#### Shop Manager
```
Capabilities:
  - Manage products
  - Manage orders
  - Manage coupons
  - View reports
  - Manage customers
  - Manage shipping/tax
```

#### Customer
```
Capabilities:
  - Place orders
  - View own orders
  - Manage account details
  - View products
```

---

## Security Recommendations

### Critical Priority (Immediate Action Required)

#### 1. Upgrade Password Hashing - Custom CMS Sites
**Affected Systems:**
- hosting3_col2 (COL Catalog)
- hosting3_dzm (DZM Catalog)
- hosting1_mssa (MSSA Marketing)

**Action Steps:**
```php
// Recommended: Upgrade to bcrypt
// PHP Example:

// Current (INSECURE):
$password_hash = md5($password);

// Upgrade to (SECURE):
$password_hash = password_hash($password, PASSWORD_BCRYPT, ['cost' => 10]);

// Verification:
if (password_verify($input_password, $stored_hash)) {
    // Password correct
}
```

**Implementation Plan:**
1. Create migration script to rehash all existing passwords
2. Send password reset emails to all users
3. Update authentication code to use `password_hash()` and `password_verify()`
4. Test thoroughly before deployment
5. Deploy during maintenance window

---

#### 2. Remove Plaintext Password Account
**Location:** hosting3_dzm database, user ID 5
**Action:** Delete immediately or force password reset

```sql
-- Option 1: Delete account
DELETE FROM users WHERE id = 5;

-- Option 2: Reset password to hashed version
UPDATE users
SET password = '[bcrypt_hash_here]'
WHERE id = 5;
```

---

#### 3. Reset Default "admin" Password
**Location:** hosting3_col2 database, user ID 19
**Current Password:** "admin" (MD5: 21232f297a57a5a743894a0e4a801fc3)

**Action:**
1. Generate strong password
2. Hash with bcrypt (after implementing bcrypt)
3. Update database
4. Notify administrator

---

#### 4. Clean Up Duplicate Accounts
**Location:** hosting3_dzm database

**Duplicate accounts to remove:**
- User ID 5, 6, 7 (duplicate admin accounts)

**Keep:**
- User ID 4 (dzm_admin) - primary admin
- User ID 8 (dzmadmin) - secondary admin

```sql
-- Remove duplicate/test accounts
DELETE FROM users WHERE id IN (5, 6, 7);
```

---

### High Priority

#### 5. Implement API Token Authentication
**Affected Systems:**
- webhost_bill (BoxBilling)
- webhost_wp_enoprint (WooCommerce)

**BoxBilling:**
```sql
-- Generate API token for admin account
UPDATE admin
SET api_token = 'RANDOMLY_GENERATED_128_CHAR_TOKEN'
WHERE id = 1;
```

**WooCommerce:**
- Generate via WordPress Admin interface
- Use REST API → Add Key
- Store consumer_key and consumer_secret securely

---

#### 6. Enable Two-Factor Authentication (2FA)
**Recommended for:**
- BoxBilling admin accounts
- WordPress admin accounts

**Implementation:**
- BoxBilling: Install 2FA extension
- WordPress: Install plugin (e.g., "Two Factor Authentication")

---

#### 7. Implement Account Lockout Policy
**Protect against brute force attacks:**

```
Settings:
  - Max failed login attempts: 5
  - Lockout duration: 30 minutes
  - IP-based tracking
  - Email notification on lockout
```

---

### Medium Priority

#### 8. Password Complexity Requirements
**Implement for all systems:**

```
Requirements:
  - Minimum length: 12 characters
  - Must include: uppercase, lowercase, number, special character
  - Cannot be same as username
  - Cannot be common password (dictionary check)
  - Must not match previous 5 passwords
```

---

#### 9. Regular Password Rotation
**Policy:**
- Admin accounts: Every 90 days
- Client accounts: Every 180 days
- Service accounts: Every 365 days

---

#### 10. Session Security
**Implement:**
- Session timeout (30 minutes of inactivity)
- Secure session cookies (HTTPOnly, Secure flags)
- Session regeneration after login
- IP address validation
- User agent validation

---

#### 11. API Rate Limiting
**Prevent abuse:**

```
Limits:
  - Guest API: 100 requests/hour per IP
  - Client API: 1000 requests/hour per account
  - Admin API: 5000 requests/hour per account
```

---

#### 12. Audit Logging Enhancement
**Log all authentication events:**
- Successful logins
- Failed login attempts
- Password changes
- API access
- Permission changes
- Account creations/deletions

**Retention:** 365 days minimum

---

### Low Priority

#### 13. IP Whitelist for Admin Access
**Restrict admin panel access to known IPs:**

```
Allowed IPs:
  - Office IP: xxx.xxx.xxx.xxx
  - VPN IP: xxx.xxx.xxx.xxx
  - Admin home IP: xxx.xxx.xxx.xxx
```

---

#### 14. Database Connection Security
**Implement:**
- Use SSL/TLS for database connections
- Restrict database user privileges
- Separate database users per application
- Enable query logging for sensitive operations

---

#### 15. Credential Storage Best Practices
**For external services:**
- Use environment variables (not hardcoded)
- Encrypt sensitive configuration files
- Use secret management service (e.g., HashiCorp Vault)
- Rotate API keys regularly

---

## Security Checklist

### Immediate Actions (Within 24 Hours)
- [ ] Delete plaintext password account (dzm database, ID 5)
- [ ] Change default "admin" password (col2 database, ID 19)
- [ ] Remove duplicate test accounts (dzm database, IDs 5,6,7)
- [ ] Document all active credentials
- [ ] Notify system administrators

### Short Term (Within 1 Week)
- [ ] Upgrade password hashing from MD5 to bcrypt (all custom CMS)
- [ ] Force password reset for all custom CMS accounts
- [ ] Implement account lockout policy
- [ ] Enable 2FA for admin accounts
- [ ] Generate API tokens for BoxBilling
- [ ] Create WooCommerce API keys

### Medium Term (Within 1 Month)
- [ ] Implement password complexity requirements
- [ ] Set up password rotation policy
- [ ] Enhance session security
- [ ] Implement API rate limiting
- [ ] Set up comprehensive audit logging
- [ ] Security audit of all systems

### Long Term (Within 3 Months)
- [ ] IP whitelist for admin access
- [ ] Database connection encryption
- [ ] Secret management implementation
- [ ] Regular security assessments
- [ ] Penetration testing
- [ ] Security awareness training for admins

---

## Emergency Contact Information

### Security Incidents
**Primary Contact:** host@enovation.my
**Secondary Contact:** webdesign@enovation.my

### Suspected Breach Protocol
1. Immediately disable affected accounts
2. Rotate all credentials
3. Review audit logs
4. Notify all administrators
5. Document incident
6. Implement remediation steps
7. Post-incident review

---

## Compliance & Governance

### Data Protection
- Personal data stored in `client` table (BoxBilling)
- Customer data in WordPress/WooCommerce
- GDPR compliance required for EU customers
- Data retention policies needed

### Password Storage Compliance
- **PCI DSS:** Requires strong cryptography (bcrypt compliant)
- **GDPR:** Requires appropriate security measures
- **OWASP:** Recommends bcrypt/Argon2 for password storage

### Current Compliance Status
- ✅ BoxBilling: PCI DSS compliant (bcrypt)
- ✅ WordPress: OWASP compliant (phpass)
- ❌ Custom CMS: **NOT COMPLIANT** (MD5)

---

## Document Change Log

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2025-10-02 | System Audit | Initial documentation |

---

## Appendix A: Password Hash Examples

### bcrypt Hash Structure
```
$2y$10$AzxjS8b8CxOJ/q.J7t6F3ulG28rRF92iaqExPGNFs9/44FZTr.dCi
│  │  │  │                                                      │
│  │  │  └─ Salt (22 characters)                              │
│  │  └─── Cost factor (10 = 2^10 iterations)                 │
│  └────── Minor version                                       │
└───────── Algorithm identifier (bcrypt)                       └─ Hash (31 chars)
```

### phpass Hash Structure
```
$P$B5sYbicsTCtn4SNAe.r9MX4vyRTy6w0
│  │ │                                │
│  │ └─ Salt (8 characters)           │
│  └─── Iteration count (B = 8192)    │
└────── Algorithm (P = phpass)        └─ Hash (22 chars)
```

### MD5 Hash (Insecure)
```
21232f297a57a5a743894a0e4a801fc3
│                                  │
└─ 32 character hex string ────────┘
   No salt, no iterations, easily cracked
```

---

## Appendix B: Account Summary Table

| Database | Username | Email | Role | Status | Security |
|----------|----------|-------|------|--------|----------|
| webhost_bill | N/A | host@enovation.my | Admin | Active | ✅ Strong |
| webhost_bill | N/A | h6qLkiz4@9fauuqVy.com | Cron | Active | ✅ Strong |
| webhost_bill | N/A | eang_cool@yahoo.com | Client | Active | ✅ Strong |
| webhost_bill | N/A | eang@enovation.my | Client | Active | ✅ Strong |
| webhost_wp_enoprint | master | webdesign@enovation.my | Admin | Active | ✅ Strong |
| hosting3_col | fqucfo | desmondkhoocs@hotmail.com | Admin | Active | ✅ Strong |
| hosting3_col2 | admin | N/A | Admin | Active | ⚠️ Weak |
| hosting3_dzm | dzm_admin | N/A | Admin | Active | ⚠️ Weak |
| hosting3_dzm | admin | N/A | Admin | Active | ❌ PLAINTEXT |
| hosting3_dzm | admin | N/A | Admin | Active | ⚠️ Weak |
| hosting3_dzm | admin | N/A | Admin | Active | ⚠️ Weak |
| hosting3_dzm | dzmadmin | N/A | Admin | Active | ⚠️ Weak |
| hosting1_mssa | adminmssa | N/A | Admin | Active | ⚠️ Weak |

**Total Accounts:** 13
**Secure Accounts:** 6 (46%)
**Weak Accounts:** 6 (46%)
**Critical Vulnerabilities:** 1 (8%)

---

**END OF DOCUMENT**

*This document contains confidential information. Unauthorized disclosure is prohibited.*
