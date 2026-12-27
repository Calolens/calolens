import 'package:meta/meta.dart';

import 'provider.dart';

/// What a price counts.
enum PriceUnit { millionTokens, minute, thousandCharacters }

/// A provider's list price, before tax.
@immutable
class ModelPrice {
  const ModelPrice(
    this.currency,
    this.input, {
    this.output,
    this.unit = PriceUnit.millionTokens,
  });

  /// `INR` or `USD`.
  final String currency;
  final double input;

  /// Null when only what goes in is paid for.
  final double? output;
  final PriceUnit unit;
}

/// One short thing to know about a model.
enum ModelTrait {
  /// The provider's most able model. Slower and dearer.
  strongest,

  /// The middle of the provider's range.
  balanced,

  /// Made to answer quickly at a low price.
  fast,

  /// Gives real probabilities and writes no text.
  decides,

  /// Made for Indian languages and accents.
  indian,
}

/// A model someone can pick for a job.
@immutable
class ModelInfo {
  const ModelInfo(
    this.id,
    this.jobs, {
    String? name,
    this.trait,
    this.price,
    this.free = false,
    this.listed = true,
  }) : name = name ?? id;

  final String id;
  final String name;
  final Set<AiJob> jobs;
  final ModelTrait? trait;
  final ModelPrice? price;

  /// The provider also has a free tier for it.
  final bool free;

  /// False when the provider's own list leaves it out though it works, as
  /// Sarvam's list does with speech.
  final bool listed;

  ModelInfo withPrice(ModelPrice? p) => ModelInfo(
    id,
    jobs,
    name: name,
    trait: trait,
    price: p ?? price,
    free: free,
    listed: listed,
  );
}

/// The jobs of a model that reads text and answers in text.
const textJobs = {AiJob.text, AiJob.textDecision, AiJob.summary};

/// The jobs of a model that also looks at pictures.
const imageJobs = {...textJobs, AiJob.photo, AiJob.photoDecision};

const decisionJobs = {AiJob.photoDecision, AiJob.textDecision};

/// The models of one provider for [job]. [known] are the ones the app was
/// built with, and [live] is the provider's list of today, or null when it
/// could not be read. What the provider no longer lists is left out.
({List<ModelInfo> known, List<ModelInfo> more}) modelsFor(
  AiJob job,
  List<ModelInfo> known,
  List<ModelInfo>? live,
) {
  final today = {for (final m in live ?? const <ModelInfo>[]) m.id: m};
  final ids = {for (final m in known) m.id};
  // A list without any model for the job says nothing about the known ones.
  final told = today.values.any((m) => m.jobs.contains(job));
  return (
    known: [
      for (final m in known)
        if (m.jobs.contains(job) &&
            (!told || !m.listed || today.containsKey(m.id)))
          m.withPrice(today[m.id]?.price),
    ],
    more: [
      for (final m in today.values)
        if (!ids.contains(m.id) && m.jobs.contains(job)) m,
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase())),
  );
}
