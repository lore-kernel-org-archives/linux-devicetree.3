Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549450;
	b=h20LdK49ObLKwwYCbo4FaEly1lRq/IWLhr5PkucSbK5DxF/DaDFWxIWFMF665J5cGYu5
	 zF4kP6PRzlA17N9FJ6H55NEI6ypQP5QkbW7JwxHZqDPFyZw6y/B96iuB+hjdri/xooLwD
	 aHH9cloeQl0EGdiH1ZEFXUnEDEK6wI3BIiunbfRX6RvCC0zPWZaZdWHeebOxSE3WbfAYF
	 TXxD1e2OMDSldyA1b19xDJyrFjJ2pFTLM1YF6qBNCqXsPCMCS2cPTTCujNgpuInsilkDh
	 vP1/dz3MAQwtnPT+YNbqhOa/JBNjUe5eKK4vr6EDLTc4eV2aPEsS/nI4dQyUy+XB0Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
	b=khkofjYgSSkeONy4O0gA0n51JxrUDxL5p8mJOlMACuNyr3u9pizF7ksDn3jlafkOrv3j
	 AL1CQBeFTEKFSUqhU72VQiwGBXRoXFNDlGczPhAebw5vFJbUWA5YUL1lJKhDZIBmyo0t+
	 HI6UQXSFdOQBJY7yHtN+6826WR9HlgvyqConAH7wAte+AgCBJ0BeIO5MzScjKJSngvEfs
	 7GOMOJzX8SY1R0iT5/0rVq/gT8riukdFMOZFU+Ln1EtLMUDdkAmJdWy2xMtaTzcYtZC84
	 WMG6aLaAptwrCtnPRXRGtXxXCGByIQZQvevVX4mNj/J+mE+nB0p+xSVum9mZtNMGePg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FEyrT7Tk;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5E1606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B5E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FEyrT7Tk
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2215538a91.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549450; x=1799154250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=FEyrT7Tk2WVd4VZpZTU4Zc4hBOsEYBZs+L9CjVfL4j1k4SnOCHpYfTSojMLWLUu6F+
         tzkZ025Jwhqftn5OWktwHsPBb2JNFMshyhYcqGobbZLFK2ydGEmNOF2WHSj5gRauP2qe
         qMbjSeJyP2XPl4hSPPpErIZTpwqCjQKvd1L+rhgkJ6hOO1K+2etooYDasUYZw2d6Wm9J
         WCKaKmHZnbEd82YDAMIbjVlzfiP91+4oIW23XkGvWUN3YMVy8diUs7Ja1uDMqM7rCTU0
         Wudsqt8BUTbR0jlyzcC7orSD3sjg/B9tE8kWMv33HRP1qnsLYSVBCADP0ytcM9k037g/
         747w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549450; x=1799154250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=TM3ZtGnCdqdnFBzq8sb5QvKVlo8ODivgF5NookF7DNGeLndp1MDnNxY1dd6YMw5OrA
         GqGaQ5FzJSDiWbP/Cz9158uWO0ICMSRxz0tsN3fbMwlcmEiVdfvw43w+bDlNzeC1pgd1
         mlmAHmjJ2/3WHVViJBqOeihN6OJMv4O0ghN3XxaiqloXKSj6pdMnYu5xyMWHuVe/A5db
         ahJ39uyjyRw+QFQDMPgT/X4EqqukTrk+0r0DnsKewLhKCGtRSMz7rOHRL31XP1AnEDmM
         nzpMtRCvvfl/F4/L7q7dDvgOZzQRkKP+RyWJZFmmjcnWThnb0XBAFQdWRRzzdODnDgX4
         MFvw==
