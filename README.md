# Network Calls in Flutter

This tutorial covers everything you need to fetch data from an API and show it in a Flutter app: making requests, handling async code, parsing JSON, showing loading/error states, and a couple of common patterns.

We'll use the free [JSONPlaceholder] (https://jsonplaceholder.typicode.com) API for examples, so you can copy-paste and run everything as you go.

---

## 1. Add the `http` package

Flutter doesn't ship networking built in — you add a package for it. Open `pubspec.yaml` and add:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.2.0
```

Then run:

```bash
flutter pub get
```

---

## 2. The core idea: `Future` and `async`/`await`

A network call takes time — it doesn't return instantly. Dart represents "a value that will arrive later" as a `Future`.

```dart
Future<String> greet() async {
  await Future.delayed(Duration(seconds: 1));
  return "hello";
}
```

- `async` marks a function as one that does asynchronous work.
- `await` pauses *that function* (not the whole app) until the `Future` completes.
- The return type is always wrapped in `Future<T>`.

You'll use this pattern for every network call.

---

## 3. Your first GET request

```dart
import 'package:http/http.dart' as http;

Future<void> fetchPost() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts/1'),
  );

  if (response.statusCode == 200) {
    print(response.body); // raw JSON string
  } else {
    print('Request failed: ${response.statusCode}');
  }
}
```

Key points:
- `http.get()` returns a `Future<Response>`.
- `response.statusCode` — always check this. `200` means success; `4xx`/`5xx` means something went wrong.
- `response.body` is a **raw JSON string**, not a Dart object yet.

---

## 4. Parsing JSON into Dart objects

Turning a JSON string into something usable happens in two steps: decode the string into a `Map`, then map that into a proper Dart class.

### Step 1 — decode

```dart
import 'dart:convert';

Map<String, dynamic> data = jsonDecode(response.body);
```

### Step 2 — create a model class

Don't work with raw `Map<String, dynamic>` throughout your app — it's easy to typo a key and get a silent `null`. Wrap it in a model:

```dart
class Post {
  final int id;
  final String title;
  final String body;

  Post({required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
```

Now parsing looks like:

```dart
Future<Post> fetchPost() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts/1'),
  );

  if (response.statusCode == 200) {
    return Post.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load post');
  }
}
```

Notice: on failure, we `throw` instead of returning something. This lets the calling code handle errors with try/catch, and it's what makes `FutureBuilder` (next section) automatically show an error state.

---

## 5. Parsing a JSON **list**

Most endpoints return a list, not a single object:

```dart
Future<List<Post>> fetchPosts() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
  );

  if (response.statusCode == 200) {
    final List<dynamic> jsonList = jsonDecode(response.body);
    return jsonList.map((json) => Post.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load posts');
  }
}
```

`jsonDecode` on a JSON array gives you a `List<dynamic>`. `.map(...).toList()` converts each raw map into a `Post`.

---

## 6. Showing it in the UI with `FutureBuilder`

`FutureBuilder` rebuilds itself as a `Future` moves through its states (waiting → data / error). It's the simplest way to connect a network call to your widget tree.

```dart
class PostListScreen extends StatefulWidget {
  const PostListScreen({super.key});

  @override
  State<PostListScreen> createState() => _PostListScreenState();
}

class _PostListScreenState extends State<PostListScreen> {
  late Future<List<Post>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _postsFuture = fetchPosts(); // call once, store the Future
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: FutureBuilder<List<Post>>(
        future: _postsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final posts = snapshot.data!;
          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(posts[index].title),
                subtitle: Text(posts[index].body),
              );
            },
          );
        },
      ),
    );
  }
}
```

**Common mistake:** don't call `fetchPosts()` directly inside `build()`. `build()` runs many times (on every rebuild), so you'd fire a new network request every time. Call it once in `initState()` and store the `Future` in a field, like above.

---

## 7. POST requests (sending data)

```dart
Future<Post> createPost(String title, String body) async {
  final response = await http.post(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'title': title,
      'body': body,
      'userId': 1,
    }),
  );

  if (response.statusCode == 201) {
    return Post.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to create post');
  }
}
```

Notes:
- `jsonEncode` turns a Dart `Map` into a JSON string — the reverse of `jsonDecode`.
- Set the `Content-Type` header so the server knows how to parse the body.
- `201` is the conventional "created" status code for a successful POST.

---

## 8. Handling errors properly

Network calls fail for reasons beyond bad status codes: no internet, timeouts, malformed JSON. Wrap calls in try/catch and consider a timeout:

```dart
Future<List<Post>> fetchPosts() async {
  try {
    final response = await http
        .get(Uri.parse('https://jsonplaceholder.typicode.com/posts'))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception('Server error: ${response.statusCode}');
    }
  } on SocketException {
    throw Exception('No internet connection');
  } on TimeoutException {
    throw Exception('Request timed out');
  } catch (e) {
    throw Exception('Something went wrong: $e');
  }
}
```

(Add `import 'dart:io';` for `SocketException` and `import 'dart:async';` for `TimeoutException`.)

---

## 9. A simple, reusable API service

Once you have more than one or two endpoints, put them in one class instead of scattering `http.get` calls across widgets:

```dart
class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Post>> getPosts() async {
    final response = await http.get(Uri.parse('$_baseUrl/posts'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Post.fromJson(json)).toList();
    }
    throw Exception('Failed to load posts');
  }

  Future<Post> getPost(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/posts/$id'));
    if (response.statusCode == 200) {
      return Post.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to load post $id');
  }
}
```

Widgets then just do `ApiService().getPosts()` — the UI code doesn't need to know about URLs, headers, or JSON.

---

## 10. Quick reference: `http` vs `dio`

For beginners, `http` is enough — it's lightweight and covers 90% of needs. Once you outgrow it (need interceptors, automatic retries, easier file uploads, request cancellation), look at the [`dio`](https://pub.dev/packages/dio) package. Same core concepts apply — worth learning `http` first so the underlying model is clear.

---

## 11. Doing it with `dio`

`dio` is a more full-featured HTTP client. It auto-decodes JSON for you, has built-in timeouts, interceptors (for things like attaching auth tokens to every request), and cleaner error handling. Here's the same app rebuilt with it.

### Add the package

```yaml
dependencies:
  dio: ^5.4.0
