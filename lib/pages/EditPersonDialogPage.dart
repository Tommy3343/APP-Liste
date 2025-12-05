import 'package:flutter/material.dart';
import 'package:flutter_personenverwaltung/Person.dart';

class EditPersonDialogPage extends StatelessWidget {
  final Function(Person) onPersonEdited;
  final Person personToEdit;

  EditPersonDialogPage({
    required this.onPersonEdited,
    required this.personToEdit,
  });

  final TextEditingController vornameController = TextEditingController();
  final TextEditingController nachnameController = TextEditingController();
  final TextEditingController alterController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController imageUrlController = TextEditingController(); 

  void editPerson(BuildContext context) {
    String vorname = vornameController.text;
    String nachname = nachnameController.text;
    int alter = int.tryParse(alterController.text) ?? 0;
    String email = emailController.text;
    String imageUrl = imageUrlController.text; 

    if (vorname.isNotEmpty && nachname.isNotEmpty && alter > 0) {

      Person editedPerson = Person(
        vorname: vorname,
        nachname: nachname,
        alter: alter,
        email: email,
        imageUrl: imageUrl, 
      );

      onPersonEdited(editedPerson);
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    
    vornameController.text = personToEdit.vorname;
    nachnameController.text = personToEdit.nachname;
    alterController.text = personToEdit.alter.toString();
    emailController.text = personToEdit.email;
    imageUrlController.text = personToEdit.imageUrl; 

    return AlertDialog(
      title: Text('Person bearbeiten'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: vornameController,
            decoration: InputDecoration(labelText: 'Vorname'),
          ),
          TextField(
            controller: nachnameController,
            decoration: InputDecoration(labelText: 'Nachname'),
          ),
          TextField(
            controller: alterController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Alter'),
          ),
          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(labelText: 'E-Mail'),
          ),

          
          TextField(
            controller: imageUrlController,
            decoration: InputDecoration(labelText: 'Bild-URL'),
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Abbrechen'),
        ),
        TextButton(
          onPressed: () {
            editPerson(context);
          },
          child: Text('Speichern'),
        ),
      ],
    );
  }
}
