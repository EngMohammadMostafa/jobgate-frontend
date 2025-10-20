import 'dart:io';

void main() async {
  final libDir = Directory('lib');
  final dartFiles = await _findDartFiles(libDir);
  
  print('Found ${dartFiles.length} Dart files');
  
  for (final file in dartFiles) {
    if (file.path.contains('.g.dart') || 
        file.path.contains('.freezed.dart')) {
      continue;
    }
    
    await _removeComments(file);
  }
  
  print('Done! Comments removed from all files.');
}

Future<List<File>> _findDartFiles(Directory dir) async {
  final files = <File>[];
  
  await for (final entity in dir.list(recursive: true)) {
    if (entity is File && entity.path.endsWith('.dart')) {
      files.add(entity);
    }
  }
  
  return files;
}

Future<void> _removeComments(File file) async {
  try {
    final lines = await file.readAsLines();
    final newLines = <String>[];
    bool inMultiLineComment = false;
    bool hasClassComment = false;
    int commentCount = 0;
    
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      final trimmed = line.trim();
      
      if (trimmed.startsWith('/*')) {
        inMultiLineComment = true;
        continue;
      }
      
      if (inMultiLineComment) {
        if (trimmed.endsWith('*/')) {
          inMultiLineComment = false;
        }
        continue;
      }
      
      if (trimmed.startsWith('///')) {
        if (!hasClassComment && commentCount < 3) {
          if (i + 1 < lines.length && 
              (lines[i + 1].contains('class ') || 
               lines[i + 1].contains('enum ') ||
               lines[i + 1].contains('abstract '))) {
            newLines.add(line);
            hasClassComment = true;
            commentCount++;
          }
        }
        continue;
      }
      
      if (trimmed.startsWith('//')) {
        if (trimmed.startsWith('// TODO') || 
            trimmed.startsWith('// FIXME') ||
            trimmed.startsWith('// NOTE')) {
          newLines.add(line);
          commentCount++;
        }
        continue;
      }
      
      newLines.add(line);
    }
    
    await file.writeAsString(newLines.join('\n') + '\n');
    print('✓ ${file.path}');
  } catch (e) {
    print('✗ ${file.path}: $e');
  }
}
