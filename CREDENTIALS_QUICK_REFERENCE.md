# Credentials Quick Reference

⚠️ **CONFIDENTIAL - SYSTEM ADMINISTRATORS ONLY**

---

## BoxBilling (webhost_bill)

### Admin Access
```
URL:              /billing/admin
Email:            host@enovation.my
Password:         [bcrypt hash - contact admin]
Role:             Administrator
```

### Client Accounts
```
Client 1:         eang_cool@yahoo.com (Jojo Khoo)
Client 2:         eang@enovation.my (Eang Khoo)
Password:         [bcrypt hashed - users know their passwords]
```

---

## EnoPrint WooCommerce (webhost_wp_enoprint)

### WordPress Admin
```
URL:              /wp-admin
Username:         master
Email:            webdesign@enovation.my
Password:         [phpass hash - contact admin]
```

---

## COL WordPress (hosting3_col)

### WordPress Admin
```
URL:              /wp-admin
Username:         fqucfo
Email:            desmondkhoocs@hotmail.com
Password:         [phpass hash - contact admin]
```

---

## COL Catalog (hosting3_col2)

### Admin Access
```
Username:         admin
Password:         ⚠️ "admin" (INSECURE - CHANGE IMMEDIATELY)
Token:            7185105
Security:         MD5 (WEAK - UPGRADE REQUIRED)
```

---

## DZM Catalog (hosting3_dzm)

### Primary Admin
```
Username:         dzm_admin
Password:         [MD5 hash - contact admin]
Token:            7180561
Security:         MD5 (WEAK - UPGRADE REQUIRED)
```

### Secondary Admin
```
Username:         dzmadmin
Password:         [MD5 hash - contact admin]
Token:            1042230
Security:         MD5 (WEAK - UPGRADE REQUIRED)
```

### ⚠️ Test Accounts (DELETE THESE)
- User ID 5: admin / "admin" (PLAINTEXT!)
- User ID 6: admin (duplicate)
- User ID 7: admin (duplicate)

---

## MSSA Marketing (hosting1_mssa)

### Admin Access
```
Username:         adminmssa
Password:         [MD5 hash - contact admin]
Token:            8903714
Security:         MD5 (WEAK - UPGRADE REQUIRED)
```

---

## Payment Gateway Credentials

### Bank Transfer (BoxBilling)
```
Bank:             Maybank Berhad
Account Name:     Enovation Solution
Account Number:   512763603141
Contact:          billing@enovation.my
```

---

## Database Access

### MariaDB Credentials
```
Note: Database credentials not included in SQL dumps
Contact system administrator for:
  - Database username
  - Database password
  - Database host
  - Database port
```

---

## Critical Security Issues

### 🔴 IMMEDIATE ACTION REQUIRED

1. **hosting3_col2** - Default password "admin" in use
2. **hosting3_dzm** - Plaintext password in database (User ID 5)
3. **All Custom CMS** - MD5 password hashing (weak security)

### Remediation Steps:
1. Change default "admin" password immediately
2. Delete test accounts from hosting3_dzm
3. Upgrade to bcrypt password hashing
4. Force password reset for all users

---

## API Access

### BoxBilling API
```
Base URL:         /billing/api
Authentication:   Session-based or Token
Guest API:        /billing/api/guest/{module}/{method}
Client API:       /billing/api/client/{module}/{method}
Admin API:        /billing/api/admin/{module}/{method}
Current Tokens:   None configured
```

### WooCommerce API
```
Base URL:         /wp-json/wc/v3
Authentication:   HTTP Basic (consumer_key:consumer_secret)
Current Keys:     None configured
Generate via:     WordPress Admin → WooCommerce → Settings → Advanced → REST API
```

### WordPress API
```
Base URL:         /wp-json/wp/v2
Authentication:   Application Passwords (WordPress 5.6+)
Generate via:     WordPress Admin → Users → Profile → Application Passwords
```

---

## Contact Information

**Primary Admin:** host@enovation.my
**Web Design:** webdesign@enovation.my
**Billing:** billing@enovation.my

---

## Password Reset Procedures

### BoxBilling
1. Go to `/billing/admin`
2. Click "Forgot Password"
3. Enter email: host@enovation.my
4. Check email for reset link

### WordPress Sites
1. Go to `/wp-login.php`
2. Click "Lost your password?"
3. Enter username or email
4. Check email for reset link

### Custom CMS Sites
⚠️ No built-in password reset functionality
Contact system administrator to manually reset in database

---

## Account Summary

| System | Total Accounts | Admin | Client | Security Status |
|--------|----------------|-------|--------|-----------------|
| BoxBilling | 4 | 2 | 2 | ✅ Secure |
| EnoPrint WooCommerce | 1 | 1 | 0 | ✅ Secure |
| COL WordPress | 1 | 1 | 0 | ✅ Secure |
| COL Catalog | 1 | 1 | 0 | ⚠️ Weak |
| DZM Catalog | 5 | 5 | 0 | ⚠️ Weak |
| MSSA Marketing | 1 | 1 | 0 | ⚠️ Weak |

**Total Accounts:** 13
**Secure:** 6 (46%)
**Needs Attention:** 7 (54%)

---

**Last Updated:** 2025-10-02
**Document Version:** 1.0
