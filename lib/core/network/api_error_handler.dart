import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'api_error_model.dart';

abstract class ApiErrorHandler {
  final String message;
  ApiErrorHandler(this.message);

  @override
  String toString() => message;
}

class ServerFailure extends ApiErrorHandler {
  ServerFailure(super.message);

  factory ServerFailure.from(Object error) {
    if (error is DioException) return ServerFailure.fromDioException(error);
    if (error is AuthException) return ServerFailure.fromAuthException(error);
    if (error is PostgrestException) {
      return ServerFailure.fromPostgrestException(error);
    }
    if (error is SocketException) {
      return ServerFailure('No internet connection.');
    }
    if (error is TimeoutException) {
      return ServerFailure('Request took too long. Try again.');
    }
    return ServerFailure('Something went wrong. Please try again.');
  }

  factory ServerFailure.fromAuthException(AuthException error) {
    if (error is AuthRetryableFetchException) {
      return ServerFailure('Couldn’t connect. Please check your internet.');
    }
    if (error is AuthWeakPasswordException) {
      return ServerFailure(
        'Password is too weak. Please choose a stronger one.',
      );
    }

    return switch (error.code) {
      'invalid_credentials' => ServerFailure('Incorrect email or password.'),
      'email_not_confirmed' => ServerFailure(
        'Please confirm your email first.',
      ),
      'user_already_exists' ||
      'email_exists' => ServerFailure('This email is already registered.'),
      'weak_password' => ServerFailure(
        'Password is too weak. Please choose a stronger one.',
      ),
      'same_password' => ServerFailure(
        'New password must be different from the old one.',
      ),
      'user_not_found' => ServerFailure('No account found with this email.'),
      'signup_disabled' => ServerFailure('Sign up is currently disabled.'),
      'over_request_rate_limit' || 'over_email_send_rate_limit' =>
        ServerFailure('Too many attempts. Please wait a bit and try again.'),
      'session_expired' || 'session_not_found' => ServerFailure(
        'Your session has expired. Please log in again.',
      ),
      'otp_expired' => ServerFailure(
        'This link or code has expired. Please request a new one.',
      ),
      'validation_failed' || 'email_address_invalid' => ServerFailure(
        'Please check your email and password.',
      ),
      _
          when error.message.toLowerCase().contains(
            'invalid login credentials',
          ) =>
        ServerFailure('Incorrect email or password.'),
      _ => ServerFailure('Authentication failed. Please try again.'),
    };
  }

  factory ServerFailure.fromPostgrestException(PostgrestException error) {
    return switch (error.code) {
      '23505' => ServerFailure('This item already exists.'),
      '23503' => ServerFailure(
        'This item is linked to something that doesn’t exist.',
      ),
      '23502' => ServerFailure('A required field is missing.'),
      '42501' => ServerFailure('You don’t have permission to do this.'),
      'PGRST116' => ServerFailure('We couldn’t find what you’re looking for.'),
      'PGRST301' => ServerFailure(
        'Your session has expired. Please log in again.',
      ),
      _ => ServerFailure('Something went wrong. Please try again.'),
    };
  }

  factory ServerFailure.fromDioException(DioException error) {
    try {
      if (error.response != null) {
        final statusCode = error.response?.statusCode ?? 500;
        final data = error.response?.data;

        if (data is Map<String, dynamic>) {
          final apiError = ApiErrorModel.fromJson(data);
          return ServerFailure.fromResponse(statusCode, apiError.message ?? '');
        }

        if (data is String) {
          return ServerFailure.fromResponse(statusCode, data);
        }

        return ServerFailure.fromResponse(
          statusCode,
          'Something went wrong. Please try again.',
        );
      }

      switch (error.type) {
        case .connectionTimeout:
          return ServerFailure(
            'Connection timed out. Please check your internet.',
          );
        case .sendTimeout:
          return ServerFailure('Request took too long. Try again.');
        case .receiveTimeout:
          return ServerFailure('Server took too long to respond.');
        case .badCertificate:
          return ServerFailure('Secure connection failed. Please try again.');
        case .badResponse:
          return ServerFailure('Server returned an unexpected response.');
        case .cancel:
          return ServerFailure('Request was cancelled.');
        case .connectionError:
          return ServerFailure('Couldn’t connect. Please check your internet.');
        case .unknown:
          if (error.message?.contains('SocketException') ?? false) {
            return ServerFailure('No internet connection.');
          }
          return ServerFailure('Something went wrong. Please try again later.');
        case .transformTimeout:
          return ServerFailure('Request took too long. Try again.');
      }
    } catch (e) {
      return ServerFailure('Something went wrong. Please try again.');
    }
  }

  factory ServerFailure.fromResponse(int statusCode, String message) {
    switch (statusCode) {
      case 400:
        return ServerFailure('Invalid request. Please check your input.');
      case 401:
        return ServerFailure('Your session has expired. Please log in again.');
      case 403:
        return ServerFailure('You don’t have permission to do this.');
      case 404:
        return ServerFailure('We couldn’t find what you’re looking for.');
      case 405:
        return ServerFailure('Action not allowed. Please try again.');
      case 409:
        return ServerFailure('There’s a conflict. Please try again.');
      case 500:
        return ServerFailure('Server error. Please try again later.');
      case 503:
        return ServerFailure('Server is busy. Please try again later.');
      default:
        return ServerFailure('Error $statusCode: Something went wrong.');
    }
  }
}
