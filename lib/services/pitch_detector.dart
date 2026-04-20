import 'dart:math';

class PitchDetector {
  static const double _threshold = 0.15;
  static const int _minFrequency = 60;
  static const int _maxFrequency = 600;

  final int sampleRate;

  PitchDetector({this.sampleRate = 44100});

  double detectPitch(List<double> audioBuffer) {
    final int bufferSize = audioBuffer.length;
    final int halfSize = bufferSize ~/ 2;

    final int minTau = (sampleRate / _maxFrequency).floor();
    final int maxTau = (sampleRate / _minFrequency).floor();

    if (maxTau >= halfSize) {
      return 0.0;
    }

    final List<double> yinBuffer = List<double>.filled(halfSize, 0.0);

    for (int tau = 0; tau < halfSize; tau++) {
      double sum = 0.0;
      for (int i = 0; i < halfSize; i++) {
        final double delta = audioBuffer[i] - audioBuffer[i + tau];
        sum += delta * delta;
      }
      yinBuffer[tau] = sum;
    }

    yinBuffer[0] = 1.0;
    double runningSum = 0.0;
    for (int tau = 1; tau < halfSize; tau++) {
      runningSum += yinBuffer[tau];
      yinBuffer[tau] = yinBuffer[tau] * tau / runningSum;
    }

    int tauEstimate = -1;
    for (int tau = minTau; tau < maxTau; tau++) {
      if (yinBuffer[tau] < _threshold) {
        while (tau + 1 < maxTau && yinBuffer[tau + 1] < yinBuffer[tau]) {
          tau++;
        }
        tauEstimate = tau;
        break;
      }
    }

    if (tauEstimate == -1) {
      return 0.0;
    }

    final double refinedTau = _parabolicInterpolation(yinBuffer, tauEstimate);

    if (refinedTau < minTau || refinedTau > maxTau) {
      return 0.0;
    }

    final double frequency = sampleRate / refinedTau;

    if (frequency < _minFrequency || frequency > _maxFrequency) {
      return 0.0;
    }

    return frequency;
  }

  double _parabolicInterpolation(List<double> yinBuffer, int tau) {
    if (tau <= 0 || tau >= yinBuffer.length - 1) {
      return tau.toDouble();
    }

    final double s0 = yinBuffer[tau - 1];
    final double s1 = yinBuffer[tau];
    final double s2 = yinBuffer[tau + 1];

    final double adjustment = (s2 - s0) / (2.0 * (2.0 * s1 - s2 - s0));

    if (adjustment.isNaN || adjustment.isInfinite) {
      return tau.toDouble();
    }

    return tau + adjustment;
  }

  static double frequencyToCents(double detected, double target) {
    if (detected <= 0 || target <= 0) return 0.0;
    return 1200.0 * log(detected / target) / log(2);
  }
}
