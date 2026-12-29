testing
testUnknownClass
	self
		assertInvalidSpec: 'SmalltalkCISpec { #loading : [ SCIMetaceloLoadSpec { #baseline : ''Foo'' } ] }'
		mentions: #('SCIMetaceloLoadSpec')