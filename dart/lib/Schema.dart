// VoxgigSolardemo Dart SDK: the client option spec and the option table. Generated; do not edit.
//
// From the model's option records; makeOptions validates the options against
// the spec, and builds the table each option is read from.

import 'OptionEntry.dart';

final Map<String, dynamic> OPTSPEC = <String, dynamic>{
  'allow': <String, dynamic>{
    'method': <dynamic>[
      '`\$CHILD`',
      '`\$STRING`',
    ],
    'op': <dynamic>[
      '`\$CHILD`',
      '`\$STRING`',
    ],
  },
  'auth': <String, dynamic>{
    'active': true,
    'name': '',
    'prefix': '',
    'scheme': '',
  },
  'base': 'http://localhost:8000',
  'clean': <String, dynamic>{
    'active': true,
    'hint': '`\$INTEGER`',
    'keys': <dynamic>[
      '`\$CHILD`',
      '`\$STRING`',
    ],
    'mask': '[redacted]',
    'min': '`\$INTEGER`',
    'values': <dynamic>[
      '`\$CHILD`',
      '`\$STRING`',
    ],
  },
  'client': <String, dynamic>{
    'id': '',
    'scope': '',
    'secret': '',
  },
  'extend': <dynamic>[
    '`\$NOF`',
    <String, dynamic>{
      'min': 1,
    },
    '`\$LIST`',
    '`\$NIL`',
  ],
  'headers': <String, dynamic>{
    '`\$CHILD`': '`\$STRING`',
  },
  'limit': <String, dynamic>{
    'buffer': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      '`\$NUMBER`',
      '`\$NIL`',
    ],
  },
  'params': <String, dynamic>{
    '`\$CHILD`': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      '`\$STRING`',
      '`\$NUMBER`',
    ],
  },
  'path': <String, dynamic>{
    'prefix': '',
    'suffix': '',
  },
  'refresh': '',
  'server': <String, dynamic>{
    'name': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      '`\$STRING`',
      '`\$NIL`',
    ],
    'variable': <String, dynamic>{
      '`\$CHILD`': '',
    },
  },
  'system': <String, dynamic>{
    'fetch': '`\$ANY`',
    'nonce': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      '`\$STRING`',
      '`\$NIL`',
    ],
    'now': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      '`\$NUMBER`',
      '`\$NIL`',
    ],
  },
  'test': <String, dynamic>{
    'active': false,
  },
  'tls': <String, dynamic>{
    'ca': '',
    'fingerprint': '',
  },
  'utility': <String, dynamic>{},
  'feature': <String, dynamic>{
    '`\$CHILD`': <String, dynamic>{
      '`\$OPEN`': true,
      'active': <dynamic>[
        '`\$NOF`',
        <String, dynamic>{
          'min': 1,
        },
        '`\$BOOLEAN`',
        '`\$NIL`',
      ],
    },
    'debug': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      <String, dynamic>{
        'active': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'max': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$NUMBER`',
          '`\$NIL`',
        ],
        'redact': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$LIST`',
          '`\$NIL`',
        ],
        'trace': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'now': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$FUNCTION`',
          '`\$NIL`',
        ],
        'sink': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$FUNCTION`',
          '`\$NIL`',
        ],
      },
      '`\$NIL`',
    ],
    'idempotency': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      <String, dynamic>{
        'active': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'header': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$STRING`',
          <dynamic>[
            '`\$EXACT`',
            '',
          ],
          '`\$NIL`',
        ],
        'methods': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$LIST`',
          '`\$NIL`',
        ],
        'ops': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$LIST`',
          '`\$NIL`',
        ],
        'keygen': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$FUNCTION`',
          '`\$NIL`',
        ],
      },
      '`\$NIL`',
    ],
    'metrics': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      <String, dynamic>{
        'active': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'now': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$FUNCTION`',
          '`\$NIL`',
        ],
        'sink': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$FUNCTION`',
          '`\$NIL`',
        ],
      },
      '`\$NIL`',
    ],
    'paging': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      <String, dynamic>{
        'active': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'variable': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          <String, dynamic>{
            'after': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
            'first': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
          },
          '`\$NIL`',
        ],
        'param': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          <String, dynamic>{
            'cursor': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
            'limit': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
            'page': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
          },
          '`\$NIL`',
        ],
        'next': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$STRING`',
          <dynamic>[
            '`\$EXACT`',
            '',
          ],
          '`\$NIL`',
        ],
        'ops': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$LIST`',
          '`\$NIL`',
        ],
        'start': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$NUMBER`',
          '`\$NIL`',
        ],
        'limit': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$NUMBER`',
          '`\$NIL`',
        ],
      },
      '`\$NIL`',
    ],
    'ratelimit': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      <String, dynamic>{
        'active': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'rate': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$NUMBER`',
          '`\$NIL`',
        ],
        'burst': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$NUMBER`',
          '`\$NIL`',
        ],
        'now': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$FUNCTION`',
          '`\$NIL`',
        ],
        'sleep': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$FUNCTION`',
          '`\$NIL`',
        ],
      },
      '`\$NIL`',
    ],
    'retry': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      <String, dynamic>{
        'active': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'factor': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$NUMBER`',
          '`\$NIL`',
        ],
        'delay': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          <String, dynamic>{
            'max': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$NUMBER`',
              '`\$NIL`',
            ],
            'min': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$NUMBER`',
              '`\$NIL`',
            ],
          },
          '`\$NIL`',
        ],
        'count': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$NUMBER`',
          '`\$NIL`',
        ],
        'statuses': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$LIST`',
          '`\$NIL`',
        ],
        'jitter': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'sleep': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$FUNCTION`',
          '`\$NIL`',
        ],
      },
      '`\$NIL`',
    ],
    'secrets': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      <String, dynamic>{
        'active': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'cache': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'exchange': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          <String, dynamic>{
            'active': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$BOOLEAN`',
              '`\$NIL`',
            ],
            'grant': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
            'method': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
            'path': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
            'redirect': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
            'request': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
            'response': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$STRING`',
              <dynamic>[
                '`\$EXACT`',
                '',
              ],
              '`\$NIL`',
            ],
            'retries': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$NUMBER`',
              '`\$NIL`',
            ],
            'statuses': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$LIST`',
              '`\$NIL`',
            ],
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
              '`\$NIL`',
            ],
          },
          '`\$NIL`',
        ],
        'name': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$STRING`',
          <dynamic>[
            '`\$EXACT`',
            '',
          ],
          '`\$NIL`',
        ],
        'providers': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$LIST`',
          '`\$NIL`',
        ],
      },
      '`\$NIL`',
    ],
    'test': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      <String, dynamic>{
        'active': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'binary': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$MAP`',
          '`\$NIL`',
        ],
        'entity': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$MAP`',
          '`\$NIL`',
        ],
        'net': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          <String, dynamic>{
            'body': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$MAP`',
              '`\$NIL`',
            ],
            'error': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              <String, dynamic>{
                'times': <dynamic>[
                  '`\$NOF`',
                  <String, dynamic>{
                    'min': 1,
                  },
                  '`\$NUMBER`',
                  '`\$NIL`',
                ],
              },
              '`\$NIL`',
            ],
            'fail': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              <String, dynamic>{
                'status': <dynamic>[
                  '`\$NOF`',
                  <String, dynamic>{
                    'min': 1,
                  },
                  '`\$NUMBER`',
                  '`\$NIL`',
                ],
                'times': <dynamic>[
                  '`\$NOF`',
                  <String, dynamic>{
                    'min': 1,
                  },
                  '`\$NUMBER`',
                  '`\$NIL`',
                ],
              },
              '`\$NIL`',
            ],
            'latency': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              <String, dynamic>{
                'max': <dynamic>[
                  '`\$NOF`',
                  <String, dynamic>{
                    'min': 1,
                  },
                  '`\$NUMBER`',
                  '`\$NIL`',
                ],
                'min': <dynamic>[
                  '`\$NOF`',
                  <String, dynamic>{
                    'min': 1,
                  },
                  '`\$NUMBER`',
                  '`\$NIL`',
                ],
              },
              '`\$NIL`',
            ],
            'offline': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$BOOLEAN`',
              '`\$NIL`',
            ],
            'sleep': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$FUNCTION`',
              '`\$NIL`',
            ],
          },
          '`\$NIL`',
        ],
      },
      '`\$NIL`',
    ],
    'timeout': <dynamic>[
      '`\$NOF`',
      <String, dynamic>{
        'min': 1,
      },
      <String, dynamic>{
        'active': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$BOOLEAN`',
          '`\$NIL`',
        ],
        'ms': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$NUMBER`',
          '`\$NIL`',
        ],
        'timer': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          <String, dynamic>{
            'clear': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$FUNCTION`',
              '`\$NIL`',
            ],
            'set': <dynamic>[
              '`\$NOF`',
              <String, dynamic>{
                'min': 1,
              },
              '`\$FUNCTION`',
              '`\$NIL`',
            ],
          },
          '`\$NIL`',
        ],
        'now': <dynamic>[
          '`\$NOF`',
          <String, dynamic>{
            'min': 1,
          },
          '`\$FUNCTION`',
          '`\$NIL`',
        ],
      },
      '`\$NIL`',
    ],
  },
};

