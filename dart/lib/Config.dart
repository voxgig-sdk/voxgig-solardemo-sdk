import 'feature/base/BaseFeature.dart';
import 'feature/debug/DebugFeature.dart';
import 'feature/idempotency/IdempotencyFeature.dart';
import 'feature/metrics/MetricsFeature.dart';
import 'feature/paging/PagingFeature.dart';
import 'feature/ratelimit/RatelimitFeature.dart';
import 'feature/retry/RetryFeature.dart';
import 'feature/secrets/SecretsFeature.dart';
import 'feature/test/TestFeature.dart';
import 'feature/timeout/TimeoutFeature.dart';



// ignore: non_constant_identifier_names
final Map<String, BaseFeature Function()> FEATURE_CLASS = {
    'debug': () => DebugFeature(),
  'idempotency': () => IdempotencyFeature(),
  'metrics': () => MetricsFeature(),
  'paging': () => PagingFeature(),
  'ratelimit': () => RatelimitFeature(),
  'retry': () => RetryFeature(),
  'secrets': () => SecretsFeature(),
  'test': () => TestFeature(),
  'timeout': () => TimeoutFeature(),

};

// Per-feature plugin DEFINITIONS (voxgig/plugin `Definition` values), from
// the model's active plugin groups. A feature that takes a `plugins` option
// (secrets over sekreto) reads its own entry; a feature with no plugins has
// none. The named `show` imports above make each definition statically
// reachable, so an SDK carries exactly the plugin libraries its model
// selects - the same leanness the old side-effect registry bought, without
// a registry.
//
// Emitted UNCONDITIONALLY, empty when no group is active: SecretsFeature
// imports this name, and the feature source can be present in a tree whose
// model selects no plugin group at all. An emission conditional on the map
// having entries would make that tree fail `dart analyze`.
//
// ignore: non_constant_identifier_names
final Map<String, List<dynamic>> FEATURE_PLUGINS = <String, List<dynamic>>{
  
};

class Config {
  BaseFeature makeFeature(String fn) {
    final fc = FEATURE_CLASS[fn];
    if (null == fc) {
      // TODO: errors etc
      throw StateError('Unknown feature: ' + fn);
    }
    return fc();
  }

  // False for a feature added at runtime via options.extend (station's
  // adopt path) - the constructor uses this to skip makeFeature for names
  // no generated class backs.
  bool hasFeature(String fn) => null != FEATURE_CLASS[fn];

  final Map<String, dynamic> main = <String, dynamic>{
    'name': 'VoxgigSolardemo',
        'slug': 'voxgig-solardemo',
    'version': '0.1.0',
    'target': 'dart',

  };

