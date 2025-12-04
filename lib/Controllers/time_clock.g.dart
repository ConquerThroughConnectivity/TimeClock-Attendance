// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_clock.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getClockHash() => r'6ca7e8506bc1b618e356b9724aa18a8a92a04e5a';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$GetClock
    extends BuildlessAutoDisposeAsyncNotifier<List<UserClockInOut>> {
  late final String id;

  FutureOr<List<UserClockInOut>> build(String id);
}

/// See also [GetClock].
@ProviderFor(GetClock)
const getClockProvider = GetClockFamily();

/// See also [GetClock].
class GetClockFamily extends Family<AsyncValue<List<UserClockInOut>>> {
  /// See also [GetClock].
  const GetClockFamily();

  /// See also [GetClock].
  GetClockProvider call(String id) {
    return GetClockProvider(id);
  }

  @override
  GetClockProvider getProviderOverride(covariant GetClockProvider provider) {
    return call(provider.id);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'getClockProvider';
}

/// See also [GetClock].
class GetClockProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<GetClock, List<UserClockInOut>> {
  /// See also [GetClock].
  GetClockProvider(String id)
    : this._internal(
        () => GetClock()..id = id,
        from: getClockProvider,
        name: r'getClockProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$getClockHash,
        dependencies: GetClockFamily._dependencies,
        allTransitiveDependencies: GetClockFamily._allTransitiveDependencies,
        id: id,
      );

  GetClockProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final String id;

  @override
  FutureOr<List<UserClockInOut>> runNotifierBuild(covariant GetClock notifier) {
    return notifier.build(id);
  }

