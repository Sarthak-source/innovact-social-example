# Inovact

Inovact social

Inovact is a social networking platform built with Flutter, offering an engaging space for users to connect, share ideas, and collaborate. The platform integrates modern features like authentication, messaging, and real-time communication.

# **Project Structure**

The Inovact project is organized into several key components that allow for modular development. 
Below is a high-level overview of the project structure:

# **core/**

This directory contains essential components and utilities used throughout the project, including:

**`common_widgets/`**: Contains reusable UI components, such as buttons, text fields, icons, and dialogs.

**`constants/`**: Holds global constants for APIs, colors, text styles, and enums.

**`extensions/`**: Contains extension methods for commonly used data types to enhance functionality.

**`network/`**: Includes networking code to handle HTTP requests and responses, using the Dio package.

**`shared_cubits/`**: Shared state management logic for global data using flutter_bloc.

**`utils/`**: Utility functions for handling operations like showing dialogs, error handling, and calculating time differences.

# **features/**

Each feature in the app is contained within its own directory, following a clean architecture pattern (data, domain, presentation layers). Key features include:

**`add_post/:`** Allows users to create and add posts. 📝

**`auth/:`** Handles user authentication (login, signup). 🔐

**`connections/:`** Manages user connections and social network functionalities. 🌐

**`home/:`** Displays the main feed of ideas, projects, and collaborations. 🏠

**`landing/:`** Initial onboarding and welcome screens. 🌟

**`messages/:`** Manages user-to-user messaging functionality. 💬

**`on_boarding/:`** Guides new users through the app's introductory flow. 🚀

**`profile/:`** Manages user profiles, including settings and preferences. 👤

**`sign_up/:`** Handles user registration and account creation. ✍️

**`splash/:`** Displays a splash screen when the app is launched. 🌊

**`teams/:`** Manages creation and management of user teams. 👥


**Folder structure**

