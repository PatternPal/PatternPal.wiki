# Adding a new pattern to the Step by Step mode
To add a new pattern for users to implement using step-by-step instructions, please follow the following instructions.
In these instructions, we will be using the strategy pattern as an example.

## 1. Creating a new Resources file

### 1.1. Creating a new .resx file
In the PatternPal.StepByStep project, navigate to the Resources/Instructions folder. 
In this folder, create a new .resx file for the pattern you want to add.
For the strategy pattern, the filename would be called _StrategyInstructions.resx_

### 1.2. Filling the Resources file with instructions
The Resources file contains a _Name_ column and a _Value_ column.

In the _Name_ column, add the number of the instruction (starting with 1).

In the _Value_ column, add the instruction text that should be shown in the extension.
(Note: Because of Visual Studio auto-sorting, once you exit the file and re-open it, the order of instructions might get disorganized. It will still work however).

## 2. Creating a new instruction set

### 2.1. Creating a new InstructionSet class.
In the PatternPal.StepByStep project, navigate to the InstructionSets folder. In this folder, create a new class for the pattern you want to add. For the strategy pattern, the class name would be called _StrategyInstructionSet.cs_

### 2.2. Implementing the correct interface
Edit the class so it implements the _IInstructionSet_ interface.
This will require the _Name_ and _Instructions_ properties to be present as well as the _SetInstructions()_ method.

### 2.3. Adding a new _using_ line.
Add a new _using_ line to your InstructionSet class that contains a reference to the names of all the patterns from the _DesignPatternNameResources.resx_ file, located in PatternPal.Core.Resources

```cs
using static PatternPal.Core.Resources.DesignPatternNameResources;
```
### 2.4. Adding the Name property
Add a `public string Name` that uses the pattern name from the .resx file. For the strategy pattern, this would be:

```cs
public string Name => Strategy;
```

### 2.5. Adding the LinkedList<Instruction> property
Add the LinkedList<Instruction> property like so:

```cs
public LinkedList<Instruction> Instructions { get; set; }
```
(Note: If you chose to implement the missing interface members after implementing the interface, this step is already complete)

### 2.6. Adding the SetInstructions() method
Add the SetInstructions() method. This method needs to have a unique implementation in every pattern, as it contains a direct reference to the Resources file created in step 1.

For the strategy pattern, the implementation of this method is the following:
```cs
Instructions = new LinkedList<Instruction>();
var resourceSet = 
    StrategyInstructions.ResourceManager.GetResourceSet(CultureInfo.CurrentUICulture, true, true)
        .OfType<DictionaryEntry>()
        .OrderBy(i => i.Key.ToString().Length)
        .ThenBy(i => i.Key);
foreach (DictionaryEntry entry in resourceSet)
    Instructions.AddLast(new Instruction((string)entry.Value));
```
Replace _StrategyInstructions_ with the name of the Resources file you created in step 1.

### 2.7 Adding the constructor
Create a constructor for the instruction set. Make this contructor call the SetInstructions() method.
```cs
public StrategyInstructionSet()
{
    SetInstructions();
}
```

## 3. Adding the instruction to the pattern selection view.
### 3.1. Locate the _InstructionSetsCreator.cs_ in the root of the PatternPal.StepByStep project and open it.

### 3.2. Add a new line to the _InstructionSets_ variable so the instruction set you have just created is instantiated once the list is retrieved by the extension.

The following code snippet shows the list while it contains only the strategy instruction set:
```cs
public static readonly List<IInstructionSet> InstructionSets = new List<IInstructionSet>
{
    new StrategyInstructionSet()
};
```