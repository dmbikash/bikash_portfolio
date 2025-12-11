import '../data/global_info_data.dart';
import '../data/about_data.dart';
import '../data/projects_data.dart';
import '../data/education_data.dart';
import '../data/experience_data.dart';
import '../data/cv_data.dart';
import '../models/about.dart';
import '../models/cv_config.dart';
import '../models/education.dart';
import '../models/experience.dart';
import '../models/global_info.dart';
import '../models/portfolio_data.dart';
import '../models/project.dart';

class PortfolioRepository {
  PortfolioData loadPortfolio() {
    final globalInfo = GlobalInfo.fromJson(globalInfoJson);
    final about = AboutInfo.fromJson(aboutJson);
    final projects = projectsJson.map(Project.fromJson).toList();
    final education = educationJson.map(Education.fromJson).toList();
    final experience = experienceJson.map(Experience.fromJson).toList();
    final cvConfig = CvConfig.fromJson(cvJson);

    return PortfolioData(
      globalInfo: globalInfo,
      about: about,
      projects: projects,
      educationList: education,
      experienceList: experience,
      cvConfig: cvConfig,
    );
  }

  Project? getProjectById(String id) {
    final list = projectsJson.map(Project.fromJson).toList();
    try {
      return list.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}
