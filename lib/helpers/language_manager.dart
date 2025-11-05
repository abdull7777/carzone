import 'dart:ui';

class LanguageManager {
  LanguageManager._();
 static LanguageManager? _languageManager;
  static LanguageManager get getInstance{
    if(_languageManager==null)
      _languageManager=LanguageManager._();
    return _languageManager!;
  }
  Locale arLocle=Locale('ar');
  Locale enLocle=Locale('en');
  static late Locale selectedLocale;
 static Locale get geLocale=>selectedLocale;

  changeLocale(String language){
   return selectedLocale=language=='ar'?arLocle:enLocle;
  }

}