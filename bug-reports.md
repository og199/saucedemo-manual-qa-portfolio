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
---

## BUG-002: "Remove" button on Products page fails to remove added items from cart under `problem_user`
* **Severity:** High
* **Priority:** High
* **Preconditions:** User is logged in with `problem_user` / `secret_sauce`
* **Steps to Reproduce:**
  1. Navigate to `https://saucedemo.com` and log in as `problem_user`
  2. Tap **Add to cart** on "Sauce Labs Backpack"
  3. Observe the cart badge counter increments to `1` and the button changes to **Remove**
  4. Tap **Remove** on the same product card
* **Expected Result:** The item is removed from the cart, the cart badge resets/decrements, and the button reverts to **Add to cart**.
* **Actual Result:** Nothing happens—the item remains in the cart, the cart badge still shows `1`, and the button stays stuck on **Remove**.