```

```bash
flutter pub get
```

### GET request

```dart
import 'package:dio/dio.dart';

final dio = Dio();

Future<Post> fetchPost() async {
  final response = await dio.get('https://jsonplaceholder.typicode.com/posts/1');
  return Post.fromJson(response.data); // already decoded — no jsonDecode needed
}
```

The big difference from `http`: `response.data` is already a `Map<String, dynamic>` (or `List<dynamic>`). Dio decodes JSON automatically, so you skip `jsonDecode` entirely.

### GET a list

```dart
Future<List<Post>> fetchPosts() async {
  final response = await dio.get('https://jsonplaceholder.typicode.com/posts');
  final List<dynamic> jsonList = response.data;
  return jsonList.map((json) => Post.fromJson(json)).toList();
}
```

### POST request

```dart
Future<Post> createPost(String title, String body) async {
  final response = await dio.post(
    'https://jsonplaceholder.typicode.com/posts',
    data: {
      'title': title,
      'body': body,
      'userId': 1,
    },
  );
  return Post.fromJson(response.data);
}
```

No manual `jsonEncode` or `Content-Type` header — Dio sets JSON content type by default when you pass a `Map` to `data`.

### Error handling with `DioException`

Dio throws a `DioException` for any non-2xx response or network failure, so you catch one specific type instead of juggling status-code checks:

```dart
Future<List<Post>> fetchPosts() async {
  try {
    final response = await dio.get('https://jsonplaceholder.typicode.com/posts');
    final List<dynamic> jsonList = response.data;
    return jsonList.map((json) => Post.fromJson(json)).toList();
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw Exception('Request timed out');
    } else if (e.response != null) {
      throw Exception('Server error: ${e.response?.statusCode}');
    } else {
      throw Exception('Network error: ${e.message}');
    }
  }
}
```

### Setting timeouts and a base URL once

Instead of repeating the full URL and a `.timeout()` on every call, configure `Dio` once and reuse it:

```dart
final dio = Dio(
  BaseOptions(
    baseUrl: 'https://jsonplaceholder.typicode.com',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ),
);

// now calls just use the path:
final response = await dio.get('/posts');
```

### Interceptors — attaching an auth token automatically

This is the feature that usually makes people switch from `http` to `dio`. Instead of adding a header to every single request, you add it once:

```dart
dio.interceptors.add(
  InterceptorsWrapper(
    onRequest: (options, handler) {
      options.headers['Authorization'] = 'Bearer YOUR_TOKEN_HERE';
      return handler.next(options);
    },
    onError: (error, handler) {
      // e.g. log errors, or trigger a re-login on 401
      return handler.next(error);
    },
  ),
);
```

Every request made through this `dio` instance now carries the token automatically.

### Same `ApiService` pattern, with dio

```dart
class ApiService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'),
  );

  Future<List<Post>> getPosts() async {
    final response = await _dio.get('/posts');
    final List<dynamic> jsonList = response.data;
    return jsonList.map((json) => Post.fromJson(json)).toList();
  }

  Future<Post> getPost(int id) async {
    final response = await _dio.get('/posts/$id');
    return Post.fromJson(response.data);
  }
}
```

### `http` vs `dio` — which to teach first?

| | `http` | `dio` |
|---|---|---|
| JSON decoding | manual (`jsonDecode`) | automatic |
| Timeouts | manual `.timeout()` per call | configured once in `BaseOptions` |
| Base URL / shared headers | repeat every call, or wrap yourself | `BaseOptions` |
| Auth tokens on every request | manual, per call | `Interceptors` |
| Error handling | check `statusCode` yourself | single `DioException` type |
| Package size | tiny | larger |
| Good for | learning the fundamentals | real production apps |

The advice most Flutter teams follow: **learn `http` first** so the request/response/JSON cycle is clear with nothing hidden, then **switch to `dio`** for anything beyond a toy project — it removes boilerplate once you already understand what it's doing under the hood.

---

## Recap checklist

- [ ] Add `http` to `pubspec.yaml`
- [ ] Write an `async` function that does `await http.get(...)`
- [ ] Check `response.statusCode`
- [ ] `jsonDecode` the body, map it to a model class with `fromJson`
- [ ] Call the fetch function once in `initState`, not in `build`
- [ ] Use `FutureBuilder` to show loading / error / data states
- [ ] Wrap real-world calls in try/catch and consider a timeout
- [ ] Once you have multiple endpoints, group them in a service class
- [ ] When ready for production-grade apps, switch to `dio` for auto JSON decoding, `BaseOptions`, and interceptors
