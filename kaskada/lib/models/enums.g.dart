// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enums.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TaskPriorityAdapter extends TypeAdapter<TaskPriority> {
  @override
  final int typeId = 1;

  @override
  TaskPriority read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TaskPriority.low;
      case 1:
        return TaskPriority.medium;
      case 2:
        return TaskPriority.high;
      default:
        return TaskPriority.low;
    }
  }

  @override
  void write(BinaryWriter writer, TaskPriority obj) {
    switch (obj) {
      case TaskPriority.low:
        writer.writeByte(0);
        break;
      case TaskPriority.medium:
        writer.writeByte(1);
        break;
      case TaskPriority.high:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskPriorityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TaskCategoryAdapter extends TypeAdapter<TaskCategory> {
  @override
  final int typeId = 2;

  @override
  TaskCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TaskCategory.business;
      case 1:
        return TaskCategory.personal;
      default:
        return TaskCategory.business;
    }
  }

  @override
  void write(BinaryWriter writer, TaskCategory obj) {
    switch (obj) {
      case TaskCategory.business:
        writer.writeByte(0);
        break;
      case TaskCategory.personal:
        writer.writeByte(1);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GoalHorizonAdapter extends TypeAdapter<GoalHorizon> {
  @override
  final int typeId = 3;

  @override
  GoalHorizon read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return GoalHorizon.month;
      case 1:
        return GoalHorizon.year;
      case 2:
        return GoalHorizon.soon;
      default:
        return GoalHorizon.month;
    }
  }

  @override
  void write(BinaryWriter writer, GoalHorizon obj) {
    switch (obj) {
      case GoalHorizon.month:
        writer.writeByte(0);
        break;
      case GoalHorizon.year:
        writer.writeByte(1);
        break;
      case GoalHorizon.soon:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GoalHorizonAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ContactStatusAdapter extends TypeAdapter<ContactStatus> {
  @override
  final int typeId = 4;

  @override
  ContactStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ContactStatus.touch;
      case 1:
        return ContactStatus.thinking;
      case 2:
        return ContactStatus.declined;
      case 3:
        return ContactStatus.partner;
      default:
        return ContactStatus.touch;
    }
  }

  @override
  void write(BinaryWriter writer, ContactStatus obj) {
    switch (obj) {
      case ContactStatus.touch:
        writer.writeByte(0);
        break;
      case ContactStatus.thinking:
        writer.writeByte(1);
        break;
      case ContactStatus.declined:
        writer.writeByte(2);
        break;
      case ContactStatus.partner:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContactStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SubscriptionPlanAdapter extends TypeAdapter<SubscriptionPlan> {
  @override
  final int typeId = 5;

  @override
  SubscriptionPlan read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SubscriptionPlan.free;
      case 1:
        return SubscriptionPlan.pro;
      default:
        return SubscriptionPlan.free;
    }
  }

  @override
  void write(BinaryWriter writer, SubscriptionPlan obj) {
    switch (obj) {
      case SubscriptionPlan.free:
        writer.writeByte(0);
        break;
      case SubscriptionPlan.pro:
        writer.writeByte(1);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubscriptionPlanAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