```
.
├── core
│   ├── common_widgets
│   │   ├── bottom_animation_bar.dart
│   │   ├── chat_text_field.dart
│   │   ├── custom_bottom_nav_bar.dart
│   │   ├── custom_dialog.dart
│   │   ├── custom_drop_down.dart
│   │   ├── custom_text_field.dart
│   │   ├── icon_toggle_switch.dart
│   │   ├── join_team_button.dart
│   │   ├── key_word_chip.dart
│   │   ├── message_bubble.dart
│   │   ├── search_app_bar.dart
│   │   ├── search_field.dart
│   │   └── svg_icon.dart
│   ├── constants
│   │   ├── api_constants.dart
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   ├── couldiary_service.dart
│   │   └── enums.dart
│   ├── extensions
│   │   ├── bool_ext.dart
│   │   ├── date_ext.dart
│   │   ├── list_ext.dart
│   │   ├── loader_status_ext.dart
│   │   ├── responsive_ext.dart
│   │   └── string_ext.dart
│   ├── network
│   │   └── network_dio.dart
│   ├── shared_cubits
│   │   ├── bloc_provider_list.dart
│   │   └── profile_cubit
│   │       ├── profile_cubit.dart
│   │       └── profile_state.dart
│   └── utils
│       ├── custom_dialog.dart
│       ├── either.dart
│       ├── failure.dart
│       ├── next_screen.dart
│       ├── snackbar.dart
│       └── time_difference_handle.dart
├── features
│   ├── add_post
│   │   ├── data
│   │   │   ├── data_sources
│   │   │   │   └── add_post_api_service.dart
│   │   │   └── repositories
│   │   │       └── add_post_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   ├── documents.dart
│   │   │   │   └── team_roles.dart
│   │   │   ├── repository_interfaces
│   │   │   │   └── add_post_repository.dart
│   │   │   └── use_cases
│   │   │       └── create_post_use_case.dart
│   │   └── presentation
│   │       ├── controller
│   │       │   ├── add_post_bloc.dart
│   │       │   ├── add_post_events.dart
│   │       │   └── add_post_state.dart
│   │       ├── screens
│   │       │   ├── add_confimation_screen.dart
│   │       │   ├── add_post_one_screen.dart
│   │       │   ├── add_post_three_screen.dart
│   │       │   └── add_post_two_screen.dart
│   │       └── widgets
│   │           ├── add_post_type.dart
│   │           ├── bottom_part.dart
│   │           ├── edit_team.dart
│   │           ├── next_button.dart
│   │           ├── post_container.dart
│   │           ├── post_image_card.dart
│   │           └── progress_indicator.dart
│   ├── auth
│   │   ├── data
│   │   │   ├── data_sources
│   │   │   │   └── auth_api_service.dart
│   │   │   └── repositories
│   │   │       └── auth_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   └── user.dart
│   │   │   ├── repository_interfaces
│   │   │   │   └── auth_repository.dart
│   │   │   └── use_cases
│   │   │       ├── login_use_case.dart
│   │   │       └── sign_up_use_case.dart
│   │   └── presentation
│   │       ├── controller
│   │       │   ├── auth_bloc.dart
│   │       │   ├── auth_event.dart
│   │       │   └── auth_state.dart
│   │       ├── screens
│   │       │   ├── auth_wrapper.dart
│   │       │   └── login_screen.dart
│   │       └── widgets
│   │           ├── project_indicator.dart
│   │           └── verify_email_dialog.dart
│   ├── connections
│   │   ├── data
│   │   │   ├── data_sources
│   │   │   │   └── connections_api_service.dart
│   │   │   └── repositories
│   │   │       └── connections_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   ├── connection.dart
│   │   │   │   └── statastics.dart
│   │   │   ├── repository_interfaces
│   │   │   │   └── connections_repository.dart
│   │   │   └── use_cases
│   │   │       └── get_connections_use_case.dart
│   │   └── presentation
│   │       ├── controllers
│   │       │   ├── connections_cubit.dart
│   │       │   └── connections_state.dart
│   │       ├── screens
│   │       │   └── connections_screen.dart
│   │       └── widgets
│   │           ├── connections.dart
│   │           └── requests.dart
│   ├── home
│   │   ├── data
│   │   │   ├── data_sources
│   │   │   │   └── home_remote_datasource.dart
│   │   │   └── repositories
│   │   │       └── home_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   ├── base.dart
│   │   │   │   ├── idea.dart
│   │   │   │   ├── project.dart
│   │   │   │   ├── team.dart
│   │   │   │   └── thoughts.dart
│   │   │   ├── repository_interfaces
│   │   │   │   └── home_repository.dart
│   │   │   └── use_cases
│   │   │       ├── get_ideas_use_case.dart
│   │   │       └── get_projects_use_case.dart
│   │   └── presentation
│   │       ├── controllers
│   │       │   ├── home_cubit.dart
│   │       │   └── home_state.dart
│   │       ├── screens
│   │       │   ├── base_info_screen.dart
│   │       │   ├── home_feed_screen.dart
│   │       │   └── home_search_screen.dart
│   │       └── widgets
│   │           ├── comments
│   │           │   ├── data
│   │           │   │   └── comment.dart
│   │           │   └── widgets
│   │           │       ├── comment_child_widget.dart
│   │           │       ├── comment_tree_widget.dart
│   │           │       ├── root_comment_widget.dart
│   │           │       └── tree_theme_data.dart
│   │           ├── connection_button.dart
│   │           ├── idea.dart
│   │           ├── join_team_dialog.dart
│   │           ├── post_card.dart
│   │           ├── post_card_shimmer_loader.dart
│   │           ├── projects.dart
│   │           └── thoughts.dart
│   ├── landing
│   │   ├── data
│   │   │   ├── data_sources
│   │   │   │   └── landing_api_service.dart
│   │   │   └── repositories
│   │   │       └── landing_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   └── landing_info.dart
│   │   │   ├── repository_interfaces
│   │   │   │   └── landing_repository.dart
│   │   │   └── use_cases
│   │   │       └── get_landing_info_use_case.dart
│   │   └── presentation
│   │       └── screens
│   │           ├── b_connection.dart
│   │           ├── c_post.dart
│   │           ├── d_groups.dart
│   │           └── e_messages.dart
│   ├── messages
│   │   ├── data
│   │   │   ├── data_sources
│   │   │   │   └── messages_api_service.dart
│   │   │   └── repositories
│   │   │       └── messages_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   └── message.dart
│   │   │   ├── repository_interfaces
│   │   │   │   └── messages_repository.dart
│   │   │   └── use_cases
│   │   │       └── get_messages_use_case.dart
│   │   └── presentation
│   │       ├── controllers
│   │       │   ├── message_cubit.dart
│   │       │   └── message_state.dart
│   │       └── screens
│   │           ├── message_details_screen.dart
│   │           └── messages_screen.dart
│   ├── on_boarding
│   │   ├── data
│   │   │   ├── datasources
│   │   │   │   └── onboarding_remote_datasource.dart
│   │   │   ├── models
│   │   │   │   └── onboarding_request_model.dart
│   │   │   └── repositories
│   │   │       └── onboarding_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   └── user_entity.dart
│   │   │   ├── repositories
│   │   │   │   └── onboarding_repository.dart
│   │   │   └── usecases
│   │   │       └── onboarding_usecase.dart
│   │   └── presentation
│   │       ├── controller
│   │       │   ├── onboarding_cubit.dart
│   │       │   └── onboarding_state.dart
│   │       ├── screens
│   │       │   ├── confirmation_screen.dart
│   │       │   ├── enter_basic_details.dart
│   │       │   ├── interest_selection.dart
│   │       │   ├── more_about_you.dart
│   │       │   └── profile_type.dart
│   │       └── widgets
│   │           └── sign_up_form.dart
│   ├── profile
│   │   ├── data
│   │   │   ├── data_sources
│   │   │   │   └── profile_api_service.dart
│   │   │   └── repositories
│   │   │       └── profile_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   ├── base.dart
│   │   │   │   ├── idea.dart
│   │   │   │   ├── interest.dart
│   │   │   │   ├── profile.dart
│   │   │   │   ├── project.dart
│   │   │   │   ├── skill.dart
│   │   │   │   └── thoughts.dart
│   │   │   ├── repository_interfaces
│   │   │   │   └── profile_repository.dart
│   │   │   └── use_cases
│   │   │       ├── get_user_profile_use_case.dart
│   │   │       ├── update_user_profile_use_case.dart
│   │   │       └── update_user_skill_use_case.dart
│   │   └── presentation
│   │       ├── controllers
│   │       │   ├── profile_cubit.dart
│   │       │   └── profile_state.dart
│   │       ├── screens
│   │       │   ├── edit_about.dart
│   │       │   ├── edit_interest.dart
│   │       │   ├── edit_skill.dart
│   │       │   ├── feedback_page.dart
│   │       │   ├── image_crop.dart
│   │       │   ├── other_screen.dart
│   │       │   ├── profile.dart
│   │       │   └── self_about.dart
│   │       └── widgets
│   │           ├── coin_widget.dart
│   │           ├── edit_container.dart
│   │           └── shimmer_loader.dart
│   ├── sign_up
│   │   ├── data
│   │   │   ├── datasources
│   │   │   │   └── sign_up_remote_datasource.dart
│   │   │   ├── models
│   │   │   │   └── sign_up_request_model.dart
│   │   │   └── repositories
│   │   │       └── sign_up_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   └── user_entity.dart
│   │   │   ├── repositories
│   │   │   │   └── sign_up_repository.dart
│   │   │   └── usecases
│   │   │       └── sign_up_usecase.dart
│   │   └── presentation
│   │       ├── bloc
│   │       │   ├── sign_up_cubit.dart
│   │       │   └── sign_up_state.dart
│   │       └── screens
│   │           └── create_your_account.dart
│   ├── splash
│   │   ├── data
│   │   │   ├── data_sources
│   │   │   │   └── onboarding_api_service.dart
│   │   │   └── repositories
│   │   │       └── onboarding_repository_impl.dart
│   │   ├── domain
│   │   │   ├── entities
│   │   │   │   └── user_preferences.dart
│   │   │   ├── repository_interfaces
│   │   │   │   └── onboarding_repository.dart
│   │   │   └── use_cases
│   │   │       └── complete_onboarding_use_case.dart
│   │   └── presentation
│   │       └── screens
│   │           └── splash_screen.dart
│   └── teams
│       ├── data
│       │   ├── data_sources
│       │   │   └── teams_api_service.dart
│       │   └── repositories
│       │       └── teams_repository_impl.dart
│       ├── domain
│       │   ├── entities
│       │   │   └── teams.dart
│       │   ├── repository_interfaces
│       │   │   └── teams_repository.dart
│       │   └── use_cases
│       │       └── get_teams_use_case.dart
│       └── presentation
│           ├── controllers
│           │   ├── teams_cubit.dart
│           │   └── teams_state.dart
│           ├── screens
│           │   ├── team_details_screen.dart
│           │   └── team_screen.dart
│           └── widgets
│               ├── chat_screen.dart
│               ├── document_screen.dart
│               ├── members_screen.dart
│               ├── request_screen.dart
│               ├── team_card.dart
│               ├── uplad_custom_paint.dart
│               └── upload_card.dart
├── firebase_options copy.dart
├── firebase_options.dart
└── main.dart
```


