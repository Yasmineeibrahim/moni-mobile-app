import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/core/models/project_entry.dart';

class ProjectsCubit extends Cubit<String> {
  ProjectsCubit() : super('');

  static const projects = [
    ProjectEntry('Villa 01', '016_I_Project_illustration.png'),
    ProjectEntry('Studio 02', '019_I_Project_illustration.png'),
    ProjectEntry('Office 03', '022_I_Project_illustration.png'),
    ProjectEntry('Loft 04', '025_I_Project_illustration.png'),
  ];

  List<ProjectEntry> get shown {
    final q = state.trim().toLowerCase();
    return [
      for (final p in projects)
        if (p.name.toLowerCase().contains(q)) p,
    ];
  }

  void search(String q) => emit(q);

  void open(ProjectEntry p) => debugPrint('${p.name} opened');

  void more(ProjectEntry p) => debugPrint('${p.name} options pressed');

  void filter() => debugPrint('Filter pressed');
}
