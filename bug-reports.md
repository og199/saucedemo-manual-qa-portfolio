# SauceDemo Manual QA Bug Reports

**Application Under Test:** https://saucedemo.com  
**Tester:** og199  
**Environment:** Mobile Browser (iOS)  

---

## BUG-001: Incorrect product images displayed for all items under `problem_user`
* **Severity:** Medium
* **Priority:** Medium
* **Preconditions:** User is logged in with `problem_user` / `secret_sauce`
* **Steps to Reproduce:**
  1. Navigate to `https://saucedemo.com`
  2. Enter `problem_user` in Username and `secret_sauce` in Password
  3. Tap **Login**
  4. Scroll through the Products catalog page
* **Expected Result:** Each product displays its matching product image.
* **Actual Result:** All products display the exact same placeholder image of a dog holding a tennis ball.
