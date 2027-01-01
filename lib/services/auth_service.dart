import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Handles Firebase Authentication and user role persistence in Cloud Firestore.
class AuthService {
  AuthService({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  /// Real-time stream of the signed-in user's Firestore document.
  Stream<DocumentSnapshot<Map<String, dynamic>>> watchUserDoc(String uid) {
    return _firestore.collection('users').doc(uid).snapshots();
  }

  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  /// Registers a new client account and persists their profile in Firestore.
  Future<void> registerClient({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-creation-failed',
        message: 'Impossible de créer le compte utilisateur.',
      );
    }

    await user.updateDisplayName(name.trim());

    await _firestore.collection('users').doc(user.uid).set({
      'name': name.trim(),
      'phone': phone.trim(),
      'email': email.trim(),
      'role': 'client',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> sendPasswordResetEmail(String email) {
    return _auth.sendPasswordResetEmail(email: email.trim());
  }

  Future<void> signOut() => _auth.signOut();

  /// Maps FirebaseAuthException codes to clear French messages.
  static String mapAuthErrorToFrench(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'invalid-email':
          return 'Adresse e-mail invalide.';
        case 'user-disabled':
          return 'Ce compte a été désactivé. Contactez la boutique.';
        case 'user-not-found':
          return 'Aucun compte trouvé avec cette adresse e-mail.';
        case 'wrong-password':
        case 'invalid-credential':
          return 'E-mail ou mot de passe incorrect.';
        case 'email-already-in-use':
          return 'Un compte existe déjà avec cette adresse e-mail.';
        case 'weak-password':
          return 'Le mot de passe doit contenir au moins 6 caractères.';
        case 'too-many-requests':
          return 'Trop de tentatives. Veuillez réessayer dans quelques instants.';
        case 'network-request-failed':
          return 'Erreur de connexion réseau. Vérifiez votre accès internet.';
        default:
          return 'Une erreur est survenue (${error.code}).';
      }
    }
    return 'Une erreur inattendue est survenue. Veuillez réessayer.';
  }
}
