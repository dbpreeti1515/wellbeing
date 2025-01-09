const admin = require('firebase-admin');
const functions = require('firebase-functions');

admin.initializeApp();

exports.generateCustomToken = functions.https.onRequest(async (req, res) => {
  const { uid, email, name } = req.body;

  try {
    const customToken = await admin.auth().createCustomToken(uid, { email, name });
    res.status(200).send({ customToken });
  } catch (error) {
    res.status(500).send('Error creating token: ' + error.message);
  }
});
