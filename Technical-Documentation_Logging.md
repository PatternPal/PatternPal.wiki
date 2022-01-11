# ERD
![erd]

[erd]: https://www.plantuml.com/plantuml/proxy?cache=no&src=https://raw.githubusercontent.com/wiki/super-idesign/designpatternrecognizer/src/erd.puml 

# API endpoints

## POST /api/Logging/Sessions
Adds a session to the database

Request body:

{

extensionVersion*	integer($int32)

startSession*	        string($date-time)

endSession	        string($date-time)

timeZone*	        integer($int32)

}


## PUT /api/Logging/Sessions/EndSession/{id}

Ends a session (so adds an endSession (which is a datetime) to the session)

Put the id of the session which is ending in the path, and in the query put a date-time string.

## POST /api/Logging/Actions

Adds an Action to the Database

Request body:

{

commitID	string (nullable)

exerciseID	integer($int32)

time*	        string($date-time)

sessionID*	string($uuid)

actionTypeID*	string

modeID*	        string

}

## POST /api/Logging/ActionTypes

Adds an actiontype to the database

Request body:

{

id*	string

}

(the id is also the name, so for example for a test action, the id would be "Test")

## POST /api/Logging/Modes

Adds a mode to the database

Request body:

{

id*	string

}

(the id is also the name)

## POST /api/Logging/ExtensionErrors

Adds an extension error to the database (this is for logging errors caused by the extension)

Request body:

{

message	        string (nullable)

actionID*	integer($int32)

}

## PUT /api/Logging/ExtensionErrors/{id}

Updates information in an extension error entity

Request body:

{

id*	integer($int32)

message	string (nullable)

actionID*	integer($int32)

}
