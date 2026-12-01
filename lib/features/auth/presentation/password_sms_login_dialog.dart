import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

import '../../../core/platform/passport_captcha.dart';
import '../../../domain/app_failure.dart';
import '../../../l10n/l10n.dart';
import '../application/auth_controller.dart';
import '../domain/password_sms_auth_repository.dart';

typedef LoginCaptchaPresenter = Future<LoginCaptchaProof?> Function(
  BuildContext context,
  String gt,
  String challenge,
);
final loginCaptchaPresenterProvider = Provider<LoginCaptchaPresenter>(
  (ref) => (context, gt, challenge) async {
    try {
      final proof = await showPassportCaptcha(context, gt, challenge);
      return proof == null
          ? null
          : LoginCaptchaProof(proof.challenge, proof.validate, proof.seccode);
    } on PassportCaptchaException catch (error) {
      throw LoginCaptchaException(
        configurationUnavailable: error.configurationUnavailable,
      );
    }
  },
);

class PasswordSmsLoginDialog extends ConsumerStatefulWidget {
  const PasswordSmsLoginDialog({super.key, required this.attempt});
  final PasswordSmsLoginAttempt attempt;
  @override
  ConsumerState<PasswordSmsLoginDialog> createState() =>
      _PasswordSmsLoginDialogState();
}

