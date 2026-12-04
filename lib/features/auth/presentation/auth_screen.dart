import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/config/env.dart';
import '../../../routing/app_router.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';

/// Email + password sign-in / sign-up with Supabase Auth. Existing guest data
/// on this device is kept and uploaded after signing in (see AppCoordinator).
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key, this.startInSignUp = false});
  final bool startInSignUp;

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  late bool _signUp = widget.startInSignUp;
  bool _busy = false;
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final l = context.l10n;
    setState(() => _busy = true);
    final auth = Supabase.instance.client.auth;
    try {
      if (_signUp) {
        final r = await auth.signUp(
          email: _email.text.trim(),
          password: _password.text,
        );
        if (r.session == null) {
          if (mounted) context.toast(l.checkEmailToConfirm);
          setState(() => _busy = false);
          return;
        }
      } else {
        await auth.signInWithPassword(
          email: _email.text.trim(),
          password: _password.text,
        );
      }
      await _afterSignIn();
    } on AuthException catch (e) {
      if (mounted) context.toast(e.message);
    } catch (e) {
      if (mounted) context.toast(l.networkError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _afterSignIn() async {
    final profiles = ref.read(profileRepositoryProvider);
    final p = await profiles.currentProfile();
    if (!mounted) return;
    if (p?.onboardingCompleted ?? false) {
      context.go(Routes.home);
    } else {
      // Signing in from the welcome page: cloud profile (if any) is pulled by
      // the coordinator; finish onboarding with it.
      await profiles.completeOnboarding();
      if (mounted) context.go(Routes.home);
    }
  }

  Future<void> _reset() async {
    final l = context.l10n;
    if (!_email.text.contains('@')) {
      context.toast(l.enterEmailFirst);
      return;
    }
    try {
      await Supabase.instance.client.auth.resetPasswordForEmail(
        _email.text.trim(),
      );
      if (mounted) context.toast(l.resetEmailSent);
    } catch (_) {
      if (mounted) context.toast(l.networkError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (!Env.isCloudConfigured || !ref.watch(cloudEnabledProvider)) {
      return Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(l.cloudNotConfigured),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(_signUp ? l.createAccount : l.signIn)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(l.authIntro),
            const SizedBox(height: 24),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: InputDecoration(labelText: l.email),
              validator: (v) =>
                  (v == null || !RegExp(r'^\S+@\S+\.\S+$').hasMatch(v.trim()))
                  ? l.invalidEmail
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _password,
              obscureText: _obscure,
              autofillHints: [
                _signUp ? AutofillHints.newPassword : AutofillHints.password,
              ],
              decoration: InputDecoration(
                labelText: l.password,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscure ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
              validator: (v) =>
                  (v == null || v.length < 8) ? l.passwordTooShort : null,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _busy ? null : _submit,
              child: _busy
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_signUp ? l.createAccount : l.signIn),
            ),
            if (!_signUp)
              TextButton(onPressed: _reset, child: Text(l.forgotPassword)),
            TextButton(
              onPressed: () => setState(() => _signUp = !_signUp),
              child: Text(_signUp ? l.haveAccountSignIn : l.noAccountCreate),
            ),
            const SizedBox(height: 12),
            Text(
              l.authPrivacyNote,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
