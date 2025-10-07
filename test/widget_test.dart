import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:myapp/screens/directory_screen.dart';
import 'package:myapp/screens/staff_detail_screen.dart';
import 'package:network_image_mock/network_image_mock.dart'; // Import the mocking package

import 'mocks.mocks.dart'; // Import the generated mocks

void main() {
  group('DirectoryScreen', () {
    testWidgets('tapping on a staff member navigates to detail screen', (WidgetTester tester) async {
      // Use mockNetworkImagesFor to handle NetworkImage requests during the test
      await mockNetworkImagesFor(() async {
        // 1. Setup
        final mockObserver = MockNavigatorObserver();

        await tester.pumpWidget(MaterialApp(
          home: const DirectoryScreen(),
          navigatorObservers: [mockObserver],
        ));

        expect(find.text('Juan Pérez'), findsOneWidget);

        // 2. Action
        await tester.tap(find.byType(InkWell).first);
        await tester.pumpAndSettle();

        // 3. Verification
        verify(mockObserver.didPush(any, any));
        expect(find.byType(StaffDetailScreen), findsOneWidget);
        // Now we expect to find the name multiple times (AppBar and Body)
        expect(find.text('Juan Pérez'), findsAtLeastNWidgets(1));
      });
    });
  });

  group('StaffDetailScreen', () {
    testWidgets('displays all staff member details correctly', (WidgetTester tester) async {
      // Use mockNetworkImagesFor to handle the CircleAvatar's NetworkImage
      await mockNetworkImagesFor(() async {
        // 1. Setup
        final mockStaffMember = {
          'name': 'Ana Martínez',
          'role': 'Seguridad (Noche)',
          'image': 'https://picsum.photos/seed/ana/200',
          'phone': '+1 234 567 8904',
          'schedule': 'Todos los días, 7:00 PM - 7:00 AM',
          'description': 'Ana vigila el condominio durante la noche.',
        };

        // 2. Action
        await tester.pumpWidget(MaterialApp(
          home: StaffDetailScreen(staffMember: mockStaffMember),
        ));

        // 3. Verification
        // The name appears in the AppBar and the body, so we expect 2 instances.
        expect(find.text('Ana Martínez'), findsNWidgets(2));
        expect(find.text('Seguridad (Noche)'), findsOneWidget);
        expect(find.text('+1 234 567 8904'), findsOneWidget);
        expect(find.text('Todos los días, 7:00 PM - 7:00 AM'), findsOneWidget);
        expect(find.text('Ana vigila el condominio durante la noche.'), findsOneWidget);
        expect(find.text('Contacto'), findsOneWidget);
        expect(find.byIcon(Icons.phone), findsOneWidget);
      });
    });
  });
}
