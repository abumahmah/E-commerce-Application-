import 'package:intl/intl.dart';

class Formatter {
  Formatter._();

  static String formatCurrency(double amount) {
    final NumberFormat currencyFormatter = NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$',
    );
    return currencyFormatter.format(amount);
  }

  static String formatDate(DateTime date) {
    final DateFormat dateFormatter = DateFormat('MMM dd, yyyy');
    return dateFormatter.format(date);
  }

  static String formatTime(DateTime time) {
    final DateFormat timeFormatter = DateFormat('hh:mm a');
    return timeFormatter.format(time);
  }

  static String formatDateTime(DateTime dateTime) {
    final DateFormat dateTimeFormatter = DateFormat('MMM dd, yyyy hh:mm a');
    return dateTimeFormatter.format(dateTime);
  }

  static String formatNumber(double number) {
    final NumberFormat numberFormatter = NumberFormat('#,##0.##');
    return numberFormatter.format(number);
  }

  // ignore: non_constant_identifier_names
  static String InternationalFormatCurrency(
    double amount,
    String locale,
    String symbol,
  ) {
    final NumberFormat currencyFormatter = NumberFormat.currency(
      locale: locale,
      symbol: symbol,
    );
    return currencyFormatter.format(amount);
  }

  // ignore: non_constant_identifier_names
  static String InternationalFormatPhoneNumber(
    String phoneNumber,
    String locale,
  ) {
    final normalizedLocale = locale.toUpperCase().split(RegExp(r'[-_]')).first;
    final digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    for (final country in _phoneCountryFormats) {
      if (country.locales.contains(normalizedLocale)) {
        final formattedNumber = country.format(digitsOnly);
        return formattedNumber ?? phoneNumber;
      }
    }

    return phoneNumber;
  }
}

class _PhoneCountryFormat {
  const _PhoneCountryFormat({
    required this.locales,
    required this.callingCode,
    required this.localLengths,
    required this.groupLengthsByLength,
    this.separator = ' ',
    this.useParentheses = false,
  });

  final Set<String> locales;
  final String callingCode;
  final Set<int> localLengths;
  final Map<int, List<int>> groupLengthsByLength;
  final String separator;
  final bool useParentheses;

  String? format(String digits) {
    final localNumber = digits
        .replaceFirst(RegExp('^$callingCode'), '')
        .replaceFirst(RegExp(r'^0'), '');
    final isLocalLength = localLengths.contains(localNumber.length);

    if (!isLocalLength) {
      return null;
    }

    final groups = <String>[];
    var position = 0;
    for (final length in groupLengthsByLength[localNumber.length]!) {
      final end = position + length;
      groups.add(localNumber.substring(position, end));
      position = end;
    }

    final firstGroup = useParentheses ? '(${groups.first})' : groups.first;
    final remainingGroups = groups.skip(1).join(separator);
    final nationalNumber = [
      firstGroup,
      remainingGroups,
    ].where((group) => group.isNotEmpty).join(separator);
    final hasCallingCode = digits.startsWith(callingCode);

    return hasCallingCode ? '+$callingCode $nationalNumber' : nationalNumber;
  }
}

const _phoneCountryFormats = <_PhoneCountryFormat>[
  _PhoneCountryFormat(
    locales: {'US', 'CA'},
    callingCode: '1',
    localLengths: {10},
    groupLengthsByLength: {
      10: [3, 3, 4],
    },
    separator: ' ',
    useParentheses: true,
  ),
  _PhoneCountryFormat(
    locales: {'GB', 'UK'},
    callingCode: '44',
    localLengths: {10},
    groupLengthsByLength: {
      10: [4, 3, 3],
    },
    useParentheses: true,
  ),
  _PhoneCountryFormat(
    locales: {'IN'},
    callingCode: '91',
    localLengths: {10},
    groupLengthsByLength: {
      10: [5, 5],
    },
  ),
  _PhoneCountryFormat(
    locales: {'AU'},
    callingCode: '61',
    localLengths: {9},
    groupLengthsByLength: {
      9: [1, 4, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'GH'},
    callingCode: '233',
    localLengths: {9},
    groupLengthsByLength: {
      9: [2, 3, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'NG'},
    callingCode: '234',
    localLengths: {10},
    groupLengthsByLength: {
      10: [3, 3, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'KE'},
    callingCode: '254',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'ZA'},
    callingCode: '27',
    localLengths: {9},
    groupLengthsByLength: {
      9: [2, 3, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'EG'},
    callingCode: '20',
    localLengths: {10},
    groupLengthsByLength: {
      10: [3, 3, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'MA'},
    callingCode: '212',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'DZ'},
    callingCode: '213',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'TN'},
    callingCode: '216',
    localLengths: {8},
    groupLengthsByLength: {
      8: [2, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'UG'},
    callingCode: '256',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'TZ'},
    callingCode: '255',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'RW'},
    callingCode: '250',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'ET'},
    callingCode: '251',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'SN'},
    callingCode: '221',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'CI'},
    callingCode: '225',
    localLengths: {10},
    groupLengthsByLength: {
      10: [2, 2, 2, 2, 2],
    },
  ),
  _PhoneCountryFormat(
    locales: {'CM'},
    callingCode: '237',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'BR'},
    callingCode: '55',
    localLengths: {10, 11},
    groupLengthsByLength: {
      10: [2, 4, 4],
      11: [2, 5, 4],
    },
    useParentheses: true,
  ),
  _PhoneCountryFormat(
    locales: {'CN'},
    callingCode: '86',
    localLengths: {11},
    groupLengthsByLength: {
      11: [3, 4, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'JP'},
    callingCode: '81',
    localLengths: {10},
    groupLengthsByLength: {
      10: [2, 4, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'FR'},
    callingCode: '33',
    localLengths: {9},
    groupLengthsByLength: {
      9: [1, 2, 2, 2, 2],
    },
  ),
  _PhoneCountryFormat(
    locales: {'DE'},
    callingCode: '49',
    localLengths: {10, 11},
    groupLengthsByLength: {
      10: [3, 3, 4],
      11: [3, 4, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'ES'},
    callingCode: '34',
    localLengths: {9},
    groupLengthsByLength: {
      9: [3, 3, 3],
    },
  ),
  _PhoneCountryFormat(
    locales: {'IT'},
    callingCode: '39',
    localLengths: {9, 10},
    groupLengthsByLength: {
      9: [3, 3, 3],
      10: [3, 3, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'MX'},
    callingCode: '52',
    localLengths: {10},
    groupLengthsByLength: {
      10: [2, 4, 4],
    },
  ),
  _PhoneCountryFormat(
    locales: {'RU', 'KZ'},
    callingCode: '7',
    localLengths: {10},
    groupLengthsByLength: {
      10: [3, 3, 2, 2],
    },
    useParentheses: true,
  ),
  _PhoneCountryFormat(
    locales: {'KR'},
    callingCode: '82',
    localLengths: {9, 10},
    groupLengthsByLength: {
      9: [2, 3, 4],
      10: [2, 4, 4],
    },
  ),
];
