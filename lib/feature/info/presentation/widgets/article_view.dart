
import 'package:acne_detection/core/utils/colors/app_colors.dart';
import 'package:acne_detection/feature/info/presentation/view_model/article_cubit/articles_cubit.dart';
import 'package:acne_detection/feature/info/presentation/widgets/article_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArticlesTab extends StatelessWidget {
  const ArticlesTab({super.key});

  @override
  Widget build(BuildContext context) {
    
    
    
      return BlocBuilder<ArticlesCubit, ArticlesState>(
      builder: (context, state) {
        if (state is ArticlesSuccess) {
          final articles = state.articles;
          return ListView.builder(
            padding: const EdgeInsets.only(top: 8),
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return ArticleCard(article: article);
            },
          );
        } else if (state is ArticlesFailure) {
          return Center(child: Text(state.errorMessage));
        } else {
     
               return Center(child: CircularProgressIndicator(color: AppColors.gold,));
            }
  });

          
        }
        
      }
      

