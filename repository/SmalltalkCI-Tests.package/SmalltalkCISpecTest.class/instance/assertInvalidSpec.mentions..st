helpers
assertInvalidSpec: aString mentions: someStrings
	| message |
	message := self invalidSpecMessageFor: aString.
	(someStrings copyWith: self class testFileName) do: [ :each |
		self assert: (message findString: each) > 0 ]