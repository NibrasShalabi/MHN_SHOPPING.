/// All user-facing text lives here — single source of truth.
/// The app is Arabic-only by design (no localization/.arb files needed).
/// Change any text here and it updates everywhere it's used.
class AppStrings {
  AppStrings._();

  // ==================== عام / مشترك ====================
  static const String appName = 'MHN Shopping';
  static const String ok = 'حسناً';
  static const String cancel = 'إلغاء';
  static const String confirm = 'تأكيد';
  static const String save = 'حفظ';
  static const String edit = 'تعديل';
  static const String delete = 'حذف';
  static const String search = 'بحث';
  static const String searchCategoriesHint = 'ابحث عن قسمك';
  static const String loading = 'جاري التحميل...';
  static const String noInternetConnection = 'لا يوجد اتصال بالإنترنت';
  static const String somethingWentWrong = 'حدث خطأ، حاول لاحقاً';
  static const String noResultsFound = 'لا توجد نتائج';

  // ==================== Splash / Onboarding ====================
  static const String skip = 'تخطي';
  static const String next = 'التالي';
  static const String getStarted = 'ابدأ الآن';

  // ==================== تسجيل الدخول / التسجيل ====================
  static const String login = 'تسجيل الدخول';
  static const String signup = 'إنشاء حساب';
  static const String phoneNumber = 'رقم الهاتف';
  static const String secondaryPhoneNumber = 'رقم هاتف ثانٍ (اختياري)';
  static const String fullName = 'الاسم';
  static const String familyName = 'الكنية';
  static const String location = 'المكان';
  static const String governorate = 'المحافظة';
  static const String area = 'المنطقة';
  static const String gender = 'الجنس';
  static const String male = 'ذكر';
  static const String female = 'أنثى';
  static const String forgotPassword = 'نسيت كلمة المرور؟';
  static const String email = 'البريد الإلكتروني';
  static const String password = 'كلمة السر';
  static const String confirmPassword = 'تأكيد كلمة السر';
  static const String noAccountYet = 'ليس لديك حساب؟';
  static const String resetPasswordTitle = 'استعادة كلمة السر';
  static const String resetPasswordSubtitle =
      'أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة تعيين كلمة السر';
  static const String sendResetLink = 'إرسال رابط إعادة التعيين';
  static const String checkYourEmail = 'تحقق من بريدك الإلكتروني';
  static const String resetLinkSentTo = 'أرسلنا رابط إعادة تعيين كلمة السر إلى';
  static const String resetCheckSpam = 'إذا ما وصلك خلال دقائق، شوف مجلد البريد المزعج (Spam)';
  static const String backToLogin = 'رجوع لتسجيل الدخول';
  static const String selectGovernorate = 'اختر المحافظة';
  static const String selectGender = 'اختر الجنس';

  // ==================== رسائل التحقق ====================
  static const String fieldRequired = 'هذا الحقل مطلوب';
  static const String invalidEmail = 'صيغة البريد الإلكتروني غير صحيحة';
  static const String passwordTooShort = 'كلمة السر يجب أن تكون {min} أحرف على الأقل';
  static const String passwordsDoNotMatch = 'كلمتا السر غير متطابقتين';
  static const String invalidPhone = 'رقم الهاتف غير صحيح';
  static const String fillAllFields = 'الرجاء تعبئة كل الحقول';
  static const String enterYourEmail = 'أدخل بريدك الإلكتروني';

  // ==================== رسائل الأخطاء ====================
  static const String serverError = 'حدث خطأ بالسيرفر';
  static const String serverErrorRetry = 'حدث خطأ بالسيرفر، حاول لاحقاً';
  static const String checkYourConnection = 'تأكد من اتصالك بالإنترنت';
  static const String cacheError = 'حدث خطأ بالبيانات المحفوظة';
  static const String cacheErrorLocal = 'حدث خطأ بالبيانات المحفوظة محلياً';
  static const String noPermission = 'ليس لديك صلاحية للوصول لهذا المحتوى';
  static const String itemNotFound = 'العنصر المطلوب غير موجود';
  static const String actionAlreadyDone = 'تم تنفيذ هذه العملية مسبقاً';
  static const String unknownError = 'حدث خطأ غير متوقع';
  static const String actionNotAllowed = 'ما فيك تعمل هالشي هلأ — إذا بعتت من شوي، استنى قليلاً وجرّب';
  static const String tooManyAttempts = 'محاولات كتير، جرّب بعد شوي';
  static const String wrongCurrentPassword = 'كلمة السر الحالية غلط';
  static const String weakPassword = 'كلمة السر ضعيفة — 8 أحرف على الأقل';
  static const String signInAgain = 'سجّل دخولك من جديد وجرّب';
  static const String retry = 'إعادة المحاولة';

