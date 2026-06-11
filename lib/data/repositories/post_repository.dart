import '../../models/user_profile_model.dart';
import '../../models/weather_model.dart';
import '../../models/weather_post_model.dart';
import '../services/local_storage_service.dart';

class PostRepository {
  PostRepository(this._localStorage);

  static const _localPostsKey = 'local_weather_posts';

  final LocalStorageService _localStorage;

  Future<List<WeatherPostModel>> getPosts() async {
    final localPosts = _localStorage
        .readJsonList(_localPostsKey)
        .map(WeatherPostModel.fromJson)
        .toList();

    final posts = [...localPosts, ..._fakePosts];
    posts.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return posts;
  }

  Future<List<WeatherPostModel>> getPostsByAuthor(String authorId) async {
    final posts = await getPosts();
    return posts.where((post) => post.authorId == authorId).toList();
  }

  Future<void> addPost({
    required UserProfileModel profile,
    required WeatherModel weather,
    required String comment,
  }) async {
    final localPosts = _localStorage
        .readJsonList(_localPostsKey)
        .map(WeatherPostModel.fromJson)
        .toList();

    final post = WeatherPostModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      authorId: profile.uid,
      authorName: profile.name,
      authorAvatarPath: profile.avatarPath,
      cityName: weather.cityName,
      temperature: weather.temperature,
      weatherDescription: weather.description,
      comment: comment,
      createdAt: DateTime.now(),
    );

    localPosts.insert(0, post);
    await _localStorage.saveJsonList(
      _localPostsKey,
      localPosts.map((post) => post.toJson()).toList(),
    );
  }

  UserProfileModel? getFakeUser(String uid) {
    return _fakeUsers[uid];
  }

  static final Map<String, UserProfileModel> _fakeUsers = {
    'user_anna': const UserProfileModel(
      uid: 'user_anna',
      name: 'Анна Морозова',
      email: 'anna@example.com',
      bio: 'Пишу короткие заметки о погоде во время прогулок.',
    ),
    'user_ivan': const UserProfileModel(
      uid: 'user_ivan',
      name: 'Иван Петров',
      email: 'ivan@example.com',
      bio: 'Сравниваю прогнозы и реальную погоду в разных городах.',
    ),
  };

  static final List<WeatherPostModel> _fakePosts = [
    WeatherPostModel(
      id: 'fake_1',
      authorId: 'user_anna',
      authorName: 'Анна Морозова',
      cityName: 'Санкт-Петербург',
      temperature: 17.4,
      weatherDescription: 'Переменная облачность',
      comment: 'Хорошая погода для прогулки, но лучше взять лёгкую куртку.',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    WeatherPostModel(
      id: 'fake_2',
      authorId: 'user_ivan',
      authorName: 'Иван Петров',
      cityName: 'Москва',
      temperature: 22.1,
      weatherDescription: 'Ясно',
      comment: 'Сегодня солнечно, прогноз совпал почти идеально.',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
  ];
}
