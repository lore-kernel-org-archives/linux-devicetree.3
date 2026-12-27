Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396060;
	b=5qAr3Gon8rXHsOtFR6Q2cAGuYmW0uZNmox3LnigzV9rcjVl8x3pZ0re1SMer3p8i5KQX
	 LWqSBUjQTxDx2BCGZe+QLqmbISZ3+bGVTHWgAQYtp7lQs671QJ71d4iBUEar54mnzNMB2
	 B1jjznUSf2odzu8/D+OvBYhCmMOCoaGkY2+AupbNnEoFHMC7wc/KRQAyXYGjsWKM/COzO
	 a9KWxYG8jU2zshhD9eI/14aGHGihyYnVPWqprXKEi5ImRNAxtXqcKcpU+HBzDmD/7Ij6H
	 /2QZuPxHMiUciN7qT2LoApm6Dd/KntM++Ttmrem6sAVPu1hu+PGhJzcK6b7Pcv/s7eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LaoQpPlin3hxeEJqjoAYd+FJXjDoep7XkaVUxJJy57s=;
	b=X4kNfxmpE6WvEh6/SyKlUkx50JTDgaCKQYdV0YAFwsPORLLsVe8o9eLReyPMxutbvnoY
	 QZhvZjVD3ZtpVwv6DWE9TnB7TnN+0xC7V7BpkWALF1AS+C4OOGK5V4eNRE0YPAbNsp8IY
	 o0sdyVnYJP8l+jWXRRv7rwD2Du200Pt5i4YuZ786bWNem2IbvrdUXSs1PZ6ACoNZ+XHaa
	 DAZL5g0eoeezrYHA1vzHO69G3rq5yQtUscwXwSCPztNn24axd1EaqzVjLPqzS0zhUURvp
	 dRcEJAmLrD/uXLJBnaXML79bCjWienLwFhrm5oyLrbVi5diCeb8+mpDs9mBh0YWsrIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PgdtRzW/";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69F0606A682
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69F0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgdtRzW/
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso3019604f8f.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396057; x=1799000857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaoQpPlin3hxeEJqjoAYd+FJXjDoep7XkaVUxJJy57s=;
        b=PgdtRzW/BlZ3uQf9UyTf0kVkhN7iUGKaZg+0wRRow1rQ+LW74xLmZ55FlFlAgfyZKQ
         ILzXg4BpWSvgUd5isOQS/I1oebKjA7x7xPN7S7wJCQlUXkGZttiUPARz9ySPrRAiuvtS
         v3DXPQq7tHkrVmcJ/Ox/RtPECPQ6hoKu9ejKX8bs2HCNFVwazTjnNor9rPgahuABPsNJ
         yAcvPGGWiA33SW74uYLAd7JHRbhFs0WOYknYFOKBiafi2M7rudT1nXWEfsRtvi2pmI/Z
         Hxh7f1Z9J/5HKKb4pzSoEP3n9aEcc768P6ww7TvRgP4aGcx5dL6pwxbsV6VAILf7L3Fr
         Ajgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396057; x=1799000857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LaoQpPlin3hxeEJqjoAYd+FJXjDoep7XkaVUxJJy57s=;
        b=ot4Lmmy+0d0tMlNolwKEjSnmDZnKOhv6l5WKxvGmbLWtS5VJF2MEhJV/CaHq8faf2J
         I9zRc86pzTDdtUH9UiUFuUq7cm8YitNNFgeKejVZNJLljLvcTnit4z5tM1R1A+PJoz42
         GC7WS5/EXIqY14ljkEprsCpPcMArzTjPEoKyBmpt5rag+R+tqVHBDLDDIHAmU8mMZOXk
         9tzakurE1M+m+120uGK5FDBlnvkR+trze4GQoKy77yrzoQA+lxCaw+KW7sIrgySMFRbx
         c2GfQeDnztLup0STP8r7UYoPmSyJ0HIoGFkgKJvzVOV1qSHo6lZSkPQ/Dq7Gfg/6oJM7
         vrkQ==
X-Forwarded-Encrypted: i=1; AL+hErEgX3uZN6HF2XBUqr18Eegcib/k3JXUWwlhkw6R0QIrNyv5OuB5UycISKyddjm3wY56/EUrp+EDBp5Q@vger.kernel.org
X-Gm-Message-State: AB4q+uEdgvsU4RVPHE4fqs8w7J4dM5CiwmAQxPE4+DtI7XrONM/B5V10
	C8FT/CSCzpFuNmLbDkH/26j7CLwyImglDh9ACBeVpC+H6aOKq8OSElLT