  // ==================== الرئيسية / الأقسام ====================
  static const String home = 'الرئيسية';
  static const String categories = 'الأقسام';
  static const String allProducts = 'كل المنتجات';
  static const String filters = 'الفلاتر';
  static const String filterAll = 'الكل';
  static const String newBadge = 'جديد';
  static const String currencySy = 'ل.س';
  static const String pointsUnit = 'نقطة';
  static const String pointsTotal = 'مجموع النقاط';
  static const String noPointsHistory = 'ما في حركات نقاط لسا';
  static String pointsBalance(int balance) => 'رصيدك: $balance نقطة';
  static const String paymentRejected = 'الدفع مرفوض';
  static const String resubmitPayment = 'إعادة إرسال الدفع';
  static const String resubmitPaymentHint = 'صحّح الدفع وابعته من جديد، ورح نتحقق منه';
  static const String paymentResent = 'تم إرسال الدفع، رح نتحقق منه قريباً';
  static const String pickNewReceipt = 'اختر إيصال جديد';
  static const String send = 'إرسال';
  static const String paymentUnavailable = 'الدفع غير متاح حالياً — تواصل معنا';
  static const String txidUsed = 'رقم المعاملة هذا مستخدم بطلب سابق';
  static const String txidInvalid = 'رقم المعاملة غير صالح';
  static const String itemsTotalLabel = 'المنتجات';
  static const String supplyShippingLabel = 'شحن التوريد';
  static String dealEnded(String name) => 'عرض "$name" انتهى — شيله من السلة';
  static String supplyShippingPerPiece(String amount) => '+ شحن توريد $amount للقطعة';
  static const String supplyShippingFree = 'شحن التوريد مجاني';
  static const String deliveryLabel = 'التوصيل';
  static const String deliveryOnReceipt = 'عند الاستلام';
  static const String attachReceipt = 'إرفاق صورة الوصل';
  static const String receiptAttached = 'تم إرفاق الوصل، اضغط للتغيير';
  static const String deliveryDetails = 'بيانات التوصيل';
  static const String deliveryAddress = 'العنوان بالتفصيل';
  static const String deliveryAddressHint = 'المنطقة، الشارع، أقرب نقطة دالة';
  static const String deliveryPhone = 'رقم الهاتف للتواصل';
  static const String deliveryConfirmData = 'تأكدت إن الاسم والرقم والعنوان صحيحين. الطلب لا يُرجع ولا يُبدّل بعد الدفع.';
  static const String deliveryConfirmQadmous = 'الشحن عن طريق القدموس. رسوم الشحن بتدفعها للقدموس لما تستلم طلبك.';
  static const String deliveryContinue = 'تأكيد وإرسال الطلب';
  static const String deliveryIncomplete = 'عبّي المحافظة والعنوان ورقم صحيح';
  static const String amountDue = 'المطلوب دفعه';
  static const String pointsOnlyCheckout = 'طلبك من متجر النفاط — بيندفع بالنقاط، ما في دفع إضافي';

  // شعار التطبيق (سطرين)
  static const String logoLine1 = 'MHN';
  static const String logoLine2 = 'Shopping';

