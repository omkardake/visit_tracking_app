// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submission_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SubmissionAdapter extends TypeAdapter<Submission> {
  @override
  final int typeId = 0;

  @override
  Submission read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Submission(
      questionnaireId: fields[0] as int,
      questionnaireName: fields[1] as String,
      answers: (fields[2] as Map).cast<int, String>(),
      submissionDate: fields[3] as DateTime,
      latitude: fields[4] as double,
      longitude: fields[5] as double,
      userEmail: fields[6] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Submission obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.questionnaireId)
      ..writeByte(1)
      ..write(obj.questionnaireName)
      ..writeByte(2)
      ..write(obj.answers)
      ..writeByte(3)
      ..write(obj.submissionDate)
      ..writeByte(4)
      ..write(obj.latitude)
      ..writeByte(5)
      ..write(obj.longitude)
      ..writeByte(6)
      ..write(obj.userEmail);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubmissionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
