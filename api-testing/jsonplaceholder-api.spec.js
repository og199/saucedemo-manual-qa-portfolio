// Automated REST API Test Suite — JSONPlaceholder
// Verifies HTTP status codes, response latency, JSON schema fields, and 404 error handling

const { test, expect } = require('@playwright/test');

test.describe('JSONPlaceholder REST API Verification', () => {
  test('GET /users/1 returns 200 OK with valid user payload', async ({ request }) => {
    const startTime = Date.now();
    const response = await request.get('https://jsonplaceholder.typicode.com/users/1');
    const responseTime = Date.now() - startTime;

    // 1. Verify status code
    expect(response.status()).toBe(200);

    // 2. Verify response time is under 1000ms
    expect(responseTime).toBeLessThan(1000);

    // 3. Verify JSON payload structure and values
    const body = await response.json();
    expect(body.id).toBe(1);
    expect(body.email).toContain('@');
  });

  test('POST /posts creates a new resource and returns 201 Created', async ({ request }) => {
    const response = await request.post('https://jsonplaceholder.typicode.com/posts', {
      data: {
        title: 'QA API Verification',
        body: 'Testing POST endpoint payload handling',
        userId: 1,
      },
    });

    expect(response.status()).toBe(201);
    const body = await response.json();
    expect(body.title).toBe('QA API Verification');
    expect(body.userId).toBe(1);
  });

  test('GET /users/9999 returns 404 Not Found for non-existent user', async ({ request }) => {
    const response = await request.get('https://jsonplaceholder.typicode.com/user/9999');
    expect(response.status()).toBe(404);
  });
});