  // ==================== المنتج ====================
  static const String addToCart = 'أضف إلى السلة';
  static const String productDescription = 'الوصف';
  static const String ingredients = 'المكونات';
  static const String benefits = 'الفوائد';
  static const String usageInstructions = 'طريقة الاستخدام';
  static const String programAbout = 'من نحن؟';
  static const String programHowItWorks = 'كيف نعمل؟';
  static const String programNotes = 'ملاحظات هامة';
  static const String programViaWhatsapp = 'متابعة عبر واتساب';
  static const String programAgree = 'قرأت الملاحظات وأوافق عليها';
  static const String programContinue = 'متابعة لتعبئة البيانات';
  static const String programFormStep = 'الخطوة 2 من 2: بياناتك';
  static const String programAboutLink = 'عن البرنامج';
  static const String programPayTitle = 'تأكيد الدفع';
  static const String programPayHint = 'حوّلي المبلغ بشام كاش على الكود، واكتبي رقم العملية. التواصل مع المختصة بينفتح بعد ما نأكّد الدفع.';
  static const String programPaySend = 'إرسال رقم العملية';
  static const String programPayWaiting = 'عم نتحقق من الدفع';
  static const String programPayWaitingBody = 'استلمنا رقم العملية. أول ما نأكّد الدفع بيوصلك إشعار، وبينفتح زر التواصل مع المختصة هون.';
  static const String programNewRequest = 'تقديم طلب جديد';
  static const String warnings = 'تحذيرات';
  static const String healthDisclaimer =
      'المعلومات المعروضة مأخوذة من الشركة المصنّعة وللاطلاع فقط، ولا تغني عن استشارة الطبيب أو الصيدلي. يُرجى قراءة العبوة قبل الاستخدام.';
  static const String quantity = 'الكمية';
  static const String size = 'المقاس';
  static const String color = 'اللون';
  static const String cartFull = 'السلة فيها 20 قطعة — كمّل الطلب أو فضّي منها لتضيف غيرها';
  static const String cartNoStock = 'وصلت لكل الكمية المتوفرة من هالمنتج';
  static String pickVariant(String name) => 'اختار المقاس واللون لـ "$name" من صفحة المنتج';
  static String cartOrderTooBig(int max) => 'الطلب الواحد ما بيزيد عن $max قطعة';
  static const String sizeGuide = 'دليل المقاسات';
  static const String sizeGuideNote = 'القياسات تقريبية وقد تختلف قليلاً بين القطع.';
  static const String selectSize = 'اختاري المقاس';
  static const String selectColor = 'اختاري اللون';
  static const String price = 'السعر';
  static const String outOfStock = 'غير متوفر حالياً';
  static const String inStock = 'متوفر';
  static String lowStockCount(int count) => 'باقي $count فقط';

  // ==================== السلة ====================
  static const String cart = 'السلة';
  static const String emptyCart = 'سلتك فارغة';
  static const String emptyCartSubtitle = 'أضف منتجاتك لتظهر هنا';
  static const String shipping = 'التوصيل والشحن';
  static const String shippingNote = 'يُحدَّد حسب المنطقة عند التواصل';
  static const String total = 'الإجمالي';

  // مشاركة السلة
  static const String shareCart = 'مشاركة السلة';
  static const String sharedCartTitle = 'سلة مشتركة';
  static const String sharedCartIntro =
      'هذه سلة شاركها معك شخص آخر. أضيفي ما يعجبك إلى سلتك.';
  static const String saveWholeCart = 'حفظ السلة كاملة';
  static const String saveItem = 'حفظ';
  static const String itemSaved = 'تمت الإضافة إلى سلتك';
  static const String cartSaved = 'تم حفظ السلة كاملة';
  static const String sharedCartExpired = 'انتهت صلاحية هذه السلة';
  static const String cartShareMessage = 'شاهد سلّتي على تطبيق MHN:';
  static const String proceedToCheckout = 'إرسال الطلب عبر واتساب';
  static const String whatsappOrderHeader = 'طلب جديد من تطبيق MHN:';
  // TODO(logic-phase): move to remote config so it can change without a release.
  static const String adminWhatsappNumber = '000000000';
  static const String addedToCart = 'تمت الإضافة إلى السلة';
  static const String cartTermsLabel =
      'أوافق على أنه يجب دفع قيمة الطلب حتى يتم تثبيته';
  static const String cartTermsRequired = 'يجب الموافقة على الشرط أولاً';
  static const String sendingToWhatsapp = 'جارٍ إرسال الطلب عبر واتساب...';
  static const String clearCart = 'إفراغ السلة';
  static const String clearCartConfirm = 'سيتم إفراغ كامل السلة، هل أنت متأكد؟';
  static const String cartCleared = 'تم إفراغ السلة';

  // ==================== الطلب ====================
  static const String checkout = 'إتمام الطلب';
  static const String termsAndConditions = 'الشروط والأحكام';
  static const String agreeToTerms = 'أوافق على الشروط والأحكام';
  static const String placeOrder = 'إرسال الطلب';
  static const String cashPayment = 'الدفع نقداً';
  static const String transferPayment = 'تحويل';
  static const String orderPlacedSuccessfully = 'تم إرسال طلبك بنجاح';

