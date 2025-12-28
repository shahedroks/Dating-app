enum RelationshipGoal {
  newFriends,
  stillFiguringItOut,
  shortTermFun,
  shortTermOpenToLong,
  longTermPartner,
  longTermOpenToShort,
}

extension RelationshipGoalExtension on RelationshipGoal {
  String get description {
    switch (this) {
      case RelationshipGoal.newFriends:
        return 'New Friends';
      case RelationshipGoal.stillFiguringItOut:
        return 'Still figuring it out';
      case RelationshipGoal.shortTermFun:
        return 'Short-term fun';
      case RelationshipGoal.shortTermOpenToLong:
        return 'Short-term, open to long';
      case RelationshipGoal.longTermPartner:
        return 'Long-term partner';
      case RelationshipGoal.longTermOpenToShort:
        return 'Long-term, open to short';
      default:
        return '';
    }
  }

  static RelationshipGoal? fromString(String description) {
    switch (description) {
      case 'New Friends':
        return RelationshipGoal.newFriends;
      case 'Still figuring it out':
        return RelationshipGoal.stillFiguringItOut;
      case 'Short-term fun':
        return RelationshipGoal.shortTermFun;
      case 'Short-term, open to long':
        return RelationshipGoal.shortTermOpenToLong;
      case 'Long-term partner':
        return RelationshipGoal.longTermPartner;
      case 'Long-term, open to short':
        return RelationshipGoal.longTermOpenToShort;
      default:
        return null;
    }
  }
}
