const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

exports.sendNotificationOnSensorChange = functions.database
    .ref("/sensors/values/{sensor}")
    .onUpdate((change, context) => {
        const sensor = context.params.sensor;
        const value = change.after.val();

        let conditionMet = false;
        let notificationTitle = "ALERT!!!";
        let notificationBody = "";

        if ((sensor === "mq_2" || sensor === "mq_135" || sensor === "flame_sensor")
            && value === 0) {
            conditionMet = true;
            notificationBody = `${sensor} triggered with value 0`;
        } else if (sensor === "temp" && value > 35.0) {
            conditionMet = true;
            notificationBody = "Temperature is greater than 35.0";
        }

        if (conditionMet) {
            const payload = {
                notification: {
                    title: notificationTitle,
                    body: notificationBody,
                },
                topic: "all-users",
            };

            return admin.messaging().send(payload)
                .then(response => {
                    console.log("Notification sent successfully:", response);
                })
                .catch(error => {
                    console.log("Error sending notification:", error);
                });
        }

        return null;
    });