  // ==================== متابعة الطلب ====================
  static const String orderTracking = 'متابعة الطلب';
  static const String orderStatusPending = 'قيد الانتظار';
  static const String orderStatusConfirmed = 'تم التأكيد';
  static const String orderStatusPreparing = 'قيد التحضير';
  static const String orderStatusOutForDelivery = 'في الطريق إليك';
  static const String orderStatusDelivered = 'تم التسليم';
  static const String orderStatusDelayed = 'مؤجّل';
  static const String orderStatusCancelled = 'ملغى';
  static const String expectedDelivery = 'الوقت المتوقع للتسليم';
  static const String noOrdersYet = 'لا يوجد طلبات بعد';
  static const String noOrdersYetSubtitle = 'ابدأ التسوّق وستظهر طلباتك هنا';
  static const String orderPlacedAt = 'وقت الطلب';
  static const String orderDetailsTitle = 'تفاصيل الطلب';
  static const String updateAvailableTitle = 'في نسخة جديدة من التطبيق';
  static const String updateRequiredTitle = 'لازم تحدّث التطبيق لتكمّل';
  static String updateVersion(String name) => 'النسخة $name';
  static const String updateNow = 'حدّث هلأ';
  static const String updateLater = 'لاحقاً';
  static const String orderItems = 'المنتجات المطلوبة';
  static const String orderPayment = 'الدفع';
  static const String orderDeliveryTo = 'عنوان التوصيل';
  static const String orderTxid = 'رقم المعاملة';
  static const String orderNotFound = 'ما لقينا هالطلب — يمكن أقدم من 25 يوم';
  static const String paymentPending = 'قيد التحقق';
  static const String paymentVerified = 'تم التحقق';
  static const String paymentRejectedShort = 'مرفوض';
  static const String orderElapsed = 'مدة الطلب';
  static const String currentOrders = 'الطلبات الحالية';
  static const String pastOrders = 'الطلبات السابقة';
  static const String adminMessages = 'رسائل الإدارة';
  static const String tapToDismiss = 'اضغط على الرسالة لإخفائها';
  static const String orderDelayedNote = 'طلبك مؤجّل مؤقتاً، سنتواصل معك قريباً.';
  static const String orderCancelledNote =
      'نعتذر، تم إلغاء الطلب. سيتم التواصل معك خلال 24 ساعة لإعادة المبلغ المدفوع.';
  static const String days = 'يوم';
  static const String hours = 'ساعة';
  static const String minutes = 'دقيقة';

  // ==================== الولاء ====================
  static const String loyaltyPoints = 'نقاطك';
  static String notEnoughPointsDetail(int required, int balance) =>
      'رصيد نقاطك غير كافٍ — المطلوب $required نقطة ورصيدك $balance';
  static const String loyaltyIntro = 'اجمع النقاط مع كل تفاعل واستبدلها بمنتجات من قسم النقاط';
  static const String loyaltyHowToEarn = 'كيف تربح النقاط؟';
  static const String loyaltyEarnPurchase = 'عند إتمام طلب';
  static const String loyaltyEarnRating = 'عند تقييم التطبيق (مرة واحدة)';
  static const String loyaltyEarnSuggestion = 'عند اقتراح منتج تتم إضافته';
  static const String loyaltyStore = 'قسم النقاط';
  static const String redeemPoints = 'استبدال بالنقاط';
  static const String pointsHistory = 'سجل النقاط';