X-Forwarded-Encrypted: i=1; AL+hErE66qmUMo9HvyQeBV8p+7pmIgDHIDuypS5fXFSgon/LhxLyw4DHgx4mJZQF7jxstMKV/SnqylpE44dY@vger.kernel.org
X-Gm-Message-State: AB4q+uGdmFF5gX0RaGDWzg4+ZMp0JuuWQVzcS/qaULOAwXWZA/0tdz96
	x5QrKVscIxYGANQ7S3ARWRm9zXHfBrrPtST5sACY6Zba7Tv6bcP2lCzp1ghlhK/yOq3DobFhO23
	DE3pZB+g=
X-Gm-Gg: AZFdTZdcM0yGdMl4vtA/4Yy7DM56Gm4cdfWIYeTTuheu+auzU0IZueaFG7b3+eNu+Dd
	hY4iACQ+5q+x3CrN7X0OPye3BtM7IRvlSbxvIXBk3FTIN8p2sZbfRqzmv33pOCBDwJCPpIL6K7Q
	BKfdBrWFYh0DKErv5GNp/7NgKF21/EputYdrxFT8S3t8cTg1O3aanU9Jd5D5bS4ct2MiQHfZ1T1
	Qx9ccyA//US+fyc+ke4iDAdkLnka3LaSdRFfGTHJiGRVnNEGx/E+zQfMJJCMH6/GWVM+yh4z67j
	AOxxkT6oK6e9LLWr25ApC7cDq76PLpmcEykUFAtZnsgz1xjUn046NUv+VN8tW8j6xAWU8XhCn5v
	OK5mUlo0EkitilaoPL/zgSIUo+YQo8V9NVEue8vWA1IAl1TbWd0U7UkmQaj/sRkGf5ucuFaklnt
	eB/jujMQYLhO7b3ee30QC151lcKvZpWR42qOgWMVgHDJ1q9Dd1HCDmhHE+nvbkBlZshhEgGxKMJ
	0rV41xufwomiSc66CZTm0MWIor3fvftJ1N6RjyGD627+4xne4eKFZyLG5qZi2bcjTS86CcNSPwf
	2TLoTORsKAueYq2iumYiF1fDrcVP994zmyYxjq0irYpzgvgOIFRFQUgAyC7g3WFI5nu1Ov2xixq
	ffcwG
X-Received: by 2002:a17:90a:dfc6:b0:3bc:5374:8085 with SMTP id 98e67ed59e1d1-3bc53748175mr6510013a91.7.1798549449577;
        Tue, 29 Dec 2026 05:04:09 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:04:09 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v7 6/6] ARM: configs: sp7021: fix defaults and enable existing device drivers
Date: Tue, 29 Dec 2026 15:03:11 +0200
Message-ID: <20261229130311.189856-7-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The LTPP3G2 is based on a SP7021 and has a Cortex-A7 CPU, Ethernet,
eMMC, SPI, EEPROM via I2C via GPIO, watchdog, RTC, NVMEM, LEDs, and a
buzzer driven by PWM.

Apply these settings:
- ARM_ERRATA_814220=y   # needed for Cortex-A7
- CGROUPS=y
  CGROUP_SCHED=y
  MEMCG=y
  NET=y
  UNIX=y
  INET=y
  NETDEVICES=y
  SECURITY=y
  SECURITY_NETWORK=y    # needed to boot the shipped rootfs

Enable these drivers:
- SP7021_EMAC
- SPI_SUNPLUS_SP7021
- I2C_GPIO
- EEPROM_AT24
- MMC_SUNPLUS
- SUNPLUS_WATCHDOG
- RTC_DRV_SUNPLUS
- NVMEM_SUNPLUS_OCOTP
- LEDS_GPIO
- PWM_SUNPLUS
- INPUT_PWM_BEEPER

Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/configs/sp7021_defconfig | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm/configs/sp7021_defconfig b/arch/arm/configs/sp7021_defconfig
index ec723401b440..18e258eec525 100644
--- a/arch/arm/configs/sp7021_defconfig
+++ b/arch/arm/configs/sp7021_defconfig
@@ -5,6 +5,9 @@ CONFIG_PREEMPT=y
 CONFIG_IKCONFIG=y
 CONFIG_IKCONFIG_PROC=y
 CONFIG_LOG_BUF_SHIFT=14
