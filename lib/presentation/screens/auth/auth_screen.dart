import 'package:flutter/material.dart';
import 'package:uz_travel_app/core/state/app_state.dart';
import 'package:uz_travel_app/core/theme/app_theme.dart';
import 'package:uz_travel_app/presentation/screens/profile/profile_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _loginForm = GlobalKey<FormState>();
  final _regForm = GlobalKey<FormState>();
  final _loginEmail = TextEditingController();
  final _loginPass = TextEditingController();
  final _regName = TextEditingController();
  final _regEmail = TextEditingController();
  final _regPass = TextEditingController();
  final _regPhone = TextEditingController();
  bool _loginObs = true;
  bool _regObs = true;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  void _doLogin() async {
    if (!_loginForm.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    AppState().login(_loginEmail.text, _loginEmail.text.split("@")[0]);
    setState(() => _loading = false);
    if (mounted) Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (_) => const ProfileScreen()));
  }

  void _doRegister() async {
    if (!_regForm.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    AppState().login(_regEmail.text, _regName.text);
    AppState().phone = _regPhone.text;
    setState(() => _loading = false);
    if (mounted) Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (_) => const ProfileScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(children: [
            const SizedBox(height: 40),
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryLight],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(child: Text("🌍", style: TextStyle(fontSize: 40))),
            ),
            const SizedBox(height: 16),
            const Text("UzTravel",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.primary)),
            const Text("Sayohat boshlansin!",
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(height: 32),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(16)),
              child: TabBar(
                controller: _tab,
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.textSecondary,
                indicator: BoxDecoration(color: AppColors.primary,
                    borderRadius: BorderRadius.circular(14)),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                tabs: const [Tab(text: "Kirish"), Tab(text: "Ro'yxatdan o'tish")],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 380,
              child: TabBarView(
                controller: _tab,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Form(
                      key: _loginForm,
                      child: Column(children: [
                        TextFormField(
                          controller: _loginEmail,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(hintText: "Email",
                              prefixIcon: Icon(Icons.email_outlined)),
                          validator: (v) => v!.contains("@") ? null : "Email noto'g'ri",
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _loginPass,
                          obscureText: _loginObs,
                          decoration: InputDecoration(
                            hintText: "Parol",
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              icon: Icon(_loginObs ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                              onPressed: () => setState(() => _loginObs = !_loginObs),
                            ),
                          ),
                          validator: (v) => v!.length >= 6 ? null : "Kamida 6 belgi",
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _loading ? null : _doLogin,
                            style: ElevatedButton.styleFrom(minimumSize: const Size(0, 50)),
                            child: _loading
                                ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                                : const Text("Kirish"),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _Div("yoki"),
                        const SizedBox(height: 16),
                        _SocialBtn("Google bilan kirish", () {
                          AppState().login("demo@gmail.com", "Demo User");
                          Navigator.pushReplacement(context,
                              MaterialPageRoute(builder: (_) => const ProfileScreen()));
                        }),
                      ]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Form(
                      key: _regForm,
                      child: Column(children: [
                        TextFormField(
                          controller: _regName,
                          decoration: const InputDecoration(hintText: "Ism Familiya",
                              prefixIcon: Icon(Icons.person_outline_rounded)),
                          validator: (v) => v!.length >= 2 ? null : "Ism kiritish shart",
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _regEmail,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(hintText: "Email",
                              prefixIcon: Icon(Icons.email_outlined)),
                          validator: (v) => v!.contains("@") ? null : "Email noto'g'ri",
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _regPhone,
                          keyboardType: TextInputType.phone,
                          decoration: const InputDecoration(hintText: "+998 90 123 45 67",
                              prefixIcon: Icon(Icons.phone_outlined)),
                          validator: (v) => v!.length >= 9 ? null : "Telefon kiritish shart",
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _regPass,
                          obscureText: _regObs,
                          decoration: InputDecoration(
                            hintText: "Parol",
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              icon: Icon(_regObs ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                              onPressed: () => setState(() => _regObs = !_regObs),
                            ),
                          ),
                          validator: (v) => v!.length >= 6 ? null : "Kamida 6 belgi",
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _loading ? null : _doRegister,
                            style: ElevatedButton.styleFrom(minimumSize: const Size(0, 50)),
                            child: _loading
                                ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                                : const Text("Ro'yxatdan o'tish"),
                          ),
                        ),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Div extends StatelessWidget {
  final String text;
  const _Div(this.text);
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      const Expanded(child: Divider()),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(text, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13))),
      const Expanded(child: Divider()),
    ]);
  }
}

class _SocialBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _SocialBtn(this.label, this.onTap);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity, height: 50,
        decoration: BoxDecoration(border: Border.all(color: AppColors.divider),
            borderRadius: BorderRadius.circular(12)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(width: 24, height: 24,
            decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4)),
            child: const Center(child: Text("G",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)))),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }
}
