const express = require('express');  // Import Express
const messaging = require('./firebaseAdmin'); // Import messaging from firebaseAdmin.js

const SERVER_PORT = 3000;
const app = express();  // Create an Express app

app.use(express.json())

app.post('/', (req, res) => {
  const {title, body} = req.body;

  if (!title || !body) {
    res.status(400);
    res.send('title and body are required');
    return;
  }

  console.log(title, body);
  try{
    sendNotification(title, body);
    res.status(200);
    res.send('message sent');
  } catch (error) {
    res.sendStatus(500);
  }
});

// Make the server listen on port 3000
app.listen(SERVER_PORT, () => {
  console.log(`Server running at http://127.0.0.1:${SERVER_PORT}/`);
});


function sendNotification(title, body) {
  const message = {
    notification: {
      title,
      body,
    },
    topic: 'all_users',
  };

  // Send the message
  messaging.send(message)
    .then((response) => {
      console.log('✅ Successfully sent message to topic:', response);
    })
    .catch((error) => {
      console.error('❌ Error sending message:', error);
      throw error;
    });
}


// const messaging = require('./firebaseAdmin');
// // Import messaging from firebaseAdmin.js

// // Define the topic you want to send messages to
// const topic = 'all_users';  // You can change this to any topic name

// function sendNotification(title, body) {
//     const message = {
//       notification: {
//         title,
//         body,
//       },
//       topic: 'all_users',
//     };

//     // Send the message
//     messaging.send(message)
//       .then((response) => {
//         console.log('✅ Successfully sent message to topic:', response);
//       })
//       .catch((error) => {
//         console.error('❌ Error sending message:', error);
//       });
// }

// sendNotification('New Alert!', 'This is a test notification.');
