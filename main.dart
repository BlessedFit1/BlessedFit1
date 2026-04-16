import 'package:flutter/material.dart'; // Importa la librería Flutter
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(
    MyApp(),
  ); // Llama a la función runApp para iniciar la aplicación Flutter.
}

class MyApp extends StatelessWidget {
  // Define una clase llamada MyApp que extiende StatelessWidget.
  @override
  Widget build(BuildContext context) {
    // Define el método build para construir la interfaz de la aplicación.
    return MaterialApp(
      
      title: 'Mi Aplicación', // Título de la aplicación.
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple // Configura el tema de la aplicación con un color azul.

      ),
      initialRoute: '/', // Ruta inicial de la aplicación.
      routes: {
        '/': (context) =>
            AuthScreen(), // Define una ruta llamada '/' que muestra AuthScreen.
        '/register': (context) =>
            RegisterScreen(), // Define una ruta llamada '/register' que muestra RegisterScreen.
      },
    );
  }
}

// ─── Logo con link (StatefulWidget propio) ───────────────────────────────────

class LogoConLink extends StatefulWidget {
  final String imagePath; // Ruta del logo
  final String url; // URL a abrir
  final double width; // Ancho del logo
  final double height; // Alto del logo

  const LogoConLink({
    Key? key,
    required this.imagePath,
    required this.url,
    this.width = 350, // Valor por defecto para el logo principal
    this.height = 350,
  }) : super(key: key);

  @override
  _LogoConLinkState createState() => _LogoConLinkState();
}

class _LogoConLinkState extends State<LogoConLink> {
  bool _isPressed = false;

  Future<void> _abrirLink() async {
    final uri = Uri.parse(widget.url); // Usa la URL del parámetro
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _abrirLink,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedOpacity(
        opacity: _isPressed ? 0.6 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Image.asset(
          widget.imagePath, // Usa la imagen del parámetro
          width: widget.width,
          height: widget.height,
        ),
      ),
    );
  }
}

// ─── AuthScreen ───────────────────────────────────────────────────────────────

class AuthScreen extends StatefulWidget {
  // Define una clase llamada AuthScreen que extiende StatefulWidget.
  @override
  _AuthScreenState createState() => _AuthScreenState(); // Crea el estado para AuthScreen.
}

class _AuthScreenState extends State<AuthScreen> {
  // Define el estado de AuthScreen.

  TextEditingController emailController =
      TextEditingController(); // Controlador para el campo de correo electrónico.
  TextEditingController passwordController =
      TextEditingController(); // Controlador para el campo de contraseña.
  bool isRegistered =
      false; // Variable booleana que indica si el usuario está registrado.
  bool isLoggedIn =
      false; // Variable booleana que indica si el usuario ha iniciado sesión.
  String? registeredEmail; // Almacena el correo electrónico registrado.
  String? registeredPassword; // Almacena la contraseña registrada.

  void register() async {
    // Función para registrar un usuario.
    final result = await Navigator.pushNamed(
      context,
      '/register',
    ); // Abre la pantalla de registro y espera un resultado.
    if (result != null && result is Map<String, String>) {
      // Comprueba si se recibió un resultado válido.
      setState(() {
        // Actualiza el estado de la aplicación.
        isRegistered = true;
        registeredEmail =
            result['email']; // Almacena el correo electrónico registrado.
        registeredPassword =
            result['password']; // Almacena la contraseña registrada.
      });
    }
  }

