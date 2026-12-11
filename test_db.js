const http = require('http');

const data = JSON.stringify({
  firstName: "Test",
  lastName: "User",
  email: "test" + Date.now() + "@example.com",
  password: "password123",
  college: "Test College"
});

const options = {
  hostname: 'localhost',
  port: 8001,
  path: '/api/auth/register',
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'Content-Length': data.length
  }
};

const req = http.request(options, (res) => {
  let responseBody = '';
  res.on('data', (chunk) => {
    responseBody += chunk;
  });
  res.on('end', () => {
    console.log(`Status: ${res.statusCode}`);
    console.log(`Body: ${responseBody}`);
  });
});

req.on('error', (error) => {
  console.error(error);
});

req.write(data);
req.end();
