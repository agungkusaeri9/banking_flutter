import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';

class BranchPage extends StatelessWidget {
  const BranchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> branches = List.generate(30, (index) {
      return {
        "name": "Bank Branch #$index",
        "distance": "${(index + 1) * 500} m",
      };
    });
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            context.go(AppRoutes.searchPage);
          },
        ),
        title: Text("Branch", style: AppTextStyles.title2),
      ),
      body: Stack(
        children: [
          // Peta
          Container(
            height: double.infinity,
            width: double.infinity,
            color: Colors.amber,
          ),
          // GoogleMap(...),

          // Bottom Sheet
          DraggableScrollableSheet(
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Column(
                  children: [
                    // drag handle
                    Container(
                      height: 4,
                      width: 40,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    // search bar
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          hintText: "Bank",
                          hintStyle: AppTextStyles.caption2,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    // daftar bank
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: branches.length,
                        itemBuilder: (context, index) {
                          final branch = branches[index];
                          return ListTile(
                            leading: const Icon(Icons.location_on,
                                color: Colors.blue),
                            title: Text(branch["name"]!),
                            trailing: Text(branch["distance"]!),
                          );
                        },
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
