helpers
unknownKey: aKey in: aClass knownKeys: someStrings
	| keys |
	keys := someStrings reject: [ :each | self internalKeys includes: each ].
	^ (keys asSortedCollection: [ :a :b | a <= b ])
		inject: 'Unknown key "#', aKey asString, '" in ', aClass name, '. Known keys:'
		into: [ :text :each | text, ' #', each ]