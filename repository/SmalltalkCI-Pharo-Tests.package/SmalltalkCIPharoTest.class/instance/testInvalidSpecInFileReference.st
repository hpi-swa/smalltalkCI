testing
testInvalidSpecInFileReference
	| file message |
	file := FileSystem memory / 'invalid.ston'.
	file writeStreamDo: [ :stream | stream nextPutAll: 'SmalltalkCISpec { #loadin : [] }' ].
	message := [ (SmalltalkCI newInstanceFor: file projectDirectory: file parent) ensureSpecIsValid.
	'' ]
		on: SCIError
		do: [ :error | error messageText ].
	#('invalid.ston' 'Unknown key "#loadin"') do: [ :each |
		self assert: (message findString: each) > 0 ]