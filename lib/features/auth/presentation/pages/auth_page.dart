import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swifttalk_frontend/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swifttalk_frontend/features/auth/presentation/bloc/auth_event.dart';
import 'package:swifttalk_frontend/features/auth/presentation/bloc/auth_state.dart';
import 'package:swifttalk_frontend/features/auth/presentation/widgets/auth_button.dart';
import 'package:swifttalk_frontend/features/auth/presentation/widgets/auth_input_fields.dart';
import 'package:swifttalk_frontend/features/auth/presentation/widgets/auth_login_link.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> with TickerProviderStateMixin {
  final TextEditingController _loginEmailController = TextEditingController();
  final TextEditingController _loginPasswordController =
      TextEditingController();

  final TextEditingController _registerUsernameController =
      TextEditingController();
  final TextEditingController _registerEmailController =
      TextEditingController();
  final TextEditingController _registerPasswordController =
      TextEditingController();

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _registerUsernameController.dispose();
    _registerEmailController.dispose();
    _registerPasswordController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _onLogin() {
    BlocProvider.of<AuthBloc>(context).add(
      LoginEvent(
        email: _loginEmailController.text,
        password: _loginPasswordController.text,
      ),
    );
  }

  void _onRegister() {
    BlocProvider.of<AuthBloc>(context).add(
      RegisterEvent(
        username: _registerUsernameController.text,
        email: _registerEmailController.text,
        password: _registerPasswordController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue, // dodgerBlue
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(300.0),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(30.0),
          ),
          child: Container(
            color: Colors.grey.shade300, // silver
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Image.asset('assets/images/logo.png'),
                  ),
                ),
                TabBar(
                  controller: _tabController,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    color: Colors.blue,
                  ),
                  labelStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedLabelStyle: const TextStyle(fontSize: 14),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: 'Sign in'),
                    Tab(text: 'Sign up'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildLoginContent(), _buildRegisterContent()],
      ),
    );
  }

  Widget _buildLoginContent() {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 30),
              const Text('Sign in', style: TextStyle(fontSize: 30)),
              const SizedBox(height: 20),
              AuthInputFields(
                hint: "Email",
                icon: Icons.email,
                controller: _loginEmailController,
              ),
              const SizedBox(height: 15),
              AuthInputFields(
                hint: "Password",
                icon: Icons.lock,
                controller: _loginPasswordController,
                isPassword: true,
              ),
              const SizedBox(height: 30),
              BlocConsumer<AuthBloc, AuthState>(
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return AuthButton(onPressed: _onLogin, text: "Login");
                },
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/conversationPage',
                      (route) => false,
                    );
                  } else if (state is AuthFailure) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.error)));
                  }
                },
              ),
              const SizedBox(height: 20),
              AuthLoginLink(
                onTap: () {
                  _tabController.animateTo(1);
                },
                title: "Don't have an account? ",
                subtitle: "Register",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterContent() {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 30),
              const Text('Sign up', style: TextStyle(fontSize: 30)),
              const SizedBox(height: 20),
              AuthInputFields(
                hint: "Username",
                icon: Icons.person,
                controller: _registerUsernameController,
              ),
              const SizedBox(height: 15),
              AuthInputFields(
                hint: "Email",
                icon: Icons.email,
                controller: _registerEmailController,
              ),
              const SizedBox(height: 15),
              AuthInputFields(
                hint: "Password",
                icon: Icons.lock,
                controller: _registerPasswordController,
                isPassword: true,
              ),
              const SizedBox(height: 30),
              BlocConsumer<AuthBloc, AuthState>(
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return AuthButton(onPressed: _onRegister, text: "Register");
                },
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/conversationPage',
                      (route) => false,
                    );
                  } else if (state is AuthFailure) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.error)));
                  }
                },
              ),
              const SizedBox(height: 20),
              AuthLoginLink(
                onTap: () {
                  _tabController.animateTo(0);
                },
                title: "Already have an account? ",
                subtitle: "Sign In",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