  // ==================== الرياضة / Fitness ====================
  static const String fitness = 'الرياضة واللياقة';
  static const String bodyManagement = 'إدارة الجسم';
  static const String yoga = 'يوجا';
  static const String pilates = 'بيلاتس';
  static const String nutrition = 'التغذية';
  static const String weightLossMeds = 'أدوية التنحيف';
  static const String height = 'الطول';
  static const String weight = 'الوزن';
  static const String age = 'العمر';
  static const String chronicDiseases = 'الأمراض المزمنة';
  static const String hereditaryDiseases = 'الأمراض الوراثية';
  static const String contactCoach = 'تواصلي مع الكوتش';
  static const String fitnessIntro =
      'قسم مخصّص لكِ — تمارين وبرامج تُصمَّم على يد مختصين حسب حالتك.';
  static const String fitnessDisclaimer =
      'هذه المعلومات تُرسل إلى مختص بشري لمراجعتها. التطبيق لا يقدّم تشخيصاً طبياً ولا يصف علاجاً، ولا يغني عن استشارة طبيبك.';
  static const String formSubmitted = 'تم إرسال بياناتك';
  static const String formSubmittedBody =
      'استلمنا بياناتك، وسيتواصل معك المختص قريباً.';
  static const String sendData = 'إرسال البيانات';
  static const String optionalField = 'اختياري';
  static const String yes = 'نعم';
  static const String notSignedIn = 'سجّل دخولك أولاً';
  static const String consultSpecialist = 'استشيري المختصة';
  static const String consultOnlyNote = 'هالمنتج بيتطلب بعد استشارة المختصة';
  static const String contactUnavailable = 'رقم التواصل غير متوفر حالياً';
  static const String orderFromSupplier = 'اطلب من المورد على واتساب';
  static const String supplierWhatsapp = 'واتساب';
  static const String supplierMap = 'الموقع';
  static String soldBy(String supplier) => 'المنتج من متجر $supplier — الطلب والتوصيل عن طريقه مباشرة';
  static String supplierOrderText(String product) => 'مرحبا، شفت عندكم على تطبيق MHN: $product — متوفر؟';
  static String supplierOnlyItem(String name) => '"$name" بينطلب من المورد مباشرة — شيله من السلة';
  static String consultOnlyItem(String name) => '"$name" بيتطلب عن طريق المختصة — شيله من السلة';
  static String consultAbout(String product) => 'مرحبا، بدي استشارة بخصوص: $product';
  static const String messageTypeFitness = 'اللياقة';
  static const String no = 'لا';
  static const String medsDisclaimer =
      'المنتجات المعروضة للاطلاع فقط. لا تبدئي أي منتج قبل استشارة طبيبك، والتواصل مع الإدارة للاستفسار عن التوفر.';
  static const String contactAdminAboutProduct = 'استفسري عن المنتج';
  static const String contactAdmin = 'تواصل مع الإدارة';
  static const String supplements = 'مستحضرات ومستلزمات';
  static const String fitnessBannerTitle = 'الرياضة واللياقة';
  static const String fitnessBannerBody = 'برامج وتغذية بإشراف مختصين';
  static const String discoverSection = 'اكتشفي القسم';
  static const String fitnessBannerTag = 'خاص بالسيدات';
  static const String sportsEquipment = 'مستلزمات رياضية';
  static const String programSubmit = 'إرسال البيانات';
  static const String programSubmitted = 'تم استلام بياناتك';

  // ==================== Suppliers ====================
  static const String suppliers = 'الموردون';
  static const String suppliersBannerTitle = 'موردونا';
  static const String suppliersBannerBody = 'تسوّق من متاجر موثوقة  ';
  static const String suppliersBannerTag = 'متاجر معتمدة';
  static const String browseSuppliers = 'تصفّح الموردين';

  /// Why the health questions are asked — shown above every program form.

  static const String contactCoachTitle = 'تواصل مع الكوتش';
  static const String contactCoachBody =
      'تواصل مع الكوتش ليتم تخصيص برنامج خاص لك ولصحتك مصمم خصيصاً لك.';
  static const String openWhatsapp = 'فتح واتساب';

  /// Supplements are informational only — nothing here can be ordered
  /// without the specialist.
  static const String supplementsNotice =
      'تُعرض هذه المستحضرات للاطّلاع فقط، ولا يمكن طلبها إلا بعد تحديدها من المختص.';
  static const String askSpecialist = 'استشر المختص';
  // TODO(logic-phase): placeholder, same as adminWhatsappNumber — replace
  // with the real number (remote config) before launch.

  static const String requiredField = 'مطلوب';


  // ==================== اقتراح منتج ====================
  static const String suggestProduct = 'أضف منتجك';
  static const String productName = 'اسم المنتج';
  static const String productLink = 'رابط المنتج';
  static const String submitSuggestion = 'إرسال الاقتراح';
  static const String suggestionThankYouApproved = 'شكراً لتعاونك، تم توفير المنتج، اطّلع عليه';
  static const String suggestionThankYouRejected =
      'شكراً لتعاونك، لكن لا نستطيع توفير المنتج حالياً. لتفاصيل أكثر تواصل مع الدعم';
  static const String suggestProductIntro =
      'لم تجد ما تبحث عنه؟ اقترح المنتج وسنراجعه ونوفّره إن أمكن.';
  static const String suggestProductHint = 'مثال: سيروم فيتامين سي';
  static const String productLinkHint = 'https://...';
  static const String suggestionSent = 'تم إرسال اقتراحك، سنراجعه قريباً';
  static const String suggestionTermsTitle = 'قبل الإرسال';

