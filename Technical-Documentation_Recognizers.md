# Recognizers

Recognizers are made up of checks. Each check searches through the SyntaxGraph to look for specific
nodes or relations between nodes.

## Creating a new kind of check
1. Add a CheckBuilder to `PatternPal.Core/Builders`, e.g. `PropertyCheckBuilder`.
2. Implement `ICheckBuilder` for this new CheckBuilder. If the check can have multiple sub-checks,
   the builder should derive from `CheckCollectionBuilder`, with `CheckCollectionKind.All` as the
   check collection kind.
3. Add a Check to `PatternPal.Core/Checks`, e.g. `PropertyCheck`.
4. Implement `ICheck` for this new Check.
5. Add a new method to `PatternPal.Core/Builders/CheckBuilder` which creates the new CheckBuilder.
6. TODO: Add steps for adding tests