  void login() {
    // Función para iniciar sesión.
    if (isRegistered) {
      // Comprueba si el usuario está registrado.
      final enteredEmail =
          emailController.text; // Obtiene el correo electrónico ingresado.
      final enteredPassword =
          passwordController.text; // Obtiene la contraseña ingresada.

      if (enteredEmail == registeredEmail &&
          enteredPassword == registeredPassword) {
        // Comprueba las credenciales.
        setState(() {
          // Actualiza el estado de la aplicación.
          isLoggedIn = true; // Marca al usuario como autenticado.
        });
      } else {
        // Credenciales incorrectas, muestra un diálogo de error.
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Error de inicio de sesión'),
              content: Text(
                'Credenciales incorrectas. Verifica tu correo y contraseña.',
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Cerrar'),
                ),
              ],
            );
          },
        );
      }
    } else {
      // El usuario no está registrado, muestra un diálogo de error.
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Error de inicio de sesión'),
            content: Text('Debes registrarte antes de iniciar sesión.'),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('Cerrar'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Método para construir la interfaz de AuthScreen.
    if (isLoggedIn) {
      // Si el usuario ha iniciado sesión, muestra la pantalla HelloWorldScreen.
      return MyHomePage();
    } else {
      // Si no ha iniciado sesión, muestra la pantalla de inicio de sesión o registro.
      return Scaffold(
        
        
        
       body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('image/fondo.jpg'),// ← Cambia por tu imagen
            fit: BoxFit.cover,           // Recomendado para fondo
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Logo con link
                LogoConLink(
                  imagePath: 'image/Logo.png',
                  url: 'https://prototiponavegablegym.my.canva.site/',
                  width: 350,
                  height: 350,
                ),
                
                // Título debajo del logo
                Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 40),
                  child: Text(
                    'GymApp',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 4.0,
                          color: Colors.black.withOpacity(0.5),
                          offset: Offset(2.0, 2.0),
                        ),
                      ],
                    ),
                  ),
                ),

                // Campo de correo electrónico
                Container(
                  height: 60,
                  width: 280,
                  margin: EdgeInsets.only(bottom: 20),
                  child: TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Correo Electrónico',
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(Icons.email, color: Colors.deepPurple),
                    ),
                  ),
                ),

                // Campo de contraseña
                Container(
                  height: 60,
                  width: 280,
                  margin: EdgeInsets.only(bottom: 30),
                  child: TextField(
                    controller: passwordController,
                    decoration: InputDecoration(
                      labelText: 'Contraseña',
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(Icons.lock, color: Colors.deepPurple),
                    ),
                    obscureText: true, // Oculta el texto de la contraseña
                  ),
                ),

                // Botón Iniciar Sesión - Redondeado y Blanco
                SizedBox(
                  width: 280,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 5,
                      shadowColor: Colors.black.withOpacity(0.3),
                    ),
                    child: Text(
                      'Iniciar Sesión',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // Botón Registrarse - Redondeado y Blanco
                SizedBox(
                  width: 280,
                  height: 55,
                    child: TextButton(
                      onPressed: register,
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        '¿No tienes una cuenta? Regístrate',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ),

                SizedBox(height: 15),

                // Botón Recuperar Contraseña - Estilo diferente
                TextButton(
                  onPressed: register,
                  child: Text(
                    'Recupera tu contraseña',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
}

// ─── RegisterScreen ───────────────────────────────────────────────────────────

class RegisterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextEditingController registerEmailController = TextEditingController();
    TextEditingController registerPasswordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Crear Cuenta',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('image/fondo.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Logo
                Image.asset('image/Logo.png', width: 280, height: 280),

                // Título
                Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 40),
                  child: Text(
                    'Regístrate Ahora',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 4.0,
                          color: Colors.black.withOpacity(0.5),
                          offset: Offset(2.0, 2.0),
                        ),
                      ],
                    ),
                  ),
                ),

                // Campo de correo
                Container(
                  height: 60,
                  width: 280,
                  margin: EdgeInsets.only(bottom: 20),
                  child: TextField(
                    controller: registerEmailController,
                    decoration: InputDecoration(
                      labelText: 'Correo Electrónico',
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(Icons.email, color: Colors.deepPurple),
                    ),
                  ),
                ),

                // Campo de contraseña
                Container(
                  height: 60,
                  width: 280,
                  margin: EdgeInsets.only(bottom: 30),
                  child: TextField(
                    controller: registerPasswordController,
                    decoration: InputDecoration(
                      labelText: 'Contraseña',
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(Icons.lock, color: Colors.deepPurple),
                    ),
                    obscureText: true,
                  ),
                ),

                // Botón Registrarse - Redondeado y Blanco
                SizedBox(
                  width: 280,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      final registerEmail = registerEmailController.text;
                      final registerPassword = registerPasswordController.text;
                      
                      if (registerEmail.isEmpty || registerPassword.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Por favor completa todos los campos'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      
                      final result = {
                        'email': registerEmail,
                        'password': registerPassword,
                      };
                      Navigator.pop(context, result);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.deepPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 5,
                      shadowColor: Colors.black.withOpacity(0.3),
                    ),
                    child: Text(
                      'Registrarse',
                      style: TextStyle(
                        color: Colors.deepPurple,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // Botón Volver - Blanco con borde
                SizedBox(
                  width: 280,
                  height: 55,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.white, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      'Volver',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── HelloWorldScreen ─────────────────────────────────────────────────────────

class HelloWorldScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Menú' , style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepPurple,
        
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Hola"),
                 
          ],
        ),
      ),
    );
  }
}
class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      InicioScreen(onRachaPressed: () => _navigateToRacha()),
      Center(child: Text('Perfil', style: TextStyle(fontSize: 24,color: Colors.deepPurple))),
      RachaScreen(),
      Center(child: Text('Notificaciones', style: TextStyle(fontSize: 24,color: Colors.deepPurple))),
    ];
  }

  void _navigateToRacha() {
    setState(() {
      _selectedIndex = 2;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          colors: [Colors.blue[700]!, Colors.deepPurple[700]!],
          begin: Alignment.bottomLeft,
          end: Alignment.bottomRight,
        ).createShader(bounds),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue[600]!, Colors.deepPurple],
              begin: Alignment.bottomLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Inicio', 
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Perfil',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.local_fire_department),
                label: 'Racha',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notifications),
                label: 'Notificaciones',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── ClientesScreen (Página de Clientes - Grilla 2x4) ─────────────────────────

