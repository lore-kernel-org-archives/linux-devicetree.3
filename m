Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161702;
	b=xjftsRNGUglmFyQCwTj+p6B/LbXh3fSQ0gINFB+L2Ft6rpGlUbirtCrEooIVxS3x/kAa
	 IZqKlKSh9QVQxi6muBBL9mGz+npCezJv/Y+QfWydx/S8pPG8h2q/RQDqjw/46+B6Xc45t
	 5g+bqNT2Z97683uzpbVL13PfvYqyksmnb26DbVQGGlkXFAnyN4/OhieIVMyFWl8+I8BgX
	 y4Ow7xnXTNv0IDD7VAlhyJkjLukXWdoBOIIkPvOLPTD4T6Zku9gbR+F18tI/F0X2zObdB
	 15FmVe+tP1kfr91qMpeRZNMJsYr8ny8QBoXjCziSju4x+G6bq3pmZQ1jtzCJyzQAMbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
	b=M4hrG0lZGf1jeQHdG2J69zaxhsjwszC1oYtdhzxvCG0ymrwBGM7qp0h1Jd1vIkACS0sI
	 mqVwlXY6jhCqY8E/eUw6FoqNuUbCFu6/DJC2u00ccurkUcymJUBgQtNyd+GLFGl7VTO2e
	 JRfIvX0QUblMvni6qbJlWU3x/s1Dl6a9yCtkZbsqIRMCAJGRau/UMrSUMGGQxRSCfZGJN
	 rSgPIptIAZt72BO2fzAbe+wl5tjhu1ZnVifRlEMYifKuq4z+rqsMd9/qKWlK1LOUFXkn0
	 /PZr1aNX4Je3TKlRNetsZ1oglI4Fq52ENi2HbKW2axhTM+4ptHsm/Gd11O5eT65g26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJdXzoYu;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062FB606B11B
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 062FB606B11B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJdXzoYu
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50aaad19fbso228089466b.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161699; x=1797766499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=DJdXzoYu6fuJYdrMuufwiwuo2xh3TVYvXrcpX6+BIeToqlp1iG9LPMcUM9A48tqVLM
         7u247deonNSrN7JdcDqzqyJI1FfblySRK/HT2XyPXayIK9w47CVg81YVrhHOBzSTvWxZ
         8MAhgYYjbUsMgQhWADktZufSqyU4PNEzSvoJB/YNd4vWr/d3nijkwtYqYvCbYM2azNLO
         4TZTYj0L6Zwk0NPOt0cjULCZIG4JVjAh4tqFZXRxtKZdYXVpFSemoadqTu6Dyjn63Ym2
         HL1dkdZu7llU7Bbn2maCpJLsgpANJYAsCJXjyNEJY0KGB/T9TQHtyArc2281d1j0Hspz
         ND1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161699; x=1797766499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=FbYTc47LhVXEZarPQRl9tCLIr5XNwzODeiHNdL/Gwa2CwrlAnQ5GLQQljccrHGa6TL
         +6iDRhaUDH7KeuM0AxkV+TmMTXwZviksh4ZjnTNRLmEriogIMUJeTAF8iyQERHxVHm9d
         0BGTTm1yCxmsjvK1iWnzoCEWxp76MMXsV/BIfH8RPEhqhsc0ChNhuxDKvcPwVoNaZjv7
         twpcGMmqWLOPBtnxjCR9Mxy4nuwdDdU7KTOPQlHscrfehZ6cbejXUr0x5fbMKbRQrudG
         O4VKGZ1RqDC+6hMkW2A0Wz+weTK1JxH3PyZoRn3/tTv2o8cn6yPxuIY1BaKGp39wBQAZ
         COEA==
X-Forwarded-Encrypted: i=1; AL+hErHhlMueXjAjBief4EkltNhmPalf2yqwRFgGY0LRgK2NrR6CLLIE6/AhZ8HyAsnedpT0fJ67mInfpica@vger.kernel.org
X-Gm-Message-State: APuU4Z+sKdc5WCwVUBW/pBC/629+BcCsuFBU0KlNPWrmE3MDY555jTm0
	Un1YAc9R2J6FHVHzucNdu42TaYB5WG6osf7NNB06vMuqBRDkXWMlDCLX
X-Gm-Gg: AZFdTZdmI1ek55VjfvwQ4N4wuuLyGuNr0EFMn7easettQT8f8d9VvZyRplEG8Jdzowv
	p1HpLn1Bwf7cu0DcuXhtj9BjCM7t7ly5kQKdWQld0Z5x23xNsGQggCMAfwX8ZKXcxwe5CvIgdLf
	Zp/1nZvbU1KVQS5IzW+UWDqV25ohT/ARip1ko9BQ4JTH46mQ3yECKI3eCq+CExOKQfO1mJBUAs4
	6VL9wZjrAjnMveUFJTnvc3Yv4rJ/JUYhJHoh0U59+z4Z15/Cl7thXbUwjzGuTwCsAl72DIJGfN8
	dp/qNYOT/9XDHiEXJL0ikMgsW6HnB7pDlDwnjSVbrGS2ZZ3+VOKuChwG4GbDJ7qbnlmufrPjoRI
	4xTpQQwW/LMY46zXU5aShAlgtEf2wdXxNHe1S3IICQSndQxMns5gcmiqeUG9WIPT1ZcprbVVOsv
	Kh+MpWwms9iLgt0fZPblN+e/+bClxzW55UWKgENafSEYpMrL/cPh2t4By7exHFEkOvVaa0nue1H
	OsyaFnW60PEN63nddbTJJ61gFLK1TQ2BmmwtzFZH0fLgDkP9+L1eUdWVcT5TAPbnRqwfttSsQNF
	4gBxdRKD67movkoJhdiV6bZBhw==
