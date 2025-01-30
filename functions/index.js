//const admin = require('firebase-admin');
//const functions = require('firebase-functions');
//
//admin.initializeApp();
//
//exports.generateCustomToken = functions.https.onRequest(async (req, res) => {
//  const { uid, email, name } = req.body;
//
//  try {
//    const customToken = await admin.auth().createCustomToken(uid, { email, name });
//    res.status(200).send({ customToken });
//  } catch (error) {
//    res.status(500).send('Error creating token: ' + error.message);
//  }
//});
const admin = require("firebase-admin");
const functions = require("firebase-functions");

admin.initializeApp();

exports.generateCustomToken = functions.https.onRequest(async (req, res) => {
  const { uid, email, name } = req.body;

  if (!uid || !email) {
    return res.status(400).json({ error: "Missing LinkedIn ID or email" });
  }

  try {
    let user;

    // Check if user exists
    try {
      user = await admin.auth().getUser(uid);
    } catch (error) {
      if (error.code === "auth/user-not-found") {
        // Create new user
        user = await admin.auth().createUser({
          uid: uid,
          email: email,
          displayName: name,
        });
      } else {
        throw error;
      }
    }

    // Generate custom Firebase authentication token
    const customToken = await admin.auth().createCustomToken(uid, { email, name });

    return res.status(200).json({ customToken });
  } catch (error) {
    return res.status(500).json({ error: error.message });
  }
});
