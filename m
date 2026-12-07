Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633968;
	b=nnR/TNsgwSBy3E1oju4Fu9M2QxJb88K5ILsET3yQ19YP+ndu3qLmtF8PzYAiXfkRiPxw
	 IVlwKBAr0xBmL8d4+iMML6TCPyvCVSo+kNUqSBK8la+C/8jOHFHtIBts9JZ+KMBWCctup
	 J2PQQ2H5IEcncvAhZrLXQgGihyJJsB8tmiwJlDaiWrJdClok3mJkv47PUiVr6480xKoQT
	 u8ykMPscnoMMV5UVvulFa/qEwTNqNBWAYBdYASqioNqS5JdlRW91iD69AN2YajatP3kBa
	 S5gK3HmXH4iK4PDnOETLJTjeiaLpr2xV7p7Fu7iI25oxb4VfgJuOolChjaCnAu1zZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=;
	b=kEplOBua1moYCrtTONB987vAY97Ixb3DpakpR5LOAkV1Y0o4boumF+u/cWb4yXQ1f7uo
	 lSNUn8NGM+kRC9xg4btR0NUuguobRsKnDDfOGh2cO2gYQZmCPCNEgzc93gAtFsiQzyP5k
	 7e3RABnFRLl1hTySZmr+x+S8SwzyekyLtyIumqz2Pq9Cg6JMibZoqa5nek1RvvdvMQecN
	 JsXiTlP2l8vdXACQ+Nsu+wMZgQLc8EsH+XB0VHjmd8NXlt2vPr4o/a31FkfTeD4oH2jbi
	 ha+vh35yP3Hs6Bp+SirjEkKWpPIFSYaeEMrDTnxrJdTxPeWNltEpyolx76/3+3CRtYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LM6RMv3I;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B7D606A338
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B7D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LM6RMv3I
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1984984f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633966; x=1797238766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=;
        b=LM6RMv3ImOG4NW0J0W9Tc7Amay5PqydphjMmTPDzZ8ok9Jcc4eBiqIr+elQVjAdLmS
         AUG5LVh1OjjNX50CBYSE3Yzw3ymLOZHtWb4S9rWIjW82/1+lpY2f0l4NO8GE7+QsvjBI
         coopPPzKLpmdUmYH41B1i+AN7+q31+LBRmu5nqNUVYM0A63tMydF07xRb4lIYtuWOCXw
         92jK2ScU2jYOeagHdg686N5nNMw629dmK1ZMrUKc0zr4YfRd/I7ABHSr+4Cd2GgNfAWz
         SZ9nsDKw/77UwnzOCd8SQFPbb3TThrZMGskNjn4o2ossnP+DmLnEetTM6ypRvb4RjdBX
         3qMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633966; x=1797238766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgE6zwf0ftUwSY23NTLY6nnhJ7gCQSEcQZWIuVjKfgM=;
        b=WMzscvJmmkYk6Ha2C43WrGeHz4/XbieIDQBwkEX2HgckPLWRdqtyv4IzzYZhn5zGls
         0fjIkLIvG7VaZcLtH74ZZrHpPcON6riMD3SHicRfy/K6NjjlSPoRTztsRaFGtcVvR7VU
         obAn6rC7H5uZlkGVVV877Ez1UMdSyQdsN3MQ4MB1jZeHKKqH2TsfqP1DnrTTCYlWTiM2
         +N5SMT+SDPOD2oz2g+qNuau8zG8RRBNQnY49QMFYs9k+1lr8OaZ/X6fp2/+WwW9zP/Og
         3sw6QqGIzYtBXDTj+00jZhTvS1/mZvfxrIWV6cz58zNHg1KpM91aKQnsq1EIU/hnCcHD
         Mxtw==
X-Forwarded-Encrypted: i=1; AL+hErEPQwnD4cdzVw6CtqAKw3tWARjXtQoAz8fx3WdMvlBl8DDrb7i/RyDtHQBfNXDF4pW8qQJQkwrtxauX@vger.kernel.org
X-Gm-Message-State: APuU4Z+7HYrkFtKaUtJd06ZkCJycpKSbfzm7pvugw5YLHNDP7/Lx/4+V
	vm7sszaRXZ+e9+fhKOqw677eDQt6V4ALg9D6UH5YV8LoDGGosc8ho5l0cCdW2WPwpSE=
X-Gm-Gg: AZFdTZcG7L2AY6inSz2707L4FfIQjRj9KUDkPYFGnv1thG+Rj0UDK9WXQbr015nDCNU
	w6ghs0s3i+Lu1QJ+xpmi11vYWO3iTRpbvUZIQQvNschn3MJypgBSV2821G+nXif36tF3jvQcD7i
	aPliFbpxvhk61W3Vacus0ZvxeJlKmdA8lTRt3CEc7ZmGmCBYgj+Sh23JJ5F1rD73eHDkKf1WG4r
	MPQzei0NfS//4uglBK2eaXfLFm5oHSsI4seOekqpo4l9NlFTJQ3eksbXiHhHJXKaR5jIA3p9cto
	5SZUtwmPV/Bet4rU5mmwfD84h91SO3XG0yVueq/ZWwiQB7NB0kqWF2FFoRLqzun0OwnXqvnJz3J
	aYzGixlMn9FSfPNqdnBjPql/fSbUNolvvMCIZ/gmXYTBeylUoEprs3G55Xc8FqT/A8d0wMz3052
	bk9I246oas/AtHMkzxo0ig9cdcLuZ5BsQY+n1IvIDwzicR/h2LAbOzIAgO9LSeaP8vb8iNghYH7
	VQpFBil/EGVy5lTYIdC+DsxUo/ZKgL2J4EgQ7tSr4lCvp6l2iWe+pJqHhzp7K9gb+UnDzeOK3GF
	FgqAzB+qhais6pIzksFJy+CwcNd07z1NaDaTF5Nx50Bq9nm3sV9xL1UT9tEW
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr182651845e9.7.1796633966166;
        Mon, 07 Dec 2026 00:59:26 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:25 -0800 (PST)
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
Subject: [PATCH v6 6/6] ARM: configs: sp7021: fix defaults and enable existing device drivers
Date: Mon,  7 Dec 2026 10:58:48 +0200
Message-ID: <20261207085848.397481-7-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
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
eMMC, SPI, EEPROM via I2C via GPIO, watchdog, RTC, NVMEM, and LEDs.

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

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/configs/sp7021_defconfig | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm/configs/sp7021_defconfig b/arch/arm/configs/sp7021_defconfig
index ec723401b440..bd4ddf5f607f 100644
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
@@ -24,20 +28,44 @@ CONFIG_MODULES=y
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
 CONFIG_RESET_CONTROLLER=y
+CONFIG_EEPROM_AT24=y
+CONFIG_NVMEM_SUNPLUS_OCOTP=y
 CONFIG_EXT4_FS=y
 # CONFIG_DNOTIFY is not set
 CONFIG_FANOTIFY=y
@@ -51,6 +79,8 @@ CONFIG_NLS_CODEPAGE_437=y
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

