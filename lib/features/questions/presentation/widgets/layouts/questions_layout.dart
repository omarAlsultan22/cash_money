import 'package:flutter/scheduler.dart';
import '../../screens/answer_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:cash_money/core/constants/app_sizes.dart';
import 'package:cash_money/core/constants/app_colors.dart';
import 'package:cash_money/core/constants/app_spaces.dart';
import '../../../../../core/data/models/message_result.dart';
import '../../../../../core/presentation/widgets/build_snack_bar.dart';
import 'package:cash_money/core/presentation/widgets/icon_button_widget.dart';
import 'package:cash_money/features/questions/data/models/questions_result.dart';


class BuildQuestionsScreen extends StatefulWidget {
  bool isLoading;
  final VoidCallback loadMoreData;
  final QuestionsData questionsData;
  final MessageResult? messageResult;
  BuildQuestionsScreen({
    super.key,
    this.messageResult,
    required this.isLoading,
    required this.loadMoreData,
    required this.questionsData
  });

  @override
  State<BuildQuestionsScreen> createState() => _BuildQuestionsScreenState();
}

class _BuildQuestionsScreenState extends State<BuildQuestionsScreen> {
  final ScrollController _scrollController = ScrollController();

  static const _specificPosition = AppSizes.medium;
  static const _paddingForAll = EdgeInsets.all(16.0);
  static final _borderRadius = BorderRadius.circular(AppSizes.radius);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScrollData);
  }

  @override
  void didUpdateWidget(covariant BuildQuestionsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.messageResult != null) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _showMessageResult(widget.messageResult);
      });
      setState(() {});
    }
  }

  void _showMessageResult(MessageResult? messageResult) {
    BuildSnackBar.show(
        context: context,
        message: messageResult!.message!,
        backgroundColor: messageResult.color!
    );
  }

  void _onScrollData() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - _specificPosition &&
        widget.questionsData.hasMore && !widget.isLoading) {
      widget.isLoading = true;
      widget.loadMoreData();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollController.removeListener(_onScrollData);
    super.dispose();
  }

  Widget _widgetBuilder() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.brown_800,
        appBar: AppBar(
            backgroundColor: AppColors.transparent,
            scrolledUnderElevation: AppSizes.none,
            elevation: AppSizes.none,
            title: const Text(
              'Questions ',
              style: TextStyle(
                fontSize: AppSizes.fontSize_24,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),
            ),
            leading: const IconButtonWidget()
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.brown_900,
                AppColors.brown_700,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: ListView.separated(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            padding: _paddingForAll,
            itemCount: widget.questionsData.length + 1,
            itemBuilder: (context, index) {
              if (index < widget.questionsData.length) {
                final question = widget.questionsData.getQuestionModel(index);
                final correctAnswer = question.answers.firstWhere(
                      (a) => a.isCorrect,
                  orElse: () => question.answers.first,
                );

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: _borderRadius,
                  ),
                  color: AppColors.brown_600,
                  child: InkWell(
                    borderRadius: _borderRadius,
                    onTap: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) =>
                              AnswerScreen(
                                answer: correctAnswer.answer,
                              ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: _paddingForAll,
                      child: Text(
                        question.question,
                        style: const TextStyle(
                          fontSize: AppSizes.fontSize_18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.amber_500,
                        ),
                      ),
                    ),
                  ),
                );
              } else {
                return Center(
                  child: widget.questionsData.hasMore
                      ? const CircularProgressIndicator(color: AppColors.white)
                      : const SizedBox(),
                );
              }
            },
            separatorBuilder: (context, index) =>
            AppSpaces.vertical_8,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _widgetBuilder();
  }
}

