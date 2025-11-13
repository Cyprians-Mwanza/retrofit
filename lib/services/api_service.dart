import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/note.dart';
part 'api_service.g.dart';

@RestApi(baseUrl: "https://jsonplaceholder.typicode.com")
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET("/posts/{id}")
  Future<Note> fetchNoteById(@Path("idd") int id);
}

// state managers; provider, riverpod, getx, cubit, bloc
// localstorages: hive, sqf, sharedpref, securestor