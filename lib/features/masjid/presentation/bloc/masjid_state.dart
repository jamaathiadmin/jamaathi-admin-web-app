import 'package:equatable/equatable.dart';
import '../../domain/entities/masjid_detail.dart';

abstract class MasjidState extends Equatable {
  const MasjidState();

  @override
  List<Object?> get props => [];
}

class MasjidInitialState extends MasjidState {}

class MasjidLoadingState extends MasjidState {}

class MasjidLoadedState extends MasjidState {
  final List<MasjidDetail> masjids;
  final MasjidDetail? selectedMasjid;
  final String searchQuery;
  final String selectedCountry;
  final String selectedState;
  final String selectedDistrict;
  final String selectedArea;
  final String selectedStatus;

  const MasjidLoadedState({
    required this.masjids,
    this.selectedMasjid,
    this.searchQuery = '',
    this.selectedCountry = 'All Country',
    this.selectedState = 'All State',
    this.selectedDistrict = 'All District',
    this.selectedArea = 'All Area',
    this.selectedStatus = 'All Status',
  });

  MasjidLoadedState copyWith({
    List<MasjidDetail>? masjids,
    MasjidDetail? selectedMasjid,
    String? searchQuery,
    String? selectedCountry,
    String? selectedState,
    String? selectedDistrict,
    String? selectedArea,
    String? selectedStatus,
  }) {
    return MasjidLoadedState(
      masjids: masjids ?? this.masjids,
      selectedMasjid: selectedMasjid ?? this.selectedMasjid,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedState: selectedState ?? this.selectedState,
      selectedDistrict: selectedDistrict ?? this.selectedDistrict,
      selectedArea: selectedArea ?? this.selectedArea,
      selectedStatus: selectedStatus ?? this.selectedStatus,
    );
  }

  @override
  List<Object?> get props => [
        masjids,
        selectedMasjid,
        searchQuery,
        selectedCountry,
        selectedState,
        selectedDistrict,
        selectedArea,
        selectedStatus,
      ];
}

class MasjidErrorState extends MasjidState {
  final String message;

  const MasjidErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
