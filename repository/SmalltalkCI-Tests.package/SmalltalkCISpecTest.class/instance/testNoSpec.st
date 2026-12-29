testing
testNoSpec
	self
		assertInvalidSpec: '{ #loading : [] }'
		mentions: #('Expected a SmalltalkCISpec')