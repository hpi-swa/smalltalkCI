instance creation
fromFile: aFilename
	SmalltalkCI readOnlyFileNamed: aFilename
		do: [ :stream | | spec |
			spec := self fromStream: stream.
			spec isValid ifFalse: [ spec fileName: aFilename asString ].
			^ spec ]