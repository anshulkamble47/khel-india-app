import 'package:flutter/material.dart';

class FitnessTestInfo {
  final String testName;
  final String videoPath; // path to the video in assets/videos/
  final List<String> instructions;

  FitnessTestInfo({
    required this.testName,
    required this.videoPath,
    required this.instructions,
  });
}

final List<FitnessTestInfo> fitnessTests = [
  FitnessTestInfo(
    testName: "Sit and Reach",
    videoPath: "assets/videos/vetical_jump.mp4",
    instructions: [
      "Stand with feet shoulder-width apart, knees slightly bent.",
      "Lower into a quarter squat, swinging arms back to build momentum.",
      "Explode upwards, extending hips, knees, and ankles simultaneously.",
      "Reach as high as possible at the peak of the jump, touching a marker if available.",
      "Land softly on the balls of your feet, bending knees to absorb impact.",
      "Ensure entire body is within the recording frame to capture full movement and height.",
    ],
  ),
  FitnessTestInfo(
    testName: "Vertical Jump",
    videoPath: "assets/videos/vetical_jump.mp4",
    instructions: [
      "Stand with feet shoulder-width apart, knees slightly bent.",
      "Lower into a quarter squat, swinging arms back to build momentum.",
      "Explode upwards, extending hips, knees, and ankles simultaneously.",
      "Reach as high as possible at the peak of the jump, touching a marker if available.",
      "Land softly on the balls of your feet, bending knees to absorb impact.",
      "Ensure entire body is within the recording frame to capture full movement and height.",
    ],
  ),
  FitnessTestInfo(
    testName: "Broad Jump",
    videoPath: "assets/videos/vetical_jump.mp4",
    instructions: [
      "Stand with feet shoulder-width apart, knees slightly bent.",
      "Lower into a quarter squat, swinging arms back to build momentum.",
      "Explode upwards, extending hips, knees, and ankles simultaneously.",
      "Reach as high as possible at the peak of the jump, touching a marker if available.",
      "Land softly on the balls of your feet, bending knees to absorb impact.",
      "Ensure entire body is within the recording frame to capture full movement and height.",
    ],
  ),
  FitnessTestInfo(
    testName: "Medicine Ball Throw",
    videoPath: "assets/videos/vetical_jump.mp4",
    instructions: [
      "Stand with feet shoulder-width apart, knees slightly bent.",
      "Lower into a quarter squat, swinging arms back to build momentum.",
      "Explode upwards, extending hips, knees, and ankles simultaneously.",
      "Reach as high as possible at the peak of the jump, touching a marker if available.",
      "Land softly on the balls of your feet, bending knees to absorb impact.",
      "Ensure entire body is within the recording frame to capture full movement and height.",
    ],
  ),
  FitnessTestInfo(
    testName: "Standing Start",
    videoPath: "assets/videos/vetical_jump.mp4",
    instructions: [
      "Stand with feet shoulder-width apart, knees slightly bent.",
      "Lower into a quarter squat, swinging arms back to build momentum.",
      "Explode upwards, extending hips, knees, and ankles simultaneously.",
      "Reach as high as possible at the peak of the jump, touching a marker if available.",
      "Land softly on the balls of your feet, bending knees to absorb impact.",
      "Ensure entire body is within the recording frame to capture full movement and height.",
    ],
  ),
  FitnessTestInfo(
    testName: "Shuttle Run",
    videoPath: "assets/videos/vetical_jump.mp4",
    instructions: [
      "Stand with feet shoulder-width apart, knees slightly bent.",
      "Lower into a quarter squat, swinging arms back to build momentum.",
      "Explode upwards, extending hips, knees, and ankles simultaneously.",
      "Reach as high as possible at the peak of the jump, touching a marker if available.",
      "Land softly on the balls of your feet, bending knees to absorb impact.",
      "Ensure entire body is within the recording frame to capture full movement and height.",
    ],
  ),
  FitnessTestInfo(
    testName: "Sit-Ups",
    videoPath: "assets/videos/vetical_jump.mp4",
    instructions: [
      "Stand with feet shoulder-width apart, knees slightly bent.",
      "Lower into a quarter squat, swinging arms back to build momentum.",
      "Explode upwards, extending hips, knees, and ankles simultaneously.",
      "Reach as high as possible at the peak of the jump, touching a marker if available.",
      "Land softly on the balls of your feet, bending knees to absorb impact.",
      "Ensure entire body is within the recording frame to capture full movement and height.",
    ],
  ),
  FitnessTestInfo(
    testName: "Endurance Run",
    videoPath: "assets/videos/vetical_jump.mp4",
    instructions: [
      "Stand with feet shoulder-width apart, knees slightly bent.",
      "Lower into a quarter squat, swinging arms back to build momentum.",
      "Explode upwards, extending hips, knees, and ankles simultaneously.",
      "Reach as high as possible at the peak of the jump, touching a marker if available.",
      "Land softly on the balls of your feet, bending knees to absorb impact.",
      "Ensure entire body is within the recording frame to capture full movement and height.",
    ],
  ),
];
