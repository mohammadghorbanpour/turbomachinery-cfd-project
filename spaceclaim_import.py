# Python Script, API Version = V22
from os import path
# take care of eventually existant comma in the path
file_list = ",".join(args).split("|")
importOptions = ImportOptions.Create()
importOptions.ImportNames=True
for file_name in file_list:
    DocumentInsert.Execute(file_name, importOptions, GetMaps("dummy"))
for component in  GetRootPart().Components:
    selection= ComponentSelection.Create(component)
    ComponentHelper.ImportComponentGroups(selection, None)
    for body in component.GetAllBodies():
        body_name = body.GetName()
        primarySelection = BodySelection.Create(body)
        secondarySelection = Selection.Empty()
        result = NamedSelection.Create(primarySelection, secondarySelection)
        result.CreatedNamedSelection.SetName(body_name)
        