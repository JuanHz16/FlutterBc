import 'package:bd_alunos/database/database_helper.dart';
import 'package:bd_alunos/models/contact_model.dart';
import 'package:bd_alunos/pages/add_contact_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final dbHelper = DatabaseHelper();
  List<Contact> contacts = [];

  Future<void> _loadContacts() async {
    final data = await dbHelper.getContacts();
    setState(() {
      contacts = data;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contatinhos do Cr7")),
      body: contacts.isEmpty
          ? Center(child: Text("Cr7 está sozinho sem contatos"))
          : ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];
                return ListTile(
                  title: Text(contact.name),
                  subtitle: Text(contact.phone),
                  trailing: IconButton(
                    onPressed: () async {
                      await dbHelper.deleteContact(contact.id!);
                      _loadContacts();
                    },
                    icon: Icon(Icons.delete),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(onPressed: () async{
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_)=> AddContactPage()),
        );
        _loadContacts();
      },
      child: Icon(Icons.add),
      
      ),
    );
  }
}
