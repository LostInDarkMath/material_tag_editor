import 'package:material_ui/material_ui.dart';

import '../tag_model.dart';

class EditScreen extends StatefulWidget {
  final Tag tag;
  final void Function(Tag) onSubmit;

  const EditScreen({
    required this.tag,
    required this.onSubmit,
    super.key,
  });

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  String name = '';
  String description = '';
  double weight = 1.0;

  @override
  void initState(){
    super.initState();
    name = widget.tag.name;
    description = widget.tag.description;
    weight = widget.tag.weight;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) return;
        debugPrint('onPopInvoked');
        widget.onSubmit(Tag(name: name, description: description, weight: weight));
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Edit tag')),
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              const Text('Hier kannst den Tag bearbeiten'),
              TextFormField(
                initialValue: name,
                onChanged: (v) => name = v,
              ),
              const Text('Sichtbarkeit'),
              const Text('Hier kannst du eine Story einfügen'),
              TextFormField(
                initialValue: description,
                onChanged: (v) => description = v,
                maxLines: 5, // multiline
              ),
              const Text('Gewichtung'),
              Slider(
                value: weight,
                min: 0.5,
                max: 2,
                onChanged: (v) => setState(() => weight = v),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