  /// بنود قسم الاقتراحات — أضف أو عدّل بحرية، الصفحة تعرضها تلقائياً.
  static const List<String> suggestionTerms = [
    'المنتج المقترح يخضع للمراجعة قبل إضافته، وقد لا نتمكن من توفيره.',
    'يجب أن يكون الرابط لصفحة المنتج مباشرة من موقع موثوق.',
    'لا يُسمح باقتراح منتجات مخالفة للقوانين أو غير مناسبة.',
    'سنعلمك بالنتيجة عبر قسم متابعة الطلب.',
  ];

  // رسائل التحقق من الرابط
  static const String linkMustBeHttps = 'يجب أن يبدأ الرابط بـ https';
  static const String invalidLink = 'الرابط غير صحيح';
  static const String linkTooLong = 'الرابط طويل جداً';
  static const String nameTooLong = 'الاسم طويل جداً';
  static const String invalidNumber = 'أدخلي رقماً صحيحاً';
  static const String valueTooSmall = 'القيمة أصغر من المسموح';
  static const String valueTooLarge = 'القيمة أكبر من المسموح';

  // ==================== الدعم / التقييم ====================
  static const String support = 'الدعم';
  static const String feedback = 'اقتراحاتكم';
  static const String sendFeedback = 'إرسال';
  static const String rateApp = 'قيّم التطبيق';
  static const String menu = 'القائمة';

  // ==================== الدعم ====================
  static const String supportIntro =
      'أخبرنا بما يشغلك — شكوى، اقتراح، أو مشكلة تقنية. نقرأ كل رسالة.';
  static const String supportTopic = 'نوع الرسالة';
  static const String topicComplaint = 'شكوى';
  static const String topicSuggestion = 'اقتراح';
  static const String topicBug = 'مشكلة تقنية';
  static const String topicOther = 'أخرى';
  static const String supportMessage = 'رسالتك';
  static const String supportMessageHint = 'اكتبي التفاصيل هنا...';
  static const String supportSend = 'إرسال';
  static const String supportSent = 'وصلتنا رسالتك، شكراً لك';
  static const String messageTooShort = 'الرسالة قصيرة جداً';

  // ==================== تقييم التطبيق ====================
  static const String rateAppIntro = 'كم تقيّمين تجربتك مع التطبيق؟';
  static const String rateAppReward = 'احصلي على نقاط ولاء مقابل تقييمك';
  static const String rateAppComment = 'ملاحظاتك (اختياري)';
  static const String rateAppSubmit = 'إرسال التقييم';
  static const String rateAppThanks = 'شكراً لتقييمك';
  static const String rateAppOnce = 'فيك تقيّم مرة بالشهر — وكل تقييم إلو نقاط';
  static const String selectRating = 'اختاري عدد النجوم';

  // ==================== متجر الولاء ====================
  static const String loyaltyStoreIntro = 'استبدلي نقاطك بمنتجات مختارة.';
  static const String yourPoints = 'رصيدك';
  static const String redeem = 'استبدال';
  static const String notEnoughPoints = 'نقاطك غير كافية';
  static const String redeemConfirm = 'سيتم خصم النقاط من رصيدك، هل أنت متأكدة؟';
  static const String redeemed = 'تم الاستبدال بنجاح';
  static String nextRatingOn(String date) => 'شكراً لتقييمك! فيك تقيّم مرة تانية بـ $date';

  // ==================== الدعم ====================
  static const String supportTypeComplaint = 'شكوى';
  static const String supportTypeSuggestion = 'اقتراح';
  static const String supportTypeBug = 'مشكلة تقنية';
  static const String supportTypeOther = 'أخرى';
  static const String supportTypeLabel = 'نوع الرسالة';
  static const String supportMessageLabel = 'رسالتك';

