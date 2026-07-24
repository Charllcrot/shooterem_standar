extends Node

func _lack_of_functionality(name):
	return """
	Forget to add _die func to an object of type: """ + name + """. 
	Please add the necesary funcs to the corresponding script as soon. 
	If the error happens in the final release, report it to the dev""" +"""
	Error: 555, lack of functionality
	"""