**Key Dependencies Explained**

The following packages are used in the Inovact project, each providing specific functionality that contributes to the app's features:

1. image_picker: ^1.1.2
Purpose: This package allows the app to access and pick images or videos from the device’s gallery or camera. It's commonly used for profile pictures, media sharing, and user-uploaded content.
Use case: Users can pick images to upload for profile pictures or share posts with media.

2. flutter_svg: ^1.1.0
Purpose: Provides support for displaying SVG (Scalable Vector Graphics) images in Flutter apps. It is useful when you want to use scalable and resolution-independent vector images.
Use case: Used for logos, icons, or any vector-based image assets in the app.

3. firebase_core: ^3.7.0
Purpose: Initializes Firebase in the app. This is a prerequisite for using any Firebase-related services like authentication, storage, and real-time databases.
Use case: Required for connecting the app to Firebase backend services.

4. firebase_auth: ^5.3.2
Purpose: Manages user authentication using Firebase, supporting features like email/password login, social login (Google, Facebook), and more.
Use case: Enables user sign-up, login, and secure authentication flows.

5. google_sign_in: ^6.2.2
Purpose: Handles Google Sign-In authentication, allowing users to sign in with their Google accounts.
Use case: Users can sign in using their Google credentials instead of creating new accounts.

6. url_launcher: ^6.3.1
Purpose: Allows the app to launch URLs in a browser, or other apps (email, SMS, etc.).
Use case: Used for links within the app, such as opening external websites, email addresses, or phone numbers.