// Each option by id: its slot in the table make-options builds, the path a
// caller sets it at, the earlier paths and forms a caller is refused at, and
// its flags.
final Map<String, OptionEntry> OPTION = <String, OptionEntry>{
  'allow.method': OptionEntry(slot: 0, path: 'allow.method', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'allow.method', from: 'string', code: 'option_retyped', text: 'is a list now: pass [\'GET\', \'POST\'] in place of \'GET,POST\''), dflt: <dynamic>[
    'GET',
    'PUT',
    'POST',
    'PATCH',
    'DELETE',
    'OPTIONS',
  ]),
  'allow.op': OptionEntry(slot: 1, path: 'allow.op', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'allow.op', from: 'string', code: 'option_retyped', text: 'is a list now: pass [\'load\', \'list\'] in place of \'load,list\''), dflt: <dynamic>[
    'create',
    'update',
    'patch',
    'load',
    'list',
    'remove',
    'command',
    'direct',
    'graphql',
  ]),
  'apikey': OptionEntry(slot: 2, path: 'apikey', was: <String>[], active: false, required: false, secret: true, unused: 'this API declares no credential', dflt: ''),
  'auth': OptionEntry(slot: 3, path: 'auth', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'auth', from: 'null', code: 'option_retyped', text: 'is a map now: pass { active: false } in place of null')),
  'auth.active': OptionEntry(slot: 4, path: 'auth.active', was: <String>[], active: true, required: false, secret: false),
  'auth.basic': OptionEntry(slot: 5, path: 'auth.basic', was: <String>[], active: false, required: false, secret: false, retired: 'the API definition decides whether a scheme is HTTP Basic', dflt: false),
  'auth.in': OptionEntry(slot: 6, path: 'auth.in', was: <String>[], active: false, required: false, secret: false, retired: 'the API definition decides where the credential is sent', dflt: ''),
  'auth.name': OptionEntry(slot: 7, path: 'auth.name', was: <String>[], active: true, required: false, secret: false),
  'auth.prefix': OptionEntry(slot: 8, path: 'auth.prefix', was: <String>[], active: true, required: false, secret: false),
  'auth.scheme': OptionEntry(slot: 9, path: 'auth.scheme', was: <String>[], active: true, required: false, secret: false),
  'base': OptionEntry(slot: 10, path: 'base', was: <String>[], active: true, required: false, secret: false),
  'clean.active': OptionEntry(slot: 11, path: 'clean.active', was: <String>[], active: true, required: false, secret: false),
  'clean.hint': OptionEntry(slot: 12, path: 'clean.hint', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'clean.hint', from: 'string', code: 'option_retyped', text: 'is an integer now: pass 2 in place of \'2\''), dflt: 0),
  'clean.keys': OptionEntry(slot: 13, path: 'clean.keys', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'clean.keys', from: 'string', code: 'option_retyped', text: 'is a list now: pass [\'key\', \'secret\'] in place of \'key,secret\''), dflt: <dynamic>[
    'key',
    'secret',
    'token',
    'refresh',
    'password',
    'passwd',
    'authorization',
    'cookie',
    'credential',
    'signature',
  ]),
  'clean.mask': OptionEntry(slot: 14, path: 'clean.mask', was: <String>[], active: true, required: false, secret: false),
  'clean.min': OptionEntry(slot: 15, path: 'clean.min', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'clean.min', from: 'string', code: 'option_retyped', text: 'is an integer now: pass 4 in place of \'4\''), dflt: 4),
  'clean.values': OptionEntry(slot: 16, path: 'clean.values', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'clean.values', from: 'string', code: 'option_retyped', text: 'is a list now: pass [\'one\', \'two\'] in place of \'one,two\''), dflt: <dynamic>[]),
  'client.id': OptionEntry(slot: 17, path: 'client.id', was: <String>['feature.secrets.exchange.clientid'], active: true, required: false, secret: true, feature: 'secrets', key: 'exchange.clientid'),
  'client.scope': OptionEntry(slot: 18, path: 'client.scope', was: <String>['feature.secrets.exchange.scope'], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.scope'),
  'client.secret': OptionEntry(slot: 19, path: 'client.secret', was: <String>['feature.secrets.exchange.clientsecret'], active: true, required: false, secret: true, feature: 'secrets', key: 'exchange.clientsecret'),
  'entity': OptionEntry(slot: 20, path: 'entity', was: <String>[], active: false, required: false, secret: false, retired: 'no client reads it'),
  'extend': OptionEntry(slot: 21, path: 'extend', was: <String>[], active: true, required: false, secret: false),
  'feature': OptionEntry(slot: 22, path: 'feature', was: <String>[], active: true, required: false, secret: false),
  'feature.debug.active': OptionEntry(slot: 23, path: 'feature.debug.active', was: <String>[], active: true, required: false, secret: false, feature: 'debug', key: 'active'),
  'feature.debug.max': OptionEntry(slot: 24, path: 'feature.debug.max', was: <String>[], active: true, required: false, secret: false, feature: 'debug', key: 'max'),
  'feature.debug.now': OptionEntry(slot: 25, path: 'feature.debug.now', was: <String>[], active: true, required: false, secret: false, feature: 'debug', key: 'now'),
  'feature.debug.redact': OptionEntry(slot: 26, path: 'feature.debug.redact', was: <String>[], active: true, required: false, secret: false, feature: 'debug', key: 'redact'),
  'feature.debug.sink': OptionEntry(slot: 27, path: 'feature.debug.sink', was: <String>['feature.debug.onEntry'], active: true, required: false, secret: false, feature: 'debug', key: 'onEntry'),
  'feature.debug.trace': OptionEntry(slot: 28, path: 'feature.debug.trace', was: <String>[], active: true, required: false, secret: false, feature: 'debug', key: 'trace'),
  'feature.idempotency.active': OptionEntry(slot: 29, path: 'feature.idempotency.active', was: <String>[], active: true, required: false, secret: false, feature: 'idempotency', key: 'active'),
  'feature.idempotency.header': OptionEntry(slot: 30, path: 'feature.idempotency.header', was: <String>[], active: true, required: false, secret: false, feature: 'idempotency', key: 'header'),
  'feature.idempotency.keygen': OptionEntry(slot: 31, path: 'feature.idempotency.keygen', was: <String>[], active: true, required: false, secret: false, feature: 'idempotency', key: 'keygen'),
  'feature.idempotency.methods': OptionEntry(slot: 32, path: 'feature.idempotency.methods', was: <String>[], active: true, required: false, secret: false, feature: 'idempotency', key: 'methods'),
  'feature.idempotency.ops': OptionEntry(slot: 33, path: 'feature.idempotency.ops', was: <String>[], active: true, required: false, secret: false, feature: 'idempotency', key: 'ops'),
  'feature.metrics.active': OptionEntry(slot: 34, path: 'feature.metrics.active', was: <String>[], active: true, required: false, secret: false, feature: 'metrics', key: 'active'),
  'feature.metrics.now': OptionEntry(slot: 35, path: 'feature.metrics.now', was: <String>[], active: true, required: false, secret: false, feature: 'metrics', key: 'now'),
  'feature.metrics.sink': OptionEntry(slot: 36, path: 'feature.metrics.sink', was: <String>[], active: true, required: false, secret: false, feature: 'metrics', key: 'sink'),
  'feature.paging.active': OptionEntry(slot: 37, path: 'feature.paging.active', was: <String>[], active: true, required: false, secret: false, feature: 'paging', key: 'active'),
  'feature.paging.limit': OptionEntry(slot: 38, path: 'feature.paging.limit', was: <String>[], active: true, required: false, secret: false, feature: 'paging', key: 'limit'),
  'feature.paging.next': OptionEntry(slot: 39, path: 'feature.paging.next', was: <String>[], active: true, required: false, secret: false, feature: 'paging', key: 'next'),
  'feature.paging.ops': OptionEntry(slot: 40, path: 'feature.paging.ops', was: <String>[], active: true, required: false, secret: false, feature: 'paging', key: 'ops'),
  'feature.paging.param.cursor': OptionEntry(slot: 41, path: 'feature.paging.param.cursor', was: <String>['feature.paging.cursorParam'], active: true, required: false, secret: false, feature: 'paging', key: 'cursorParam'),
  'feature.paging.param.limit': OptionEntry(slot: 42, path: 'feature.paging.param.limit', was: <String>['feature.paging.limitParam'], active: true, required: false, secret: false, feature: 'paging', key: 'limitParam'),
  'feature.paging.param.page': OptionEntry(slot: 43, path: 'feature.paging.param.page', was: <String>['feature.paging.pageParam'], active: true, required: false, secret: false, feature: 'paging', key: 'pageParam'),
  'feature.paging.start': OptionEntry(slot: 44, path: 'feature.paging.start', was: <String>['feature.paging.startPage'], active: true, required: false, secret: false, feature: 'paging', key: 'startPage'),
  'feature.paging.variable.after': OptionEntry(slot: 45, path: 'feature.paging.variable.after', was: <String>['feature.paging.afterVar'], active: true, required: false, secret: false, feature: 'paging', key: 'afterVar'),
  'feature.paging.variable.first': OptionEntry(slot: 46, path: 'feature.paging.variable.first', was: <String>['feature.paging.firstVar'], active: true, required: false, secret: false, feature: 'paging', key: 'firstVar'),
  'feature.ratelimit.active': OptionEntry(slot: 47, path: 'feature.ratelimit.active', was: <String>[], active: true, required: false, secret: false, feature: 'ratelimit', key: 'active'),
  'feature.ratelimit.burst': OptionEntry(slot: 48, path: 'feature.ratelimit.burst', was: <String>[], active: true, required: false, secret: false, feature: 'ratelimit', key: 'burst'),
  'feature.ratelimit.now': OptionEntry(slot: 49, path: 'feature.ratelimit.now', was: <String>[], active: true, required: false, secret: false, feature: 'ratelimit', key: 'now'),
  'feature.ratelimit.rate': OptionEntry(slot: 50, path: 'feature.ratelimit.rate', was: <String>[], active: true, required: false, secret: false, feature: 'ratelimit', key: 'rate'),
  'feature.ratelimit.sleep': OptionEntry(slot: 51, path: 'feature.ratelimit.sleep', was: <String>[], active: true, required: false, secret: false, feature: 'ratelimit', key: 'sleep'),
  'feature.retry.active': OptionEntry(slot: 52, path: 'feature.retry.active', was: <String>[], active: true, required: false, secret: false, feature: 'retry', key: 'active'),
  'feature.retry.count': OptionEntry(slot: 53, path: 'feature.retry.count', was: <String>['feature.retry.retries'], active: true, required: false, secret: false, feature: 'retry', key: 'retries'),
  'feature.retry.delay.max': OptionEntry(slot: 54, path: 'feature.retry.delay.max', was: <String>['feature.retry.maxDelay'], active: true, required: false, secret: false, feature: 'retry', key: 'maxDelay'),
  'feature.retry.delay.min': OptionEntry(slot: 55, path: 'feature.retry.delay.min', was: <String>['feature.retry.minDelay'], active: true, required: false, secret: false, feature: 'retry', key: 'minDelay'),
  'feature.retry.factor': OptionEntry(slot: 56, path: 'feature.retry.factor', was: <String>[], active: true, required: false, secret: false, feature: 'retry', key: 'factor'),
  'feature.retry.jitter': OptionEntry(slot: 57, path: 'feature.retry.jitter', was: <String>[], active: true, required: false, secret: false, feature: 'retry', key: 'jitter'),
  'feature.retry.sleep': OptionEntry(slot: 58, path: 'feature.retry.sleep', was: <String>[], active: true, required: false, secret: false, feature: 'retry', key: 'sleep'),
  'feature.retry.statuses': OptionEntry(slot: 59, path: 'feature.retry.statuses', was: <String>[], active: true, required: false, secret: false, feature: 'retry', key: 'statuses'),
  'feature.secrets.active': OptionEntry(slot: 60, path: 'feature.secrets.active', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'active'),
  'feature.secrets.cache': OptionEntry(slot: 61, path: 'feature.secrets.cache', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'cache'),
  'feature.secrets.exchange.active': OptionEntry(slot: 62, path: 'feature.secrets.exchange.active', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.active'),
  'feature.secrets.exchange.grant': OptionEntry(slot: 63, path: 'feature.secrets.exchange.grant', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.grant'),
  'feature.secrets.exchange.method': OptionEntry(slot: 64, path: 'feature.secrets.exchange.method', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.method'),
  'feature.secrets.exchange.path': OptionEntry(slot: 65, path: 'feature.secrets.exchange.path', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.path'),
  'feature.secrets.exchange.redirect': OptionEntry(slot: 66, path: 'feature.secrets.exchange.redirect', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.redirect'),
  'feature.secrets.exchange.request': OptionEntry(slot: 67, path: 'feature.secrets.exchange.request', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.request'),
  'feature.secrets.exchange.response': OptionEntry(slot: 68, path: 'feature.secrets.exchange.response', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.response'),
  'feature.secrets.exchange.retries': OptionEntry(slot: 69, path: 'feature.secrets.exchange.retries', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.retries'),
  'feature.secrets.exchange.statuses': OptionEntry(slot: 70, path: 'feature.secrets.exchange.statuses', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.statuses'),
  'feature.secrets.exchange.url': OptionEntry(slot: 71, path: 'feature.secrets.exchange.url', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'exchange.url'),
  'feature.secrets.name': OptionEntry(slot: 72, path: 'feature.secrets.name', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'name'),
  'feature.secrets.providers': OptionEntry(slot: 73, path: 'feature.secrets.providers', was: <String>[], active: true, required: false, secret: false, feature: 'secrets', key: 'providers'),
  'feature.test.active': OptionEntry(slot: 74, path: 'feature.test.active', was: <String>[], active: true, required: false, secret: false, feature: 'test', key: 'active'),
  'feature.test.binary': OptionEntry(slot: 75, path: 'feature.test.binary', was: <String>[], active: true, required: false, secret: false, feature: 'test', key: 'binary'),
  'feature.test.entity': OptionEntry(slot: 76, path: 'feature.test.entity', was: <String>[], active: true, required: false, secret: false, feature: 'test', key: 'entity'),
  'feature.test.net.body': OptionEntry(slot: 77, path: 'feature.test.net.body', was: <String>[], active: true, required: false, secret: false, feature: 'test', key: 'net.body'),
  'feature.test.net.error.times': OptionEntry(slot: 78, path: 'feature.test.net.error.times', was: <String>['feature.test.net.errorTimes'], active: true, required: false, secret: false, feature: 'test', key: 'net.errorTimes'),
  'feature.test.net.fail.status': OptionEntry(slot: 79, path: 'feature.test.net.fail.status', was: <String>['feature.test.net.failStatus'], active: true, required: false, secret: false, feature: 'test', key: 'net.failStatus'),
  'feature.test.net.fail.times': OptionEntry(slot: 80, path: 'feature.test.net.fail.times', was: <String>['feature.test.net.failTimes'], active: true, required: false, secret: false, feature: 'test', key: 'net.failTimes'),
  'feature.test.net.latency.max': OptionEntry(slot: 81, path: 'feature.test.net.latency.max', was: <String>[], active: true, required: false, secret: false, feature: 'test', key: 'net.latency.max'),
  'feature.test.net.latency.min': OptionEntry(slot: 82, path: 'feature.test.net.latency.min', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'feature.test.net.latency', from: 'number', code: 'option_retyped', text: 'is a map now: pass { min: 20, max: 20 } in place of 20'), feature: 'test', key: 'net.latency.min'),
  'feature.test.net.offline': OptionEntry(slot: 83, path: 'feature.test.net.offline', was: <String>[], active: true, required: false, secret: false, feature: 'test', key: 'net.offline'),
  'feature.test.net.sleep': OptionEntry(slot: 84, path: 'feature.test.net.sleep', was: <String>[], active: true, required: false, secret: false, feature: 'test', key: 'net.sleep'),
  'feature.timeout.active': OptionEntry(slot: 85, path: 'feature.timeout.active', was: <String>[], active: true, required: false, secret: false, feature: 'timeout', key: 'active'),
  'feature.timeout.ms': OptionEntry(slot: 86, path: 'feature.timeout.ms', was: <String>[], active: true, required: false, secret: false, feature: 'timeout', key: 'ms'),
  'feature.timeout.now': OptionEntry(slot: 87, path: 'feature.timeout.now', was: <String>[], active: true, required: false, secret: false, feature: 'timeout', key: 'now'),
  'feature.timeout.timer.clear': OptionEntry(slot: 88, path: 'feature.timeout.timer.clear', was: <String>['feature.timeout.clearTimer'], active: true, required: false, secret: false, feature: 'timeout', key: 'clearTimer'),
  'feature.timeout.timer.set': OptionEntry(slot: 89, path: 'feature.timeout.timer.set', was: <String>['feature.timeout.setTimer'], active: true, required: false, secret: false, feature: 'timeout', key: 'setTimer'),
  'headers': OptionEntry(slot: 90, path: 'headers', was: <String>[], active: true, required: false, secret: false),
  'key.id': OptionEntry(slot: 91, path: 'key.id', was: <String>['apikey'], active: false, required: false, secret: true, unused: 'this API declares no credential', dflt: ''),
  'key.secret': OptionEntry(slot: 92, path: 'key.secret', was: <String>['secret'], active: false, required: false, secret: true, unused: 'this API declares no credential', dflt: ''),
  'limit.buffer': OptionEntry(slot: 93, path: 'limit.buffer', was: <String>['maxBuffer'], active: true, required: false, secret: false),
  'params': OptionEntry(slot: 94, path: 'params', was: <String>[], active: true, required: false, secret: false),
  'password': OptionEntry(slot: 95, path: 'password', was: <String>['secret'], active: false, required: false, secret: true, unused: 'this API declares no credential', dflt: ''),
  'path.prefix': OptionEntry(slot: 96, path: 'path.prefix', was: <String>['prefix'], active: true, required: false, secret: false),
  'path.suffix': OptionEntry(slot: 97, path: 'path.suffix', was: <String>['suffix'], active: true, required: false, secret: false),
  'refresh': OptionEntry(slot: 98, path: 'refresh', was: <String>['feature.secrets.exchange.refresh'], active: true, required: false, secret: true, feature: 'secrets', key: 'exchange.refresh'),
  'server.name': OptionEntry(slot: 99, path: 'server.name', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'server', from: 'string', code: 'option_moved', text: 'has moved: set server.name instead')),
  'server.variable': OptionEntry(slot: 100, path: 'server.variable', was: <String>[], active: true, required: false, secret: false, earlier: OptionEarlier(at: 'server', from: 'map', code: 'option_moved', text: 'has moved: set server.variable instead')),
  'system.fetch': OptionEntry(slot: 101, path: 'system.fetch', was: <String>[], active: true, required: false, secret: false),
  'system.nonce': OptionEntry(slot: 102, path: 'system.nonce', was: <String>[], active: true, required: false, secret: false),
  'system.now': OptionEntry(slot: 103, path: 'system.now', was: <String>[], active: true, required: false, secret: false),
  'test.active': OptionEntry(slot: 104, path: 'test.active', was: <String>[], active: true, required: false, secret: false),
  'test.entity': OptionEntry(slot: 105, path: 'test.entity', was: <String>[], active: false, required: false, secret: false, retired: 'no client reads it, and the test feature reads its own entity option'),
  'tls.ca': OptionEntry(slot: 106, path: 'tls.ca', was: <String>[], active: true, required: false, secret: false),
  'tls.fingerprint': OptionEntry(slot: 107, path: 'tls.fingerprint', was: <String>[], active: true, required: false, secret: false),
  'token': OptionEntry(slot: 108, path: 'token', was: <String>['apikey'], active: false, required: false, secret: true, unused: 'this API declares no credential', dflt: ''),
  'username': OptionEntry(slot: 109, path: 'username', was: <String>['apikey'], active: false, required: false, secret: true, unused: 'this API declares no credential', dflt: ''),
  'utility': OptionEntry(slot: 110, path: 'utility', was: <String>[], active: true, required: false, secret: false),
};
