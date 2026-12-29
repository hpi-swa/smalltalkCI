testing
testUnknownKeyHidesInternalKeys
	#('SmalltalkCISpec { #loadin : [] }' 'SmalltalkCISpec { #loading : [ SCIMonticelloLoadSpec { #ur : ''Foo'' } ] }') do: [ :each | | message |
		message := self invalidSpecMessageFor: each.
		self assert: (message findString: 'Known keys:') > 0.
		#('#specName' '#loadedClasses') do: [ :key |
			self assert: (message findString: key) = 0 ] ]