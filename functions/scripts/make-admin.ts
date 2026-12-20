/**
 * Promotes an existing Firebase Auth account (by e-mail) to admin, creating its profile if needed.
 * Usage: GOOGLE_APPLICATION_CREDENTIALS=key.json npm run make-admin -- someone@example.com "Full Name"
 */
import { initializeApp } from 'firebase-admin/app';
import { getAuth } from 'firebase-admin/auth';
import { FieldValue, getFirestore } from 'firebase-admin/firestore';

const [email, name = 'Admin'] = process.argv.slice(2);
if (!email) {
  console.error('Usage: npm run make-admin -- <email> [name]');
  process.exit(1);
}

initializeApp({ projectId: process.env.GCLOUD_PROJECT ?? 'transcript-app-gv' });

(async () => {
  const user = await getAuth().getUserByEmail(email);
  await getFirestore().doc(`users/${user.uid}`).set(
    { role: 'admin', name, email, phone: '', photo: '', status: 'active', courseId: '', createdAt: FieldValue.serverTimestamp() },
    { merge: true },
  );
  console.log(`${email} (${user.uid}) is now admin.`);
})().catch((e) => {
  console.error(e);
  process.exit(1);
});