  @override
  Override overrideWith(GetClock Function() create) {
    return ProviderOverride(
      origin: this,
      override: GetClockProvider._internal(
        () => create()..id = id,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<GetClock, List<UserClockInOut>>
  createElement() {
    return _GetClockProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetClockProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetClockRef on AutoDisposeAsyncNotifierProviderRef<List<UserClockInOut>> {
  /// The parameter `id` of this provider.
  String get id;
}

class _GetClockProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<GetClock, List<UserClockInOut>>
    with GetClockRef {
  _GetClockProviderElement(super.provider);

  @override
  String get id => (origin as GetClockProvider).id;
}

String _$clockinHash() => r'de7295391909f2db6470f676bfd15b2ec2ad19fc';

abstract class _$Clockin
    extends BuildlessAutoDisposeAsyncNotifier<UserClockInOut> {
  late final String userID;
  late final String time_in;
  late final String time_in_location;
  late final String time_in_description;
  late final String date;

  FutureOr<UserClockInOut> build(
    String userID,
    String time_in,
    String time_in_location,
    String time_in_description,
    String date,
  );
}

/// See also [Clockin].
@ProviderFor(Clockin)
const clockinProvider = ClockinFamily();

/// See also [Clockin].
class ClockinFamily extends Family<AsyncValue<UserClockInOut>> {
  /// See also [Clockin].
  const ClockinFamily();

  /// See also [Clockin].
  ClockinProvider call(
    String userID,
    String time_in,
    String time_in_location,
    String time_in_description,
    String date,
  ) {
    return ClockinProvider(
      userID,
      time_in,
      time_in_location,
      time_in_description,
      date,
    );
  }

  @override
  ClockinProvider getProviderOverride(covariant ClockinProvider provider) {
    return call(
      provider.userID,
      provider.time_in,
      provider.time_in_location,
      provider.time_in_description,
      provider.date,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'clockinProvider';
}

/// See also [Clockin].
class ClockinProvider
    extends AutoDisposeAsyncNotifierProviderImpl<Clockin, UserClockInOut> {
  /// See also [Clockin].
  ClockinProvider(
    String userID,
    String time_in,
    String time_in_location,
    String time_in_description,
    String date,
  ) : this._internal(
        () =>
            Clockin()
              ..userID = userID
              ..time_in = time_in
              ..time_in_location = time_in_location
              ..time_in_description = time_in_description
              ..date = date,
        from: clockinProvider,
        name: r'clockinProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$clockinHash,
        dependencies: ClockinFamily._dependencies,
        allTransitiveDependencies: ClockinFamily._allTransitiveDependencies,
        userID: userID,
        time_in: time_in,
        time_in_location: time_in_location,
        time_in_description: time_in_description,
        date: date,
      );

  ClockinProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userID,
    required this.time_in,
    required this.time_in_location,
    required this.time_in_description,
    required this.date,
  }) : super.internal();

  final String userID;
  final String time_in;
  final String time_in_location;
  final String time_in_description;
  final String date;

  @override
  FutureOr<UserClockInOut> runNotifierBuild(covariant Clockin notifier) {
    return notifier.build(
      userID,
      time_in,
      time_in_location,
      time_in_description,
      date,
    );
  }

  @override
  Override overrideWith(Clockin Function() create) {
    return ProviderOverride(
      origin: this,
      override: ClockinProvider._internal(
        () =>
            create()
              ..userID = userID
              ..time_in = time_in
              ..time_in_location = time_in_location
              ..time_in_description = time_in_description
              ..date = date,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userID: userID,
        time_in: time_in,
        time_in_location: time_in_location,
        time_in_description: time_in_description,
        date: date,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<Clockin, UserClockInOut>
  createElement() {
    return _ClockinProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ClockinProvider &&
        other.userID == userID &&
        other.time_in == time_in &&
        other.time_in_location == time_in_location &&
        other.time_in_description == time_in_description &&
        other.date == date;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userID.hashCode);
    hash = _SystemHash.combine(hash, time_in.hashCode);
    hash = _SystemHash.combine(hash, time_in_location.hashCode);
    hash = _SystemHash.combine(hash, time_in_description.hashCode);
    hash = _SystemHash.combine(hash, date.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ClockinRef on AutoDisposeAsyncNotifierProviderRef<UserClockInOut> {
  /// The parameter `userID` of this provider.
  String get userID;

  /// The parameter `time_in` of this provider.
  String get time_in;

  /// The parameter `time_in_location` of this provider.
  String get time_in_location;

  /// The parameter `time_in_description` of this provider.
  String get time_in_description;

  /// The parameter `date` of this provider.
  String get date;
}

class _ClockinProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<Clockin, UserClockInOut>
    with ClockinRef {
  _ClockinProviderElement(super.provider);

  @override
  String get userID => (origin as ClockinProvider).userID;
  @override
  String get time_in => (origin as ClockinProvider).time_in;
  @override
  String get time_in_location => (origin as ClockinProvider).time_in_location;
  @override
  String get time_in_description =>
      (origin as ClockinProvider).time_in_description;
  @override
  String get date => (origin as ClockinProvider).date;
}

String _$registerHash() => r'1bd4ee25ca4030d7c501a587790e6de4f9587659';

abstract class _$Register extends BuildlessAutoDisposeAsyncNotifier<Response> {
  late final String username;
  late final String email;
  late final String password;
  late final String date_joined;
  late final String fullname;
  late final String job_title;
  late final String bio;
  late final BuildContext context;

  FutureOr<Response> build(
    String username,
    String email,
    String password,
    String date_joined,
    String fullname,
    String job_title,
    String bio,
    BuildContext context,
  );
}

/// See also [Register].
@ProviderFor(Register)
const registerProvider = RegisterFamily();

/// See also [Register].
class RegisterFamily extends Family<AsyncValue<Response>> {
  /// See also [Register].
  const RegisterFamily();

  /// See also [Register].
  RegisterProvider call(
    String username,
    String email,
    String password,
    String date_joined,
    String fullname,
    String job_title,
    String bio,
    BuildContext context,
  ) {
    return RegisterProvider(
      username,
      email,
      password,
      date_joined,
      fullname,
      job_title,
      bio,
      context,
    );
  }

  @override
  RegisterProvider getProviderOverride(covariant RegisterProvider provider) {
    return call(
      provider.username,
      provider.email,
      provider.password,
      provider.date_joined,
      provider.fullname,
      provider.job_title,
      provider.bio,
      provider.context,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'registerProvider';
}

/// See also [Register].
class RegisterProvider
    extends AutoDisposeAsyncNotifierProviderImpl<Register, Response> {
  /// See also [Register].
  RegisterProvider(
    String username,
    String email,
    String password,
    String date_joined,
    String fullname,
    String job_title,
    String bio,
    BuildContext context,
  ) : this._internal(
        () =>
            Register()
              ..username = username
              ..email = email
              ..password = password
              ..date_joined = date_joined
              ..fullname = fullname
              ..job_title = job_title
              ..bio = bio
              ..context = context,
        from: registerProvider,
        name: r'registerProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$registerHash,
        dependencies: RegisterFamily._dependencies,
        allTransitiveDependencies: RegisterFamily._allTransitiveDependencies,
        username: username,
        email: email,
        password: password,
        date_joined: date_joined,
        fullname: fullname,
        job_title: job_title,
        bio: bio,
        context: context,
      );

  RegisterProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.username,
    required this.email,
    required this.password,
    required this.date_joined,
    required this.fullname,
    required this.job_title,
    required this.bio,
    required this.context,
  }) : super.internal();

  final String username;
  final String email;
  final String password;
  final String date_joined;
  final String fullname;
  final String job_title;
  final String bio;
  final BuildContext context;

  @override
  FutureOr<Response> runNotifierBuild(covariant Register notifier) {
    return notifier.build(
      username,
      email,
      password,
      date_joined,
      fullname,
      job_title,
      bio,
      context,
    );
  }

  @override
  Override overrideWith(Register Function() create) {
    return ProviderOverride(
      origin: this,
      override: RegisterProvider._internal(
        () =>
            create()
              ..username = username
              ..email = email
              ..password = password
              ..date_joined = date_joined
              ..fullname = fullname
              ..job_title = job_title
              ..bio = bio
              ..context = context,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        username: username,
        email: email,
        password: password,
        date_joined: date_joined,
        fullname: fullname,
        job_title: job_title,
        bio: bio,
        context: context,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<Register, Response> createElement() {
    return _RegisterProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RegisterProvider &&
        other.username == username &&
        other.email == email &&
        other.password == password &&
        other.date_joined == date_joined &&
        other.fullname == fullname &&
        other.job_title == job_title &&
        other.bio == bio &&
        other.context == context;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, username.hashCode);
    hash = _SystemHash.combine(hash, email.hashCode);
    hash = _SystemHash.combine(hash, password.hashCode);
    hash = _SystemHash.combine(hash, date_joined.hashCode);
    hash = _SystemHash.combine(hash, fullname.hashCode);
    hash = _SystemHash.combine(hash, job_title.hashCode);
    hash = _SystemHash.combine(hash, bio.hashCode);
    hash = _SystemHash.combine(hash, context.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RegisterRef on AutoDisposeAsyncNotifierProviderRef<Response> {
  /// The parameter `username` of this provider.
  String get username;

  /// The parameter `email` of this provider.
  String get email;

  /// The parameter `password` of this provider.
  String get password;

  /// The parameter `date_joined` of this provider.
  String get date_joined;

  /// The parameter `fullname` of this provider.
  String get fullname;

  /// The parameter `job_title` of this provider.
  String get job_title;

  /// The parameter `bio` of this provider.
  String get bio;

  /// The parameter `context` of this provider.
  BuildContext get context;
}

class _RegisterProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<Register, Response>
    with RegisterRef {
  _RegisterProviderElement(super.provider);

  @override
  String get username => (origin as RegisterProvider).username;
  @override
  String get email => (origin as RegisterProvider).email;
  @override
  String get password => (origin as RegisterProvider).password;
  @override
  String get date_joined => (origin as RegisterProvider).date_joined;
  @override
  String get fullname => (origin as RegisterProvider).fullname;
  @override
  String get job_title => (origin as RegisterProvider).job_title;
  @override
  String get bio => (origin as RegisterProvider).bio;
  @override
  BuildContext get context => (origin as RegisterProvider).context;
}

String _$sendChatMessageHash() => r'96021bfd0b8d3ca5d73f95621eb4e9eb7148df27';

abstract class _$SendChatMessage
    extends BuildlessAutoDisposeAsyncNotifier<ConversationUsersData> {
  late final String fromuserid;
  late final String touserid;
  late final String usermessage;
  late final String date_send;

  FutureOr<ConversationUsersData> build(
    String fromuserid,
    String touserid,
    String usermessage,
    String date_send,
  );
}

/// See also [SendChatMessage].
@ProviderFor(SendChatMessage)
const sendChatMessageProvider = SendChatMessageFamily();

/// See also [SendChatMessage].
class SendChatMessageFamily extends Family<AsyncValue<ConversationUsersData>> {
  /// See also [SendChatMessage].
  const SendChatMessageFamily();

  /// See also [SendChatMessage].
  SendChatMessageProvider call(
    String fromuserid,
    String touserid,
    String usermessage,
    String date_send,
  ) {
    return SendChatMessageProvider(
      fromuserid,
      touserid,
      usermessage,
      date_send,
    );
  }

  @override
  SendChatMessageProvider getProviderOverride(
    covariant SendChatMessageProvider provider,
  ) {
    return call(
      provider.fromuserid,
      provider.touserid,
      provider.usermessage,
      provider.date_send,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'sendChatMessageProvider';
}

/// See also [SendChatMessage].
class SendChatMessageProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          SendChatMessage,
          ConversationUsersData
        > {
  /// See also [SendChatMessage].
  SendChatMessageProvider(
    String fromuserid,
    String touserid,
    String usermessage,
    String date_send,
  ) : this._internal(
        () =>
            SendChatMessage()
              ..fromuserid = fromuserid
              ..touserid = touserid
              ..usermessage = usermessage
              ..date_send = date_send,
        from: sendChatMessageProvider,
        name: r'sendChatMessageProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$sendChatMessageHash,
        dependencies: SendChatMessageFamily._dependencies,
        allTransitiveDependencies:
            SendChatMessageFamily._allTransitiveDependencies,
        fromuserid: fromuserid,
        touserid: touserid,
        usermessage: usermessage,
        date_send: date_send,
      );

  SendChatMessageProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.fromuserid,
    required this.touserid,
    required this.usermessage,
    required this.date_send,
  }) : super.internal();

  final String fromuserid;
  final String touserid;
  final String usermessage;
  final String date_send;

  @override
  FutureOr<ConversationUsersData> runNotifierBuild(
    covariant SendChatMessage notifier,
  ) {
    return notifier.build(fromuserid, touserid, usermessage, date_send);
  }

  @override
  Override overrideWith(SendChatMessage Function() create) {
    return ProviderOverride(
      origin: this,
      override: SendChatMessageProvider._internal(
        () =>
            create()
              ..fromuserid = fromuserid
              ..touserid = touserid
              ..usermessage = usermessage
              ..date_send = date_send,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        fromuserid: fromuserid,
        touserid: touserid,
        usermessage: usermessage,
        date_send: date_send,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<
    SendChatMessage,
    ConversationUsersData
  >
  createElement() {
    return _SendChatMessageProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SendChatMessageProvider &&
        other.fromuserid == fromuserid &&
        other.touserid == touserid &&
        other.usermessage == usermessage &&
        other.date_send == date_send;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, fromuserid.hashCode);
    hash = _SystemHash.combine(hash, touserid.hashCode);
    hash = _SystemHash.combine(hash, usermessage.hashCode);
    hash = _SystemHash.combine(hash, date_send.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SendChatMessageRef
    on AutoDisposeAsyncNotifierProviderRef<ConversationUsersData> {
  /// The parameter `fromuserid` of this provider.
  String get fromuserid;

  /// The parameter `touserid` of this provider.
  String get touserid;

  /// The parameter `usermessage` of this provider.
  String get usermessage;

  /// The parameter `date_send` of this provider.
  String get date_send;
}

class _SendChatMessageProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          SendChatMessage,
          ConversationUsersData
        >
    with SendChatMessageRef {
  _SendChatMessageProviderElement(super.provider);

  @override
  String get fromuserid => (origin as SendChatMessageProvider).fromuserid;
  @override
  String get touserid => (origin as SendChatMessageProvider).touserid;
  @override
  String get usermessage => (origin as SendChatMessageProvider).usermessage;
  @override
  String get date_send => (origin as SendChatMessageProvider).date_send;
}

String _$clockOutHash() => r'ca2bcef5dd9713d803c98ca8b83d87cdec837e40';

abstract class _$ClockOut
    extends BuildlessAutoDisposeAsyncNotifier<List<UserClockInOut>> {
  late final String time_out;
  late final String time_out_location;
  late final String time_out_description;
  late final String date;

  FutureOr<List<UserClockInOut>> build(
    String time_out,
    String time_out_location,
    String time_out_description,
    String date,
  );
}

/// See also [ClockOut].
@ProviderFor(ClockOut)
const clockOutProvider = ClockOutFamily();

/// See also [ClockOut].
class ClockOutFamily extends Family<AsyncValue<List<UserClockInOut>>> {
  /// See also [ClockOut].
  const ClockOutFamily();

  /// See also [ClockOut].
  ClockOutProvider call(
    String time_out,
    String time_out_location,
    String time_out_description,
    String date,
  ) {
    return ClockOutProvider(
      time_out,
      time_out_location,
      time_out_description,
      date,
    );
  }

  @override
  ClockOutProvider getProviderOverride(covariant ClockOutProvider provider) {
    return call(
      provider.time_out,
      provider.time_out_location,
      provider.time_out_description,
      provider.date,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'clockOutProvider';
}

/// See also [ClockOut].
class ClockOutProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<ClockOut, List<UserClockInOut>> {
  /// See also [ClockOut].
  ClockOutProvider(
    String time_out,
    String time_out_location,
    String time_out_description,
    String date,
  ) : this._internal(
        () =>
            ClockOut()
              ..time_out = time_out
              ..time_out_location = time_out_location
              ..time_out_description = time_out_description
              ..date = date,
        from: clockOutProvider,
        name: r'clockOutProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$clockOutHash,
        dependencies: ClockOutFamily._dependencies,
        allTransitiveDependencies: ClockOutFamily._allTransitiveDependencies,
        time_out: time_out,
        time_out_location: time_out_location,
        time_out_description: time_out_description,
        date: date,
      );

  ClockOutProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.time_out,
    required this.time_out_location,
    required this.time_out_description,
    required this.date,
  }) : super.internal();

  final String time_out;
  final String time_out_location;
  final String time_out_description;
  final String date;

  @override
  FutureOr<List<UserClockInOut>> runNotifierBuild(covariant ClockOut notifier) {
    return notifier.build(
      time_out,
      time_out_location,
      time_out_description,
      date,
    );
  }

  @override
  Override overrideWith(ClockOut Function() create) {
    return ProviderOverride(
      origin: this,
      override: ClockOutProvider._internal(
        () =>
            create()
              ..time_out = time_out
              ..time_out_location = time_out_location
              ..time_out_description = time_out_description
              ..date = date,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        time_out: time_out,
        time_out_location: time_out_location,
        time_out_description: time_out_description,
        date: date,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<ClockOut, List<UserClockInOut>>
  createElement() {
    return _ClockOutProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ClockOutProvider &&
        other.time_out == time_out &&
        other.time_out_location == time_out_location &&
        other.time_out_description == time_out_description &&
        other.date == date;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, time_out.hashCode);
    hash = _SystemHash.combine(hash, time_out_location.hashCode);
    hash = _SystemHash.combine(hash, time_out_description.hashCode);
    hash = _SystemHash.combine(hash, date.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ClockOutRef on AutoDisposeAsyncNotifierProviderRef<List<UserClockInOut>> {
  /// The parameter `time_out` of this provider.
  String get time_out;

  /// The parameter `time_out_location` of this provider.
  String get time_out_location;

  /// The parameter `time_out_description` of this provider.
  String get time_out_description;

  /// The parameter `date` of this provider.
  String get date;
}

class _ClockOutProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<ClockOut, List<UserClockInOut>>
    with ClockOutRef {
  _ClockOutProviderElement(super.provider);

  @override
  String get time_out => (origin as ClockOutProvider).time_out;
  @override
  String get time_out_location =>
      (origin as ClockOutProvider).time_out_location;
  @override
  String get time_out_description =>
      (origin as ClockOutProvider).time_out_description;
  @override
  String get date => (origin as ClockOutProvider).date;
}

String _$updateUserProfileHash() => r'463abe8abd6ebe9e1be83ae127f03c66c77530cb';

abstract class _$UpdateUserProfile
    extends BuildlessAutoDisposeAsyncNotifier<Response> {
  late final String full_name;
  late final String job_title;
  late final String bio;
  late final String email;
  late final BuildContext context;
  late final String id;

  FutureOr<Response> build(
    String full_name,
    String job_title,
    String bio,
    String email,
    BuildContext context,
    String id,
  );
}

/// See also [UpdateUserProfile].
@ProviderFor(UpdateUserProfile)
const updateUserProfileProvider = UpdateUserProfileFamily();

/// See also [UpdateUserProfile].
class UpdateUserProfileFamily extends Family<AsyncValue<Response>> {
  /// See also [UpdateUserProfile].
  const UpdateUserProfileFamily();

  /// See also [UpdateUserProfile].
  UpdateUserProfileProvider call(
    String full_name,
    String job_title,
    String bio,
    String email,
    BuildContext context,
    String id,
  ) {
    return UpdateUserProfileProvider(
      full_name,
      job_title,
      bio,
      email,
      context,
      id,
    );
  }

  @override
  UpdateUserProfileProvider getProviderOverride(
    covariant UpdateUserProfileProvider provider,
  ) {
    return call(
      provider.full_name,
      provider.job_title,
      provider.bio,
      provider.email,
      provider.context,
      provider.id,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'updateUserProfileProvider';
}

/// See also [UpdateUserProfile].
class UpdateUserProfileProvider
    extends AutoDisposeAsyncNotifierProviderImpl<UpdateUserProfile, Response> {
  /// See also [UpdateUserProfile].
  UpdateUserProfileProvider(
    String full_name,
    String job_title,
    String bio,
    String email,
    BuildContext context,
    String id,
  ) : this._internal(
        () =>
            UpdateUserProfile()
              ..full_name = full_name
              ..job_title = job_title
              ..bio = bio
              ..email = email
              ..context = context
              ..id = id,
        from: updateUserProfileProvider,
        name: r'updateUserProfileProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$updateUserProfileHash,
        dependencies: UpdateUserProfileFamily._dependencies,
        allTransitiveDependencies:
            UpdateUserProfileFamily._allTransitiveDependencies,
        full_name: full_name,
        job_title: job_title,
        bio: bio,
        email: email,
        context: context,
        id: id,
      );

  UpdateUserProfileProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.full_name,
    required this.job_title,
    required this.bio,
    required this.email,
    required this.context,
    required this.id,
  }) : super.internal();

  final String full_name;
  final String job_title;
  final String bio;
  final String email;
  final BuildContext context;
  final String id;

  @override
  FutureOr<Response> runNotifierBuild(covariant UpdateUserProfile notifier) {
    return notifier.build(full_name, job_title, bio, email, context, id);
  }

  @override
  Override overrideWith(UpdateUserProfile Function() create) {
    return ProviderOverride(
      origin: this,
      override: UpdateUserProfileProvider._internal(
        () =>
            create()
              ..full_name = full_name
              ..job_title = job_title
              ..bio = bio
              ..email = email
              ..context = context
              ..id = id,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        full_name: full_name,
        job_title: job_title,
        bio: bio,
        email: email,
        context: context,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<UpdateUserProfile, Response>
  createElement() {
    return _UpdateUserProfileProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateUserProfileProvider &&
        other.full_name == full_name &&
        other.job_title == job_title &&
        other.bio == bio &&
        other.email == email &&
        other.context == context &&
        other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, full_name.hashCode);
    hash = _SystemHash.combine(hash, job_title.hashCode);
    hash = _SystemHash.combine(hash, bio.hashCode);
    hash = _SystemHash.combine(hash, email.hashCode);
    hash = _SystemHash.combine(hash, context.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateUserProfileRef on AutoDisposeAsyncNotifierProviderRef<Response> {
  /// The parameter `full_name` of this provider.
  String get full_name;

  /// The parameter `job_title` of this provider.
  String get job_title;

  /// The parameter `bio` of this provider.
  String get bio;

  /// The parameter `email` of this provider.
  String get email;

  /// The parameter `context` of this provider.
  BuildContext get context;

  /// The parameter `id` of this provider.
  String get id;
}

class _UpdateUserProfileProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<UpdateUserProfile, Response>
    with UpdateUserProfileRef {
  _UpdateUserProfileProviderElement(super.provider);

  @override
  String get full_name => (origin as UpdateUserProfileProvider).full_name;
  @override
  String get job_title => (origin as UpdateUserProfileProvider).job_title;
  @override
  String get bio => (origin as UpdateUserProfileProvider).bio;
  @override
  String get email => (origin as UpdateUserProfileProvider).email;
  @override
  BuildContext get context => (origin as UpdateUserProfileProvider).context;
  @override
  String get id => (origin as UpdateUserProfileProvider).id;
}

String _$userLoginHash() => r'0146539a6ea06566c082a1f1606efe37502be8a9';

abstract class _$UserLogin extends BuildlessAutoDisposeAsyncNotifier<Login> {
  late final String email;
  late final String password;
  late final BuildContext context;

  FutureOr<Login> build(String email, String password, BuildContext context);
}

/// See also [UserLogin].
@ProviderFor(UserLogin)
const userLoginProvider = UserLoginFamily();

/// See also [UserLogin].
class UserLoginFamily extends Family<AsyncValue<Login>> {
  /// See also [UserLogin].
  const UserLoginFamily();

  /// See also [UserLogin].
  UserLoginProvider call(String email, String password, BuildContext context) {
    return UserLoginProvider(email, password, context);
  }

  @override
  UserLoginProvider getProviderOverride(covariant UserLoginProvider provider) {
    return call(provider.email, provider.password, provider.context);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'userLoginProvider';
}

/// See also [UserLogin].
class UserLoginProvider
    extends AutoDisposeAsyncNotifierProviderImpl<UserLogin, Login> {
  /// See also [UserLogin].
  UserLoginProvider(String email, String password, BuildContext context)
    : this._internal(
        () =>
            UserLogin()
              ..email = email
              ..password = password
              ..context = context,
        from: userLoginProvider,
        name: r'userLoginProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$userLoginHash,
        dependencies: UserLoginFamily._dependencies,
        allTransitiveDependencies: UserLoginFamily._allTransitiveDependencies,
        email: email,
        password: password,
        context: context,
      );

  UserLoginProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.email,
    required this.password,
    required this.context,
  }) : super.internal();

  final String email;
  final String password;
  final BuildContext context;

  @override
  FutureOr<Login> runNotifierBuild(covariant UserLogin notifier) {
    return notifier.build(email, password, context);
  }

  @override
  Override overrideWith(UserLogin Function() create) {
    return ProviderOverride(
      origin: this,
      override: UserLoginProvider._internal(
        () =>
            create()
              ..email = email
              ..password = password
              ..context = context,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        email: email,
        password: password,
        context: context,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<UserLogin, Login> createElement() {
    return _UserLoginProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UserLoginProvider &&
        other.email == email &&
        other.password == password &&
        other.context == context;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, email.hashCode);
    hash = _SystemHash.combine(hash, password.hashCode);
    hash = _SystemHash.combine(hash, context.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UserLoginRef on AutoDisposeAsyncNotifierProviderRef<Login> {
  /// The parameter `email` of this provider.
  String get email;

  /// The parameter `password` of this provider.
  String get password;

  /// The parameter `context` of this provider.
  BuildContext get context;
}

class _UserLoginProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<UserLogin, Login>
    with UserLoginRef {
  _UserLoginProviderElement(super.provider);

  @override
  String get email => (origin as UserLoginProvider).email;
  @override
  String get password => (origin as UserLoginProvider).password;
  @override
  BuildContext get context => (origin as UserLoginProvider).context;
}

String _$getAppRippleHash() => r'b9cf5bf165cf329d50747a4c92e5192c58fbb059';

/// See also [GetAppRipple].
@ProviderFor(GetAppRipple)
final getAppRippleProvider =
    AutoDisposeAsyncNotifierProvider<GetAppRipple, bool>.internal(
      GetAppRipple.new,
      name: r'getAppRippleProvider',
      debugGetCreateSourceHash:
          const bool.fromEnvironment('dart.vm.product')
              ? null
              : _$getAppRippleHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$GetAppRipple = AutoDisposeAsyncNotifier<bool>;
String _$getProfileViewHash() => r'4dc4d792f3d42d24123aaf2b3dc834f8e129eda8';

abstract class _$GetProfileView
    extends BuildlessAutoDisposeAsyncNotifier<ProfileOverView> {
  late final String id;

  FutureOr<ProfileOverView> build(String id);
}

/// See also [GetProfileView].
@ProviderFor(GetProfileView)
const getProfileViewProvider = GetProfileViewFamily();

/// See also [GetProfileView].
class GetProfileViewFamily extends Family<AsyncValue<ProfileOverView>> {
  /// See also [GetProfileView].
  const GetProfileViewFamily();

  /// See also [GetProfileView].
  GetProfileViewProvider call(String id) {
    return GetProfileViewProvider(id);
  }

  @override
  GetProfileViewProvider getProviderOverride(
    covariant GetProfileViewProvider provider,
  ) {
    return call(provider.id);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'getProfileViewProvider';
}

/// See also [GetProfileView].
class GetProfileViewProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<GetProfileView, ProfileOverView> {
  /// See also [GetProfileView].
  GetProfileViewProvider(String id)
    : this._internal(
        () => GetProfileView()..id = id,
        from: getProfileViewProvider,
        name: r'getProfileViewProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$getProfileViewHash,
        dependencies: GetProfileViewFamily._dependencies,
        allTransitiveDependencies:
            GetProfileViewFamily._allTransitiveDependencies,
        id: id,
      );

  GetProfileViewProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final String id;

  @override
  FutureOr<ProfileOverView> runNotifierBuild(
    covariant GetProfileView notifier,
  ) {
    return notifier.build(id);
  }

  @override
  Override overrideWith(GetProfileView Function() create) {
    return ProviderOverride(
      origin: this,
      override: GetProfileViewProvider._internal(
        () => create()..id = id,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<GetProfileView, ProfileOverView>
  createElement() {
    return _GetProfileViewProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetProfileViewProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetProfileViewRef
    on AutoDisposeAsyncNotifierProviderRef<ProfileOverView> {
  /// The parameter `id` of this provider.
  String get id;
}

class _GetProfileViewProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<GetProfileView, ProfileOverView>
    with GetProfileViewRef {
  _GetProfileViewProviderElement(super.provider);

  @override
  String get id => (origin as GetProfileViewProvider).id;
}

String _$getClockinByDateHash() => r'7d8624e076f7eadf1ef58666ed046d590a5525a0';

abstract class _$GetClockinByDate
    extends BuildlessAutoDisposeAsyncNotifier<UserClockInOut> {
  late final String date;
  late final String id;

  FutureOr<UserClockInOut> build(String date, String id);
}

/// See also [GetClockinByDate].
@ProviderFor(GetClockinByDate)
const getClockinByDateProvider = GetClockinByDateFamily();

/// See also [GetClockinByDate].
class GetClockinByDateFamily extends Family<AsyncValue<UserClockInOut>> {
  /// See also [GetClockinByDate].
  const GetClockinByDateFamily();

  /// See also [GetClockinByDate].
  GetClockinByDateProvider call(String date, String id) {
    return GetClockinByDateProvider(date, id);
  }

  @override
  GetClockinByDateProvider getProviderOverride(
    covariant GetClockinByDateProvider provider,
  ) {
    return call(provider.date, provider.id);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'getClockinByDateProvider';
}

/// See also [GetClockinByDate].
class GetClockinByDateProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<GetClockinByDate, UserClockInOut> {
  /// See also [GetClockinByDate].
  GetClockinByDateProvider(String date, String id)
    : this._internal(
        () =>
            GetClockinByDate()
              ..date = date
              ..id = id,
        from: getClockinByDateProvider,
        name: r'getClockinByDateProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$getClockinByDateHash,
        dependencies: GetClockinByDateFamily._dependencies,
        allTransitiveDependencies:
            GetClockinByDateFamily._allTransitiveDependencies,
        date: date,
        id: id,
      );

  GetClockinByDateProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.date,
    required this.id,
  }) : super.internal();

  final String date;
  final String id;

  @override
  FutureOr<UserClockInOut> runNotifierBuild(
    covariant GetClockinByDate notifier,
  ) {
    return notifier.build(date, id);
  }

  @override
  Override overrideWith(GetClockinByDate Function() create) {
    return ProviderOverride(
      origin: this,
      override: GetClockinByDateProvider._internal(
        () =>
            create()
              ..date = date
              ..id = id,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        date: date,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<GetClockinByDate, UserClockInOut>
  createElement() {
    return _GetClockinByDateProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetClockinByDateProvider &&
        other.date == date &&
        other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, date.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetClockinByDateRef
    on AutoDisposeAsyncNotifierProviderRef<UserClockInOut> {
  /// The parameter `date` of this provider.
  String get date;

  /// The parameter `id` of this provider.
  String get id;
}

class _GetClockinByDateProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          GetClockinByDate,
          UserClockInOut
        >
    with GetClockinByDateRef {
  _GetClockinByDateProviderElement(super.provider);

  @override
  String get date => (origin as GetClockinByDateProvider).date;
  @override
  String get id => (origin as GetClockinByDateProvider).id;
}

String _$timerTickerHash() => r'e1960a8c50c98faefabbae0ca0459ccb378363de';

/// See also [TimerTicker].
@ProviderFor(TimerTicker)
final timerTickerProvider =
    AutoDisposeNotifierProvider<TimerTicker, Timer>.internal(
      TimerTicker.new,
      name: r'timerTickerProvider',
      debugGetCreateSourceHash:
          const bool.fromEnvironment('dart.vm.product')
              ? null
              : _$timerTickerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$TimerTicker = AutoDisposeNotifier<Timer>;
String _$changedRippleHash() => r'ab3220a131c93e22daec502e7c40e60510548227';

/// See also [ChangedRipple].
@ProviderFor(ChangedRipple)
final changedRippleProvider =
    AutoDisposeNotifierProvider<ChangedRipple, bool>.internal(
      ChangedRipple.new,
      name: r'changedRippleProvider',
      debugGetCreateSourceHash:
          const bool.fromEnvironment('dart.vm.product')
              ? null
              : _$changedRippleHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ChangedRipple = AutoDisposeNotifier<bool>;
String _$changedDateHash() => r'f486fd88d5895648cc52ed241a36848722f9dbb9';

/// See also [ChangedDate].
@ProviderFor(ChangedDate)
final changedDateProvider =
    AutoDisposeNotifierProvider<ChangedDate, String>.internal(
      ChangedDate.new,
      name: r'changedDateProvider',
      debugGetCreateSourceHash:
          const bool.fromEnvironment('dart.vm.product')
              ? null
              : _$changedDateHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ChangedDate = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
