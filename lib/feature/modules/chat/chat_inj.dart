part of 'chat_imports.dart';

Future<void> initChatInjection(GetIt sl) async {
  //bloc
  sl.registerLazySingleton(() => GetChatCubit(getChat: sl()));
  sl.registerLazySingleton(() => AddMessageCubit(addMessage: sl()));

  //usecase
  sl.registerLazySingleton(() => AddMessage(repository: sl()));
  sl.registerLazySingleton(() => GetChatUseCase(repository: sl()));

  //repo

  sl.registerLazySingleton<ChatRepository>(() => ChatRepoImpl(remote: sl(), local: sl()));

  //data source

  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImp(helper: sl()),
  );
}

List<BlocProvider> chatBlocs(BuildContext context) => <BlocProvider<StateStreamableSource<Object?>>>[
      BlocProvider<GetChatCubit>(
        create: (BuildContext context) => di<GetChatCubit>(),
      ),
      BlocProvider<AddMessageCubit>(
        create: (BuildContext context) => di<AddMessageCubit>(),
      ),
    ];
