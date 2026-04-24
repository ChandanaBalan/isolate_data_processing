abstract class Failure {
  final String message;
  Failure(this.message);
}

class ProcessingFailure extends Failure {
  ProcessingFailure(String msg) : super(msg);
}