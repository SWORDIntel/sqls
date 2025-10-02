# Security Action Plan

**Priority-Based Remediation Roadmap**

---

## 🔴 CRITICAL - Immediate Action (Within 24 Hours)

### Issue 1: Plaintext Password in Database
**Location:** hosting3_dzm, User ID 5
**Risk Level:** CRITICAL
**Impact:** Complete system compromise

**Action:**
```sql
-- Option 1: Delete the account
DELETE FROM users WHERE id = 5 AND user_name = 'admin';

-- Verify deletion
SELECT * FROM users WHERE id = 5;
```

**Assigned To:** Database Administrator
**Status:** ⬜ Not Started
**Completion Date:** __________

---

### Issue 2: Default "admin" Password
**Location:** hosting3_col2, User ID 19
**Current Password:** "admin" (MD5: 21232f297a57a5a743894a0e4a801fc3)
**Risk Level:** CRITICAL
**Impact:** Unauthorized admin access

**Temporary Fix (until bcrypt upgrade):**
```sql
-- Generate a strong password and hash it with MD5 (temporary)
UPDATE users
SET password = MD5('NEW_STRONG_PASSWORD_HERE')
WHERE id = 19 AND user_name = 'admin';
```

**Permanent Fix:** See Issue 3 (Upgrade to bcrypt)

**Assigned To:** System Administrator
**Status:** ⬜ Not Started
**Completion Date:** __________

---

### Issue 3: Remove Duplicate Test Accounts
**Location:** hosting3_dzm
**Affected Accounts:** User IDs 5, 6, 7
**Risk Level:** HIGH
**Impact:** Security confusion, potential backdoors

**Action:**
```sql
-- Verify accounts to be deleted
SELECT id, user_name, password, token
FROM users
WHERE id IN (5, 6, 7);

-- Delete duplicate accounts
DELETE FROM users WHERE id IN (5, 6, 7);

-- Verify only 2 accounts remain
SELECT * FROM users;
-- Should show only: dzm_admin (ID 4) and dzmadmin (ID 8)
```

**Assigned To:** Database Administrator
**Status:** ⬜ Not Started
**Completion Date:** __________

---

## 🟠 HIGH PRIORITY - Short Term (Within 1 Week)

### Issue 4: Upgrade Password Hashing from MD5 to bcrypt
**Affected Systems:**
- hosting3_col2 (COL Catalog)
- hosting3_dzm (DZM Catalog)
- hosting1_mssa (MSSA Marketing)

**Risk Level:** HIGH
**Impact:** Password compromise via rainbow tables

**Implementation Steps:**

#### Step 1: Update Authentication Code
```php
<?php
// File: auth.php (or similar)

// OLD CODE (REMOVE):
function authenticateUser($username, $password) {
    $passwordHash = md5($password);
    $query = "SELECT * FROM users WHERE user_name = ? AND password = ?";
    // ... rest of code
}

// NEW CODE (IMPLEMENT):
function authenticateUser($username, $password) {
    // First, get user by username only
    $query = "SELECT * FROM users WHERE user_name = ?";
    $stmt = $db->prepare($query);
    $stmt->execute([$username]);
    $user = $stmt->fetch();

    if (!$user) {
        return false;
    }

    // Check if password is MD5 (migration mode)
    if (strlen($user['password']) === 32) {
        // MD5 hash - verify and upgrade
        if (md5($password) === $user['password']) {
            // Password correct - upgrade to bcrypt
            $newHash = password_hash($password, PASSWORD_BCRYPT, ['cost' => 10]);
            $updateQuery = "UPDATE users SET password = ? WHERE id = ?";
            $updateStmt = $db->prepare($updateQuery);
            $updateStmt->execute([$newHash, $user['id']]);
            return $user;
        }
        return false;
    } else {
        // bcrypt hash - normal verification
        if (password_verify($password, $user['password'])) {
            return $user;
        }
        return false;
    }
}
```

#### Step 2: Send Password Reset Emails
```
Subject: Security Upgrade - Password Reset Required

Dear User,

We have upgraded our security systems to better protect your account.
As part of this upgrade, you must reset your password.

Please visit: [RESET_URL]

If you have any questions, contact: host@enovation.my

Thank you,
System Administrator
```

#### Step 3: Test Authentication
- Test login with old password (should work and auto-upgrade)
- Test login after upgrade (should use bcrypt)
- Test failed login attempts
- Verify password reset functionality

