helpers
ensureSpecIsValid
	self spec isValid ifFalse: [ | location |
		location := self spec fileName ifNil: [ '' ] ifNotNil: [ :file | ' in "', file, '"' ].
		SCIError signal: 'SmalltalkCISpec', location, ' is invalid: "', self spec originalError asString, '".

Please check for typing errors, invalid characters and trailing commas.']