X-Received: by 2002:a17:907:86a5:b0:c52:77bb:df6f with SMTP id a640c23a62f3a-c55edd7a134mr175172366b.28.1797161699332;
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm56163766b.83.2026.12.13.03.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 25/25] wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
Date: Sun, 13 Dec 2026 12:34:00 +0100
Message-ID: <20261213113411.2139181-26-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the brcmax driver and add a MAINTAINERS entry for it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 MAINTAINERS                                        |  6 ++++++
 drivers/net/wireless/broadcom/Makefile             |  1 +
 drivers/net/wireless/broadcom/brcm80211/Kconfig    | 14 ++++++++++++++
 drivers/net/wireless/broadcom/brcm80211/Makefile   |  1 +
 .../wireless/broadcom/brcm80211/brcmax/Makefile    |  6 ++++++
 5 files changed, 28 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile

diff --git a/MAINTAINERS b/MAINTAINERS
index 9ce38a52a838..101efc7c8b13 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5345,6 +5345,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/brcm,bcm2835-unicam.yaml
 F:	drivers/media/platform/broadcom/bcm2835-unicam*
 
+BROADCOM BCM47622 802.11AX WIRELESS DRIVER
+M:	Wadim Mueller <wafgo01@gmail.com>
+L:	linux-wireless@vger.kernel.org
+S:	Maintained
+F:	drivers/net/wireless/broadcom/brcm80211/brcmax/
+
 BROADCOM BCM47XX MIPS ARCHITECTURE
 M:	Hauke Mehrtens <hauke@hauke-m.de>
 M:	Rafał Miłecki <zajec5@gmail.com>
diff --git a/drivers/net/wireless/broadcom/Makefile b/drivers/net/wireless/broadcom/Makefile
index 1a8384daed2c..fb42a9b4c5b9 100644
--- a/drivers/net/wireless/broadcom/Makefile
+++ b/drivers/net/wireless/broadcom/Makefile
@@ -4,3 +4,4 @@ obj-$(CONFIG_B43LEGACY)		+= b43legacy/
 
 obj-$(CONFIG_BRCMFMAC)	+= brcm80211/
 obj-$(CONFIG_BRCMSMAC)	+= brcm80211/
+obj-$(CONFIG_BRCMAX)	+= brcm80211/
diff --git a/drivers/net/wireless/broadcom/brcm80211/Kconfig b/drivers/net/wireless/broadcom/brcm80211/Kconfig
index 19d0c003f626..64b275d52a3c 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Kconfig
+++ b/drivers/net/wireless/broadcom/brcm80211/Kconfig
@@ -22,6 +22,20 @@ config BRCMSMAC_LEDS
 	  BCMA_DRIVER_GPIO driver, and it only works if LED support
 	  is enabled and reachable from the driver module.
 
+config BRCMAX
+	tristate "Broadcom BCM47622 802.11ax SoftMAC WLAN driver"
+	depends on MAC80211
+	depends on BCMA_POSSIBLE
+	depends on ARCH_BCMBCA || COMPILE_TEST
+	select BCMA
+	select CORDIC
+	select FW_LOADER
+	help
+	  This module adds support for the 802.11ax d11 cores inside the
+	  Broadcom BCM47622 family SoCs (for example BCM6755). It needs the
+	  firmware file brcm/bcm47622-d11.bin. If you choose to build a module,
+	  the driver will be called brcmax.ko.
+
 source "drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig"
 
 config BRCM_TRACING
diff --git a/drivers/net/wireless/broadcom/brcm80211/Makefile b/drivers/net/wireless/broadcom/brcm80211/Makefile
index 88115d072624..33c0158f3c0f 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Makefile
+++ b/drivers/net/wireless/broadcom/brcm80211/Makefile
@@ -11,3 +11,4 @@ subdir-ccflags-$(CONFIG_BRCMDBG)	+= -DDEBUG
 obj-$(CONFIG_BRCMUTIL)	+= brcmutil/
 obj-$(CONFIG_BRCMFMAC)	+= brcmfmac/
 obj-$(CONFIG_BRCMSMAC)	+= brcmsmac/
+obj-$(CONFIG_BRCMAX)	+= brcmax/
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
new file mode 100644
index 000000000000..34620ca2b0d6
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_BRCMAX) += brcmax.o
+brcmax-y := bmc.o cal.o core.o dma.o iqcal.o mac.o mac80211.o noise.o \
+	     phy.o phy_ac.o radio20704.o seq.o shm.o sts.o tx.o ucode.o \
+	     beacon.o key.o rate.o tpc.o
+brcmax-$(CONFIG_DEBUG_FS) += debugfs.o
-- 
2.56.1