**Assigned To:** Lead Developer
**Status:** ⬜ Not Started
**Target Completion:** __________

---

### Issue 5: Implement Account Lockout Policy
**Affected Systems:** All
**Risk Level:** HIGH
**Impact:** Brute force attack prevention

**Implementation:**
```php
<?php
// Pseudo-code for lockout policy

class AccountLockout {
    private $maxAttempts = 5;
    private $lockoutDuration = 1800; // 30 minutes

    public function recordFailedAttempt($username, $ip) {
        // Increment failed attempt counter
        // If >= maxAttempts, lock account
        // Record lockout timestamp
        // Send notification email
    }

    public function isAccountLocked($username) {
        // Check if locked
        // Check if lockout duration expired
        // Return true/false
    }

    public function resetFailedAttempts($username) {
        // Called on successful login
        // Reset counter to 0
    }
}
```

**Database Schema:**
```sql
CREATE TABLE login_attempts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    ip_address VARCHAR(45),
    attempt_time DATETIME,
    success TINYINT(1),
    INDEX idx_username (username),
    INDEX idx_ip (ip_address),
    INDEX idx_time (attempt_time)
);

CREATE TABLE account_lockouts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    locked_at DATETIME,
    locked_until DATETIME,
    reason VARCHAR(255),
    INDEX idx_username (username)
);
```

**Assigned To:** Backend Developer
**Status:** ⬜ Not Started
**Target Completion:** __________

---

### Issue 6: Enable Two-Factor Authentication (2FA)
**Affected Systems:**
- BoxBilling admin accounts
- WordPress admin accounts

**Risk Level:** MEDIUM-HIGH
**Impact:** Additional security layer for admin access

**BoxBilling Implementation:**
1. Research BoxBilling 2FA extensions
2. Install and configure extension
3. Enforce 2FA for all admin accounts
4. Provide backup codes to admins

**WordPress Implementation:**
1. Install plugin: "Two Factor Authentication" or "Google Authenticator"
2. Configure plugin settings
3. Enforce for administrator role
4. Train admins on usage

**Assigned To:** System Administrator
**Status:** ⬜ Not Started
**Target Completion:** __________

---

## 🟡 MEDIUM PRIORITY - Medium Term (Within 1 Month)

### Issue 7: Generate API Tokens
**Affected Systems:** BoxBilling, WooCommerce

**BoxBilling:**
```sql
-- Generate secure random token (128 characters)
UPDATE admin
SET api_token = 'REPLACE_WITH_RANDOM_128_CHAR_TOKEN'
WHERE id = 1;
```

**Token Generation (PHP):**
```php
<?php
$apiToken = bin2hex(random_bytes(64)); // 128 characters
echo $apiToken;
```

**WooCommerce:**
- Navigate to: WooCommerce → Settings → Advanced → REST API
- Click "Add Key"
- Description: "Integration API"
- User: master
- Permissions: Read/Write
- Generate key
- Store consumer_key and consumer_secret securely

**Assigned To:** API Developer
**Status:** ⬜ Not Started
**Target Completion:** __________

---

### Issue 8: Implement Password Complexity Requirements
**All Systems**

