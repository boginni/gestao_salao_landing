# architecture_lints: new rules in gestao_salao_landing

All 14 new rules are switched on in `analysis_options.yaml`:
`repository_takes_no_functions`, `data_store_holds_state`, `factory_without_io`,
`repository_methods_return_future`, `avoid_dart_io`, `max_two_plain_checks`,
`avoid_negated_if`, `avoid_nested_ternary`, `plain_collection_elements`,
`avoid_map_entry_pattern`, `blank_line_around_collection_for`,
`doc_comment_shape`, `avoid_if_wrapping_if`, `assets_in_assets_package`.

`dart analyze`: 25 issues after switching them on, 5 now. `flutter test`: all 11 pass.
A backup of the project before the changes is in `/tmp/gsl_backup/before_lints.tgz`
(the folder is not a git repository).

## What changed

| Rule | Where | Change |
| --- | --- | --- |
| `avoid_negated_if` | `external/datasources/device_runtime_datasource.dart` | `if (isOpened) return;` then throw |
| `avoid_negated_if` | `ui/landing/components/landing_showcase_component.dart` | the two `if`s in the `Row` became `sidesInOrder`, chosen by one ternary |
| `plain_collection_elements` | `external/dto/models/releases_model.dart` | the filter moved into `installsOnKnownPlatforms`; that name now says what the deleted doc said |
| `blank_line_around_collection_for` | `ui/landing/components/landing_success_component.dart` | blank lines around the showcases `for` |
| `avoid_nested_ternary` | `packages/app_design_system/.../inverse_brightness_builder.dart` | the inner ternary became `oppositeTheme`; added `CHANGELOG.md` to the package |
| `doc_comment_shape` | 11 docs | rewritten in the documentation shape (summary with a `[reference]` or `QUIRK:`), or deleted where a name now says it |
| `name_what_it_is` (older rule) | `ui/app/extensions/theme_data_extensions.dart` | `usesCustomFont` → `hasCustomFont` (it had no callers passing it) |

Not covered by tests: the reordering in `LandingShowcaseComponent` (the wide layout,
the phone test only renders the narrow one). I couldn't confirm whether any test parses
`ReleasesModel` with an unknown platform.

## Left as they were

1. **`assets_in_assets_package` on `lib/main.dart`**: an exception is needed. The app's
   `pubspec.yaml` lists `github_files/releases.json` and `github_files/landing/` on
   purpose: CLAUDE.md says the files also read from GitHub stay at those paths, because
   published pages read them there. Moving them into `app_assets` would break that.
   Suggestion: let the rule take an allow-list of paths (or be switched off per project),
   or have it accept assets that live outside `lib/` and are served elsewhere.
2. **`doc_comment_shape` on `packages/app_assets/lib/app_assets.dart`**: the barrel is
   generated (`scripts/generate_sources.dart` writes `/// GENERATED CODE - DO NOT MODIFY BY HAND`
   before `library;`). Writing `//` instead would trip `avoid_comments`. Suggestion: the
   rules could skip files whose first line is a `GENERATED CODE` header, or the generator
   could name the barrel `*.g.dart`. Excluding the barrel in `analysis_options.yaml` would
   also work.
3. **`name_what_it_is` on `set state(LandingStoreState value)`**: this one looks like a
   **bug in the lint**. The CHANGELOG and README say an empty noun is "fine as a setter's
   value", and `NamedVariableVisitor` passes `isOfSetter`, but
   `NameWhatItIs.checkParameter` never reads it (`name_what_it_is.dart:74`). The fix
   is probably `if (isOfSetter && emptyNouns.contains(name.lexeme)) return;`.
   Also: the README says "Fields aren't checked", yet `checkFieldName` checks them.
4. **`avoid_one_letter_names` on `_registerAll(GetIt i)`** (older rule): CLAUDE.md writes
   this exact pattern (`registerFactory<Interface>(() => Impl(i.get(), ...))`), so I didn't
   rename it on my own. If the rule wins, `container` would be the name, and CLAUDE.md's
   examples should change with it.
5. **`avoid_widget_methods` on `ThemeRegistryWidget.of`** (older, already known): `of`
   returns the `InheritedWidget` itself, the usual Flutter lookup. That looks like a false
   positive; `of`/`maybeOf` on an `InheritedWidget` could be exempt.

## Notes

- CLAUDE.md's `dart analyze` line ("5 known lints: class_says_what, avoid_widget_methods")
  is out of date. Those are now the 5 listed above. I didn't edit CLAUDE.md.
- `QUIRK:` only counts at the very start of the summary (`_tag` is anchored with `^`).
  "The language asked for last; QUIRK: …" was still reported as a comment, so the doc
  starts with the tag. Starting with the tag reads a little oddly for a field. Maybe allow
  the tag as a second paragraph after a plain summary.
- `doc_comment_shape` counts words by whitespace, so a `[LongReference.name]` counts as one
  word. That makes references cheap and plain words expensive, which seems intended.
- The new rules about repositories, factories and data stores (`repository_takes_no_functions`,
  `data_store_holds_state`, `factory_without_io`, `repository_methods_return_future`) and
  `avoid_dart_io`, `max_two_plain_checks`, `avoid_if_wrapping_if`, `avoid_map_entry_pattern`
  found nothing here. This project is small.