  // ==================== التقييم والمراجعات ====================
  static const String yourRating = 'تقييمك';
  static const String reviewOptional = 'أضيفي تعليقاً (اختياري)';
  static const String submitRating = 'إرسال التقييم';
  static const String today = 'اليوم';
  static String daysAgo(int n) => n == 1 ? 'مبارح' : n == 2 ? 'قبل يومين' : 'قبل $n ${n <= 10 ? 'أيام' : 'يوم'}';
  static String monthsAgo(int n) => n == 1 ? 'قبل شهر' : n == 2 ? 'قبل شهرين' : 'قبل $n ${n <= 10 ? 'أشهر' : 'شهر'}';
  static const String reviewNoComment = 'قيّم التطبيق بدون تعليق';
  static const String ratingSubmitted = 'شكراً لتقييمك';
  static const String customerReviews = 'آراء العملاء';
  static const String noReviewsYet = 'لا توجد مراجعات بعد';

  // ==================== من نحن ====================
  // TODO(content): كل النصوص هنا مؤقتة — تُستبدل بالمحتوى الحقيقي لاحقاً.
  static const String aboutUs = 'من نحن';
  static const String aboutHeadline = 'نُقدّم لك الأفضل';
  static const String aboutTagline =
      'شركة متخصصة ب استيراد و تسويق كل ما يلزم العائلة وأفرادها .';

  static const String ourMission = 'رسالتنا';
  static const String ourMissionBody =
      'أن ندخل بيوت السورين بمنتجات أنيقة ومبتكرة ترتب لهم حياتهم و تُسهل عليهم مَهامهم اليومية وتُضفي رونقاً وبريقاً على اسلوب حياتهم العصرية.';

  static const String ourVision = 'رؤيتنا';
  static const String ourVisionBody =
      'الإرتقاء بكم لحياة سهلة وجميلة وعصرية تناسب أذواق الجميع .';

  static const String ourGoal = 'هدفنا';
  static const String ourGoalBody =
      'التطور و الإنجاز ليس حكراً على أحد ... نريد ان نصل بكم الى ارقى الأفكار و الأماكن التي تطلق العنان لإبداعاتكم , بتزويدكم بكل ما يلزم لخلق حس الإلهام و الأبتكار لديكم.';

  static const String ourSlogan = 'شعارنا';
  static const String ourSloganBody = 'رتب حياتك .... وإرتقي بأفكارك.';

  static const String productsSource = 'مصدر بضائعنا';
  static const String productsSourceBody =
      'نتعامل مع موردين معتمدين ووكلاء رسميين، داخل سوريا و خارج سوريا مثل: "Shein" , "Temu" , "Alibaba" , "iHerb" , "Amazon" . نتحقق من مصدر كل شحنة نرسلها لك ';

  static const String contactUs = 'تواصل معنا';
  static const String contactUsBody = 'هل لديك سؤال؟ فريق الدعم جاهز لمساعدتك.';



  // ==================== الدفع ====================
  static const String paymentMethod = 'طريقة الدفع';
  static const String shamCash = 'Sham Cash';
  static const String shamCashDesc = 'ادفع عبر محفظة Sham Cash';
  static const String shamCashPending = 'سيتم توفير QR بعد التكامل مع Sham Cash';
  static const String walletNumber = 'رقم المحفظة';
  static const String copy = 'نسخ';
  static const String copied = 'تم النسخ';
  static const String orderSummary = 'ملخص الطلب';
  static const String sendExactAmount = 'أرسل المبلغ بالضبط على الشبكة المحددة، ثم أدخل رقم العملية.';
  static const String txid = 'رقم العملية (TXID)';
  static const String txidHint = 'الصق رقم العملية هنا';


  // ==================== تحويل العملة ====================
  static const String currencyConverter = 'تحويل العملة';
  static const String exchangeRate = 'سعر الصرف';
  static const String usdLabel = 'دولار';
  static const String resultInUsd = 'بالدولار';
  static String resultIn(String currency) => 'بـ$currency';
  static String convertFromTo(String from, String to) => 'من $from إلى $to';
  static const String swapDirection = 'عكس الاتجاه';
  static const String shopRate = 'سعر المتجر';
  static String shopRateUpdated(String date) => 'سعر المتجر · آخر تحديث $date';
  static const String ownRate = 'سعرك الخاص، محفوظ على جهازك';
  static const String ownRateHint = 'بينحفظ على جهازك بدل سعر المتجر';
  static const String useShopRate = 'سعر المتجر';
  static const String editRate = 'تعديل';
  static const String enterRate = 'أدخل السعر';
  static const String noRateYet = 'ما في سعر صرف لهالعملة بعد';
  static const String cartHasUnavailableItems = 'في منتجات غير متوفرة';
  static const String removeUnavailableToCheckout = 'احذف المنتجات الغير متوفرة للمتابعة';
  static const String priceUpdated = 'تم تحديث السعر';

