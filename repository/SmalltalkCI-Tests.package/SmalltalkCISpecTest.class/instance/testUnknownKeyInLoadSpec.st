testing
testUnknownKeyInLoadSpec
	self
		assertInvalidSpec: 'SmalltalkCISpec { #loading : [ SCIMetacelloLoadSpec { #baselin : ''Foo'' } ] }'
		mentions: #('Unknown key "#baselin" in SCIMetacelloLoadSpec.' '#baseline' '#platforms')