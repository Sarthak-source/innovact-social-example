import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/search_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/features/home/domain/entities/team.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';
import 'package:shimmer/shimmer.dart';

class SearchScreen extends HookWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController = useTextEditingController();
    final filteredUsers = useState<List<User>>([]);
    final cubit = context.read<HomeCubit>();

    useEffect(() {
      // Fetch users initially
      cubit.getUsers();

      // Listener to filter users based on the search query
      searchController.addListener(() {
        final query = searchController.text.toLowerCase();

        // Filtering users based on the query
        filteredUsers.value = cubit.state.users.where((user) {
          final matchesFirstName = user.firstName.toLowerCase().contains(query);
          final matchesLastName = user.lastName.toLowerCase().contains(query);
          final matchesUserName = user.userName.toLowerCase().contains(query);
          final matchesSkills = user.skills.any((skill) => skill.skill
              .toLowerCase()
              .contains(query)); // Modified to match skill name
          final matchesInterests = user.areaOfInterest.any((interest) =>
              interest.interest
                  .toLowerCase()
                  .contains(query)); // Modified to match interest name

          return matchesFirstName ||
              matchesLastName ||
              matchesUserName ||
              matchesSkills ||
              matchesInterests;
        }).toList();
      });

      // Clean up listener on dispose
      return searchController.dispose;
    }, [cubit]);

    return Scaffold(
      appBar: AppBar(
        title: SearchField(controller: searchController),
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 50,
        leading: IconButton(
          padding: EdgeInsets.zero,
          icon: SvgIconWidget(
            assetName: 'assets/back_icon.svg',
            size: 30,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.isLoading) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ListView.separated(
                itemCount: 10, // Placeholder item count
                separatorBuilder: (context, index) =>
                    Divider(color: Colors.grey.shade300, thickness: 1),
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.grey.shade300,
                      ),
                    ),
                    title: Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: Container(
                        height: 16,
                        width: double.infinity,
                        color: Colors.grey.shade300,
                      ),
                    ),
                    subtitle: Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: Container(
                        height: 14,
                        width: MediaQuery.of(context).size.width * 0.5,
                        color: Colors.grey.shade300,
                      ),
                    ),
                  );
                },
              ),
            );
          }

          final users =
              searchController.text.isEmpty ? state.users : filteredUsers.value;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Search keyword',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: [
                    'IOS developer',
                    'Backend engineer',
                    'Designer',
                    'Legal head',
                    'Marketer',
                  ].map((keyword) {
                    return InkWell(
                      onTap: () {
                        searchController.text = keyword;
                      },
                      child: BuildKeywordChip(
                        keyword: keyword,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                //   CustomDropdown(
                //   label: "Select your degree",
                //   hint: 'Select your degree',
                //   selectedValue: "B.Sc in Computer Science",
                //   items: [
                //     "B.Sc in Computer Science",
                //     "B.A in Business Management",
                //     // Add more degrees here
                //   ],
                //   onChanged: (value) {
                //     //selectedDegree.value = value;
                //   },
                // ),
                Expanded(
                  child: ListView.separated(
                    itemCount: users.length,
                    separatorBuilder: (context, index) =>
                        Divider(color: Colors.grey.shade300, thickness: 1),
                    itemBuilder: (context, index) {
                      final user = users[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: user.avatar != null
                              ? NetworkImage(user.avatar!)
                              : null,
                          child: user.avatar == null
                              ? const Icon(Icons.person)
                              : null,
                        ),
                        title: Text('${user.firstName} ${user.lastName}'),
                        subtitle: Text(user.role),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
