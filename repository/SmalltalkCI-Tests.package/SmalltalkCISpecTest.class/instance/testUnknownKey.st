testing
testUnknownKey
	self
		assertInvalidSpec: 'SmalltalkCISpec { #loadin : [] }'
		mentions: #('Unknown key "#loadin" in SmalltalkCISpec.' '#loading' '#testing')