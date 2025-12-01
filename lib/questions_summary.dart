import 'package:flutter/material.dart';

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary(this.summaryData, {super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(context) {
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
              return  Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(((data['question_index'] as int)+ 1).toString(),
                  textAlign: TextAlign.left,
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
                  Expanded(
                    child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data['question'] as String ,
                       style: const TextStyle(color: Colors.white,
                       fontSize: 20,
                       ),
                       ),
                      const SizedBox(height: 5),
                      Text(data['user_answer'] as String,
                      style: const TextStyle(
                        fontSize: 16, color: Colors.white
                      ),),
                      Text(data['correct_answer'] as String,
                        style:
                            const TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ],),
                  )
                ],
              );
            }).toList(),      
        ),
      ),
    );
  }
}
