**⚠️ As of 03/2023: outdated.**

# Adding a new pattern to the Step by Step mode
To add a new pattern for users to implement using step-by-step instructions, please follow the following instructions.
In these instructions, we will be using the strategy pattern as an example.

## 1. Creating a new Resources file

### 1.1. Creating a new .resx file
In the PatternPal.StepByStep project, navigate to the Resources/Instructions folder. 
In this folder, create a new .resx file for the pattern you want to add.
For the strategy pattern, the filename would be _StrategyInstructions.resx_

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
This will require the _Name_ and _Instructions_ properties to be present as well as the constructor.

### 2.3. Adding the Name property
Add a `public string Name` that uses the pattern name from the .resx file and add _Instruction_ to the end. For the strategy pattern, this would be:

```cs
public string Name => StrategyInstruction;
```

### 2.5. Adding the IEnumerable<IInstruction> property
Add the IEnumerable<IInstruction> property like so:

```cs
public IEnumerable<IInstruction> Instructions { get; }
```
(Note: If you chose to implement the missing interface members after implementing the interface, this step is already complete)

### 2.6. Writing the constructor
Add the constructor and initialize the Instructions property like so:

```cs
var list = new List<IInstruction>();
Instructions = list;
```

## 3. Adding an instruction
### 3.1 The _State_
The _State_ is a property of type _IInstructionState_. This interface requires a dictionary with string as key and IEntity as value. That's why the _State_ is initialized as an _InstructionState_. The purpose of the _State_ is to save files that can be fetched by a specific key.
```cs
public IInstructionState State = new InstructionState();
```

### 3.2 SimpleInstruction
A simple instruction consists of a title, description and a list of checks. You use a simple instruction when the file you need to check has already been added to the state. The initialization of a simple instruction looks like this:

```cs
list.Add(
    new SimpleInstruction(
    "Strategy Abstract Perform",
    StrategyInstructions._3,
    new List<IInstructionCheck> { new CheckForPerformMethod(), new InterfaceCheck() }
   )
);
```

_Strategy Abstract Perform_ is the title of the instruction, ```StrategyInstructions._3``` is the descripton and also the third instruction from the _StrategyInstructions.resx_ file. The description is the instruction text that will be shown within the extension. After that you add the check(s) that will verify if the instruction has been done correctly. How to make a check will be shown later.

### 3.3 ComplexInstruction
A complex instruction is almost the same as a simple instruction. The only difference is that the user can add a file to the state with a dropdown. This means that you need to use a complex instruction when it's the first time you check a specific file. You can add a complex instruction like this:

```cs
list.Add(
    new ComplexInstruction
    (
        "Strategy Abstract",
        StrategyInstructions._1,
        new List<IInstructionCheck> { new AbstractCheck() },
        "strategy.abstract"
     )
);
```
The _strategy.abstract_ is the FileId and the key that is saved with the selected file in the _State_. 

## 4. Making a check
With every check you need to add a new class that implements the IInstructionCheck interface. In this example we'll show you how to check if a class is abstract.

## 4.1 Adding the private class
First, add a private class to your _InstructionSet_ (in this case the _StrategyInstructionSet_) and implement the interface.

```cs
private class AbstractCheck : IInstructionCheck
{
    public ICheckResult Correct(IInstructionState state)
    {
    }
}
```

### 4.2 Check if the file has been added to the state
When writing a new check you need to always check if the file you want to access has been added to the _State_.

```cs
private class AbstractCheck : IInstructionCheck
{
    public ICheckResult Correct(IInstructionState state)
    {
        if (!state.ContainsKey("strategy.abstract")) return new CheckResult("", FeedbackType.Incorrect, null);
    }
}
```
Note: _strategy.abstract_ is the key that corresponds to the file you want to check within the _State_. 

### 4.3 Get the file from the state
Before you can analyse a file you need to first get that file from the state. 

```cs
private class AbstractCheck : IInstructionCheck
{
    public ICheckResult Correct(IInstructionState state)
    {
        if (!state.ContainsKey("strategy.abstract")) return new CheckResult("", FeedbackType.Incorrect, null);

        var entity = state["strategy.abstract"];
    }
}
```
### 4.4 Add the check
Every check uses an _EntityCheck_. In this check we want to verify if the _strategy.abstract_ file is an abstract class. We do this by using _Modifiers.Abstract_. After we've checked if the class has an abstract modifier we end the _EntityCheck_ with ```Check(entity)``` to ensure that the check will be executed.

```cs
private class AbstractCheck : IInstructionCheck
{
    public ICheckResult Correct(IInstructionState state)
    {
        if (!state.ContainsKey("strategy.abstract")) return new CheckResult("", FeedbackType.Incorrect, null);

        var entity = state["strategy.abstract"];

        return new EntityCheck()
            .Modifiers(Modifiers.Abstract)
            .Check(entity);
    }
}
```

## 5. Adding the instruction to the pattern selection view.
### 5.1. Locate the _InstructionSetsCreator.cs_ 
Locate the _InstructionSetsCreator.cs_ in the root of the PatternPal.StepByStep project and open it.

### 5.2. Instantiate the _InstructionSet_
Add a new line to the _InstructionSet_ variable so the instruction set you have just created is instantiated once the list is retrieved by the extension.

The following code snippet shows the list while it contains only the _StrategyInstructionSet_:
```cs
public static readonly List<IInstructionSet> InstructionSets = new List<IInstructionSet>
{
    new StrategyInstructionSet()
};
```