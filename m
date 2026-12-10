Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908109;
	b=3eTTfQa5mf6szmPSB7tCyYAue/UaqwuzFvNRqzVp3lBjvQLTeuHqWCTRqprn0JEk+rII
	 Wv23mMvDEzCTMfgOXSAcYsC3oeeMjbHOYwBNVUhV7qOkax8D74BN17bpgivdaUfwn3YGf
	 f1Zn0muXMfZh+7iFSOis/1ksQo6AU5InTpOsUFgxESoaCFhavf1uxcjOgqevbjHt1mecu
	 Gbjpl7dyBCZol5mtr5JLHcIsUFi4hdJrzGr/o5mEOJ1mD7r57eYeYbybmxJYrQXumP9Vg
	 weMgpbHIdaC9OGxt4GYxQ2trfHikEEfBnKKjZJ2UlHRloYCxRNx5ZzKKeZOkdBf9rzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
	b=JA+S4nDJFcl/48XWfRN5d2WTguBRcsJsDQBNCurVnTRcmIw/JbQVWpBC5CpUXRcXrz1P
	 bXCWH4wNIuoe2YeT7wXzJa6oHAzTkIS8LhDwu77gxgh1KN8C1Ri1ZsZtOXNeY0jD59t9a
	 DTKVhJcylMjVicRUbAQ6xXiEeVtybE+n10m/0/hgRWja0DMvvoNrL3whNP3CMwV8JY7Rw
	 0piT7BeDiNq4YeqUVwYSZkOKkFIj2fmxRENm7vug990C8RGNoRA2eSKbE2FAq51GaYbOy
	 9pwi4PakHAReWdtaVoY5ZtlhIXmWeFNIlDZbbnqSmrhljMkZtPwZk3S+OXM0wVg/2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btsYX2DM;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F323606A680
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F323606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btsYX2DM
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso5843785e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908107; x=1797512907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
        b=btsYX2DMeYKWEoaEI7txG8RFzaZY4Yw8ZPLTJ0743ft1x+eC+mHkpkDsn6Oe+MZtve
         0guybqdgbAKjrEfqVjf8skIcII+X6QPMHx6TZXRwvcEL2WjJ6HH+Z1+viqyEkd1NrOJS
         r1+NLMXCcfTThFfXMkVYoBHURQ2o01/qENr8AShOGTxOFr0C0SBghnzsnfV7vF6YmtvP
         Tj9BZFPC7ESJjo2fJRo2KMbRQnK/NwYncWHFZT01tZo239LRV8YtU7ZGO2rzAOCxyf89
         pQOUQkNu4p1zjzEtOQJ1AY7LG0ce9wa+7phLh0XhGBOCgDEiAp7xaVr3aWv3N9+uHYsY
         FG0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908107; x=1797512907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
        b=l7IjZZjyMAwN/eHXTu80L4GczgPXhalk/vddSMUA7+TYGBiGYW0Jo76VHUODDPAOvC
         9gA64Fco3Gq80/2IzlnMSXgygD/wnfN5VcxL1WVArDr/qawSSZEmXzNfB4hMmKJ7v+s5
         MXP9ImKaG0b+ilte4yS3uIbgiBzdckwNY5l4/+LlGLdhHQDgOMg95KSrzLBQ3gO18bJ0
         IQONmMwtFluhJYlahOEHEMCPhgTlvlN5UTX3UrUEIMpmLxW3I/4SKz+0Hhsv+K7RsYdi
         m+roJ0L9FXcmaybYGa4T9DJgcI7XADTBQ4ZLQQwj0IMH7uwr24mpJzZ+lFmG8M5ZmNcV
         0jXg==
X-Forwarded-Encrypted: i=1; AL+hErFBmtbwi9YL6VeyronuC1pmrsvJRS0Qh3g85X+J/5SholBWrIGOjcJ7vjU39K3rWNSMUq9ADSAH7EQS@vger.kernel.org
X-Gm-Message-State: APuU4Z9SCGguTsKepzZRnFa3PP2Eyq3N7WidoBNnVal1sMSS75SzUMOJ
	ItX8lQ+j3FBx/+/lnAEuJLq/heLWnLHp7mMsPvMEGNXnuCVneT6+jnKt
X-Gm-Gg: AZFdTZdP3fpCdQx3Rckq2GC2+kgwlWZgNfRfEmNtuFa22Al5PIuyOM169SYIu5W0f0w
	3NQQnSPNAmvGUA5LUZ0UZB64QZVKvqlYY9403iB2sGvFJBVffT/sqlHeGmKSLQ792ah7vxu1vMC
	JI7RM3332LWcbcXhrDyaL2nhuQWAtlmgPNEePzxtGsvjnQWwBhiu3SUPEfPR4F4dP/DU5H60Ma5
	QkDKWU8C9yiCLHFDLD3PVOWXV1CZJ/IzhYpAevZ9OhDeirzwrbMftLPai5pFZuSJXoz4xWIPZmr
	tclsKFfgqb3Gy5YCeP1NYVKnuVHOutohcuL2/MWxQt4GSSuPe3buUciPQ+3/4vSgDO7u2D0kZM5
	n0uAK0ybU3sUdKV0bZKDw5nj0OYUQKdT2Y/7sdJSUHFymaw9H9FDi29LfCwdFKL2xoLpBWpvfEy
	IgT1+atnjHOK6S1V68UJmLx0BV6XNDbf8vbctT1Aj/o5KTgPfgV+1ttHamR0Tak7IRR7Ntv436Z
	thh9NulboIYQ8gPfkMeMWXKSNS56BAHqHLaPBjkarIQ4YPXDBLKOWR813hD12AT6jiA0LBkLTFJ
	VnpVJ/8ICOEoF/byKbLZBaPOAPn+pCZ8HQUvLFEnt+s3xPBGhR8=
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc0ed3522fmr117303865e9.17.1796908107258;
        Thu, 10 Dec 2026 05:08:27 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/2] ARM: dts: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:21 +0100
Message-ID: <20261210130821.2029783-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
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

The Luckfox Pico Mini A is the Pico Mini B without the SPI NAND: it
boots from the microSD card.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-a.dts   | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index f1cd927e6a118..ed1b54425c9bf 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-a.dtb \
 	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts
new file mode 100644
index 0000000000000..74fd37804600b
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2023 Luckfox Electronics Co., Ltd
+ */
+
+/dts-v1/;
+
+#include "rv1103.dtsi"
+
+/ {
+	model = "Luckfox Pico Mini A";
+	compatible = "luckfox,pico-mini-a", "rockchip,rv1103";
+
+	aliases {
+		mmc0 = &sdmmc;
+		serial2 = &uart2;
+	};
+
+	chosen {
+		stdout-path = "serial2:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x04000000>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	status = "okay";
+};
+
+&uart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart2m1_xfer>;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
-- 
2.53.0

