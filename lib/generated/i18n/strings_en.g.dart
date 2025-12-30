///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	/// [AppLocaleUtils.buildWithOverrides] is recommended for overriding.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		    types: {
		      'dateFormatter': ValueFormatter(() => DateFormat('MM/dd/yyyy', 'en')),
		    },
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final TranslationsCommonEn common = TranslationsCommonEn._(_root);
	late final TranslationsHomeEn home = TranslationsHomeEn._(_root);
	late final TranslationsThemeEn theme = TranslationsThemeEn._(_root);
	late final TranslationsAvatarsEn avatars = TranslationsAvatarsEn._(_root);
	late final TranslationsGenderEn gender = TranslationsGenderEn._(_root);
	late final TranslationsAgeEn age = TranslationsAgeEn._(_root);
	late final TranslationsPoseEn pose = TranslationsPoseEn._(_root);
}

// Path: common
class TranslationsCommonEn {
	TranslationsCommonEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Save'
	String get save => TranslationOverrides.string(_root.$meta, 'common.save', {}) ?? 'Save';

	/// en: 'Cancel'
	String get cancel => TranslationOverrides.string(_root.$meta, 'common.cancel', {}) ?? 'Cancel';
}

// Path: home
class TranslationsHomeEn {
	TranslationsHomeEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get title => TranslationOverrides.string(_root.$meta, 'home.title', {}) ?? 'Home';

	/// en: 'Go to avatars'
	String get goToAvatars => TranslationOverrides.string(_root.$meta, 'home.goToAvatars', {}) ?? 'Go to avatars';
}

// Path: theme
class TranslationsThemeEn {
	TranslationsThemeEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Theme'
	String get title => TranslationOverrides.string(_root.$meta, 'theme.title', {}) ?? 'Theme';

	late final TranslationsThemeValuesEn values = TranslationsThemeValuesEn._(_root);
}

// Path: avatars
class TranslationsAvatarsEn {
	TranslationsAvatarsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All avatars'
	String get title => TranslationOverrides.string(_root.$meta, 'avatars.title', {}) ?? 'All avatars';

	/// en: 'No avatars found'
	String get noAvatars => TranslationOverrides.string(_root.$meta, 'avatars.noAvatars', {}) ?? 'No avatars found';

	/// en: 'Nothing was found using these filters'
	String get noAvatarsWithFilters => TranslationOverrides.string(_root.$meta, 'avatars.noAvatarsWithFilters', {}) ?? 'Nothing was found using these filters';

	/// en: 'Clear filters'
	String get clearFilters => TranslationOverrides.string(_root.$meta, 'avatars.clearFilters', {}) ?? 'Clear filters';
}

// Path: gender
class TranslationsGenderEn {
	TranslationsGenderEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Gender'
	String get title => TranslationOverrides.string(_root.$meta, 'gender.title', {}) ?? 'Gender';

	late final TranslationsGenderValuesEn values = TranslationsGenderValuesEn._(_root);
}

// Path: age
class TranslationsAgeEn {
	TranslationsAgeEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Age'
	String get title => TranslationOverrides.string(_root.$meta, 'age.title', {}) ?? 'Age';

	late final TranslationsAgeValuesEn values = TranslationsAgeValuesEn._(_root);
}

// Path: pose
class TranslationsPoseEn {
	TranslationsPoseEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pose'
	String get title => TranslationOverrides.string(_root.$meta, 'pose.title', {}) ?? 'Pose';

	late final TranslationsPoseValuesEn values = TranslationsPoseValuesEn._(_root);
}

// Path: theme.values
class TranslationsThemeValuesEn {
	TranslationsThemeValuesEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Light'
	String get light => TranslationOverrides.string(_root.$meta, 'theme.values.light', {}) ?? 'Light';

	/// en: 'Dark'
	String get dark => TranslationOverrides.string(_root.$meta, 'theme.values.dark', {}) ?? 'Dark';

	/// en: 'System'
	String get system => TranslationOverrides.string(_root.$meta, 'theme.values.system', {}) ?? 'System';
}

// Path: gender.values
class TranslationsGenderValuesEn {
	TranslationsGenderValuesEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Man'
	String get man => TranslationOverrides.string(_root.$meta, 'gender.values.man', {}) ?? 'Man';

	/// en: 'Woman'
	String get woman => TranslationOverrides.string(_root.$meta, 'gender.values.woman', {}) ?? 'Woman';
}

// Path: age.values
class TranslationsAgeValuesEn {
	TranslationsAgeValuesEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Young adults'
	String get youngAdults => TranslationOverrides.string(_root.$meta, 'age.values.youngAdults', {}) ?? 'Young adults';

	/// en: 'Adults'
	String get adults => TranslationOverrides.string(_root.$meta, 'age.values.adults', {}) ?? 'Adults';

