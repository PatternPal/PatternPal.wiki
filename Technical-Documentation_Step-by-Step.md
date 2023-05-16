### ⚠️ As of 03/2023: Outdated!

_# Adding a new pattern to the Step by Step mode_
_To add a new pattern for users to implement using step-by-step instructions, please follow the following instructions._
_In these instructions, we will be using the strategy pattern as an example._

_## 1. Creating a new Resources file_

_### 1.1. Creating a new .resx file_
_In the PatternPal.StepByStep project, navigate to the Resources/Instructions folder. _
_In this folder, create a new .resx file for the pattern you want to add._
_For the strategy pattern, the filename would be _StrategyInstructions.resx__

_### 1.2. Filling the Resources file with instructions_
_The Resources file contains a _Name_ column and a _Value_ column._

_In the _Name_ column, add the number of the instruction (starting with 1)._

_In the _Value_ column, add the instruction text that should be shown in the extension._
_(Note: Because of Visual Studio auto-sorting, once you exit the file and re-open it, the order of instructions might get disorganized. It will still work however)._

_## 2. Creating a new instruction set_

_### 2.1. Creating a new InstructionSet class._
_In the PatternPal.StepByStep project, navigate to the InstructionSets folder. In this folder, create a new class for the pattern you want to add. For the strategy pattern, the class name would be called _StrategyInstructionSet.cs__

_### 2.2. Implementing the correct interface_
_Edit the class so it implements the _IInstructionSet_ interface._
_This will require the _Name_ and _Instructions_ properties to be present as well as the constructor._

_### 2.3. Adding the Name property_
_Add a `public string Name` that uses the pattern name from the .resx file and add _Instruction_ to the end. For the strategy pattern, this would be:_

_```cs_
_public string Name => StrategyInstruction;_
_```_

_### 2.5. Adding the IEnumerable<IInstruction> property_
_Add the IEnumerable<IInstruction> property like so:_

_```cs_
_public IEnumerable<IInstruction> Instructions { get; }_
_```_
_(Note: If you chose to implement the missing interface members after implementing the interface, this step is already complete)_

_### 2.6. Writing the constructor_
_Add the constructor and initialize the Instructions property like so:_

_```cs_
_var list = new List<IInstruction>();_
_Instructions = list;_
_```_

_## 3. Adding an instruction_
_### 3.1 The _State__
_The _State_ is a property of type _IInstructionState_. This interface requires a dictionary with string as key and IEntity as value. That's why the _State_ is initialized as an _InstructionState_. The purpose of the _State_ is to save files that can be fetched by a specific key._
_```cs_
_public IInstructionState State = new InstructionState();_
_```_

_### 3.2 SimpleInstruction_
_A simple instruction consists of a title, description and a list of checks. You use a simple instruction when the file you need to check has already been added to the state. The initialization of a simple instruction looks like this:_

_```cs_
_list.Add(_
    _new SimpleInstruction(_
    _"Strategy Abstract Perform",_
    _StrategyInstructions._3,_
    _new List<IInstructionCheck> { new CheckForPerformMethod(), new InterfaceCheck() }_
   _)_
_);_
_```_

__Strategy Abstract Perform_ is the title of the instruction, ```StrategyInstructions._3``` is the descripton and also the third instruction from the _StrategyInstructions.resx_ file. The description is the instruction text that will be shown within the extension. After that you add the check(s) that will verify if the instruction has been done correctly. How to make a check will be shown later._

_### 3.3 ComplexInstruction_
_A complex instruction is almost the same as a simple instruction. The only difference is that the user can add a file to the state with a dropdown. This means that you need to use a complex instruction when it's the first time you check a specific file. You can add a complex instruction like this:_

_```cs_
_list.Add(_
    _new ComplexInstruction_
    _(_
        _"Strategy Abstract",_
        _StrategyInstructions._1,_
        _new List<IInstructionCheck> { new AbstractCheck() },_
        _"strategy.abstract"_
     _)_
_);_
_```_
_The _strategy.abstract_ is the FileId and the key that is saved with the selected file in the _State_. _

_## 4. Making a check_
_With every check you need to add a new class that implements the IInstructionCheck interface. In this example we'll show you how to check if a class is abstract._

_## 4.1 Adding the private class_
_First, add a private class to your _InstructionSet_ (in this case the _StrategyInstructionSet_) and implement the interface._

_```cs_
_private class AbstractCheck : IInstructionCheck_
_{_
    _public ICheckResult Correct(IInstructionState state)_
    _{_
    _}_
_}_
_```_

_### 4.2 Check if the file has been added to the state_
_When writing a new check you need to always check if the file you want to access has been added to the _State_._

_```cs_
_private class AbstractCheck : IInstructionCheck_
_{_
    _public ICheckResult Correct(IInstructionState state)_
    _{_
        _if (!state.ContainsKey("strategy.abstract")) return new CheckResult("", FeedbackType.Incorrect, null);_
    _}_
_}_
_```_
_Note: _strategy.abstract_ is the key that corresponds to the file you want to check within the _State_. _

_### 4.3 Get the file from the state_
_Before you can analyse a file you need to first get that file from the state. _

_```cs_
_private class AbstractCheck : IInstructionCheck_
_{_
    _public ICheckResult Correct(IInstructionState state)_
    _{_
        _if (!state.ContainsKey("strategy.abstract")) return new CheckResult("", FeedbackType.Incorrect, null);_

        _var entity = state["strategy.abstract"];_
    _}_
_}_
_```_
_### 4.4 Add the check_
_Every check uses an _EntityCheck_. In this check we want to verify if the _strategy.abstract_ file is an abstract class. We do this by using _Modifiers.Abstract_. After we've checked if the class has an abstract modifier we end the _EntityCheck_ with ```Check(entity)``` to ensure that the check will be executed._

_```cs_
_private class AbstractCheck : IInstructionCheck_
_{_
    _public ICheckResult Correct(IInstructionState state)_
    _{_
        _if (!state.ContainsKey("strategy.abstract")) return new CheckResult("", FeedbackType.Incorrect, null);_

        _var entity = state["strategy.abstract"];_

        _return new EntityCheck()_
            _.Modifiers(Modifiers.Abstract)_
            _.Check(entity);_
    _}_
_}_
_```_

_## 5. Adding the instruction to the pattern selection view._
_### 5.1. Locate the _InstructionSetsCreator.cs_ _
_Locate the _InstructionSetsCreator.cs_ in the root of the PatternPal.StepByStep project and open it._

_### 5.2. Instantiate the _InstructionSet__
_Add a new line to the _InstructionSet_ variable so the instruction set you have just created is instantiated once the list is retrieved by the extension._

_The following code snippet shows the list while it contains only the _StrategyInstructionSet_:_
_```cs_
_public static readonly List<IInstructionSet> InstructionSets = new List<IInstructionSet>_
_{_
    _new StrategyInstructionSet()_
_};_
_```_