import 'package:flutter/material.dart';
import 'nav_bar.dart';

class StudyMaterialsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [CColors.white, CColors.scaffoldBackgroundColor],
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.library_books,
                      color: CColors.primaryColor,
                      size: 28,
                    ),
                    SizedBox(width: 12),
                    Text(
                      "Study Materials",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: CColors.textColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text(
                  "Access all your study resources in one place",
                  style: TextStyle(color: CColors.greyColor, fontSize: 14),
                ),
                SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStudyMaterialItem(
                        Icons.picture_as_pdf,
                        'PDFs',
                        Colors.red,
                      ),
                      SizedBox(width: 16),
                      _buildStudyMaterialItem(
                        Icons.video_library,
                        'Videos',
                        Colors.purple,
                      ),
                      SizedBox(width: 16),
                      _buildStudyMaterialItem(
                        Icons.quiz,
                        'Quizzes',
                        Colors.green,
                      ),
                      SizedBox(width: 16),
                      _buildStudyMaterialItem(
                        Icons.notes,
                        'Notes',
                        Colors.orange,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStudyMaterialItem(IconData icon, String text, Color color) {
    return Container(
      width: 60, // Fixed width to prevent overflow
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(height: 6),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: CColors.textColor,
            ),
          ),
        ],
      ),
    );
  }
}
