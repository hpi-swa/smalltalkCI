helpers
unknownKey: aKey in: aClass knownKeys: someStrings
	^ (someStrings asSortedCollection: [ :a :b | a <= b ])
		inject: 'Unknown key ', aKey printString, ' in ', aClass name, '. Known keys:'
		into: [ :text :each | text, ' #', each ]