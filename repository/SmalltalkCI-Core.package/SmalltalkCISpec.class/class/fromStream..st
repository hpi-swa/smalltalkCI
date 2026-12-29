instance creation
fromStream: aStream
	| result |
	^ [ result := (Smalltalk at: #STON) fromStream: aStream.
		(result isKindOf: self)
			ifTrue: [ result ]
			ifFalse: [ SmalltalkCIInvalidSpec withError: 'Expected a SmalltalkCISpec, but found an instance of ', result class name ]]
				on: STONReaderError
					do: [ :e | SmalltalkCIInvalidSpec withError: e ]