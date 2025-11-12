abstract class Usecase<Returns, Params> {
  Future<Returns> call(Params params);
}

class NoParams {}
