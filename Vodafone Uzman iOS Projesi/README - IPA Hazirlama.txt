VODAFONE UZMAN — iOS / IPA BULUT DERLEME PAKETİ
================================================

Bu ZIP gerçek bir Xcode iOS projesidir. Vodafone Uzman web arayüzü uygulamanın içine gömülmüştür ve WKWebView içinde çalışır. iPhone'un Dosyalar/Quick Look önizlemesini kullanmaz.

PROJE BİLGİLERİ
- Uygulama adı: Vodafone Uzman
- Xcode projesi: VodafoneUzman.xcodeproj
- Scheme: VodafoneUzman
- Varsayılan Bundle ID: com.eren.vodafoneuzman
- Minimum iOS: 15.0
- Ana web dosyası: VodafoneUzman/Resources/index.html
- Harici iOS kütüphanesi yoktur; CocoaPods/SPM gerekmez.

BULUT SERVİSİNDE YAPILACAKLAR
1) ZIP'i açın veya servis ZIP kabul ediyorsa proje olarak yükleyin.
2) Xcode projesi olarak VodafoneUzman.xcodeproj seçin.
3) Scheme: VodafoneUzman, Configuration: Release.
4) Apple Developer hesabınızı/sertifikanızı bulut servisine bağlayın.
5) Bundle ID'nin Apple Developer hesabınızda kayıtlı olduğundan emin olun. İsterseniz com.eren.vodafoneuzman değerini serviste/Xcode ayarlarında değiştirebilirsiniz.
6) Signing: Automatic kullanın ve Apple Team'inizi seçin.
7) Archive/IPA build başlatın.

TELEFONA DOĞRUDAN IPA KURMA
- Development/Ad Hoc IPA kullanıyorsanız cihaz UDID'sinin provisioning profile içinde bulunması gerekir.
- App Store Connect/TestFlight yolu cihaz UDID kaydı istemez ve genellikle daha kolaydır.

KOMUT SATIRI DESTEKLİ BULUT MAC
- APPLE_TEAM_ID değerini Apple Developer Team ID'niz yapın.
- Development IPA için:
    export APPLE_TEAM_ID=XXXXXXXXXX
    bash CloudBuild/build_ipa.sh
- App Store Connect arşivi için:
    export APPLE_TEAM_ID=XXXXXXXXXX
    export EXPORT_OPTIONS=CloudBuild/ExportOptions-AppStore.plist
    bash CloudBuild/build_ipa.sh

NOT
Apple'ın kod imzalama sistemi nedeniyle Apple Developer Team/sertifika/provisioning bilgisi ZIP'in içine gömülmemiştir. Bunlar sizin Apple hesabınız üzerinden bulut servisine bağlanmalıdır.
