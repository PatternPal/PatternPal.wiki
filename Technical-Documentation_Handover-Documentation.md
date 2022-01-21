During the implementation of the application, we've noticed the following issues. We advise to improve these in the near future. These issues have also been added to the backlog.

## Buttons that redirect to the Wikipedia page of the pattern
In the selection view of the patterns detectors, a help button was displayed next to every pattern. This button should redirect the user to the Wikipedia page of the corresponding Design Pattern. The buttons are not working at the moment, which is why they are currently disabled in the file `PatternCheckbox.xaml` in the extension project.

## Extension compatibility with Visual Studio 2019
The extension was only compatible with Visual Studio 2019. After making the extension compatible with Visual Studio 2022, we've noticed that it was not compatible with Visual Studio 2019 any more. An [issue](https://github.com/PatternPal/PatternPal/issues/93) has been created for this bug. We also advise that when the compatiblility with Visual Studio 2019 is fixed that you check if the BuildEvents are working properly since we never had a chance to test them with that version. 

## Add knock-out criteria for all existing pattern recognizers
A new feature has been developed that makes it possible to define knock-out criteria in the pattern recognizers. This way, Design Patterns will no longer be detected in code implementations that do not meet all the knock-out criteria defined in a pattern recognizer. The knock-out criteria have only been added to the Bridge pattern. We advise to define the knock-out criteria in all other existing pattern recognizers. Below is an example of how knock-out criteria can be defined.

![knock-out criteria](https://i.ibb.co/M87n8n7/knockout-criteria.png)

## Add descriptions to empty group checks
We've noticed that some group checks in the recognizers do not contain any description. We advise to add a description to the empty group checks to make the output of the corresponding requirements more readable.

## Redirecting to a document after clicking on a result
Before improving the output of the extension, it was possible to click on a result of a detected Design Pattern. Clicking twice on a result used to redirect to the corresponding class/file. The logic of this functionality can be found in `ExpanderResults.xaml.cs`. A click event should be added to the results to make this functionality work again.

## Improve existing pattern recognizers
A new system for implementing the pattern recognizers has been implemented. Only the Singleton recognizer has been improved and rewritten using the new system. We advise to implement all existing patterns using the new system to improve the readability and the logic of the code.

## Adding other pattern recognizers
We've focused on improving the existing pattern recognizers, but we also advise to add other pattern recognizers. For example, the composite pattern and the abstract factory method pattern.

## Data logging
We've implemented an API client that currently only sends the BuildEvent to the API. This could be expanded to also send other relevant data. Furthermore, we also advise to expand our existing research about saving user code.