X-Gm-Gg: AZFdTZfq7MIl2HIJofJzboi4qepKFGKkbPk5tJbqg4ZA58neAXgytVHtcQJxKLA1jJQ
	p4mdm3z+JoHnJNc2HZozEiiK0dXdzWiZgtcOldp2SSYPJfirXV1HKoyBmQRhkHpq0+3zrB2iOSt
	bjzOXMq5SFh6dLZPnfpoT6sX2qlO/5xappowDF3kMfBF9bftG1FpJXSDp96mhGyK0y9BWCggH97
	pR1HmdyP7Fs6rgpPHCgMKCQ6cGbtq7lKeRuDxbjLIhBZjGOXAL8KKE4Nsohe3O8BO93HkX0vptz
	nQWrkYTpv2M5H16jVuBA1WsQ+gAA93bWMNeyQLVGlQDP60m68cXOB9iehuDGGzK4C09WqlowjRl
	drRSzsnfFik8mbKjX7wmZ0fSSKY6EnmSroku2bJCBYjvv7fzPWgyFQgyRrZw2VUjpcoj2uL8qFU
	FPeXNX7DMq/+hyZXjK3V+zCOv3HxOoCrnYczS7yEEGuDMF/VVvuKaVQaH8ik0DjANg+pcSgMC8S
	gSlctnokYyG8SHX98Xq5TD1wP+uzKkyT8JreIDbXjnpqGpDpO/1QytT2Xgvmrm1zhVC/veekE93
	6xcUIrblZpuikmFI7I8gNfVBXYq6mLBkUv+l4BN78yWc0ZshR4LQqRyrhb8mpe7OARgSLnQsLni
	59eqYBS8tmx0lGaEXK9tD4PWZYCs9oJW7xXrWlx77K7XwMDXJZmrE0bUenSSAmt3g3vhXONTo0S
	d1tHO0Eb16D8/XB7N2RV4=
X-Received: by 2002:a05:6000:613:b0:4f1:5df0:3f2e with SMTP id ffacd0b85a97d-4f15df040b0mr8638379f8f.57.1798396056971;
        Sun, 27 Dec 2026 10:27:36 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:36 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 3/7] arm64: dts: renesas: Add mode 7 overlays for T2H and N2H EVKs
Date: Sun, 27 Dec 2026 18:26:40 +0000
Message-ID: <20261227182644.3573308-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Configure GMAC0, GMAC1 and GMAC2 for ETH0, ETH1 and ETH2, and
register mode 7 DTBs using neutral ETHSS base trees. PHY0 and PHY1
share GMAC0's MDIO bus; PHY2 uses GMAC2's MDIO bus.

Default ETHSS_MODE6 to 1 in the board DTS files. Set it to 0 in
the base wrappers to omit the mode 6 DTSI and the board-specific
PHY overrides, leaving the Ethernet setup to the overlay.

Keep the EVKs' common ETH0 and ETH1 MII pin groups in the shared
DTSI, with a separate GMAC0 MDIO group for its mux function.

Document the board-specific mode 7 DIP switch and jumper settings in
the overlays instead of next to the pin and PHY nodes.

Share the direct GMAC2 and MDIO2 setup between the EVKs, using
board-specific PHY2 interrupt and reset definitions.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - no change
v1: https://lore.kernel.org/all/20261223220709.169970-4-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 arch/arm64/boot/dts/renesas/Makefile          |   8 ++
 .../renesas/r9a09g077m44-evk-ethss-mode7.dtso |  28 +++++
 .../r9a09g077m44-rzt2h-evk-ethss-base.dts     |  11 ++
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    |   8 ++
 .../renesas/r9a09g087m44-evk-ethss-mode7.dtso |  33 ++++++
 .../r9a09g087m44-rzn2h-evk-ethss-base.dts     |  11 ++
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    |   8 ++
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 101 ++++++++++++++++++
 .../renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi    |  31 ++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode7.dtsi    |  89 +++++++++++++++
 .../dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi |  11 ++
 11 files changed, 339 insertions(+)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi

