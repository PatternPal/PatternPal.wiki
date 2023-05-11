# Recognizers

Recognizers are made up of checks. A check can be a leaf or a node check. Each check searches through the SyntaxGraph to look for specific nodes or relations between nodes. A recognizer returns a checkresult which holds the checkresults of the checks that the recognizer is made from.

## Checks
There are multiple categories of checks which will be explained below. The categories are: leaf checks, node checks, check collections and operator checks. 

### Leaf checks
A leaf check examines a single aspect of an entity and compares it to a specific value. They do not have child checks and their thus result also does not hold childcheck results. The leaf checks that are now implemented are explaned below.

#### ModifierCheck
A modifierCheck examines the modifiers of an entity and compares them to the ones specified in the check. The modifiers that can be checked are public, internal, protected, private, abstract, const, extern, override, partial, readonly, sealed, static, unsafe, virtual, volatile, new and async.

#### TypeCheck
A typeCheck verifies that the type of an entity matches the type of an entity defined in the check. 

#### ParameterCheck
A parameterCheck examines the parameters of an entity like a method or constructor and
compares them to the expected ones stated in the check of the recognizer.

#### RelationCheck
A relationCheck examines a specific relation between two entities in the code and com-
pares it to the expected relationship defined in the check of the recognizer. Different
types of relations that can be checked are usage, creation, inheritance, and implemen-
tation. 

### Node checks
A node check combines node and leaf checks into more complex checks for an entity. 

#### FieldCheck
A field is a globally defined variable. A FieldCheck examines whether there is a certain
field in the entity being examined that complies with the child checks of the FieldCheck.
A FieldCheck can compose TypeChecks, ModifierChecks, and operator checks.

#### MethodCheck
A MethodCheck examines whether there is a certain method in the entity being examined
that complies with the child checks of the MethodCheck. A MethodCheck can compose
ModifierChecks, ParameterChecks, RelationChecks, TypeChecks, and operator checks.
A Typecheck in a MethodCheck examines the return type of the method.

#### ConstructorCheck
A ConstructorCheck examines whether there is a certain constructor in the entity being
examined that complies with the child checks of the ConstructorCheck. A Construc-
torCheck can compose ModifierChecks, ParameterChecks, RelationChecks, TypeChecks,
and operator checks. The TypeChecks examine the return type of the constructor, which
is equal to the type of the entity that composes it.

#### PropertyCheck
A PropertyCheck examines whether there is a certain property in the entity being ex-
amined that complies with the child checks of the PropertyCheck. A PropertyCheck
can compose ModifierChecks, RelationChecks, TypeChecks, and operator checks. A TypeCheck examines the return type of the property.

#### ClassCheck
A ClassCheck examines whether there is a certain class that complies with the checks
of the ClassCheck. A ClassCheck can compose MethodChecks, PropertyChecks, Con-
structorChecks, ModifierChecks, RelationChecks, and operator checks.

#### InterfaceCheck
An InterfaceCheck examines whether there is a certain interface that complies with the
checks of the InterfaceCheck. An InterfaceCheck can compose MethodChecks, Proper-
tyChecks, ModifierChecks, RelationChecks, and operator checks.

### CheckCollection
CheckCollection can be used to check the amount of childchecks that must return correctly. For now this can be an 'Any' checkCollection, which is correct when one of the childs are correct. And the 'All' checkCollection, which is correct when all the childs are correct.

### Operator Checks
An operator can be seen as a boolean operator check that combines the results of their children similar to how logical operators combine boolean values. Currently, the only implemented operator check is the NotCheck. 

## Creating a new kind of check
1. Add a CheckBuilder to `PatternPal.Core/Builders`, e.g. `PropertyCheckBuilder`.
2. Implement `ICheckBuilder` for this new CheckBuilder. If the check can have multiple sub-checks,
   the builder should derive from `CheckCollectionBuilder`, with `CheckCollectionKind.All` as the
   check collection kind.
3. Add a Check to `PatternPal.Core/Checks`, e.g. `PropertyCheck`.
4. Implement `ICheck` for this new Check.
5. Add a new method to `PatternPal.Core/Builders/CheckBuilder` which creates the new CheckBuilder.
6. TODO: Add steps for adding tests

## 