class _PasswordSmsLoginDialogState extends ConsumerState<PasswordSmsLoginDialog>
    with WidgetsBindingObserver {
  final _username = TextEditingController(),
      _password = TextEditingController(),
      _country = TextEditingController(text: '86'),
      _phone = TextEditingController(),
      _code = TextEditingController();
  late final AuthController _auth;
  bool _sms = false, _busy = false, _sent = false, _finished = false;
  String? _maskedPhone, _error;
  Timer? _cooldownTimer;
  int _cooldown = 0, _generation = 0;
  @override
  void initState() {
    super.initState();
    _auth = ref.read(authControllerProvider.notifier);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_busy &&
        (state == AppLifecycleState.paused ||
            state == AppLifecycleState.hidden)) {
      _generation++;
      _auth.cancelSignIn();
      setState(() {
        _busy = false;
        _finished = true;
        _error = context.l10n.accountLoginCancelledReopen;
      });
    }
  }

  @override
  void dispose() {
    _generation++;
    _auth.cancelSignIn();
    _cooldownTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    for (final field in [_username, _password, _country, _phone, _code]) {
      field.clear();
      field.dispose();
    }
    super.dispose();
  }

  Future<void> _run(
    Future<PasswordSmsLoginStep> Function(LoginCaptchaProof?) operation,
  ) async {
    if (_busy || _finished) return;
    final generation = ++_generation;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      LoginCaptchaProof? proof;
      PasswordSmsLoginStep? refreshed;
      for (var challenges = 0; challenges < 3; challenges++) {
        final step = refreshed ?? await operation(proof);
        refreshed = null;
        if (!mounted || generation != _generation || _finished) return;
        switch (step.stage) {
          case PasswordSmsLoginStage.captcha:
            final gt = step.gt, challenge = step.challenge;
            if (gt == null || challenge == null) {
              throw AppFailure(
                AppFailureKind.protocol,
                context.l10n.accountVerifyInfoIncomplete,
              );
            }
            try {
              proof = await ref.read(loginCaptchaPresenterProvider)(
                context,
                gt,
                challenge,
              );
            } on LoginCaptchaException catch (error) {
              if (!mounted || generation != _generation || _finished) return;
              if (error.configurationUnavailable && step.canRefreshCaptcha) {
                refreshed = await _auth.refreshLoginCaptcha(widget.attempt);
                proof = null;
                continue;
              }
              throw AppFailure(
                AppFailureKind.protocol,
                error.configurationUnavailable
                    ? context.l10n.accountCaptchaConfigExpired
                    : context.l10n.accountCaptchaLoadFailed,
              );
            }
            if (proof == null || !mounted || generation != _generation) return;
            continue;
          case PasswordSmsLoginStage.smsSent:
            setState(() {
              _sent = true;
              _cooldown = 60;
            });
            _cooldownTimer?.cancel();
            _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (
              timer,
            ) {
              if (!mounted || _cooldown <= 1) {
                timer.cancel();
                if (mounted) setState(() => _cooldown = 0);
              } else {
                setState(() => _cooldown--);
              }
            });
            return;
          case PasswordSmsLoginStage.verifyPhone:
            _password.clear();
            _code.clear();
            setState(() {
              _maskedPhone = step.maskedPhone;
              _sent = false;
            });
            return;
          case PasswordSmsLoginStage.completed:
            _password.clear();
            _code.clear();
            _finished = true;
            TextInput.finishAutofillContext();
            Navigator.pop(context);
            return;
          case PasswordSmsLoginStage.ready:
            return;
        }
      }
      if (mounted) {
        setState(() => _error = context.l10n.accountVerifyIncomplete);
      }
    } on AppFailure catch (error) {
      if (mounted &&
          generation == _generation &&
          error.kind != AppFailureKind.cancelled) {
        setState(() => _error = error.message);
      }
    } finally {
      if (mounted && generation == _generation) setState(() => _busy = false);
    }
  }

  void _submit() {
    final attempt = widget.attempt;
    if (_maskedPhone != null) {
      unawaited(
        _run((_) => _auth.verifyLoginPhone(attempt, _code.text.trim())),
      );
    } else if (_sms) {
      unawaited(
        _run(
          (proof) =>
              _auth.loginWithSms(attempt, _code.text.trim(), proof: proof),
        ),
      );
    } else {
      unawaited(
        _run(
          (proof) => _auth.loginWithPassword(
            attempt,
            _username.text.trim(),
            _password.text,
            proof: proof,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final disabled = _busy || _finished;
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          _finished = true;
          _generation++;
          _auth.cancelSignIn();
        }
      },
      child: Dialog(
        insetPadding: const EdgeInsets.all(12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440, maxHeight: 640),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const SizedBox(width: 20),
                  Expanded(
                    child: Text(
                      _maskedPhone == null
                          ? context.l10n.accountSignInBilibili
                          : context.l10n.accountVerifyBoundPhone,
                    ),
                  ),
                  IconButton(
                    tooltip: context.l10n.accountClosePasswordSmsLogin,
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: AutofillGroup(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_maskedPhone == null) ...[
                          SegmentedButton<bool>(
                            segments: [
                              ButtonSegment(
                                value: false,
                                label: Text(context.l10n.accountPasswordLogin),
                              ),
                              ButtonSegment(
                                value: true,
                                label: Text(context.l10n.accountSmsLogin),
                              ),
                            ],
                            selected: {_sms},
                            onSelectionChanged: disabled
                                ? null
                                : (value) {
                                    setState(() {
                                      _sms = value.single;
                                      _error = null;
                                      _password.clear();
                                      _code.clear();
                                    });
                                  },
                          ),
                          const SizedBox(height: 20),
                          if (!_sms) ...[
                            TextField(
                              controller: _username,
                              enabled: !disabled,
                              autofillHints: const [AutofillHints.username],
                              decoration: InputDecoration(
                                labelText: context.l10n.accountPhoneOrEmail,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _password,
                              enabled: !disabled,
                              obscureText: true,
                              autocorrect: false,
                              enableSuggestions: false,
                              autofillHints: const [AutofillHints.password],
                              decoration: InputDecoration(
                                labelText: context.l10n.accountPassword,
                              ),
                              onSubmitted: disabled ? null : (_) => _submit(),
                            ),
                          ] else ...[
                            TextField(
                              controller: _country,
                              enabled: !disabled && !_sent,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              decoration: InputDecoration(
                                labelText: context.l10n.accountCountryCode,
                                prefixText: '+',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _phone,
                              enabled: !disabled && !_sent,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                labelText: context.l10n.accountPhone,
                              ),
                            ),
                          ],
                        ] else
                          Text(_maskedPhone!, textAlign: TextAlign.center),
                        if (_sms || _maskedPhone != null) ...[
                          const SizedBox(height: 12),
                          TextField(
                            controller: _code,
                            enabled: !disabled,
                            keyboardType: TextInputType.number,
                            autofillHints: const [AutofillHints.oneTimeCode],
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: InputDecoration(
                              labelText: context.l10n.accountSmsCode,
                            ),
                          ),
                          TextButton(
                            onPressed: disabled || _cooldown > 0
                                ? null
                                : () {
                                    unawaited(
                                      _run(
                                        (proof) => _maskedPhone != null
                                            ? _auth.sendVerificationSms(
                                                widget.attempt,
                                                proof: proof,
                                              )
                                            : _auth.sendLoginSms(
                                                widget.attempt,
                                                _country.text.trim(),
                                                _phone.text.trim(),
                                                proof: proof,
                                              ),
                                      ),
                                    );
                                  },
                            child: Text(
                              _cooldown > 0
                                  ? context.l10n.accountResendIn('$_cooldown')
                                  : context.l10n.accountGetSmsCode,
                            ),
                          ),
                        ],
                        if (_error != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(
                              _error!,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ),
                        const SizedBox(height: 20),
                        FilledButton(
                          onPressed:
                              disabled ||
                                  ((_sms || _maskedPhone != null) && !_sent)
                              ? null
                              : _submit,
                          child: Text(
                            _busy
                                ? context.l10n.accountProcessing
                                : context.l10n.accountSignIn,
                          ),
                        ),
                        if (_busy) const LinearProgressIndicator(),
                      ],
                    ),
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
