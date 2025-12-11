import 'about.dart';
import 'cv_config.dart';
import 'education.dart';
import 'experience.dart';
import 'global_info.dart';
import 'project.dart';

class PortfolioData {
  final GlobalInfo globalInfo;
  final AboutInfo about;
  final List<Project> projects;
  final List<Education> educationList;
  final List<Experience> experienceList;
  final CvConfig cvConfig;

  PortfolioData({
    required this.globalInfo,
    required this.about,
    required this.projects,
    required this.educationList,
    required this.experienceList,
    required this.cvConfig,
  });
}