class ClientesScreen extends StatelessWidget {
  final List<Map<String, String>> clientes = [
    {'nombre': 'jose', 'hora': '10:30-11:59'},
    {'nombre': 'maria', 'hora': '10:30-11:59'},
    {'nombre': 'juan', 'hora': '10:30-11:59'},
    {'nombre': 'messi', 'hora': '10:30-11:59'},
    {'nombre': 'johan', 'hora': '10:30-11:59'},
    {'nombre': 'josue', 'hora': '10:30-11:59'},
    {'nombre': 'victor', 'hora': '10:30-11:59'},
    {'nombre': 'jhoan', 'hora': '10:30-11:59'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Angela Viviescas',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        centerTitle: false,
      ),
      body: Container(
        color: Colors.black87,
        child: GridView.builder(
          padding: EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: clientes.length,
          itemBuilder: (context, index) {
            return ClienteCard(
              nombre: clientes[index]['nombre']!,
              hora: clientes[index]['hora']!,
            );
          },
        ),
      ),
    );
  }
}

// ─── ClienteCard (Tarjeta Individual de Cliente) ───────────────────────────

class ClienteCard extends StatelessWidget {
  final String nombre;
  final String hora;

  const ClienteCard({
    required this.nombre,
    required this.hora,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$nombre - $hora')),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.grey[300],
                  child: Icon(
                    Icons.person,
                    size: 35,
                    color: Colors.grey[500],
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  nombre,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  hora,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── RachaScreen (Pantalla de Racha) ──────────────────────────────────────────

class RachaScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Racha',
          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        centerTitle: true,
        leading: SizedBox(),
      ),
      body: Container(
        color: Colors.grey[900],
        child: Column(
          children: [
            // Header Morado con perfil
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(16, 20, 16, 20),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.black,
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),
                  SizedBox(width: 16),
                  Text(
                    'Johan Andres',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Contenido Principal - Racha
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Círculo de fuego con número de días
                    Container(
                      width: 220,
                      height: 220,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFFFF6B35), Color(0xFFFF4500)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFFF6B35).withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.local_fire_department,
                            color: Colors.white,
                            size: 80,
                          ),
                          SizedBox(height: 12),
                          Text(
                            '50',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 60,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Días',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 40),

                    // Texto motivacional
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        '"Un día más fuerte que ayer"',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    // Hora y minutos
                    Text(
                      '23:59:56',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── InicioScreen (Home del Usuario) ─────────────────────────────────────────

class InicioScreen extends StatelessWidget {
  final VoidCallback? onRachaPressed;

  const InicioScreen({this.onRachaPressed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.grey[900],
        child: Column(
          children: [
            // Header Morado con perfil
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(16, 20, 16, 20),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.black,
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),
                  SizedBox(width: 16),
                  Text(
                    'Angela viviescas',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Contenido principal
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Botón Hoy - GRANDE en la izquierda
                    Expanded(
                      flex: 2,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.deepPurple,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Entrenamiento de hoy')),
                              );
                            },
                            borderRadius: BorderRadius.circular(30),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Hoy',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 44,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Lunes',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),

                    // Columna derecha con Logros y Notificaciones
                    Expanded(
                      child: Column(
                        children: [
                          // Botón Logros - Negro, redondeado como píldora
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () {
                                    if (onRachaPressed != null) {
                                      onRachaPressed!();
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(25),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.local_fire_department,
                                        color: Colors.orange,
                                        size: 45,
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        'Logros',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 16),

                          // Botón Notificaciones - Gris, redondeado como píldora
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Notificaciones')),
                                    );
                                  },
                                  borderRadius: BorderRadius.circular(25),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.notifications,
                                        color: Colors.orange,
                                        size: 45,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Botón Rutina Semanal - Negro, ancho completo, abajo
            Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Container(
                width: double.infinity,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Rutina Semanal')),
                      );
                    },
                    borderRadius: BorderRadius.circular(25),
                    child: Center(
                      child: Text(
                        'Rutina Semanal',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}