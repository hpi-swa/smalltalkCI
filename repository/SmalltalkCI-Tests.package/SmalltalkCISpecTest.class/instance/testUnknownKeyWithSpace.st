testing
testUnknownKeyWithSpace
	self
		assertInvalidSpec: 'SmalltalkCISpec { ''loading '' : [] }'
		mentions: #('Unknown key "#loading " in SmalltalkCISpec.')