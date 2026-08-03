const admin = require('firebase-admin');

// Load your service account key from Firebase Console
const serviceAccount = require('./serviceAccountKey.json'); // Your service account JSON file

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

// Messaging instance from Firebase Admin SDK
const messaging = admin.messaging();

// Export messaging for use in other files
module.exports = messaging;
