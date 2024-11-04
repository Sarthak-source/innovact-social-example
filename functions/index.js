/**
 * Import function triggers from their respective submodules:
 *
 * const {onCall} = require("firebase-functions/v2/https");
 * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */
const functions = require("firebase-functions");
const axios = require("axios");

exports.fetchAllProjects = functions.https.onCall(async (data, context) => {
  const apiToken = "eyJhbGciOiJSUzI1NiIsImtpZCI6ImQxNjg5NDE1ZWMyM2Ez" +
                   "MzdlMmJiYWE1ZTNlNjhiNjZkYzk5MzY4ODQiLCJ0eXAiOiJK" +
                   "V1QifQ.eyJpc3MiOiJodHRwczovL3NlY3VyZXRva2VuLmdvb" +
                   "2dsZS5jb20vaW5vdmFjdC1zb2NpYWwiLCJhdWQiOiJpbm92Y" +
                   "WN0LXNvY2lhbCIsImF1dGhfdGltZSI6MTcwNTEzMDY4NSwid" +
                   "XNlcl9pZCI6IndGWFJPazZoUE5RSk5hVVA5NDBHYXJpaHJhR" +
                   "TMiLCJzdWIiOiJ3RlhST2s2aFBOUUpOYVVQOTQwR2FyaWhyY" +
                   "UUzIiwiaWF0IjoxNzA1MTMwNjg1LCJleHAiOjE3MDUxMzQyO" +
                   "DUsImVtYWlsIjoiYW5vdGhlcnN0dWRlbnRAeW9wbWFpbC5jb" +
                   "20iLCJlbWFpbF92ZXJpZmllZCI6dHJ1ZSwiZmlyZWJhc2UiO" +
                   "nsiaWRlbnRpdGllcyI6eyJlbWFpbCI6WyJhbm90aGVyc3R1Z" +
                   "GVudEB5b3BtYWlsLmNvbSJdfSwic2lnbl9pbl9wcm92aWRlc" +
                   "iI6InBhc3N3b3JkIn19.oYa__0N-b8WKLxro6LyimOyzXU_m" +
                   "zHO_bSvV43xsgCDOxFyion26ziGy3-l8Pojipd2BkUtZ-Msu" +
                   "Rg_W1DrPTklMha8BJpgIKHHvPyseU7TUcFEGDwT5pPuA055h" +
                   "sY3Wp8heO8_zoi6TZV1gfO_GoYWNMh8e-TRiXUQqTYm_B4nG" +
                   "77rVfikuLoqHHMipuE2ok7crXF298_eI6KVShbHv9RMYcLw_" +
                   "YAdn9EHpZETcES8bchtX8ILFjt7XPGj6a6x21hykZNyBIMhF" +
                   "eyzyu6DL6oIdDdyEVAUef4K_Pigs28w-n5J66t-rWqi9oSal" +
                   "GSmJS1xdg463eujBido4S77vdg";

  try {
    const response = await axios.get("https://api.inovact.in/v1/post/", {
      headers: {
        Authorization: `Bearer ${apiToken}`,
      },
    });
    return response.data;
  } catch (error) {
    return {error: error.message};
  }
});

// const {onRequest} = require("firebase-functions/v2/https");
// const logger = require("firebase-functions/logger");

// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

// exports.helloWorld = onRequest((request, response) => {
//   logger.info("Hello logs!", {structuredData: true});
//   response.send("Hello from Firebase!");
// });
