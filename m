Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552326;
	b=bWX0KgMzmcLYRCbapK/gFqdUV21D+lYn/WrHJ3zn8atHqmFXE3UmFbcz6blu+ngzUAHf
	 Aj+Mro93rNfQX6uQ6P72nXzSNUO2fumoBFK9v51HMQI9rPdgH0slKHl3h8oXSv4p/Rk+V
	 py6iIMMGM/PKSvI6YIU+jOdlhZZdLoTtLJV/SaVtQ6XilEpaoJvRbpX6/UNcygfzEat0G
	 KwTLy2uYdPQJzsMxflx7TDpiN3G9GTVoF5WlzwIvIBbZlp6QECJyOPqo+T5xpNEzH7eUF
	 2kR04irykVjVjkUaG4+FVnT30NjUvWLPzz72X7Yuhb11gQNX1XavLOTu+wbbxnBV55g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
	b=eJ02ZDXV9mJLv+5C4dQYipeS/GUa3f8isMrl8HsQwxBKM3somfx3erDcop0KqYnf6rQ9
	 7wLQcqz59KvojWYx3VoD16D1IzhBuLOc8crIzHfwWqId9FkMsrfoVfxDMiX3NBbTb6pSh
	 VhrNNhq6hr8B7pei1g5HKOIniI51u76BU8uI+K7354F1BOwG4ITXhvYDhbV34yOKamEBQ
	 RRouePB0mIhkErm/xXzSqZ5B9nkjx/4x8wwnQv+xW1XCRZkguhNi1lDw/gv6ahdRqsXmN
	 i5r3MeZcOhrIHWIJu01u/E1ieJ0udiFTzaDdgVWA2bCV+45Bl+K3CcX6wNXmDhjZZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cLDbGE89;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C956606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C956606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cLDbGE89
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so14835248eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552325; x=1799157125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=cLDbGE895ya/13iOxBxQbXi0CBRial3E3nEX/YcoF8XSvqzG1fG2MroJPwEX3MQEC0
         mceEJjFT2CuKpR0/gWvCs/LxJQX9E9lxk93nZ1mrE9haI0BesAGezTSMtpAb8DC/NKoM
         OCepPB438wlg8ukDaVPAW2ImewuSLmpPzkIDBSwVoxWAK4/GOvil++tgL4+6TVgBh7dG
         FGV0EfT6ydV+bJFXduC2sb8ynMCH61Upord78gG/UVihmLVp1BKwjYnmC0o/tRaaCy12
         /tK3RKcyRptSYyenxgkXLvsMm7JnFda1Io6KaJ8444Bs0nzVN2Ri5K8xsAOaNWB0DHgq
         4TLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552325; x=1799157125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwKjRfCZ00QPmQ8tozh3m8nxDBpqZpWQWcMtW7q31qk=;
        b=ahqSv7dajgtcpM54XbpeZsspA33Y8pVcFneayIK+PqmLN46607iKOozBIh5TZO6/bj
         ftrA5NXko8LwyHRH0eYRZBG6T6XMZQhFQ5Lg+nAI6RIjAxlLSV6vBA5BqAcRcIqeHb8L
         MRpk5mS5YxmAWWYc+v6YNTqZRIyc4BEQ2R/j8Lcm1FOJ+S2oz1+6i2tJdNOKkvJpkx5R
         csumDrk7MjH1aOy5CrHLmyguPzGrg4FeER8bF1UWtmcjEfl19wXxbzft2PKe7qKnIb2e
         Cod3zhd+Q+bo5EIWxkaFBgaNnK3R4sVA4qA8ibk0jRaa/BTOZkMVDuSj+vbRNBcoa6ap
         xFCA==
X-Forwarded-Encrypted: i=1; AL+hErHG0RQOsU3zAj0xQHCM3lZVJEJ9TasyRz9N0ZuSXmI/lvi4odNuJ9J+gow0oNjgAEuqKWfeikYGgc98@vger.kernel.org
X-Gm-Message-State: AB4q+uF8zKYz7VkBvK1yrz/UDI/MrQStM4UQCeDlMZviKZxaHMm9yYxb
	I7XtcXGn3qRN8D7OMhfmQkxUO06wJ1sAMFFxNZMFpg5UJCkAHODGvHBVkj/45ChPsAU=
X-Gm-Gg: AZFdTZeKNfXe815VeBq9ZZoE3S5bwE66R5jdSyWuRvGnNKDhhZVYeBWvzNdB/bozR4x
	7qVmaGFoPrOElEHicF9bVhUdk2dhpTIX9TTjbsVW0FNLL7oJX7ULjA4K34zTJNgOa9dRvlBPxCc
	xJ7BhHbEqi/vwgfUJNxEUyWHLtOI/PC+BM6jC2BYBEnU8COWFIQJANoSiI+Vj9CqRZs7zAIfWpO
	+FZQrYiJ+01UZFFUMtVZ45XYvBB6kg3ROiyyetzGB6pGWyhy2Iax5B4HC+sPNC4EuXpOGWPb57e
	M6DK/LUJG+YYR8aajIB1Aa4xi7kH/q+zxcvmQsWFK8KYxuZcfahXRGl95+IajphcHs67BReIgPV
	YJFu9VEBdBCQ2jgLD8ALsVqPmBCjv4zdfUk4altIB9eSdJxCTWeHfIpPhInj1Rrx2KkUg12m+DP
	rqpuo8wd6Mnc5g1G+Z29JbXdSj+F2pBPA/8/MwTDDilTD30oJlihD+KHUaCRFeY0/chtfR4T/ti
	PmbPRbQe0hIPO/Ii7OpN+ZuxsSojJ+jWVetO1pOilQi2SyCeIHH5iWVpg2XplaaXM1onx0pR+rE
	wF5uomje1fazTa9Uq/LibIpctZ+9zcjFNAa4qCVG/D5pPWcsWFpTlg2qFMmBp0o5Z1VW3Dfb17u
	5AF5NIF1P+no0UyD1vbt0GbTngg==
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr33445647eec.28.1798552325320;
        Tue, 29 Dec 2026 05:52:05 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:52:05 -0800 (PST)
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
Subject: [PATCH v8 6/6] ARM: configs: sp7021: fix defaults and enable existing device drivers
Date: Tue, 29 Dec 2026 15:51:07 +0200
Message-ID: <20261229135107.209293-7-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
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

