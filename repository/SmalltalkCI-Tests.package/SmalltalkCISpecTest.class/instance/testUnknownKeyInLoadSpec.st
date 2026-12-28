testing
testUnknownKeyInLoadSpec
	self
		assertInvalidSpec: 'SmalltalkCISpec { #loading : [ SCIMetacelloLoadSpec { #baselin : ''Foo'' } ] }'
		mentions: #('baselin' 'SCIMetacelloLoadSpec' '#baseline' '#platforms')