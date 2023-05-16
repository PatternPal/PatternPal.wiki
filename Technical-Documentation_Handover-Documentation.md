During the implementation of the application, we've noticed the following issues. We advise to improve these in the near future. These issues have also been added to the backlog.

## Buttons that redirect to the Wikipedia page of the pattern
In the selection view of the patterns detectors, a help button was displayed next to every pattern. This button should redirect the user to the Wikipedia page of the corresponding Design Pattern. The buttons are not working at the moment, which is why they are currently disabled in the file `PatternCheckbox.xaml` in the extension project.

## Add descriptions to empty group checks
We've noticed that some group checks in the recognizers do not contain any description. We advise to add a description to the empty group checks to make the output of the corresponding requirements more readable.

## Redirecting to a document after clicking on a result
Before improving the output of the extension, it was possible to click on a result of a detected Design Pattern. Clicking twice on a result used to redirect to the corresponding class/file. The logic of this functionality can be found in `ExpanderResults.xaml.cs`. A click event should be added to the results to make this functionality work again.