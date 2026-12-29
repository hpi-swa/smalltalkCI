helpers
invalidSpecMessageFor: aString
	"Answer the error message for a configuration file that holds aString."
	self deny: (SmalltalkCI fileExists: self fullTestFilePath).
	^ [ [ SmalltalkCI forceNewFileNamed: self fullTestFilePath do: [ :stream | stream nextPutAll: aString ].
	(SmalltalkCI newInstanceFor: self fullTestFilePath projectDirectory: SmalltalkCI workingDirectory) ensureSpecIsValid.
	'' ]
		on: SCIError
		do: [ :error | error messageText ] ]
			ensure: [ self deleteTestFile ]