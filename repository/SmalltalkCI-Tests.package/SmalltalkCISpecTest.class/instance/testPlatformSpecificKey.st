testing
testPlatformSpecificKey
	| aSpec |
	aSpec := SmalltalkCISpec fromStream: 'SmalltalkCISpec { #loading : [ SCIMetacelloLoadSpec { #baseline : ''Foo'', #registerInIceberg : true, #directory : ''src'' } ] }' readStream.
	self assert: aSpec isValid.
	self assert: aSpec loading first baseline equals: 'Foo'.
	self assert: aSpec loading first directory equals: 'src'