import 'package:flutter/cupertino.dart';

void main() {
  runApp(const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(
      brightness: Brightness.light, // 👈 TEXTO OSCURO
      scaffoldBackgroundColor: CupertinoColors.black, // fondo negro global
    ),
    home: ProfileTab(),
  ));
}

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  final TextEditingController _firstName = TextEditingController(text: '');
  final TextEditingController _lastName = TextEditingController(text: '');
  final TextEditingController _email =
      TextEditingController(text: '');

  DateTime _selectedDate = DateTime(2000, 1, 1);

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.black, // 👈 fondo negro detrás
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER CON GRADIENTE
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(
                    top: 12, left: 16, right: 16, bottom: 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF7F5AF0), Color(0xFF45A3FF)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(26),
                    bottomRight: Radius.circular(26),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Icon(CupertinoIcons.back,
                            color: CupertinoColors.white, size: 24),
                        Text(
                          'Perfil',
                          style: TextStyle(
                            color: CupertinoColors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Icon(CupertinoIcons.ellipsis_vertical,
                            color: CupertinoColors.white, size: 22),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: 92,
                      height: 92,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: CupertinoColors.white,
                      ),
                      child: const Center(
                        child: Icon(
                          CupertinoIcons.person_fill,
                          size: 56,
                          color: CupertinoColors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Usuarios Demo',
                      style: TextStyle(
                        color: CupertinoColors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Ciudad, Estado',
                      style: TextStyle(
                        color: CupertinoColors.systemGrey5,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              // CAMPOS Y DATE PICKER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _FieldLabel('Nombres '),
                    _CupertinoInputField(controller: _firstName),
                    const SizedBox(height: 14),
                    const _FieldLabel('Apellidos'),
                    _CupertinoInputField(controller: _lastName),
                    const SizedBox(height: 14),
                    const _FieldLabel('Tu correo electrónico'),
                    _CupertinoInputField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 24),

                    // BOTÓN SIGUIENTE
                    SizedBox(
                      width: double.infinity,
                      child: CupertinoButton.filled(
                        borderRadius: BorderRadius.circular(24),
                        onPressed: () {},
                        child: const Text('siguiente'),
                      ),
                    ),

                    // LABEL
                    const SizedBox(height: 20),
                    const Text(
                      'Pon tu cumpleaños',
                      style: TextStyle(
                        fontSize: 15,
                        color: CupertinoColors.systemGrey,
                      ),
                    ),

                    // CONTENEDOR + PICKER
                    Container(
                      height: 180,
                      margin: const EdgeInsets.only(top: 10, bottom: 20),
                      decoration: BoxDecoration(
                        color: CupertinoColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: CupertinoColors.systemGrey4,
                          width: 0.5,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: CupertinoTheme(
                            // 👇 forzamos picker en light para asegurarnos
                            data: const CupertinoThemeData(
                              brightness: Brightness.light,
                            ),
                            child: CupertinoDatePicker(
                              mode: CupertinoDatePickerMode.date,
                              backgroundColor: CupertinoColors.white,
                              maximumDate: DateTime.now(),
                              initialDateTime: _selectedDate,
                              onDateTimeChanged: (DateTime value) {
                                setState(() => _selectedDate = value);
                              },
                            ),
                          ),
                        ),
                      ),
                    ),

                    Text(
                      'Tu fecha de nacimiento es: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: CupertinoColors.systemGrey,
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Label arriba de cada campo
class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        color: CupertinoColors.systemGrey,
      ),
    );
  }
}

/// Campo de texto Cupertino
class _CupertinoInputField extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const _CupertinoInputField({
    required this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      controller: controller,
      keyboardType: keyboardType,
      padding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: CupertinoColors.systemGrey4,
          width: 0.6,
        ),
      ),
      style: const TextStyle(
        fontSize: 15,
        color: CupertinoColors.black,
      ),
    );
  }
}