**Policy:**
- Minimum 12 characters
- Must contain:
  - At least 1 uppercase letter
  - At least 1 lowercase letter
  - At least 1 number
  - At least 1 special character (!@#$%^&*)
- Cannot be username
- Cannot be previous 5 passwords

**Implementation:**
```php
<?php
function validatePasswordComplexity($password, $username = '') {
    $errors = [];

    if (strlen($password) < 12) {
        $errors[] = "Password must be at least 12 characters";
    }

    if (!preg_match('/[A-Z]/', $password)) {
        $errors[] = "Password must contain at least one uppercase letter";
    }

    if (!preg_match('/[a-z]/', $password)) {
        $errors[] = "Password must contain at least one lowercase letter";
    }

    if (!preg_match('/[0-9]/', $password)) {
        $errors[] = "Password must contain at least one number";
    }

    if (!preg_match('/[!@#$%^&*()_+\-=\[\]{};\':"|,.<>\/?]/', $password)) {
        $errors[] = "Password must contain at least one special character";
    }

    if ($username && stripos($password, $username) !== false) {
        $errors[] = "Password cannot contain username";
    }

    return empty($errors) ? true : $errors;
}
```

**Assigned To:** Lead Developer
**Status:** ⬜ Not Started
**Target Completion:** __________

---

### Issue 9: Implement Session Security
**All Systems**

**Requirements:**
- Session timeout: 30 minutes of inactivity
- HTTPOnly flag on cookies
- Secure flag on cookies (HTTPS only)
- Session regeneration after login
- IP address validation
- User agent validation

**PHP Implementation:**
```php
<?php
// session-config.php

// Start session with secure settings
session_start([
    'cookie_lifetime' => 1800, // 30 minutes
    'cookie_secure' => true,   // HTTPS only
    'cookie_httponly' => true, // No JavaScript access
    'cookie_samesite' => 'Strict',
    'use_strict_mode' => true,
    'use_only_cookies' => true,
]);

// Session validation
function validateSession() {
    // Check timeout
    if (isset($_SESSION['LAST_ACTIVITY']) &&
        (time() - $_SESSION['LAST_ACTIVITY'] > 1800)) {
        session_unset();
        session_destroy();
        return false;
    }
    $_SESSION['LAST_ACTIVITY'] = time();

    // Validate IP
    if (isset($_SESSION['IP_ADDRESS']) &&
        $_SESSION['IP_ADDRESS'] !== $_SERVER['REMOTE_ADDR']) {
        session_unset();
        session_destroy();
        return false;
    }

    // Validate User Agent
    if (isset($_SESSION['USER_AGENT']) &&
        $_SESSION['USER_AGENT'] !== $_SERVER['HTTP_USER_AGENT']) {
        session_unset();
        session_destroy();
        return false;
    }

    return true;
}

// Regenerate session ID after login
function regenerateSessionAfterLogin($userId) {
    session_regenerate_id(true);
    $_SESSION['USER_ID'] = $userId;
    $_SESSION['IP_ADDRESS'] = $_SERVER['REMOTE_ADDR'];
    $_SESSION['USER_AGENT'] = $_SERVER['HTTP_USER_AGENT'];
    $_SESSION['LAST_ACTIVITY'] = time();
}
```

**Assigned To:** Security Developer
**Status:** ⬜ Not Started
**Target Completion:** __________

---

### Issue 10: Implement API Rate Limiting
**BoxBilling and WooCommerce APIs**

**Rate Limits:**
- Guest API: 100 requests/hour per IP
- Client API: 1000 requests/hour per account
- Admin API: 5000 requests/hour per account

**Implementation:**
```php
<?php
// rate-limiter.php

class RateLimiter {
    private $db;

    public function checkLimit($identifier, $maxRequests, $windowSeconds) {
        $key = 'rate_limit_' . $identifier;
        $now = time();

        // Get existing requests in window
        $query = "SELECT COUNT(*) as count FROM api_request
                  WHERE ip = ? AND created_at > ?";
        $stmt = $this->db->prepare($query);
        $stmt->execute([$identifier, date('Y-m-d H:i:s', $now - $windowSeconds)]);
        $result = $stmt->fetch();

        if ($result['count'] >= $maxRequests) {
            return false; // Rate limit exceeded
        }

        return true; // OK to proceed
    }
}
```

**Assigned To:** API Developer
**Status:** ⬜ Not Started
**Target Completion:** __________

---

## 🟢 LOW PRIORITY - Long Term (Within 3 Months)

### Issue 11: IP Whitelist for Admin Access
**Implementation:** Configure firewall/web server

**Apache (.htaccess):**
```apache
<Files "admin.php">
    Order Deny,Allow
    Deny from all
    Allow from 123.456.789.0/24  # Office network
    Allow from 98.76.54.32       # Admin home
    Allow from 10.0.0.0/8        # VPN
</Files>
```

**Nginx:**
```nginx
location /admin {
    allow 123.456.789.0/24;  # Office network
    allow 98.76.54.32;       # Admin home
    allow 10.0.0.0/8;        # VPN
    deny all;
}
```

**Assigned To:** System Administrator
**Status:** ⬜ Not Started
**Target Completion:** __________

---

### Issue 12: Database Connection Encryption
**Enable SSL/TLS for database connections**

**Configuration (PHP):**
```php
<?php
$pdo = new PDO(
    "mysql:host=localhost;dbname=database",
    "username",
    "password",
    [
        PDO::MYSQL_ATTR_SSL_CA => '/path/to/ca-cert.pem',
        PDO::MYSQL_ATTR_SSL_VERIFY_SERVER_CERT => true,
    ]
);
```

**MariaDB Server Configuration:**
```ini
[mysqld]
ssl-ca=/path/to/ca-cert.pem
ssl-cert=/path/to/server-cert.pem
ssl-key=/path/to/server-key.pem
require_secure_transport=ON
```

**Assigned To:** Database Administrator
**Status:** ⬜ Not Started
**Target Completion:** __________

---

### Issue 13: Comprehensive Audit Logging
**Track all security-relevant events**

**Database Schema:**
```sql
CREATE TABLE security_audit_log (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    event_type VARCHAR(50),
    user_id INT,
    username VARCHAR(100),
    ip_address VARCHAR(45),
    user_agent TEXT,
    event_data JSON,
    severity ENUM('info', 'warning', 'critical'),
    created_at DATETIME,
    INDEX idx_event_type (event_type),
    INDEX idx_user_id (user_id),
    INDEX idx_created_at (created_at),
    INDEX idx_severity (severity)
);
```

**Events to Log:**
- Login attempts (success/failure)
- Password changes
- Account modifications
- Permission changes
- API access
- Admin actions
- Payment processing
- Data exports

**Assigned To:** Backend Developer
**Status:** ⬜ Not Started
**Target Completion:** __________

---

## Progress Tracking

### Overall Security Status

| Priority | Total Issues | Completed | In Progress | Not Started |
|----------|--------------|-----------|-------------|-------------|
| Critical | 3 | 0 | 0 | 3 |
| High | 3 | 0 | 0 | 3 |
| Medium | 4 | 0 | 0 | 4 |
| Low | 3 | 0 | 0 | 3 |
| **TOTAL** | **13** | **0** | **0** | **13** |

---

## Weekly Review Checklist

### Week 1
- [ ] Delete plaintext password account
- [ ] Change default admin password
- [ ] Remove duplicate accounts
- [ ] Begin bcrypt implementation planning

### Week 2
- [ ] Complete bcrypt upgrade for hosting3_col2
- [ ] Complete bcrypt upgrade for hosting3_dzm
- [ ] Complete bcrypt upgrade for hosting1_mssa
- [ ] Implement account lockout policy

### Week 3
- [ ] Enable 2FA for BoxBilling
- [ ] Enable 2FA for WordPress sites
- [ ] Generate API tokens

### Week 4
- [ ] Implement password complexity requirements
- [ ] Implement session security
- [ ] Document all changes

---

## Testing Plan

### Security Testing Checklist
- [ ] Test login with correct password
- [ ] Test login with incorrect password
- [ ] Test account lockout after 5 failed attempts
- [ ] Test password reset functionality
- [ ] Test 2FA enrollment and login
- [ ] Test API authentication
- [ ] Test session timeout
- [ ] Test API rate limiting
- [ ] Verify password hashing (bcrypt)
- [ ] Penetration testing

---

## Rollback Plan

### If Issues Occur During Upgrade

**bcrypt Implementation:**
1. Keep backup of authentication code
2. Keep backup of database
3. Test on staging environment first
4. Monitor error logs during migration
5. If critical issues: revert code and restore database

**Emergency Rollback:**
```bash
# Restore database backup
mysql -u root -p database_name < backup_YYYYMMDD.sql

# Revert code changes
git checkout previous_commit_hash

# Restart web server
sudo systemctl restart apache2
```

---

## Communication Plan

### Stakeholder Notifications

**Before Changes:**
- Email all administrators 48 hours before
- Schedule maintenance window
- Provide rollback plan

**During Changes:**
- Status updates every hour
- Immediate notification of issues
- Contact: host@enovation.my

**After Changes:**
- Completion report
- User notification of password reset
- Updated documentation

---

## Success Metrics

### Target Goals
- ✅ Zero plaintext passwords
- ✅ Zero default passwords
- ✅ 100% bcrypt password hashing
- ✅ 2FA enabled for all admins
- ✅ API tokens configured
- ✅ Account lockout active
- ✅ Audit logging implemented

### Current Status: 0/13 Issues Resolved (0%)
### Target Status: 13/13 Issues Resolved (100%)

---

**Document Version:** 1.0
**Last Updated:** 2025-10-02
**Next Review:** [Schedule weekly reviews]
