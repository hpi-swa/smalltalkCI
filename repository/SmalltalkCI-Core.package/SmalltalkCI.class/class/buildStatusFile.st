constants
buildStatusFile
	"Return full path only when buildDirectory is not empty"
	self buildDirectory isEmpty
		ifTrue: [ ^ 'build_status.txt' ].
	^ self buildDirectory, self pathNameDelimiter, 'build_status.txt'