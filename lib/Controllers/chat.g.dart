// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$sentMessageHash() => r'830fa13b1ee458dbb9fc0662bacee942d0ebe0cc';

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

abstract class _$SentMessage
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

/// See also [SentMessage].
@ProviderFor(SentMessage)
const sentMessageProvider = SentMessageFamily();

/// See also [SentMessage].
class SentMessageFamily extends Family<AsyncValue<ConversationUsersData>> {
  /// See also [SentMessage].
  const SentMessageFamily();

  /// See also [SentMessage].
  SentMessageProvider call(
    String fromuserid,
    String touserid,
    String usermessage,
    String date_send,
  ) {
    return SentMessageProvider(fromuserid, touserid, usermessage, date_send);
  }

  @override
  SentMessageProvider getProviderOverride(
    covariant SentMessageProvider provider,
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
  String? get name => r'sentMessageProvider';
}

/// See also [SentMessage].
class SentMessageProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          SentMessage,
          ConversationUsersData
        > {
  /// See also [SentMessage].
  SentMessageProvider(
    String fromuserid,
    String touserid,
    String usermessage,
    String date_send,
  ) : this._internal(
        () =>
            SentMessage()
              ..fromuserid = fromuserid
              ..touserid = touserid
              ..usermessage = usermessage
              ..date_send = date_send,
        from: sentMessageProvider,
        name: r'sentMessageProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$sentMessageHash,
        dependencies: SentMessageFamily._dependencies,
        allTransitiveDependencies: SentMessageFamily._allTransitiveDependencies,
        fromuserid: fromuserid,
        touserid: touserid,
        usermessage: usermessage,
        date_send: date_send,
      );

  SentMessageProvider._internal(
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
    covariant SentMessage notifier,
  ) {
    return notifier.build(fromuserid, touserid, usermessage, date_send);
  }

  @override
  Override overrideWith(SentMessage Function() create) {
    return ProviderOverride(
      origin: this,
      override: SentMessageProvider._internal(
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
  AutoDisposeAsyncNotifierProviderElement<SentMessage, ConversationUsersData>
  createElement() {
    return _SentMessageProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SentMessageProvider &&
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
mixin SentMessageRef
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

class _SentMessageProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          SentMessage,
          ConversationUsersData
        >
    with SentMessageRef {
  _SentMessageProviderElement(super.provider);

  @override
  String get fromuserid => (origin as SentMessageProvider).fromuserid;
  @override
  String get touserid => (origin as SentMessageProvider).touserid;
  @override
  String get usermessage => (origin as SentMessageProvider).usermessage;
  @override
  String get date_send => (origin as SentMessageProvider).date_send;
}

String _$userChatHash() => r'751f700042fada1803ba77ab572fec2bfa3e2dd8';

abstract class _$UserChat
    extends BuildlessAutoDisposeAsyncNotifier<List<ChatMessage>> {
  late final String fromuserid;
  late final String touserid;

  FutureOr<List<ChatMessage>> build(String fromuserid, String touserid);
}

/// See also [UserChat].
@ProviderFor(UserChat)
const userChatProvider = UserChatFamily();

/// See also [UserChat].
class UserChatFamily extends Family<AsyncValue<List<ChatMessage>>> {
  /// See also [UserChat].
  const UserChatFamily();

  /// See also [UserChat].
  UserChatProvider call(String fromuserid, String touserid) {
    return UserChatProvider(fromuserid, touserid);
  }

  @override
  UserChatProvider getProviderOverride(covariant UserChatProvider provider) {
    return call(provider.fromuserid, provider.touserid);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'userChatProvider';
}

/// See also [UserChat].
class UserChatProvider
    extends AutoDisposeAsyncNotifierProviderImpl<UserChat, List<ChatMessage>> {
  /// See also [UserChat].
  UserChatProvider(String fromuserid, String touserid)
    : this._internal(
        () =>
            UserChat()
              ..fromuserid = fromuserid
              ..touserid = touserid,
        from: userChatProvider,
        name: r'userChatProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$userChatHash,
        dependencies: UserChatFamily._dependencies,
        allTransitiveDependencies: UserChatFamily._allTransitiveDependencies,
        fromuserid: fromuserid,
        touserid: touserid,
      );

  UserChatProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.fromuserid,
    required this.touserid,
  }) : super.internal();

  final String fromuserid;
  final String touserid;

  @override
  FutureOr<List<ChatMessage>> runNotifierBuild(covariant UserChat notifier) {
    return notifier.build(fromuserid, touserid);
  }

  @override
  Override overrideWith(UserChat Function() create) {
    return ProviderOverride(
      origin: this,
      override: UserChatProvider._internal(
        () =>
            create()
              ..fromuserid = fromuserid
              ..touserid = touserid,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        fromuserid: fromuserid,
        touserid: touserid,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<UserChat, List<ChatMessage>>
  createElement() {
    return _UserChatProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UserChatProvider &&
        other.fromuserid == fromuserid &&
        other.touserid == touserid;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, fromuserid.hashCode);
    hash = _SystemHash.combine(hash, touserid.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UserChatRef on AutoDisposeAsyncNotifierProviderRef<List<ChatMessage>> {
  /// The parameter `fromuserid` of this provider.
  String get fromuserid;

  /// The parameter `touserid` of this provider.
  String get touserid;
}

class _UserChatProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<UserChat, List<ChatMessage>>
    with UserChatRef {
  _UserChatProviderElement(super.provider);

  @override
  String get fromuserid => (origin as UserChatProvider).fromuserid;
  @override
  String get touserid => (origin as UserChatProvider).touserid;
}

String _$getConversationHash() => r'3aca4a6a0bfb66b4008ac6efa0dd1fb30b7b6cb8';

abstract class _$GetConversation
    extends BuildlessAutoDisposeAsyncNotifier<List<ChatConvo>> {
  late final String id;

  FutureOr<List<ChatConvo>> build(String id);
}

/// See also [GetConversation].
@ProviderFor(GetConversation)
const getConversationProvider = GetConversationFamily();

/// See also [GetConversation].
class GetConversationFamily extends Family<AsyncValue<List<ChatConvo>>> {
  /// See also [GetConversation].
  const GetConversationFamily();

  /// See also [GetConversation].
  GetConversationProvider call(String id) {
    return GetConversationProvider(id);
  }

  @override
  GetConversationProvider getProviderOverride(
    covariant GetConversationProvider provider,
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
  String? get name => r'getConversationProvider';
}

/// See also [GetConversation].
class GetConversationProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<GetConversation, List<ChatConvo>> {
  /// See also [GetConversation].
  GetConversationProvider(String id)
    : this._internal(
        () => GetConversation()..id = id,
        from: getConversationProvider,
        name: r'getConversationProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$getConversationHash,
        dependencies: GetConversationFamily._dependencies,
        allTransitiveDependencies:
            GetConversationFamily._allTransitiveDependencies,
        id: id,
      );

  GetConversationProvider._internal(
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
  FutureOr<List<ChatConvo>> runNotifierBuild(
    covariant GetConversation notifier,
  ) {
    return notifier.build(id);
  }

  @override
  Override overrideWith(GetConversation Function() create) {
    return ProviderOverride(
      origin: this,
      override: GetConversationProvider._internal(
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
  AutoDisposeAsyncNotifierProviderElement<GetConversation, List<ChatConvo>>
  createElement() {
    return _GetConversationProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetConversationProvider && other.id == id;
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
mixin GetConversationRef
    on AutoDisposeAsyncNotifierProviderRef<List<ChatConvo>> {
  /// The parameter `id` of this provider.
  String get id;
}

class _GetConversationProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          GetConversation,
          List<ChatConvo>
        >
    with GetConversationRef {
  _GetConversationProviderElement(super.provider);

  @override
  String get id => (origin as GetConversationProvider).id;
}

String _$searchUserHash() => r'ea2548d314b4eb462c2eb273920732b60ca9f635';

abstract class _$SearchUser
    extends BuildlessAutoDisposeAsyncNotifier<List<Users>> {
  late final String email;

  FutureOr<List<Users>> build(String email);
}

/// See also [SearchUser].
@ProviderFor(SearchUser)
const searchUserProvider = SearchUserFamily();

/// See also [SearchUser].
class SearchUserFamily extends Family<AsyncValue<List<Users>>> {
  /// See also [SearchUser].
  const SearchUserFamily();

  /// See also [SearchUser].
  SearchUserProvider call(String email) {
    return SearchUserProvider(email);
  }

  @override
  SearchUserProvider getProviderOverride(
    covariant SearchUserProvider provider,
  ) {
    return call(provider.email);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'searchUserProvider';
}

/// See also [SearchUser].
class SearchUserProvider
    extends AutoDisposeAsyncNotifierProviderImpl<SearchUser, List<Users>> {
  /// See also [SearchUser].
  SearchUserProvider(String email)
    : this._internal(
        () => SearchUser()..email = email,
        from: searchUserProvider,
        name: r'searchUserProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$searchUserHash,
        dependencies: SearchUserFamily._dependencies,
        allTransitiveDependencies: SearchUserFamily._allTransitiveDependencies,
        email: email,
      );

  SearchUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.email,
  }) : super.internal();

  final String email;

  @override
  FutureOr<List<Users>> runNotifierBuild(covariant SearchUser notifier) {
    return notifier.build(email);
  }

  @override
  Override overrideWith(SearchUser Function() create) {
    return ProviderOverride(
      origin: this,
      override: SearchUserProvider._internal(
        () => create()..email = email,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        email: email,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<SearchUser, List<Users>>
  createElement() {
    return _SearchUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SearchUserProvider && other.email == email;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, email.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SearchUserRef on AutoDisposeAsyncNotifierProviderRef<List<Users>> {
  /// The parameter `email` of this provider.
  String get email;
}

class _SearchUserProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<SearchUser, List<Users>>
    with SearchUserRef {
  _SearchUserProviderElement(super.provider);

  @override
  String get email => (origin as SearchUserProvider).email;
}

String _$addConversationHash() => r'92ed75f1971fcdd6cb397921ed0e1481cbaa3226';

abstract class _$AddConversation
    extends BuildlessAutoDisposeAsyncNotifier<ConversationUsersData> {
  late final String fromuserid;
  late final String touserid;
  late final String message;
  late final String date;

  FutureOr<ConversationUsersData> build(
    String fromuserid,
    String touserid,
    String message,
    String date,
  );
}

/// See also [AddConversation].
@ProviderFor(AddConversation)
const addConversationProvider = AddConversationFamily();

/// See also [AddConversation].
class AddConversationFamily extends Family<AsyncValue<ConversationUsersData>> {
  /// See also [AddConversation].
  const AddConversationFamily();

  /// See also [AddConversation].
  AddConversationProvider call(
    String fromuserid,
    String touserid,
    String message,
    String date,
  ) {
    return AddConversationProvider(fromuserid, touserid, message, date);
  }

  @override
  AddConversationProvider getProviderOverride(
    covariant AddConversationProvider provider,
  ) {
    return call(
      provider.fromuserid,
      provider.touserid,
      provider.message,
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
  String? get name => r'addConversationProvider';
}

/// See also [AddConversation].
class AddConversationProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          AddConversation,
          ConversationUsersData
        > {
  /// See also [AddConversation].
  AddConversationProvider(
    String fromuserid,
    String touserid,
    String message,
    String date,
  ) : this._internal(
        () =>
            AddConversation()
              ..fromuserid = fromuserid
              ..touserid = touserid
              ..message = message
              ..date = date,
        from: addConversationProvider,
        name: r'addConversationProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$addConversationHash,
        dependencies: AddConversationFamily._dependencies,
        allTransitiveDependencies:
            AddConversationFamily._allTransitiveDependencies,
        fromuserid: fromuserid,
        touserid: touserid,
        message: message,
        date: date,
      );

  AddConversationProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.fromuserid,
    required this.touserid,
    required this.message,
    required this.date,
  }) : super.internal();

  final String fromuserid;
  final String touserid;
  final String message;
  final String date;

  @override
  FutureOr<ConversationUsersData> runNotifierBuild(
    covariant AddConversation notifier,
  ) {
    return notifier.build(fromuserid, touserid, message, date);
  }

  @override
  Override overrideWith(AddConversation Function() create) {
    return ProviderOverride(
      origin: this,
      override: AddConversationProvider._internal(
        () =>
            create()
              ..fromuserid = fromuserid
              ..touserid = touserid
              ..message = message
              ..date = date,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        fromuserid: fromuserid,
        touserid: touserid,
        message: message,
        date: date,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<
    AddConversation,
    ConversationUsersData
  >
  createElement() {
    return _AddConversationProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddConversationProvider &&
        other.fromuserid == fromuserid &&
        other.touserid == touserid &&
        other.message == message &&
        other.date == date;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, fromuserid.hashCode);
    hash = _SystemHash.combine(hash, touserid.hashCode);
    hash = _SystemHash.combine(hash, message.hashCode);
    hash = _SystemHash.combine(hash, date.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddConversationRef
    on AutoDisposeAsyncNotifierProviderRef<ConversationUsersData> {
  /// The parameter `fromuserid` of this provider.
  String get fromuserid;

  /// The parameter `touserid` of this provider.
  String get touserid;

  /// The parameter `message` of this provider.
  String get message;

  /// The parameter `date` of this provider.
  String get date;
}

class _AddConversationProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          AddConversation,
          ConversationUsersData
        >
    with AddConversationRef {
  _AddConversationProviderElement(super.provider);

  @override
  String get fromuserid => (origin as AddConversationProvider).fromuserid;
  @override
  String get touserid => (origin as AddConversationProvider).touserid;
  @override
  String get message => (origin as AddConversationProvider).message;
  @override
  String get date => (origin as AddConversationProvider).date;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
