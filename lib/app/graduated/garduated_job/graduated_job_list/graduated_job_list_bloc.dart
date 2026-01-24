import 'package:ufe/app/graduated/graduated_home/models/job_model.dart';
import 'package:ufe/config/io_bloc.dart';

class GraduatedJobsListBloc extends IOBloc {
  final List<JobModel> listItem;

  GraduatedJobsListBloc({required this.listItem});
}