	/// en: 'Middle-aged adults'
	String get middleAgedAdults => TranslationOverrides.string(_root.$meta, 'age.values.middleAgedAdults', {}) ?? 'Middle-aged adults';

	/// en: 'Older adults'
	String get olderAdults => TranslationOverrides.string(_root.$meta, 'age.values.olderAdults', {}) ?? 'Older adults';
}

// Path: pose.values
class TranslationsPoseValuesEn {
	TranslationsPoseValuesEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Standing'
	String get standing => TranslationOverrides.string(_root.$meta, 'pose.values.standing', {}) ?? 'Standing';

	/// en: 'Sitting'
	String get sitting => TranslationOverrides.string(_root.$meta, 'pose.values.sitting', {}) ?? 'Sitting';

	/// en: 'Selfie'
	String get selfie => TranslationOverrides.string(_root.$meta, 'pose.values.selfie', {}) ?? 'Selfie';

	/// en: 'Car selfie'
	String get carSelfie => TranslationOverrides.string(_root.$meta, 'pose.values.carSelfie', {}) ?? 'Car selfie';

	/// en: 'Walking'
	String get walking => TranslationOverrides.string(_root.$meta, 'pose.values.walking', {}) ?? 'Walking';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => TranslationOverrides.string(_root.$meta, 'common.save', {}) ?? 'Save',
			'common.cancel' => TranslationOverrides.string(_root.$meta, 'common.cancel', {}) ?? 'Cancel',
			'home.title' => TranslationOverrides.string(_root.$meta, 'home.title', {}) ?? 'Home',
			'home.goToAvatars' => TranslationOverrides.string(_root.$meta, 'home.goToAvatars', {}) ?? 'Go to avatars',
			'theme.title' => TranslationOverrides.string(_root.$meta, 'theme.title', {}) ?? 'Theme',
			'theme.values.light' => TranslationOverrides.string(_root.$meta, 'theme.values.light', {}) ?? 'Light',
			'theme.values.dark' => TranslationOverrides.string(_root.$meta, 'theme.values.dark', {}) ?? 'Dark',
			'theme.values.system' => TranslationOverrides.string(_root.$meta, 'theme.values.system', {}) ?? 'System',
			'avatars.title' => TranslationOverrides.string(_root.$meta, 'avatars.title', {}) ?? 'All avatars',
			'avatars.noAvatars' => TranslationOverrides.string(_root.$meta, 'avatars.noAvatars', {}) ?? 'No avatars found',
			'avatars.noAvatarsWithFilters' => TranslationOverrides.string(_root.$meta, 'avatars.noAvatarsWithFilters', {}) ?? 'Nothing was found using these filters',
			'avatars.clearFilters' => TranslationOverrides.string(_root.$meta, 'avatars.clearFilters', {}) ?? 'Clear filters',
			'gender.title' => TranslationOverrides.string(_root.$meta, 'gender.title', {}) ?? 'Gender',
			'gender.values.man' => TranslationOverrides.string(_root.$meta, 'gender.values.man', {}) ?? 'Man',
			'gender.values.woman' => TranslationOverrides.string(_root.$meta, 'gender.values.woman', {}) ?? 'Woman',
			'age.title' => TranslationOverrides.string(_root.$meta, 'age.title', {}) ?? 'Age',
			'age.values.youngAdults' => TranslationOverrides.string(_root.$meta, 'age.values.youngAdults', {}) ?? 'Young adults',
			'age.values.adults' => TranslationOverrides.string(_root.$meta, 'age.values.adults', {}) ?? 'Adults',
			'age.values.middleAgedAdults' => TranslationOverrides.string(_root.$meta, 'age.values.middleAgedAdults', {}) ?? 'Middle-aged adults',
			'age.values.olderAdults' => TranslationOverrides.string(_root.$meta, 'age.values.olderAdults', {}) ?? 'Older adults',
			'pose.title' => TranslationOverrides.string(_root.$meta, 'pose.title', {}) ?? 'Pose',
			'pose.values.standing' => TranslationOverrides.string(_root.$meta, 'pose.values.standing', {}) ?? 'Standing',
			'pose.values.sitting' => TranslationOverrides.string(_root.$meta, 'pose.values.sitting', {}) ?? 'Sitting',
			'pose.values.selfie' => TranslationOverrides.string(_root.$meta, 'pose.values.selfie', {}) ?? 'Selfie',
			'pose.values.carSelfie' => TranslationOverrides.string(_root.$meta, 'pose.values.carSelfie', {}) ?? 'Car selfie',
			'pose.values.walking' => TranslationOverrides.string(_root.$meta, 'pose.values.walking', {}) ?? 'Walking',
			_ => null,
		};
	}
}
