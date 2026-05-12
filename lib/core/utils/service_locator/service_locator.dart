
import 'package:acne_detection/core/utils/service/api_service.dart';
import 'package:acne_detection/core/utils/service/dio_consumer.dart';
import 'package:acne_detection/core/utils/sharedprefrence.dart';
import 'package:acne_detection/feature/auth/data/repos/forgot_password_repo/forgot_password.dart';
import 'package:acne_detection/feature/auth/data/repos/forgot_password_repo/forgot_password_repo_impl.dart';
import 'package:acne_detection/feature/auth/data/repos/log_in_repo/log_in_repo.dart';
import 'package:acne_detection/feature/auth/data/repos/log_in_repo/log_in_repo_impl.dart';
import 'package:acne_detection/feature/auth/data/repos/log_out_repo/logout_repo.dart';
import 'package:acne_detection/feature/auth/data/repos/log_out_repo/logout_repo_impl.dart';
import 'package:acne_detection/feature/auth/data/repos/sign_up_repo/sign_up_repo.dart';
import 'package:acne_detection/feature/auth/data/repos/sign_up_repo/sign_up_repo_impl.dart';
import 'package:acne_detection/feature/auth/presentation/view_model/auth_cubit/forgot_password_cubit/forgot_password_cubit.dart';
import 'package:acne_detection/feature/auth/presentation/view_model/auth_cubit/log_in_cubit/log_in_cubit.dart';
import 'package:acne_detection/feature/auth/presentation/view_model/auth_cubit/sign_up_cubit/sign_up_cubit.dart';
import 'package:acne_detection/feature/auth/presentation/view_model/log_out_cubit/log_out_cubit.dart';
import 'package:acne_detection/feature/chat/data/repos/chat_repo.dart';
import 'package:acne_detection/feature/chat/data/repos/chat_repo_impl.dart';
import 'package:acne_detection/feature/chat/presentation/view_model/cubit/chat_cubit.dart';
import 'package:acne_detection/feature/home/data/model/model_service.dart';
import 'package:acne_detection/feature/home/data/repos/detection_repo.dart';
import 'package:acne_detection/feature/home/data/repos/detection_repo_impl.dart';
import 'package:acne_detection/feature/home/data/repos/local_repo/local_repo.dart';
import 'package:acne_detection/feature/home/data/repos/scan_repo.dart';
import 'package:acne_detection/feature/home/data/repos/scan_repo_impl.dart';
import 'package:acne_detection/feature/home/data/repos/tips_repo.dart';
import 'package:acne_detection/feature/home/data/repos/tips_repo_impl.dart';
import 'package:acne_detection/feature/home/presentation/view_model/cubit/scan_history_cubit.dart';
import 'package:acne_detection/feature/home/presentation/view_model/detection_cubit/detection_cubit.dart';
import 'package:acne_detection/feature/home/presentation/view_model/last_scan_cubit/last_scan_cubit.dart';
import 'package:acne_detection/feature/home/presentation/view_model/tips_cubit/tips_cubit.dart';
import 'package:acne_detection/feature/info/data/repos/articles_repo/article_repo.dart';
import 'package:acne_detection/feature/info/data/repos/articles_repo/article_repo_impl.dart';
import 'package:acne_detection/feature/info/data/repos/video_repo/video_repo.dart';
import 'package:acne_detection/feature/info/data/repos/video_repo/video_repo_impl.dart';
import 'package:acne_detection/feature/info/presentation/view_model/article_cubit/articles_cubit.dart';
import 'package:acne_detection/feature/info/presentation/view_model/videos_cubit/videos_cubit_cubit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final getIt = GetIt.instance;
void setUp(){
  getIt.registerLazySingleton<FirebaseAuth>(()=>FirebaseAuth.instance);
  getIt.registerLazySingleton<SupabaseClient>(()=>Supabase.instance.client);

    getIt.registerLazySingleton<FirebaseFirestore>(()=>FirebaseFirestore.instance);
getIt.registerLazySingleton<SharedPrefs>(() => SharedPrefs());

  getIt.registerLazySingleton<Dio>(() => Dio());

  getIt.registerLazySingleton<ApiService>(
      () => DioConsumer(dio: getIt<Dio>()));
  getIt.registerLazySingleton<ChatRepo>(
    () => ChatRepoImpl(apiService: getIt.get<ApiService>()),
  );
       getIt.registerLazySingleton<VideoRepo>(()=>VideoRepoImpl( firebaseFirestore:  getIt.get<FirebaseFirestore>(),  ));
  getIt.registerFactory<VideosCubit>(()=>VideosCubit( getIt.get<VideoRepo>()));
  

      getIt.registerLazySingleton<ArticleRepo>(()=>ArticleRepoImpl( firebaseFirestore:  getIt.get<FirebaseFirestore>(),  ));
  getIt.registerFactory<ArticlesCubit>(()=>ArticlesCubit( getIt.get<ArticleRepo>()));
 
 

    getIt.registerFactory(() => ChatCubit( getIt<ChatRepo>()));
  getIt.registerLazySingleton<SignUpRepo>(()=>SignUpRepoImpl(firebaseAuth:  getIt.get<FirebaseAuth>(), firestore:getIt.get<FirebaseFirestore>(), sharedPrefs: getIt.get<SharedPrefs>() ));
  getIt.registerFactory<SignUpCubit>(()=>SignUpCubit(getIt.get<SignUpRepo>()));
   getIt.registerLazySingleton<LogInRepo>(()=>LogInRepoImpl(firebaseAuth:  getIt.get<FirebaseAuth>(), sharedPrefs:getIt.get<SharedPrefs>()  ,  ));
  getIt.registerFactory<LogInCubit>(()=>LogInCubit( getIt.get<LogInRepo>()));
    getIt.registerLazySingleton<ForgotPasswordRepo>(()=>ForgotPasswordRepoImpl(  getIt.get<FirebaseAuth>(),  ));
  getIt.registerFactory<ForgotPasswordCubit>(()=>ForgotPasswordCubit( getIt.get<ForgotPasswordRepo>()));
 
 

     getIt.registerLazySingleton<LogoutRepo>(()=>LogoutRepoImpl( firebaseAuth:  getIt.get<FirebaseAuth>(), ));
  getIt.registerFactory<LogOutCubit>(()=>LogOutCubit(  getIt.get<LogoutRepo>()));
 
  getIt.registerLazySingleton<ModelService>(() => ModelService());
getIt.registerLazySingleton<DetectionRepository>(
    () => DetectionRepositoryImpl(getIt<ModelService>()),
  );
 getIt.registerLazySingleton<LocalScanRepo>(
    () => LocalScanRepo(),
  );

    getIt.registerFactory(() => DetectionCubit(getIt<DetectionRepository>() , getIt.get<ScanRepo>(), localScanRepo:getIt.get<LocalScanRepo>() ));


     getIt.registerLazySingleton<TipsRepository>(()=>TipsRepositoryImpl(  getIt.get<FirebaseFirestore>(), ));
  getIt.registerFactory<TipsCubit>(()=>TipsCubit(repository:   getIt.get<TipsRepository>()));
 



getIt.registerLazySingleton<ScanRepo>(
    () => ScanRepoImpl(getIt.get<FirebaseFirestore>(), supabase: getIt.get<SupabaseClient>(), ),
  );
    // getIt.registerFactory(() => ScanCubit( getIt<ScanRepo>()));

    getIt.registerFactory(() => LastScanCubit( getIt<ScanRepo>()));
   

    getIt.registerFactory(() => ScanHistoryCubit( getIt<ScanRepo>(),getIt.get<LocalScanRepo>()));

}
