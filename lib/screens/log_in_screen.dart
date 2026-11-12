import 'package:flutter/material.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  // Variable de estado para mostrar/ocultar la contraseña al tocar el ojo
  bool _ocultarPassword = true;

  @override
  Widget build(BuildContext context) {
    final Color capaMoradaFigma = const Color(0xFF9E7DFF).withValues(alpha: 0.25);
    const Color colorTextoOscuro = Color(0xFF425B6C);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: const [0.0, 0.39, 0.88],
          colors: [
            Color.alphaBlend(capaMoradaFigma, const Color(0xFF8ABCDB)), // 0%
            Color.alphaBlend(capaMoradaFigma, const Color(0xFF6A91A8)), // 39%
            Color.alphaBlend(capaMoradaFigma, const Color(0xFF53687E)), // 88%
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //LOGO SUPERIOR ("Found it!" + Círculos + Lupa)
                  Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      // Círculo exterior con sombra
                      Container(
                        margin: const EdgeInsets.only(top: 12),
                        width: 155,
                        height: 155,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF9AB0DF).withValues(alpha: 0.75),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF283552).withValues(alpha: 0.45),
                              blurRadius: 12,
                              offset: const Offset(-6, 10),
                            ),
                          ],
                        ),
                        // Círculo interior más claro
                        child: Container(
                          width: 105,
                          height: 105,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.22),
                          ),
                          child: Icon(
                            Icons.search,
                            size: 52,
                            color: colorTextoOscuro.withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                      // Texto "Found it!" superpuesto arriba
                      const Text(
                        "Found it!",
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 38,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                  //TARJETA PRINCIPAL
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22.0,
                      vertical: 28.0,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFF7B8EB8).withValues(alpha: 0.85),
                          const Color(0xFF5D6B8E).withValues(alpha: 0.90),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(28.0),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF1F2942).withValues(alpha: 0.55),
                          blurRadius: 16,
                          offset: const Offset(-12, 16),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Etiqueta Correo electrónico
                        Text(
                          "Correo electrónico",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white.withValues(alpha: 0.85),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 10),

                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.12),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: TextField(
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(color: colorTextoOscuro),
                            decoration: InputDecoration(
                              hintText: "nombre@ejemplo.com",
                              hintStyle: TextStyle(
                                color: colorTextoOscuro.withValues(alpha: 0.5),
                                fontSize: 16,
                              ),
                              prefixIcon: const Icon(
                                Icons.email_outlined,
                                color: colorTextoOscuro,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                                horizontal: 16.0,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Etiqueta Contraseña
                        Text(
                          "Contraseña",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white.withValues(alpha: 0.85),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Input Contraseña
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.12),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: TextField(
                            obscureText: _ocultarPassword,
                            style: const TextStyle(color: colorTextoOscuro),
                            decoration: InputDecoration(
                              hintText: "••••••••",
                              hintStyle: TextStyle(
                                color: colorTextoOscuro.withValues(alpha: 0.5),
                                fontSize: 20,
                                letterSpacing: 2.0,
                              ),
                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                color: colorTextoOscuro,
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _ocultarPassword = !_ocultarPassword;
                                  });
                                },
                                icon: Icon(
                                  _ocultarPassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: colorTextoOscuro,
                                ),
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                                horizontal: 16.0,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // ¿Olvidaste tu contraseña?
                        Align(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () {},
                            child: Text(
                              "¿Olvidaste tu contraseña?",
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        // Botón Iniciar sesión
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: colorTextoOscuro,
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(28.0),
                              ),
                            ),
                            child: const Text(
                              "Iniciar sesión",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: colorTextoOscuro,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Separador "o"
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: Colors.white.withValues(alpha: 0.35),
                                thickness: 1,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12.0),
                              child: Text(
                                "o",
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color: Colors.white.withValues(alpha: 0.35),
                                thickness: 1,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Botones de Google y Apple
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 48,
                                child: ElevatedButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.cancel_outlined,
                                    color: colorTextoOscuro,
                                    size: 22,
                                  ),
                                  label: const Text(
                                    "Google",
                                    style: TextStyle(
                                      color: colorTextoOscuro,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    elevation: 3,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: SizedBox(
                                height: 48,
                                child: ElevatedButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.apple,
                                    color: colorTextoOscuro,
                                    size: 24,
                                  ),
                                  label: const Text(
                                    "Apple",
                                    style: TextStyle(
                                      color: colorTextoOscuro,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    elevation: 3,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 22),

                        // Texto inferior: ¿No tienes cuenta? Regístrate
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "¿No tienes cuenta? ",
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontSize: 14,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: const Text(
                                "Regístrate",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}