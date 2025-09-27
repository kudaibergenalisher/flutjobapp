import 'package:flutter/material.dart';

enum JobStatus { none, applied, expires }

class Job {
  final String title;
  final String company;
  final String salary;
  final String tag;
  final JobStatus status;
  final String? logoAsset;

  final String? applyBefore;
  final String? nature;
  final String? location;
  final String? description;
  final List<String>? responsibilities;

  const Job({
    required this.title,
    required this.company,
    required this.salary,
    required this.tag,
    this.status = JobStatus.none,
    this.logoAsset,

    this.applyBefore,
    this.nature,
    this.location,
    this.description,
    this.responsibilities,
  });
}