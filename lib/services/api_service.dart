import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:visit_tracking_app/models/questionnaire_model.dart';
import 'package:visit_tracking_app/models/user_model.dart';

class MockApiService {
  static const String _baseUrl = 'https://699055c7dcc9a4df204c6dee.mockapi.io/api/v1';


  Future<User?> login(String email, String password) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/register?email=$email&password=$password'));
      
      if (response.statusCode == 200) {
        final List<dynamic> users = json.decode(response.body);
        if (users.isNotEmpty) {
          return User.fromJson(users.first);
        }
      }
      return null;
    } catch (e) {
      debugPrint('Login error: $e');
      return null;
    }
  }

  Future<bool> register(String email, String password, String confirmPassword) async {
    try {
      final checkResponse = await http.get(Uri.parse('$_baseUrl/register?email=$email'));
      if (checkResponse.statusCode == 200) {
        final List<dynamic> existingUsers = json.decode(checkResponse.body);
        if (existingUsers.isNotEmpty) {
          return false; 
        }
      }

      final response = await http.post(
        Uri.parse('$_baseUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email, 
          'password': password,
          'confirm_password': confirmPassword,
        }),
      );
      
      return response.statusCode == 201;
    } catch (e) {
      debugPrint('Registration error: $e');
      return false;
    }
  }

  Future<List<Questionnaire>> getQuestionnaires() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/quetionnaireList'));
      
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Questionnaire.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load questionnaires');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<bool> syncSubmissions(List<Map<String, dynamic>> submissions) async {
    await _delay();
    return true;
  }

  Future<void> _delay() async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
