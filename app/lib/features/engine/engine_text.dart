import 'package:ai_core/ai_core.dart';
import 'package:flutter/widgets.dart' show IconData;
import 'package:intl/intl.dart';

import '../../core/icons.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../l10n/app_localizations.dart';

IconData jobSign(AiJob j) => switch (j) {
  AiJob.photo => AppIcons.camera,
  AiJob.text => AppIcons.chat,
  AiJob.photoDecision || AiJob.textDecision => AppIcons.decide,
  AiJob.summary => AppIcons.notes,
  AiJob.speech => AppIcons.mic,
  AiJob.voice => AppIcons.speaker,
};

/// The jobs in the order of a meal.
const understandJobs = [AiJob.photo, AiJob.speech, AiJob.text];
const decideJobs = [AiJob.photoDecision, AiJob.textDecision];
const tellJobs = [AiJob.summary, AiJob.voice];

extension EngineText on AppLocalizations {
  String vendor(AiVendor v) => v == AiVendor.custom ? customServer : v.label;

  String job(AiJob j) => switch (j) {
    AiJob.photo => jobPhoto,
    AiJob.text => jobText,
    AiJob.photoDecision => jobPhotoDecision,
    AiJob.textDecision => jobTextDecision,
    AiJob.summary => jobSummary,
    AiJob.speech => jobSpeech,
    AiJob.voice => jobVoice,
  };

  /// What the job is, in one or two sentences.
  String jobAbout(AiJob j) => switch (j) {
    AiJob.photo => jobPhotoAbout,
    AiJob.text => jobTextAbout,
    AiJob.photoDecision => jobPhotoDecisionAbout,
    AiJob.textDecision => jobTextDecisionAbout,
    AiJob.summary => jobSummaryAbout,
    AiJob.speech => jobSpeechAbout,
    AiJob.voice => jobVoiceAbout,
  };

  /// What happens while nobody has the job.
  String jobOff(AiJob j) => switch (j) {
    AiJob.photo => jobPhotoOff,
    AiJob.text => jobTextOff,
    AiJob.photoDecision || AiJob.textDecision => jobDecisionOff,
    AiJob.summary => jobSummaryOff,
    AiJob.speech => jobSpeechOff,
    AiJob.voice => jobVoiceOff,
  };

  /// The name of a model without the provider. An unknown one is its ID.
  String model(EnginePart p) => p.vendor.model(p.model)?.name ?? p.model;

  /// "Google: photos. Sarvam AI: everything else."
  String whoDoesWhat(Engine e) {
    final byVendor = <AiVendor, List<AiJob>>{};
    for (final j in AiJob.values) {
      if (e[j]?.vendor case final v?) (byVendor[v] ??= []).add(j);
    }
    if (byVendor.length == 1) {
      final v = byVendor.keys.single;
      final missing = [
        for (final j in AiJob.values)
          if (e[j] == null) job(j).toLowerCase(),
      ];
      return missing.isEmpty
          ? setupAll(vendor(v))
          : setupAllBut(vendor(v), names(missing));
    }
    final most = byVendor.entries.toList()
      ..sort((a, b) => a.value.length.compareTo(b.value.length));
    return [
      for (final (i, p) in most.indexed)
        i == most.length - 1
            ? setupRest(vendor(p.key))
            : setupPart(
                vendor(p.key),
                names([for (final j in p.value) job(j).toLowerCase()]),
              ),
    ].join(' ');
  }

  String trait(ModelTrait t) => switch (t) {
    ModelTrait.strongest => traitStrongest,
    ModelTrait.balanced => traitBalanced,
    ModelTrait.fast => traitFast,
    ModelTrait.decides => traitDecides,
    ModelTrait.indian => traitIndian,
  };

  String price(ModelPrice p) {
    final f = NumberFormat.currency(
      locale: 'en',
      symbol: p.currency == 'INR' ? '₹' : r'$',
      decimalDigits: 4,
    );
    // "₹35" and "$0.0032", without zeros that say nothing.
    String money(double v) {
      final t = f.format(v).replaceFirst(RegExp(r'0+$'), '');
      if (t.endsWith('.')) return t.substring(0, t.length - 1);
      return t.split('.').last.length == 1 ? '${t}0' : t;
    }

    return switch ((p.unit, p.output)) {
      (PriceUnit.minute, _) => priceMinute(money(p.input)),
      (PriceUnit.thousandCharacters, _) => priceCharacters(money(p.input)),
      (_, final out?) => priceTokens(money(p.input), money(out)),
      _ => priceTokensIn(money(p.input)),
    };
  }
}
