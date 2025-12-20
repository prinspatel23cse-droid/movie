import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<User?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final UserCredential userCredential = await _auth
          .signInWithEmailAndPassword(email: email, password: password);
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Sign in failed');
    } catch (e) {
      throw Exception('Sign in failed');
    }
  }

  Future<User?> signUpWithEmailAndPassword(
    String email,
    String password, {
    String? displayName,
    String? address,
    String? city,
    String? pincode,
  }) async {
    try {
      final UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      if (displayName != null && displayName.isNotEmpty) {
        await userCredential.user?.updateDisplayName(displayName);
      }
      final user = userCredential.user;

      // Try to create / update a profile document for this user.
      // If Firestore is not configured correctly, we still want
      // the sign-up to succeed, so we swallow Firestore errors.
      if (user != null) {
        try {
          await _firestore.collection('users').doc(user.uid).set(
            {
              'email': email,
              if (displayName != null) 'displayName': displayName,
              if (address != null) 'address': address,
              if (city != null) 'city': city,
              if (pincode != null) 'pincode': pincode,
              'createdAt': FieldValue.serverTimestamp(),
            },
            SetOptions(merge: true),
          );
        } catch (e) {
          // Log and continue; don't block account creation.
          // ignore: avoid_print
          print('Failed to save user profile to Firestore: $e');
        }
      }

      return user;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'Sign up failed');
    } catch (e) {
      throw Exception('Sign up failed');
    }
  }

  /// Returns the current user's city from Firestore, or null if not set.
  Future<String?> getUserCity() async {
    final user = currentUser;
    if (user == null) return null;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    if (!doc.exists) return null;
    final data = doc.data();
    if (data == null) return null;
    final value = data['city'];
    return value is String ? value : null;
  }

  /// Save a booking document for the currently signed-in user.
  Future<void> addBooking({
    required String title,
    required String poster,
    required String date,
    required String time,
    required List<String> seats,
    required double total,
    required String status,
    required String method,
  }) async {
    final user = currentUser;
    if (user == null) {
      throw Exception('User not logged in');
    }

    await _firestore.collection('bookings').add({
      'userId': user.uid,
      'title': title,
      'poster': poster,
      'date': date,
      'time': time,
      'seats': seats,
      'total': total,
      'status': status,
      'method': method,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Load all bookings for the current user (most recent first).
  Future<List<Map<String, dynamic>>> getUserBookings() async {
    final user = currentUser;
    if (user == null) {
      return [];
    }

    final snapshot = await _firestore
        .collection('bookings')
        .where('userId', isEqualTo: user.uid)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => {...doc.data(), 'id': doc.id})
        .toList();
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
