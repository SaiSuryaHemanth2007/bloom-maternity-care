import 'package:flutter_test/flutter_test.dart';

import 'package:bloom_maternity/core/responsive/bloom_responsive.dart';

void main() {
  group('Bloom responsive layout', () {
    test('Identifies mobile layouts correctly', () {
      expect(BloomResponsive.deviceType(320), BloomDeviceType.mobile);

      expect(BloomResponsive.deviceType(390), BloomDeviceType.mobile);

      expect(BloomResponsive.deviceType(599), BloomDeviceType.mobile);
    });

    test('Identifies tablet layouts correctly', () {
      expect(BloomResponsive.deviceType(600), BloomDeviceType.tablet);

      expect(BloomResponsive.deviceType(768), BloomDeviceType.tablet);

      expect(BloomResponsive.deviceType(1023), BloomDeviceType.tablet);
    });

    test('Identifies desktop layouts correctly', () {
      expect(BloomResponsive.deviceType(1024), BloomDeviceType.desktop);

      expect(BloomResponsive.deviceType(1440), BloomDeviceType.desktop);

      expect(BloomResponsive.deviceType(1920), BloomDeviceType.desktop);
    });

    test('Returns correct responsive padding', () {
      expect(BloomResponsive.pagePadding(390), 20.0);
      expect(BloomResponsive.pagePadding(768), 32.0);
      expect(BloomResponsive.pagePadding(1440), 48.0);
    });

    test('Returns correct dashboard column counts', () {
      expect(BloomResponsive.gridColumns(390), 1);
      expect(BloomResponsive.gridColumns(768), 2);
      expect(BloomResponsive.gridColumns(1440), 3);
    });

    test('Device category helpers work correctly', () {
      expect(BloomResponsive.isMobile(390), isTrue);
      expect(BloomResponsive.isTablet(768), isTrue);
      expect(BloomResponsive.isDesktop(1440), isTrue);

      expect(BloomResponsive.isMobile(1440), isFalse);
      expect(BloomResponsive.isTablet(390), isFalse);
      expect(BloomResponsive.isDesktop(768), isFalse);
    });
  });
}