  final Map<String, dynamic> feature = <String, dynamic>{
        'debug': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'max': 100,
        'redact': <dynamic>[
          'authorization',
          'cookie',
          'set-cookie',
          'api-key',
          'apikey',
          'x-api-key',
          'idempotency-key',
        ],
        'trace': false,
      },
      'optspec': <String, dynamic>{
        'now': '`\$FUNCTION`',
        'onEntry': '`\$FUNCTION`',
      },
      'strict': true,
      'transport': 'none',
    },
    'idempotency': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'header': 'Idempotency-Key',
        'methods': <dynamic>[
          'POST',
          'PUT',
          'PATCH',
          'DELETE',
        ],
        'ops': <dynamic>[
          'create',
          'update',
          'remove',
        ],
      },
      'optspec': <String, dynamic>{
        'keygen': '`\$FUNCTION`',
      },
      'strict': true,
      'transport': 'none',
    },
    'metrics': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
      },
      'optspec': <String, dynamic>{
        'now': '`\$FUNCTION`',
        'sink': '`\$FUNCTION`',
      },
      'strict': true,
      'transport': 'none',
    },
    'paging': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'next': 'auto',
        'ops': <dynamic>[
          'list',
        ],
        'variable': <String, dynamic>{
          'after': 'after',
          'first': 'first',
        },
        'param': <String, dynamic>{
          'cursor': 'cursor',
          'limit': 'limit',
          'page': 'page',
        },
        'start': 1,
      },
      'optspec': <String, dynamic>{
        'limit': '`\$NUMBER`',
        'ops': '`\$LIST`',
      },
      'strict': true,
      'transport': 'none',
    },
    'ratelimit': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'rate': 5,
      },
      'optspec': <String, dynamic>{
        'burst': '`\$NUMBER`',
        'now': '`\$FUNCTION`',
        'sleep': '`\$FUNCTION`',
      },
      'strict': true,
      'transport': 'wrap',
    },
    'retry': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'factor': 2,
        'statuses': <dynamic>[
          408,
          425,
          429,
          500,
          502,
          503,
          504,
        ],
        'delay': <String, dynamic>{
          'max': 2000,
          'min': 50,
        },
        'count': 2,
      },
      'optspec': <String, dynamic>{
        'jitter': '`\$BOOLEAN`',
        'sleep': '`\$FUNCTION`',
      },
      'strict': true,
      'transport': 'wrap',
    },
    'secrets': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'cache': true,
        'exchange': <String, dynamic>{
          'active': false,
          'grant': 'refresh_token',
          'method': 'POST',
          'path': 'auth/token',
          'redirect': 'refuse',
          'request': 'refresh_token',
          'response': 'access_token',
          'retries': 1,
          'statuses': <dynamic>[
            401,
          ],
          'url': '',
        },
        'name': '',
        'providers': <dynamic>[],
      },
      'optspec': <String, dynamic>{
        'exchange': <String, dynamic>{
          'url': <dynamic>[
            '`\$NOF`',
            <String, dynamic>{
              'min': 1,
            },
            <dynamic>[
              '`\$EXACT`',
              '',
            ],
            <dynamic>[
              '`\$LIKE`',
              '^[Hh][Tt][Tt][Pp][Ss]?://[^/?#]',
            ],
            '`\$NIL`',
          ],
        },
      },
      'strict': true,
      'transport': 'wrap',
    },
    'test': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
      },
      'optspec': <String, dynamic>{
        'binary': '`\$MAP`',
        'entity': '`\$MAP`',
        'net': <String, dynamic>{
          'body': '`\$MAP`',
          'errorTimes': '`\$NUMBER`',
          'failStatus': '`\$NUMBER`',
          'failTimes': '`\$NUMBER`',
          'latency': <String, dynamic>{
            'max': '`\$NUMBER`',
            'min': '`\$NUMBER`',
          },
          'offline': '`\$BOOLEAN`',
          'sleep': '`\$FUNCTION`',
        },
      },
      'strict': true,
      'transport': 'base',
    },
    'timeout': <String, dynamic>{
      'options': <String, dynamic>{
        'active': false,
        'ms': 30000,
      },
      'optspec': <String, dynamic>{
        'clearTimer': '`\$FUNCTION`',
        'now': '`\$FUNCTION`',
        'setTimer': '`\$FUNCTION`',
      },
      'strict': true,
      'transport': 'wrap',
    },

  };

  // Rendered whole from the canonical config definition rather than assembled
  // slot by slot. Assembling it here meant `options.server` - the OpenAPI
  // server-variable defaults - was simply absent from this branch, so a
  // templated server URL produced a different config either side of the
  // threshold.
  final Map<String, dynamic> options = <String, dynamic>{
    'base': 'http://localhost:8901',
    'headers': <String, dynamic>{
      'content-type': 'application/json',
    },
  };

  // The options a client is refused without.
  final List<dynamic> credential = <dynamic>[];

  // The options that set the credential.
  final List<dynamic> needs = <dynamic>[];

  // The servers a caller names, each with its URL and variables.
  final List<dynamic> servers = <dynamic>[
    <String, dynamic>{
      'name': '0',
      'url': 'http://localhost:8901',
    },
  ];

  // The security schemes a client can choose, the primary first.
  final List<dynamic> schemes = <dynamic>[];

  // The sets of schemes a client can send, each with its schemes' placements.
  final List<dynamic> sets = <dynamic>[];

  final Map<String, dynamic> entity = <String, dynamic>{
    'moon': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'diameter',
          'title': 'Diameter',
          'type': '`\$NUMBER`',
          'req': true,
          'format': 'float',
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'req': true,
        },
        <String, dynamic>{
          'name': 'kind',
          'title': 'Kind',
          'type': '`\$STRING`',
          'req': true,
        },
        <String, dynamic>{
          'name': 'name',
          'title': 'Name',
          'type': '`\$STRING`',
          'req': true,
        },
        <String, dynamic>{
          'name': 'planet_id',
          'title': 'Planet Id',
          'type': '`\$STRING`',
          'req': true,
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
      'name': 'moon',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/planet/{planet_id}/moon',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'planet_id',
                },
                <String, dynamic>{
                  'lit': 'moon',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{planet_id}',
                'moon',
              ],
              'rename': <String, dynamic>{},
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'planet_id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'planet_id',
                ],
              },
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/planet/{planet_id}/moon',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'planet_id',
                },
                <String, dynamic>{
                  'lit': 'moon',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{planet_id}',
                'moon',
              ],
              'rename': <String, dynamic>{},
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'planet_id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'planet_id',
                ],
              },
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/planet/{planet_id}/moon/{moon_id}',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'planet_id',
                },
                <String, dynamic>{
                  'lit': 'moon',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{planet_id}',
                'moon',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'moon_id': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'moon_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                  <String, dynamic>{
                    'name': 'planet_id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'id',
                  'planet_id',
                ],
              },
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/planet/{planet_id}/moon/{moon_id}',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'planet_id',
                },
                <String, dynamic>{
                  'lit': 'moon',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{planet_id}',
                'moon',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'moon_id': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'moon_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                  <String, dynamic>{
                    'name': 'planet_id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'id',
                  'planet_id',
                ],
              },
              'credential': 'none',
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'PUT',
              'orig': '/api/planet/{planet_id}/moon/{moon_id}',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'planet_id',
                },
                <String, dynamic>{
                  'lit': 'moon',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{planet_id}',
                'moon',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'moon_id': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'moon_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                  <String, dynamic>{
                    'name': 'planet_id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'id',
                  'planet_id',
                ],
              },
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[
          <dynamic>[
            <String, dynamic>{
              'entity': '\$.main.kit.entity.planet',
              'kind': 'param',
            },
          ],
        ],
      },
    },
    'planet': <String, dynamic>{
      'fields': <dynamic>[
        <String, dynamic>{
          'name': 'diameter',
          'title': 'Diameter',
          'type': '`\$NUMBER`',
          'req': true,
          'format': 'float',
        },
        <String, dynamic>{
          'name': 'forbidReason',
          'title': 'Forbid Reason',
          'type': '`\$STRING`',
          'short': 'Why the planet is forbidden, carried from the forbid action\'s `why`.',
          'readOnly': true,
        },
        <String, dynamic>{
          'name': 'forbidState',
          'title': 'Forbid State',
          'type': '`\$STRING`',
          'short': 'Set by the forbid action, and absent until it first runs.',
          'readOnly': true,
        },
        <String, dynamic>{
          'name': 'id',
          'title': 'Id',
          'type': '`\$STRING`',
          'req': true,
        },
        <String, dynamic>{
          'name': 'kind',
          'title': 'Kind',
          'type': '`\$STRING`',
          'req': true,
        },
        <String, dynamic>{
          'name': 'name',
          'title': 'Name',
          'type': '`\$STRING`',
          'req': true,
        },
        <String, dynamic>{
          'name': 'terraformState',
          'title': 'Terraform State',
          'type': '`\$STRING`',
          'short': 'Set by the terraform action, and absent until it first runs.',
          'readOnly': true,
        },
      ],
      'id': <String, dynamic>{
        'field': 'id',
        'name': 'id',
      },
      'name': 'planet',
      'op': <String, dynamic>{
        'create': <String, dynamic>{
          'input': 'data',
          'name': 'create',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/planet/{planet_id}/forbid',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'id',
                },
                <String, dynamic>{
                  'lit': 'forbid',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{id}',
                'forbid',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'planet_id': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
                'path': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                  },
                ],
              },
              'select': <String, dynamic>{
                '\$action': 'forbid',
                'exist': <dynamic>[
                  'id',
                ],
              },
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/planet/{planet_id}/terraform',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'id',
                },
                <String, dynamic>{
                  'lit': 'terraform',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{id}',
                'terraform',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'planet_id': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
                'path': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                  },
                ],
              },
              'select': <String, dynamic>{
                '\$action': 'terraform',
                'exist': <dynamic>[
                  'id',
                ],
              },
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
            <String, dynamic>{
              'kind': 'http',
              'method': 'POST',
              'orig': '/api/planet',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
              ],
              'rename': <String, dynamic>{},
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{},
              'select': <String, dynamic>{},
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'list': <String, dynamic>{
          'input': 'data',
          'name': 'list',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/planet',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
              ],
              'rename': <String, dynamic>{},
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{},
              'select': <String, dynamic>{},
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'load': <String, dynamic>{
          'input': 'data',
          'name': 'load',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'GET',
              'orig': '/api/planet/{planet_id}',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'planet_id': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'id',
                ],
              },
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
        'remove': <String, dynamic>{
          'input': 'data',
          'name': 'remove',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'DELETE',
              'orig': '/api/planet/{planet_id}',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'planet_id': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'id',
                ],
              },
              'credential': 'none',
            },
          ],
        },
        'update': <String, dynamic>{
          'input': 'data',
          'name': 'update',
          'points': <dynamic>[
            <String, dynamic>{
              'kind': 'http',
              'method': 'PUT',
              'orig': '/api/planet/{planet_id}',
              'segments': <dynamic>[
                <String, dynamic>{
                  'lit': 'api',
                },
                <String, dynamic>{
                  'lit': 'planet',
                },
                <String, dynamic>{
                  'var': 'id',
                },
              ],
              'parts': <dynamic>[
                'api',
                'planet',
                '{id}',
              ],
              'rename': <String, dynamic>{
                'param': <String, dynamic>{
                  'planet_id': 'id',
                },
              },
              'transform': <String, dynamic>{
                'req': '`reqdata`',
                'res': '`body`',
              },
              'args': <String, dynamic>{
                'params': <dynamic>[
                  <String, dynamic>{
                    'name': 'id',
                    'orig': 'planet_id',
                    'type': '`\$STRING`',
                    'kind': 'param',
                    'reqd': true,
                  },
                ],
              },
              'select': <String, dynamic>{
                'exist': <dynamic>[
                  'id',
                ],
              },
              'credential': 'none',
              'response': <String, dynamic>{
                'kind': 'json',
                'media': 'application/json',
              },
            },
          ],
        },
      },
      'relations': <String, dynamic>{
        'ancestors': <dynamic>[],
      },
    },
  };

  // The pipeline context carries the config as a plain map.
  Map<String, dynamic> toMap() => <String, dynamic>{
        'main': main,
        'feature': feature,
        'options': options,
        'credential': credential,
        'needs': needs,
        'servers': servers,
        'schemes': schemes,
        'sets': sets,
        'entity': entity,
      };
}

final config = Config();
