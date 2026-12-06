import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shacheni_app/data/building/building_repository.dart';
import 'package:shacheni_app/data/building/supabase_building_repository.dart';

Map<String, dynamic> home(String id) => {
  'id': id,
  'name': id,
  'address': 'Address',
  'apartment': '1',
  'code': '',
  'is_admin': false,
  'is_committee': false,
  'is_apartment_admin': false,
};
Map<String, dynamic> post(String building) => {
  'id': 'post-$building',
  'building_id': building,
  'author': 'Neighbor',
  'apartment': '2',
  'text': 'Only $building',
  'kind': 'notice',
  'created_at': '2026-10-13T10:00:00Z',
  'mine': false,
  'pinned': false,
  'closed': false,
  'replies': [],
  'reactions': {},
  'my_reactions': [],
};
http.Response response(Object? value, http.Request request) => http.Response(
  jsonEncode(value),
  200,
  headers: {'content-type': 'application/json'},
  request: request,
);

void main() {
  test(
    'board failure does not hide accepted membership and retry recovers',
    () async {
      var fail = true;
      final client = SupabaseClient(
        'https://example.invalid',
        'test-key',
        httpClient: MockClient((request) async {
          if (request.url.path.endsWith('ba_state')) {
            return response({
              'profile': {
                'full_name': 'ניסים כהן',
                'email': 'me@example.test',
                'phone': '',
              },
              'homes': [home('approved')],
              'applications': [],
              'approval_updates': [
                {
                  'id': 'notice',
                  'building_id': 'approved',
                  'building_name': 'approved',
                },
              ],
            }, request);
          }
          if (fail) {
            return http.Response(
              '{"message":"temporarily unavailable"}',
              503,
              headers: {'content-type': 'application/json'},
            );
          }
          return response([post('approved')], request);
        }),
      );
      addTearDown(client.dispose);
      final repo = SupabaseBuildingRepository(client);
      final vm = BuildingViewModel(repo);
      addTearDown(vm.dispose);
      await vm.initialize();
      expect(vm.active!.id, 'approved');
      expect(repo.profile.name, 'ניסים כהן');
      expect(vm.approvalUpdates, hasLength(1));
      expect(repo.boardError, isNotNull);
      expect(vm.posts, isEmpty);
      expect(vm.busy, isFalse);
      fail = false;
      await vm.synchronize();
      expect(repo.boardError, isNull);
      expect(vm.posts.single.buildingId, 'approved');
    },
  );
  test('creating through view model loads state and board once', () async {
    final calls = <String>[];
    final client = SupabaseClient(
      'https://example.invalid',
      'test-key',
      httpClient: MockClient((request) async {
        final action = request.url.path.split('/').last;
        calls.add(action);
        return response(switch (action) {
          'ba_create_home_v2' => 'created',
          'ba_state' => {
            'homes': [home('created')],
            'applications': [],
          },
          _ => [],
        }, request);
      }),
    );
    addTearDown(client.dispose);
    final vm = BuildingViewModel(SupabaseBuildingRepository(client));
    addTearDown(vm.dispose);
    await vm.create('', 'הגפן 1', '1', 1);
    expect(calls, ['ba_create_home_v2', 'ba_state', 'ba_board']);
    expect(vm.active!.id, 'created');
  });
  test(
    'approval updates are parsed and acknowledgement survives a fresh load',
    () async {
      var read = false;
      final client = SupabaseClient(
        'https://example.invalid',
        'test-key',
        httpClient: MockClient((request) async {
          final action = request.url.path.split('/').last;
          if (action == 'ba_read_approval_updates') {
            expect((jsonDecode(request.body) as Map)['p_ids'], ['notice']);
            read = true;
            return response(null, request);
          }
          return response(
            action == 'ba_state'
                ? {
                    'homes': [home('approved')],
                    'applications': [],
                    'approval_updates': read
                        ? []
                        : [
                            {
                              'id': 'notice',
                              'building_id': 'approved',
                              'building_name': 'הבית החדש',
                            },
                          ],
                  }
                : [],
            request,
          );
        }),
      );
      addTearDown(client.dispose);
      final repository = SupabaseBuildingRepository(client);
      await repository.refresh();
      expect(repository.approvalUpdates.single.buildingName, 'הבית החדש');
      await repository.readApprovalUpdates(['notice']);
      await repository.refresh();
      expect(repository.approvalUpdates, isEmpty);
      final reopened = SupabaseBuildingRepository(client);
      await reopened.refresh();
      expect(reopened.approvalUpdates, isEmpty);
    },
  );
  test(
    'named household creation uses one atomic RPC and maps the shared name',
    () async {
      final commands = <String>[];
      var family = 'משפחת כהן';
      final client = SupabaseClient(
        'https://example.invalid',
        'test-publishable-key',
        httpClient: MockClient((request) async {
          final action = request.url.path.split('/').last;
          if (action == 'ba_create_home_v2') {
            commands.add(action);
            final params = jsonDecode(request.body) as Map;
            expect(params['p_household_name'], family);
            expect(params['p_entrances'], 9);
            return response('named', request);
          }
          if (action == 'ba_set_household') {
            commands.add(action);
            family = (jsonDecode(request.body) as Map)['p_name'] as String;
            return response(null, request);
          }
          return response(
            action == 'ba_state'
                ? {
                    'homes': [
                      {...home('named'), 'household_name': family},
                    ],
                    'applications': [],
                  }
                : [],
            request,
          );
        }),
      );
      addTearDown(client.dispose);
      final repository = SupabaseBuildingRepository(client);
      final created = await repository.createBuilding(
        '',
        'הגפן 18',
        '12',
        9,
        householdName: family,
      );
      expect(created.householdName, family);
      expect(commands, ['ba_create_home_v2']);
      await repository.setHousehold(created, 'משפחת לוי');
      await repository.refresh();
      expect(repository.homes.single.householdName, 'משפחת לוי');
    },
  );
  test('a late response for the previous building cannot replace the current board', () async {
    final firstBoardStarted = Completer<void>();
    final releaseFirstBoard = Completer<void>();
    final client = SupabaseClient(
      'https://example.invalid',
      'test-publishable-key',
      httpClient: MockClient((request) async {
        if (request.url.path.endsWith('ba_state')) {
          return response({
            'homes': [home('a'), home('b')],
            'applications': [],
          }, request);
        }
        final building = (jsonDecode(request.body) as Map)['p_building'];
        if (building == 'a') {
          firstBoardStarted.complete();
          await releaseFirstBoard.future;
        }
        return response([post(building as String)], request);
      }),
    );
    addTearDown(client.dispose);
    final repository = SupabaseBuildingRepository(client);
    final first = repository.refresh(buildingId: 'a');
    await firstBoardStarted.future;
    await repository.refresh(buildingId: 'b');
    releaseFirstBoard.complete();
    await first;
    expect(repository.posts('b').single.text, 'Only b');
    expect(repository.posts('a'), isEmpty);
  });

  test('revoked membership removes cached posts on refresh', () async {
    var approved = true;
    final client = SupabaseClient(
      'https://example.invalid',
      'test-publishable-key',
      httpClient: MockClient(
        (request) async => request.url.path.endsWith('ba_state')
            ? response({
                'homes': approved ? [home('a')] : [],
                'applications': [],
              }, request)
            : response([post('a')], request),
      ),
    );
    addTearDown(client.dispose);
    final repository = SupabaseBuildingRepository(client);
    await repository.refresh(buildingId: 'a');
    expect(repository.posts('a'), isNotEmpty);
    approved = false;
    await repository.refresh(buildingId: 'a');
    expect(repository.homes, isEmpty);
    expect(repository.posts('a'), isEmpty);
  });

  test(
    'failed command clears busy state and preserves the active building',
    () async {
      final vm = BuildingViewModel(LocalBuildingRepository());
      addTearDown(vm.dispose);
      final original = vm.active!.id;
      await expectLater(
        vm.run(() => throw StateError('failed')),
        throwsStateError,
      );
      expect(vm.busy, isFalse);
      expect(vm.active!.id, original);
    },
  );

  group('photo clean-up', () {
    // One building with one post of mine that has two photos.
    SupabaseClient client(
      List<String> calls, {
      bool mine = true,
      bool storageFails = false,
      List<String> unused = const [],
    }) => SupabaseClient(
      'https://example.invalid',
      'test-key',
      httpClient: MockClient((request) async {
        final path = request.url.path;
        if (path.endsWith('/rpc/ba_state')) {
          return response({
            'profile': null,
            'homes': [home('b')],
            'applications': [],
          }, request);
        }
        if (path.endsWith('/rpc/ba_board')) {
          return response([
            {
              ...post('b'),
              'mine': mine,
              'images': ['b/me/1.jpg', 'b/me/2.jpg'],
            },
          ], request);
        }
        if (path.endsWith('/rpc/ba_my_unused_images')) {
          calls.add('unused');
          return response(unused, request);
        }
        if (path.endsWith('/rpc/ba_post_action')) {
          calls.add('action ${(jsonDecode(request.body) as Map)['p_action']}');
          return response(null, request);
        }
        if (path.endsWith('/storage/v1/object/board-images')) {
          final prefixes =
              (jsonDecode(request.body) as Map)['prefixes'] as List;
          calls.add('remove ${prefixes.join(' ')}');
          if (storageFails) {
            return http.Response(
              '{"message":"unavailable","statusCode":"503"}',
              503,
              headers: {'content-type': 'application/json'},
            );
          }
          return response([], request);
        }
        return http.Response('{}', 404, request: request);
      }),
    );

    test('deleting my post removes its photos', () async {
      final calls = <String>[];
      final c = client(calls);
      addTearDown(c.dispose);
      final repo = SupabaseBuildingRepository(c);
      await repo.refresh();
      await repo.remove('post-b', repo.homes.single);
      expect(calls, [
        'unused',
        'action delete',
        'remove b/me/1.jpg b/me/2.jpg',
      ]);
    });

    test(
      'an admin deleting another post leaves the files to their owner',
      () async {
        final calls = <String>[];
        final c = client(calls, mine: false);
        addTearDown(c.dispose);
        final repo = SupabaseBuildingRepository(c);
        await repo.refresh();
        await repo.remove('post-b', repo.homes.single);
        expect(calls, ['unused', 'action delete']);
      },
    );

    test(
      'the post is still deleted when the photos cannot be removed',
      () async {
        final calls = <String>[];
        final c = client(calls, storageFails: true);
        addTearDown(c.dispose);
        final repo = SupabaseBuildingRepository(c);
        await repo.refresh();
        await repo.remove('post-b', repo.homes.single);
        expect(calls.last, 'remove b/me/1.jpg b/me/2.jpg');
      },
    );

    test('unused photos are removed once per session', () async {
      final calls = <String>[];
      final c = client(calls, unused: ['b/me/old.jpg']);
      addTearDown(c.dispose);
      final repo = SupabaseBuildingRepository(c);
      await repo.refresh();
      await repo.refresh();
      await pumpEventQueue();
      expect(calls, ['unused', 'remove b/me/old.jpg']);
    });
  });

  group('account deletion', () {
    SupabaseClient client(List<String> calls, {bool storageFails = false}) {
      final images = [for (var i = 0; i < 150; i++) 'building/me/photo-$i.jpg'];
      return SupabaseClient(
        'https://example.invalid',
        'test-key',
        httpClient: MockClient((request) async {
          final path = request.url.path;
          if (path.endsWith('/rpc/ba_my_images')) {
            calls.add('list');
            return response(images, request);
          }
          if (path.endsWith('/storage/v1/object/board-images')) {
            final prefixes =
                (jsonDecode(request.body) as Map)['prefixes'] as List;
            calls.add('remove ${prefixes.length}');
            if (storageFails) {
              return http.Response(
                '{"message":"unavailable","statusCode":"503"}',
                503,
                headers: {'content-type': 'application/json'},
              );
            }
            return response([], request);
          }
          if (path.endsWith('/rpc/ba_delete_account')) {
            calls.add('delete');
            return response(null, request);
          }
          return http.Response('{}', 404, request: request);
        }),
      );
    }

    test('removes the photos in batches before deleting the account', () async {
      final calls = <String>[];
      final c = client(calls);
      addTearDown(c.dispose);
      await SupabaseBuildingRepository(c).deleteAccount();
      expect(calls, ['list', 'remove 100', 'remove 50', 'delete']);
    });

    test('keeps the account when the photos cannot be removed', () async {
      final calls = <String>[];
      final c = client(calls, storageFails: true);
      addTearDown(c.dispose);
      await expectLater(
        SupabaseBuildingRepository(c).deleteAccount(),
        throwsA(anything),
      );
      expect(calls, ['list', 'remove 100']);
    });
  });

  group('board reload', () {
    SupabaseClient client(List<String> calls, int? Function() version) =>
        SupabaseClient(
          'https://example.invalid',
          'test-key',
          httpClient: MockClient((request) async {
            final path = request.url.path;
            if (path.endsWith('/rpc/ba_state')) {
              calls.add('state');
              final v = version();
              return response({
                'profile': null,
                'homes': [
                  {...home('b'), 'board_version': ?v},
                ],
                'applications': [],
              }, request);
            }
            if (path.endsWith('/rpc/ba_board')) {
              calls.add('board');
              return response([post('b')], request);
            }
            if (path.endsWith('/rpc/ba_my_unused_images')) {
              return response([], request);
            }
            return http.Response('{}', 404, request: request);
          }),
        );

    test('an unchanged board is not downloaded again', () async {
      final calls = <String>[];
      var version = 1;
      final c = client(calls, () => version);
      addTearDown(c.dispose);
      final repo = SupabaseBuildingRepository(c);
      await repo.refresh();
      await repo.refresh();
      expect(calls, ['state', 'board', 'state']);
      expect(repo.posts('b').single.text, 'Only b');
      version = 2;
      await repo.refresh();
      expect(calls, ['state', 'board', 'state', 'state', 'board']);
    });

    test('a server without the change counter is read every time', () async {
      final calls = <String>[];
      final c = client(calls, () => null);
      addTearDown(c.dispose);
      final repo = SupabaseBuildingRepository(c);
      await repo.refresh();
      await repo.refresh();
      expect(calls, ['state', 'board', 'state', 'board']);
    });
  });
}
