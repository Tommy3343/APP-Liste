import 'package:flutter/material.dart';
import 'package:flutter_personenverwaltung/Person.dart';
import 'package:flutter_personenverwaltung/pages/AddPersonDialogPage.dart';
import 'package:flutter_personenverwaltung/pages/EditPersonDialogPage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StartPage extends StatefulWidget {
  StartPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _StartPageState();
  }
}

class _StartPageState extends State<StartPage> {
  String welcome = "Kontaktliste";
  final List<Person> personen = <Person>[];
  List<Person> filteredPersonen = []; 
  Person? selectedPerson;
  final TextEditingController searchController =
      TextEditingController(); 

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void addPerson(Person person) {
    setState(() {
      personen.add(person);
      filterSearchResults(
        searchController.text,
      ); 
    });
    setData();
  }

  void editPerson(Person editedPerson) {
    setState(() {
      int index = personen.indexOf(selectedPerson!);
      if (index != -1) {
        personen[index] = editedPerson;
      }
      filterSearchResults(searchController.text);
      setData();
    });
  }

  void showAddPersonDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AddPersonDialogPage(onPersonAdded: addPerson);
      },
    );
  }

  void showEditPersonDialog(Person person) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return EditPersonDialogPage(
          onPersonEdited: editPerson,
          personToEdit: person,
        );
      },
    );
  }

  ElevatedButton createButton(String label, VoidCallback onPressed) {
    return ElevatedButton(onPressed: showAddPersonDialog, child: Text(label));
  }

  ElevatedButton deleteButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          if (selectedPerson != null) {
            personen.remove(selectedPerson);
            selectedPerson = null;
            filterSearchResults(searchController.text);
          }
        });
      },
      child: Text(label),
    );
  }

  ElevatedButton editButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: () {
        if (selectedPerson != null) {
          showEditPersonDialog(selectedPerson!);
        }
      },
      child: Text(label),
    );
  }

  void onPersonTapped(Person person) {
    setState(() {
      if (selectedPerson == person) {
        selectedPerson = null;
      } else {
        selectedPerson = person;
      }
    });
    print('Person ausgewählt: ${person.vorname} ${person.nachname}');
  }

  void filterSearchResults(String query) {
    if (query.isEmpty) {
      setState(() {
        filteredPersonen = List.from(personen);
      });
    } else {
      setState(() {
        filteredPersonen = personen
            .where(
              (p) =>
                  p.vorname.toLowerCase().contains(query.toLowerCase()) ||
                  p.nachname.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      });
    }
  }

  void setData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> personJsons = <String>[];
    for (Person p in personen) {
      personJsons.add(p.toJSON());
    }
    prefs.setStringList("personen", personJsons);
  }

  void loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? personJsons = prefs.getStringList("personen");
    if (personJsons != null) {
      for (String json in personJsons) {
        personen.add(Person.fromJSON(json));
      }
      setState(() {
        filteredPersonen = List.from(
          personen,
        ); 
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(9.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(),
                InkWell(
                  onTap: () {
                    print("Text wurde geklickt");
                    setState(() {
                      welcome = "Du Hurensohn";
                    });
                    print(welcome);
                  },
                  child: Text(
                    welcome,
                    style: TextStyle(
                      color: const Color.fromARGB(255, 0, 0, 0),
                      fontSize: 32.0,
                    ),
                  ),
                ),

                
                TextField(
                  controller: searchController,
                  onChanged: (value) => filterSearchResults(value),
                  decoration: InputDecoration(
                    labelText: "Suche nach Name",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 10),

                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(8),
                    itemCount: filteredPersonen.length,
                    itemBuilder: (BuildContext context, int index) {
                      final person = filteredPersonen[index];
                      return InkWell(
                        onTap: () => onPersonTapped(person),
                        child: Container(
                          decoration: BoxDecoration(
                            color: selectedPerson == person
                                ? const Color.fromARGB(255, 112, 100, 100)
                                : const Color.fromARGB(255, 255, 255, 255),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 8,
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 25,
                                backgroundImage: NetworkImage(person.imageUrl),
                                backgroundColor: Colors.grey,
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${person.vorname} ${person.nachname}, ${person.alter}',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      person.email,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (selectedPerson == person)
                                IconButton(
                                  icon: Icon(Icons.edit),
                                  onPressed: () {
                                    showEditPersonDialog(person);
                                  },
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) =>
                        const SizedBox(height: 8), 
                  ),
                ),

                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 35.0),
                      child: createButton("Hinzufügen", () {
                        print("Hinzufügen Button geklickt");
                      }),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 35.0),
                      child: deleteButton("Entfernen", () {
                        print("Entfernen Button geklickt");
                      }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