diff --git a/arch/arm64/boot/dts/renesas/Makefile b/arch/arm64/boot/dts/renesas/Makefile
index 12efd427aa96..3efbeb109924 100644
--- a/arch/arm64/boot/dts/renesas/Makefile
+++ b/arch/arm64/boot/dts/renesas/Makefile
@@ -305,11 +305,19 @@ dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk.dtb
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-cn15-lcdc.dtbo
 r9a09g077m44-rzt2h-evk-cn15-lcdc-dtbs := r9a09g077m44-rzt2h-evk.dtb r9a09g077m44-evk-cn15-lcdc.dtbo
 dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-cn15-lcdc.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-base.dtb
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-evk-ethss-mode7.dtbo
+r9a09g077m44-rzt2h-evk-ethss-mode7-dtbs := r9a09g077m44-rzt2h-evk-ethss-base.dtb r9a09g077m44-evk-ethss-mode7.dtbo
+dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk-ethss-mode7.dtb
 
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk.dtb
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-cn20-lcdc.dtbo
 r9a09g087m44-rzn2h-evk-cn20-lcdc-dtbs := r9a09g087m44-rzn2h-evk.dtb r9a09g087m44-evk-cn20-lcdc.dtbo
 dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-cn20-lcdc.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-base.dtb
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-evk-ethss-mode7.dtbo
+r9a09g087m44-rzn2h-evk-ethss-mode7-dtbs := r9a09g087m44-rzn2h-evk-ethss-base.dtb r9a09g087m44-evk-ethss-mode7.dtbo
+dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk-ethss-mode7.dtb
 
 dtb-$(CONFIG_ARCH_RCAR_GEN3) += draak-ebisu-panel-aa104xd12.dtbo
 dtb-$(CONFIG_ARCH_RCAR_GEN3) += salvator-panel-aa104xd12.dtbo
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
new file mode 100644
index 000000000000..94c1ca00c80f
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RZ/T2H EVK ETHSS mode 7: GMAC0, GMAC1 and GMAC2 use ETH0, ETH1
+ * and ETH2 respectively. ETH3 is unavailable.
+ * Apply to r9a09g077m44-rzt2h-evk-ethss-base.dtb.
+ *
+ * Setting                       | DIP switches           | Jumpers
+ * ------------------------------|------------------------|----------
+ * ETH0 MII I/O (3.3 V)          | -                      | CN37: 2-3
+ * ETH1 MII I/O (3.3 V)          | -                      | CN38: 2-3
+ * ETH1 CRS (P27_0)              | SW4[1,2]: ON/OFF       | -
+ * ETH1 COL (P27_1)              | SW4[3,4]: ON/OFF       | -
+ * PHY0/1 reset (P11_0)          | SW6[4,5]: OFF/ON       | -
+ * ETH2 RGMII data pins          | SW2[7]: ON             | -
+ * ETH2 RGMII I/O (1.8 V)        | -                      | CN39: 1-2
+ * ETH2 GMAC2 MDIO (P30_5/P30_6) | SW2[6]: OFF            | CN9: 2-3
+ * PHY2 reset (P17_5)            | SW6[1,2,3]: OFF/ON/OFF | -
+ *
+ * Keep the factory PHY interface straps: R191/R155 fitted, R23 not fitted.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZT2H
+#include "rzt2h-n2h-evk-ethss-mode7.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
new file mode 100644
index 000000000000..0417a22f496b
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RZ/T2H EVK without an ETHSS mode configuration, for use as a base
+ * for ETHSS mode overlays.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#define ETHSS_MODE6		0
+
+#include "r9a09g077m44-rzt2h-evk.dts"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
index 403a799410b1..98ec1bc211dd 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
@@ -63,7 +63,13 @@
 #define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(27, 2, 0x0)	/* IRQ3 */
 #define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(31, 1, 0x0)	/* IRQ13 */
 
+#ifndef ETHSS_MODE6
+#define ETHSS_MODE6		1
+#endif
+
+#if ETHSS_MODE6
 #include "rzt2h-n2h-evk-ethss-mode6.dtsi"
+#endif
 
 #include "rzt2h-n2h-evk-common.dtsi"
 
@@ -232,6 +238,7 @@ &i2c1 {
 	status = "okay";
 };
 
