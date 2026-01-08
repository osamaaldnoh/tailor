
    import '../sources/sources.dart';
    import '../../domain/repositories/repositories.dart';
    
    class SaleRepositoryImp implements SaleRepository{

        final SaleRemoteDataSource remoteDataSource;
        SaleRepositoryImp({required this.remoteDataSource});
      
        // ... example ...
        //
        // Future<User> getUser(String userId) async {
        //     return remoteDataSource.getUser(userId);
        //   }
        // ...
    }
    