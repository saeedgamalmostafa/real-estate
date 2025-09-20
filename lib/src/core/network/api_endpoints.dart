class ApiConstants {
  static const String players = 'players';

// auth
  static const String login = 'Auth/Account/Login';
  static const String register = 'Auth/Account/Register';

  static const String getCities = 'Lookup/Lookup/GetCities';

  static const String getRegions = 'Lookup/Lookup/GetRegions';
  static const String getDistricts = 'Lookup/Lookup/GetDistricts';
  static const String getDeedTypes = 'Lookup/Lookup/GetDeedTypes';
  static const String getEstates = 'Lookup/Lookup/GetEstateTypes';
  static const String getEntranceTypes = 'Lookup/Lookup/GetEntranceTypes';
  static const String getEstatesTypes = 'Lookup/Lookup/GetEStatTypeLookups';

  static const String getTerms = 'Lookup/Lookup/GetTermsAndConditions';

  static const String getSubscriptions =
      'Subscriptions/Subscriptions/GetSubscriptions';

  // real estate
  static const String addRealEstate = 'Systeam/Systeam/AddRealEState';
  static const String updateApartment = 'Systeam/Systeam/UpdateApartment';
  static const String getProperties = 'Systeam/Systeam/GetRealEstate';
  static const String getPropertyByLocation = 'Systeam/Systeam/IntAddRealEstate';

  // social media
  static const String getSocialMedia = 'Lookup/Lookup/GetSocialMedia';
}