  // ==================== شرار ونار ====================
  static const String dealsTitle = 'نار وشرار';
  static const String dealsSubtitle = 'عروض حارقة لمدة 24 ساعة فقط ';
  static const String dealsButton = 'شوف العروض';
  static const String dealsBannerTag = 'لوقت محدود';
  static const String dealsEmpty = 'ما في عروض هلأ';
  static const String dealsEmptySub = 'رح تنزل قريباً!';
  static const String dealsSaving = 'توفير';
  static const String dealsNewBadge = 'جديد';
  static String dealsCount(int n) => n == 1 ? 'عرض ناري شغّال' : '$n عروض نارية شغّالة';

  // ==================== الإشعارات ====================
  static const String notifications = 'الإشعارات';
  static const String noNotifications = 'لا يوجد إشعارات';
  static const String orderConfirmed = 'تم الطلب';
  static const String orderNumber = 'رقم الطلب';
  static const String orderConfirmationNote =
      'تم استلام طلبك بنجاح. سيتم مراجعة الدفع والتواصل معك قريباً.';
  static const String trackOrder = 'تتبع الطلب';
  static const String continueShopping = 'متابعة التسوق';
  static const String uploadReceipt = 'ارفع إيصال شام كاش';
  // Messages
  static const String messagesTitle = 'الرسائل';
  static const String noMessages = 'لا توجد رسائل';
  static const String noMessagesSubtitle = 'ستظهر هنا رسائل الدعم والإشعارات';
  static const String messageDismiss = 'تم';
  static const String messageTypeSupport = 'رد الدعم';
  static const String messageTypeOrder = 'تحديث الطلب';
  static const String messageBroadcast = 'إشعار عام';
  static const String messageTypeSuggestion = 'اقتراح منتج';

  // Account
  static const String myAccount = 'حسابي';
  static const String profileDetails = 'معلوماتي';
  static const String profileEditRule = 'فيك تعدّل معلوماتك مرة كل 7 أيام.';
  static String profileEditTooSoon(DateTime next) =>
      'عدّلت معلوماتك مؤخراً — التعديل الجاي متاح بتاريخ ${next.year}/${next.month}/${next.day}.';
  static const String profileSaved = 'تم حفظ معلوماتك';
  static const String saveChanges = 'حفظ التعديلات';
  static const String changePassword = 'تغيير كلمة السر';
  static const String currentPassword = 'كلمة السر الحالية';
  static const String newPassword = 'كلمة السر الجديدة';
  static const String confirmNewPassword = 'تأكيد كلمة السر الجديدة';
  static const String samePassword = 'كلمة السر الجديدة لازم تختلف عن الحالية';
  static const String passwordChanged = 'تم تغيير كلمة السر';
  static const String logout = 'تسجيل الخروج';
  static const String tooSoonRetry = 'استنّى شوي قبل ما تبعت طلب جديد.';

  // Connectivity & version
  static const String offline = 'ما في اتصال بالإنترنت';
  static String appVersion(String version, String build) => 'الإصدار $version ($build)';

  // Web header & footer
  static const String more = 'المزيد';
  static const String footerAbout = 'متجرك الموثوق للتسوق أونلاين في سوريا — منتجات مختارة، أسعار بالدولار، وتوصيل لكل المحافظات.';
  static const String footerLinks = 'روابط';
  static const String footerHelp = 'المساعدة';
  static String footerRights(int year) => '© $year MHN Shopping — جميع الحقوق محفوظة';
  static const String browseStore = 'تصفّح المتجر';
  static const String shamCashScan = 'امسحي الباركود من تطبيق شام كاش، أو انسخي الرقم';
  static const String shamCashSaveQr = 'حفظ الباركود';
  static const String receiptTooLarge = 'صورة الإيصال كبيرة — ابعت لقطة شاشة (screenshot) بدلها';
  static const String uploadUnavailable = 'ما قدرنا نرفع صورة الإيصال حالياً. جرّب بعد شوي أو تواصل معنا.';
  static const String uploadCanceled = 'انلغى رفع الصورة.';
  static const String shamCashTxid = 'رقم عملية شام كاش';
  static const String shamCashTxidHint = 'الرقم يلي بيطلع بإشعار التحويل';
}