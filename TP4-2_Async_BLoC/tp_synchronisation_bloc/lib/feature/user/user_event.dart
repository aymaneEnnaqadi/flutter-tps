import 'package:equatable/equatable.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

// Premier chargement
class UserRequested extends UserEvent {
  const UserRequested();
}

// Rechargement (bouton « Rafraîchir »)
class UserRefreshed extends UserEvent {
  const UserRefreshed();
}
