*SmalltalkCI-Squeak-Core
signalFor: anObject
	"STON sends this message for an unknown class name, but Squeak does not implement it."
	^ (self object: anObject) signal