7. flutter_hooks: ^0.20.5
Purpose: Adds hooks support to Flutter, providing a more concise and functional approach to managing state and lifecycle methods.
Use case: Facilitates state management in a simpler, more declarative style within widget trees.

8. flutter_bloc: ^8.1.6
Purpose: Implements the BLoC (Business Logic Component) pattern, which helps manage the state of the app in a clean and scalable way.
Use case: Manages app state across multiple screens or components (e.g., managing authentication, user data, or UI changes).

9. fluttertoast: ^8.2.8
Purpose: Displays brief, non-intrusive messages (toasts) to users for feedback or notifications.
Use case: Used to show notifications, like "Login successful" or "Error occurred."

10. flutter_secure_storage: ^9.2.2
Purpose: Provides secure storage for sensitive data, such as user credentials, tokens, or keys, using platform-specific secure storage mechanisms.
Use case: Securely stores user authentication tokens or other sensitive data.

11. dio: ^5.7.0
Purpose: A powerful HTTP client for making network requests with support for interceptors, global configurations, and more.
Use case: Handles network requests, such as fetching data from an API or submitting form data.

12. dio_cache_interceptor: ^3.5.0
Purpose: Integrates caching with Dio requests, storing responses locally for faster access.
Use case: Caches API responses to reduce the number of network calls and improve app performance, especially for frequently requested data.

13. shimmer: ^3.0.0
Purpose: Creates shimmer effects (animated loading placeholders) for UI components, enhancing the user experience during data loading.
Use case: Displays a shimmer effect on lists or content while data is loading, making the app feel more responsive.

14. go_router: ^14.6.2
Purpose: Simplifies routing and navigation within the app. It allows for declarative route definitions and supports deep linking.
Use case: Manages navigation between screens and deep links (e.g., opening specific parts of the app directly).

15. socket_io_client: ^3.0.2
Purpose: Implements real-time communication using Socket.IO, allowing bidirectional communication between the client and server.
Use case: Enables real-time features like chat messaging, notifications, or live updates.

16. crop_your_image: ^2.0.0
Purpose: Provides image cropping functionality in the app, allowing users to crop images to their desired dimensions.
Use case: Allows users to crop their photos before uploading them, such as for profile pictures.

17. cloudinary: ^1.2.0
Purpose: Integrates Cloudinary for image and video storage and management, enabling the app to upload, transform, and serve media.
Use case: Uploads and manages images or videos, which can be processed (e.g., resizing, filtering) and stored securely.

18. flutter_dotenv: ^5.2.1
Purpose: Loads environment variables from a .env file, keeping sensitive or configuration data outside the source code.
Use case: Loads API keys or other configuration settings securely, preventing them from being hardcoded.

19. file_picker: ^8.1.7
Purpose: Lets users select files (documents, images, etc.) from their device storage.
Use case: Allows users to upload files to the app, such as PDFs, images, or documents.

20. permission_handler: ^11.3.1
Purpose: Manages and requests permissions for device features like camera, location, and storage.
Use case: Ensures that the app has the necessary permissions to access camera, microphone, or storage.

21. path_provider: ^2.1.5
Purpose: Provides access to commonly used directories on the device, like temporary storage or app-specific directories.
Use case: Used for storing app-related data, such as user-uploaded files or cached data.


**Development Dependencies**

These packages are used for development and testing:

flutter_test: Provides Flutter's testing framework for unit and widget tests.

flutter_lints: A set of linting rules for ensuring consistent code style and quality.

dependency_validator: Ensures that all dependencies are correctly included and that there are no unnecessary packages.

change_app_package_name: Helps in changing the app's package name, useful for branding or different builds (e.g., dev vs. production).
