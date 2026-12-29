instance creation
newInstanceOf: aClass fromSton: stonReader
	"Each platform handles an unknown key in its own way, and none explains the problem.
	aClass new can answer an instance of a platform-specific subclass, which can have more keys."
	| instance keys |
	instance := aClass new.
	keys := instance class allInstVarNames collect: [ :each | each asString ].
	stonReader parseMapDo: [ :key :value | | index |
		index := keys indexOf: key asString.
		index > 0
			ifTrue: [ instance instVarAt: index put: value ]
			ifFalse: [
				(aClass platformSpecificKeys includes: key asString) ifFalse: [
					stonReader error: (self unknownKey: key in: aClass knownKeys: keys) ] ] ].
	^ instance