+#if ETHSS_MODE6
 &mdio1_phy {
 	interrupts-extended = <&icu RZT2H_IRQ3 IRQ_TYPE_EDGE_FALLING>;
 	reset-gpios = <&pinctrl RZT2H_GPIO(32, 3) GPIO_ACTIVE_LOW>;
@@ -246,6 +253,7 @@ &mdio2_phy {
 	 */
 	reset-gpios = <&pinctrl RZT2H_GPIO(17, 5) GPIO_ACTIVE_LOW>;
 };
+#endif
 
 &pinctrl {
 	/*
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
new file mode 100644
index 000000000000..6926ad9ea96d
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * DT overlay for the RZ/N2H EVK with ETHSS in mode 7: GMAC0, GMAC1 and
+ * GMAC2 drive ETH0, ETH1 and ETH2 respectively (ETH3 is unavailable).
+ * Apply this overlay to r9a09g087m44-rzn2h-evk-ethss-base.dtb.
+ *
+ * Setting                       | DIP switches           | Jumpers
+ * ------------------------------|------------------------|----------
+ * ETH0 MII I/O (3.3 V)          | -                      | JP6: 2-3
+ * ETH1 MII I/O (3.3 V)          | -                      | JP7: 2-3
+ * ETH1 TXER (P26_6)             | DSW21[1,2,3]:          | -
+ *                               | ON/OFF/ON              |
+ * ETH1 RXER (P26_7)             | DSW13[1,2]: ON/OFF     | -
+ * ETH1 CRS (P27_0)              | DSW13[3,4]: ON/OFF     | -
+ * ETH1 COL (P27_1)              | DSW13[5,6]: ON/OFF     | -
+ * PHY0/1 reset (P11_0)          | DSW12[3,4]: OFF/ON     | -
+ * ETH2 RGMII data pins          | DSW5[7]: ON            | -
+ * ETH2 RGMII I/O (1.8 V)        | -                      | JP8: 1-2
+ * ETH2 GMAC2 MDIO (P30_5/P30_6) | DSW5[6]: OFF           | JP35: 2-3
+ * PHY2 IRQ14 (P13_7)            | DSW13[7,8]: OFF/ON     | -
+ * PHY2 reset (P03_1)            | DSW8[1,2]: ON/OFF      | -
+ *                               | DSW12[7,8]: OFF/ON     |
+ *
+ * Keep the factory PHY interface straps: R281/R304 fitted, R326 not fitted.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#define ETHSS_EVK_RZN2H
+#include "rzt2h-n2h-evk-ethss-mode7.dtsi"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
new file mode 100644
index 000000000000..85ec5d52cffd
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RZ/N2H EVK without any ETHSS mode configuration. It is
+ * meant to be used as base for the ETHSS mode overlays.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#define ETHSS_MODE6		0
+
+#include "r9a09g087m44-rzn2h-evk.dts"
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
index b5c208f13b8d..48ef6033db24 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
@@ -78,7 +78,13 @@
 #define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(17, 3, 0x0)	/* IRQ15 */
 #define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(13, 7, 0x0)	/* IRQ14 */
 
+#ifndef ETHSS_MODE6
+#define ETHSS_MODE6		1
+#endif
+
+#if ETHSS_MODE6
 #include "rzt2h-n2h-evk-ethss-mode6.dtsi"
+#endif
 
 #include "rzt2h-n2h-evk-common.dtsi"
 
@@ -314,6 +320,7 @@ &i2c1 {
 	status = "okay";
 };
 
+#if ETHSS_MODE6
 &mdio1_phy {
 	interrupts-extended = <&icu RZN2H_IRQ15 IRQ_TYPE_EDGE_FALLING>;
 	/*
@@ -334,6 +341,7 @@ &mdio2_phy {
 	 */
 	reset-gpios = <&pinctrl RZT2H_GPIO(3, 1) GPIO_ACTIVE_LOW>;
 };
+#endif
 
 &pinctrl {
 	/*
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
index 5ecb5ee91dc6..83b81e77176a 100644
--- a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
@@ -188,6 +188,107 @@ &ohci {
 };
 
 &pinctrl {
+	gmac0_pins: gmac0-group {
+		irq-pins {
+			pinmux = <RZT2H_PORT_PINMUX(22, 0, 0x0)>; /* IRQ11 */
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		refclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(21, 7, 0x2)>; /* ETH0_REFCLK */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+
+		rx-pins {
+			pinmux = <RZT2H_PORT_PINMUX(20, 6, 0xf)>, /* ETH0_RXCLK */
+				 <RZT2H_PORT_PINMUX(20, 7, 0xf)>, /* ETH0_RXD0 */
+				 <RZT2H_PORT_PINMUX(21, 0, 0xf)>, /* ETH0_RXD1 */
+				 <RZT2H_PORT_PINMUX(21, 1, 0xf)>, /* ETH0_RXD2 */
+				 <RZT2H_PORT_PINMUX(21, 2, 0xf)>, /* ETH0_RXD3 */
+				 <RZT2H_PORT_PINMUX(21, 3, 0xf)>, /* ETH0_RXDV */
+				 <RZT2H_PORT_PINMUX(22, 2, 0xf)>, /* ETH0_RXER */
+				 <RZT2H_PORT_PINMUX(22, 3, 0xf)>, /* ETH0_CRS */
+				 <RZT2H_PORT_PINMUX(22, 4, 0xf)>; /* ETH0_COL */
+			input-schmitt-disable;
+		};
+
+		txclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(20, 0, 0xf)>; /* ETH0_TXCLK */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+			input-schmitt-disable;
+		};
+
+		txd-en-er-pins {
+			pinmux = <RZT2H_PORT_PINMUX(20, 1, 0xf)>, /* ETH0_TXD0 */
+				 <RZT2H_PORT_PINMUX(20, 2, 0xf)>, /* ETH0_TXD1 */
+				 <RZT2H_PORT_PINMUX(20, 3, 0xf)>, /* ETH0_TXD2 */
+				 <RZT2H_PORT_PINMUX(20, 4, 0xf)>, /* ETH0_TXD3 */
+				 <RZT2H_PORT_PINMUX(20, 5, 0xf)>, /* ETH0_TXEN */
+				 <RZT2H_PORT_PINMUX(22, 1, 0xf)>; /* ETH0_TXER */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+	};
+
+	/* GMAC0 uses function 0x10; ETHSW uses function 0x11 on these pads. */
+	gmac0_mdio_pins: gmac0-mdio-pins {
+		pinmux = <RZT2H_PORT_PINMUX(21, 4, 0x10)>, /* GMAC0_MDC */
+			 <RZT2H_PORT_PINMUX(21, 5, 0x10)>; /* GMAC0_MDIO */
+		drive-strength-microamp = <5000>;
+		slew-rate = <0>;
+		input-schmitt-disable;
+	};
+
+	gmac1_eth1_pins: gmac1-eth1-group {
+		irq-pins {
+			pinmux = <RZT2H_PORT_PINMUX(26, 5, 0x0)>; /* IRQ12 */
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		refclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(26, 4, 0x2)>; /* ETH1_REFCLK */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+
+		rx-pins {
+			pinmux = <RZT2H_PORT_PINMUX(25, 3, 0xf)>, /* ETH1_RXCLK */
+				 <RZT2H_PORT_PINMUX(25, 4, 0xf)>, /* ETH1_RXD0 */
+				 <RZT2H_PORT_PINMUX(25, 5, 0xf)>, /* ETH1_RXD1 */
+				 <RZT2H_PORT_PINMUX(25, 6, 0xf)>, /* ETH1_RXD2 */
+				 <RZT2H_PORT_PINMUX(25, 7, 0xf)>, /* ETH1_RXD3 */
+				 <RZT2H_PORT_PINMUX(26, 0, 0xf)>, /* ETH1_RXDV */
+				 <RZT2H_PORT_PINMUX(26, 7, 0xf)>, /* ETH1_RXER */
+				 <RZT2H_PORT_PINMUX(27, 0, 0xf)>, /* ETH1_CRS */
+				 <RZT2H_PORT_PINMUX(27, 1, 0xf)>; /* ETH1_COL */
+			input-schmitt-disable;
+		};
+
+		txclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(24, 5, 0xf)>; /* ETH1_TXCLK */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+			input-schmitt-disable;
+		};
+
+		txd-en-er-pins {
+			pinmux = <RZT2H_PORT_PINMUX(24, 6, 0xf)>, /* ETH1_TXD0 */
+				 <RZT2H_PORT_PINMUX(24, 7, 0xf)>, /* ETH1_TXD1 */
+				 <RZT2H_PORT_PINMUX(25, 0, 0xf)>, /* ETH1_TXD2 */
+				 <RZT2H_PORT_PINMUX(25, 1, 0xf)>, /* ETH1_TXD3 */
+				 <RZT2H_PORT_PINMUX(25, 2, 0xf)>, /* ETH1_TXEN */
+				 <RZT2H_PORT_PINMUX(26, 6, 0xf)>; /* ETH1_TXER */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+	};
+
 	/*
 	 * GMAC1 Pin Configuration:
 	 * ------------------------
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
new file mode 100644
index 000000000000..f34c5760b426
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
@@ -0,0 +1,31 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * RZ/T2H and RZ/N2H EVK direct GMAC2 connection to ETH2.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+&gmac2 {
+	pinctrl-0 = <&gmac2_pins &gmac2_mdio_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&eth2_phy>;
+	phy-mode = "rgmii-id";
+	pcs-handle = <&mii_conv2>;
+	status = "okay";
+};
+
+&mdio2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	eth2_phy: ethernet-phy@2 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <2>;
+		interrupts-extended = <&icu ETHSS_PHY2_IRQ IRQ_TYPE_EDGE_FALLING>;
+		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+		reset-gpios = <&pinctrl ETHSS_PHY2_RESET GPIO_ACTIVE_LOW>;
+		reset-assert-us = <2000>;
+		reset-deassert-us = <15000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
new file mode 100644
index 000000000000..1a6197baec06
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RZ/T2H and RZ/N2H EVK ETHSS mode 7 configuration.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/net/mscc-phy-vsc8531.h>
+#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
+#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
+
+#include "rzt2h-n2h-evk-ethss-phy2.dtsi"
+
+&{/aliases} {
+	ethernet0 = "/soc/ethernet@80100000";
+	ethernet1 = "/soc/ethernet@92000000";
+	ethernet2 = "/soc/ethernet@92010000";
+};
+
+&ethss {
+	status = "okay";
+};
+
+&gmac0 {
+	pinctrl-0 = <&gmac0_pins &gmac0_mdio_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&eth0_phy>;
+	phy-mode = "mii";
+	pcs-handle = <&mii_conv0>;
+	status = "okay";
+};
+
+&gmac1 {
+	pinctrl-0 = <&gmac1_eth1_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&eth1_phy>;
+	phy-mode = "mii";
+	pcs-handle = <&mii_conv1>;
+	status = "okay";
+};
+
+&mdio0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	reset-gpios = <&pinctrl RZT2H_GPIO(11, 0) GPIO_ACTIVE_LOW>;
+	reset-delay-us = <2000>;
+	reset-post-delay-us = <15000>;
+
+	eth0_phy: ethernet-phy@0 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+		interrupts-extended = <&icu 27 IRQ_TYPE_EDGE_FALLING>; /* IRQ11 */
+		vsc8531,led-0-mode = <VSC8531_LINK_100_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+	};
+
+	eth1_phy: ethernet-phy@1 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <1>;
+		interrupts-extended = <&icu 28 IRQ_TYPE_EDGE_FALLING>; /* IRQ12 */
+		vsc8531,led-0-mode = <VSC8531_LINK_100_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+	};
+};
+
+/* PHY1 is on GMAC0's MDIO bus, not GMAC1's MDIO bus. */
+&mdio1 {
+	status = "disabled";
+};
+
+#include "rzt2h-n2h-evk-ethss-gmac2.dtsi"
+
+&mii_conv0 {
+	renesas,miic-input = <ETHSS_GMAC0_PORT>;
+	status = "okay";
+};
+
+&mii_conv1 {
+	renesas,miic-input = <ETHSS_GMAC1_PORT>;
+	status = "okay";
+};
+
+&mii_conv2 {
+	renesas,miic-input = <ETHSS_GMAC2_PORT>;
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi
new file mode 100644
index 000000000000..b74c2949c7f8
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+#if defined(ETHSS_EVK_RZT2H)
+#define ETHSS_PHY2_IRQ		29
+#define ETHSS_PHY2_RESET	RZT2H_GPIO(17, 5)
+#elif defined(ETHSS_EVK_RZN2H)
+#define ETHSS_PHY2_IRQ		30
+#define ETHSS_PHY2_RESET	RZT2H_GPIO(3, 1)
+#else
+#error "Select an ETHSS EVK"
+#endif
-- 
2.56.1

