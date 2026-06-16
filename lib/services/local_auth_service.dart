import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';

class LocalAuthService {
  final LocalAuthentication _auth= LocalAuthentication();
  
  Future<bool> isBiometricAvailable() async {
    return await _auth.isDeviceSupported();
  }

  Future<bool> authenticate() async {
    try {
      final bool didAutenticate = await _auth.authenticate(
        localizedReason: 'Autentiquese para acessar a esta aplicación',
        biometricOnly: true,
        persistAcrossBackgrounding: true,
        sensitiveTransaction: false,
        authMessages: [
          AndroidAuthMessages(
            signInTitle: 'Verificación de huella digital',
            cancelButton: 'Cancelar',
            signInHint: 'Coloque su dedo en el sensor de huellas digitales para autenticarse',
          )
        ]
        );
        return didAutenticate;
    } on LocalAuthException catch (e){
      print(e);
      return false;
    }
  }
}