+CONFIG_CGROUPS=y
+CONFIG_MEMCG=y
+CONFIG_CGROUP_SCHED=y
 # CONFIG_RD_GZIP is not set
 # CONFIG_RD_BZIP2 is not set
 # CONFIG_RD_LZMA is not set
@@ -15,6 +18,7 @@ CONFIG_CC_OPTIMIZE_FOR_SIZE=y
 CONFIG_PERF_EVENTS=y
 CONFIG_ARCH_SUNPLUS=y
 # CONFIG_VDSO is not set
+CONFIG_ARM_ERRATA_814220=y
 CONFIG_SMP=y
 CONFIG_THUMB2_KERNEL=y
 CONFIG_ARCH_FORCE_MAX_ORDER=11
@@ -24,20 +28,48 @@ CONFIG_MODULES=y
 CONFIG_MODULE_UNLOAD=y
 CONFIG_MODVERSIONS=y
 # CONFIG_CORE_DUMP_DEFAULT_ELF_HEADERS is not set
+CONFIG_NET=y
+CONFIG_UNIX=y
+CONFIG_INET=y
 CONFIG_UEVENT_HELPER=y
 CONFIG_UEVENT_HELPER_PATH="/sbin/hotplug"
 CONFIG_DEVTMPFS=y
 CONFIG_DEVTMPFS_MOUNT=y
 CONFIG_BLK_DEV_LOOP=y
+CONFIG_NETDEVICES=y
+CONFIG_SP7021_EMAC=y
 CONFIG_INPUT_SPARSEKMAP=y
 CONFIG_INPUT_EVDEV=y
 # CONFIG_INPUT_KEYBOARD is not set
 # CONFIG_INPUT_MOUSE is not set
+CONFIG_INPUT_MISC=y
+CONFIG_INPUT_PWM_BEEPER=y
 # CONFIG_LEGACY_PTYS is not set
 # CONFIG_HW_RANDOM is not set
+CONFIG_I2C=y
+CONFIG_I2C_CHARDEV=y
+CONFIG_I2C_GPIO=y
+CONFIG_SPI=y
+CONFIG_SPI_SUNPLUS_SP7021=y
 # CONFIG_HWMON is not set
+CONFIG_WATCHDOG=y
+CONFIG_WATCHDOG_SYSFS=y
+CONFIG_SUNPLUS_WATCHDOG=y
+CONFIG_MMC=y
+CONFIG_MMC_SUNPLUS=y
+CONFIG_NEW_LEDS=y
+CONFIG_LEDS_CLASS=y
+CONFIG_LEDS_GPIO=y
+CONFIG_LEDS_TRIGGERS=y
+CONFIG_LEDS_TRIGGER_HEARTBEAT=y
+CONFIG_RTC_CLASS=y
+CONFIG_RTC_DRV_SUNPLUS=y
 # CONFIG_IOMMU_SUPPORT is not set
+CONFIG_PWM=y
+CONFIG_PWM_SUNPLUS=y
 CONFIG_RESET_CONTROLLER=y
+CONFIG_EEPROM_AT24=y
+CONFIG_NVMEM_SUNPLUS_OCOTP=y
 CONFIG_EXT4_FS=y
 # CONFIG_DNOTIFY is not set
 CONFIG_FANOTIFY=y
@@ -51,6 +83,8 @@ CONFIG_NLS_CODEPAGE_437=y
 CONFIG_NLS_ASCII=y
 CONFIG_NLS_ISO8859_1=y
 CONFIG_NLS_UTF8=y
+CONFIG_SECURITY=y
+CONFIG_SECURITY_NETWORK=y
 CONFIG_PRINTK_TIME=y
 CONFIG_DYNAMIC_DEBUG=y
 CONFIG_MAGIC_SYSRQ=y
-- 
2.53.0

