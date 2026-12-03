Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328595;
	b=mMOTrSLMNRHqlLC65oEb/L1Nr25Yohplr360ZK9FcJ9hZkb2qT4pAI56yPyYa8C+YpwW
	 YhzdaDNxTS4yhaz/DwvR40TpKCeOZyImoK0ABFMDMli9SMiuURIFyUFSZ4tUDm5fiiVSY
	 hCdZJ1eISn+QMgmf1oESvi5Gysfuw8XQW5V9CSvEt747jKlkz8IW2EoZPg59dIYEhhdN6
	 bv4TRRdS7pYccM3otPox44ISC5lZ8RORzZLO+7kaga96+wytGfD8Vgh6FgxHNX91q7h2j
	 mnKS1d2Oi1vU1AGimceBuEMQEw9fb/95Rru0nffXVrWksFRvlvpFY2FvHT3MMGsKzEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8k5klmpjsRpxxmW92fr5jkytFlIa8tnOnsXy9ZeU0cg=;
	b=RNe9OndzoNERPVhZ1QbJdvOUS3jknokgwBHQ9RvY/xDWYDgHhsj33LgL4M7QBsEG8kZ0
	 6rm17x6DkZfIo/2OaH3+2CPxKbfpvTNNZBfp/LBF56iv5Lt4sxfqmMk1MYSua6ad8wK51
	 pJubfexPlojmKH+JxgykBz17xIiEakt0zV8HWX4YC9qZi4qbHSmCL+tuvh+DiAOnVp9uu
	 tln1b40+qCisiI8zz606oHtMsHv01TbHyMm1quXr3FtAvG4PvfWpQmn3qLsEBziCiKPBm
	 /dGpVKyrdbkrWuCz+ZNFA0byTp35ex0xEl+BHh1gDJ0jdat0w1CqY7L7WLhwQM+l0rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=noPIpLG5;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A9F606A68E
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 20:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A9F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=noPIpLG5
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-861ab2b429bso4915a34.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796328594; x=1796933394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8k5klmpjsRpxxmW92fr5jkytFlIa8tnOnsXy9ZeU0cg=;
        b=noPIpLG5qW2RK+LlIvgDf6El8ByjAkxL7gGzycHIgti/2XdIzHKCZxCXpDi81Bjai/
         FoZm90z38tjddYiczWQ+eQieD6m2f64Aj/Neww8RG+0aUsMX3WnzlXlOBLLa/MhbfMRx
         xKVcS70pzNJMM5IybLUxeC/lTksERjpC0NZciOv3wwrTifgYOpgmJLVpN+i3/42MQV7C
         X7i6fH4kJQrG/yl+Uo7CkVa3VSin3aZf1kfWT2Dvyo4vZ1cZ69DOHSKbFH70M2Nb2Fzx
         TpnIe2D78MN8qQutIWNRktNnSnoWeJxk+BgsmRsYaihKDG3dmqY4jjGi20o/uwIKOXFE
         rJnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328594; x=1796933394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8k5klmpjsRpxxmW92fr5jkytFlIa8tnOnsXy9ZeU0cg=;
        b=n65NR6ZGgRZFxusC3LX/r3k48oxkrY0uVe3Z+1B5zlgwnTJX4pLlAGS3L3p27sERkw
         Gc0eHzrjM3PUNEH6fmtOiZNauxeej+5b+Glqb6epG4iXDqdA5mSZQHRAIJEe+ZmwYfry
         uQooB7C4J1wFT+ABrpn13Edfgd0DQcGoiYilZDsc4LBzJobVTidR0T+nNjr5fW48M5GU
         yilFusu45UzHzcTrGCcHSM4/uwGcgqT1Il9j7/kK/kglXmddOan8hZglTyNuHJab8sRM
         NoJhW2NtD6+lCUX2NQDJCuUV/7AwFS6rW8LEifHGv3Pt022zS76cGEwWCGP7IHF9WC9G
         w4iQ==
X-Forwarded-Encrypted: i=1; AL+hErE7wTMngz2UM56jSM5+/ADjATC+8ay+mYk+fLLMzhept9+/6S323K/v3MmATG01VPl2SLOnG0O7KHQV@vger.kernel.org
X-Gm-Message-State: APuU4Z8UMnBENrYjUUByKFB9y5vye3wu1ZSS8jThgIDbxAvW9To4wwRK
	NvBu0v60+1Y1mIAgnG1sI0h29lXJyoVOaoaYo2g6O3u9LDRywVe/m/DtjQC2c9//4Xs=
X-Gm-Gg: AZFdTZcOO8X1YIadhYvZgwoxgLmLjlwoZJRcWVAxH6+a93U6EviPxjznoupuuqz7k77
	rwdun19Mytoo1+ff2gv+TYCmWyiSkYR61rIorrmhyPchBWNhWhRxtGFLVepjCdzAHqtXuzKFipx
	Ts5m5b7OICdO3eLsoAlOxMB9yw0+d4Jn/7VwQl87FtcWvdfalyZPZneeW+Gop6MpiyZkExWOZR7
	vZmTU8bpXRo31Zuc4eWPOKlrd/lR7ExEPIZLH7tJxbmgdLOeKx620V4RTP3+5mp3uRWckg29XeI
	+CGe9TnmUDjsK2KrrPO/VdHS2i1i/bMC28686NKHDrPKmIA/V4zdntYdGEzWCpqHH7UlunZK8b3
	K1g39u0wW+W/gHRx9zqSjC7bYCziwbsmj7YS9nFSHpu8cfPdzPhGHrgMo7Gjfp2z6p8ULofcCsl
	o9ZfvXMnhnVBDC1PxNxXxo7i2l2hsW0MWSjq/W7CgDkK41DApcN5P05VPEw3qRw/9pLyJBKRim+
	LbKi97VGoxGTVA2XwFADcbbUb1viwHkdt/2ker+2X5BJwRP/0rv2jpPHhT6/OwQ3ftVK493Fa4K
	mfZXAmjO60hdSikH5RKxspktJenzqNlzWSWP
X-Received: by 2002:a05:6820:3419:10b0:71a:fb0f:8148 with SMTP id 006d021491bc7-71b394d855fmr27642319eaf.51.1796328593892;
        Thu, 03 Dec 2026 12:09:53 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm42590227fac.16.2026.12.03.12.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:09:53 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/4] dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
Date: Thu,  3 Dec 2026 14:09:44 -0600
Message-ID: <20261203200948.1595470-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203200948.1595470-1-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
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

Define the binding for the clock and reset controller present in the
Toshiba TC9564 SoC.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v5: - The I2C and PCIE reset IDs have been removed.
    - The I2C and PCIE clock IDs no longer indicate they're critical.

 .../bindings/clock/toshiba,tc9564-clock.yaml  | 73 +++++++++++++++++++
 MAINTAINERS                                   | 15 ++++
 include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
 include/dt-bindings/reset/toshiba,tc9564.h    | 22 ++++++
 4 files changed, 136 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h

diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
new file mode 100644
index 0000000000000..2217eaea05e21
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Toshiba TC9564 Clock and Reset Controllers
+
+maintainers:
+  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+  - Alex Elder <elder@kernel.org>
+  - Daniel Thompson <danielt@kernel.org>
+
+description:
+  The Toshiba TC9564 is an SoC accessed by a host system through the
+  upstream PCIe port on the PCIe switch it implements.  The chip includes
+  an embedded PCIe endpoint that provides access to various peripherals
+  within the SoC via its BARs.  These peripherals include a simple
+  controller to gate internal clocks, and a reset controller.
+
+  The TC9564 chip has a single input clock.  Internally a PLL multiplies
+  that clock, and the PLL signal is divided internally into a set of
+  fixed rate, always-on clocks.
+
+  The clock controller exposes a set of simple gated clocks, which are
+  controlled by two registers.  Each is derived from one of the internal
+  fixed-rate clocks.  A total of 21 gated clocks are implemented within
+  the chip, but support for enabling and disabling only a subset of them
+  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
+  to make it clear that they should never be disabled.
+
+  The reset controller uses two other registers to control a set of 13
+  resets that can be asserted or deasserted.  Here too, only a subset
+  of the resets can currently be managed.
+
+  Clock IDs are defined <dt-bindings/clock/toshiba,tc9564.h>, and reset
+  IDs are defined <dt-bindings/reset/toshiba,tc9564.h>.
+
+properties:
+  compatible:
+    items:
+      - const: toshiba,tc9564-clock
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  "#clock-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - "#clock-cells"
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@1004 {
+        compatible = "toshiba,tc9564-clock";
+        reg = <0x1004 0x10>;
+        clocks = <&tc9564_xo_board>;
+        #clock-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a20ba230b7f0b..5d9fc5c5fbcd8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28792,6 +28792,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
 F:	drivers/media/i2c/tc358743*
 F:	include/media/i2c/tc358743.h
 
+TOSHIBA TC9564 CLOCK CONTROLLER DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Alex Elder <elder@kernel.org>
+M:	Daniel Thompson <danielt@kernel.org>
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
+F:	include/dt-bindings/clock/toshiba,tc9564.h
+
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
@@ -28799,6 +28807,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
 F:	drivers/misc/tc9564-pci.c
 
+TOSHIBA TC9564 RESET CONTROLLER DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Alex Elder <elder@kernel.org>
+M:	Daniel Thompson <danielt@kernel.org>
+S:	Maintained
+F:	include/dt-bindings/reset/toshiba,tc9564.h
+
 TOSHIBA WMI HOTKEYS DRIVER
 M:	Azael Avalos <coproscefalo@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
new file mode 100644
index 0000000000000..39353a8832fde
--- /dev/null
+++ b/include/dt-bindings/clock/toshiba,tc9564.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#ifndef __CLOCK_TOSHIBA_TC9564_H__
+#define __CLOCK_TOSHIBA_TC9564_H__
+
+/* Clock IDs */
+
+#define TC9564_CLK_I2C		0
+#define TC9564_CLK_PCIE		1
+#define TC9564_CLK_MSIGEN	2
+
+#define TC9564_CLK_MAC0_TX	3
+#define TC9564_CLK_MAC0_RX	4
+#define TC9564_CLK_MAC0_125M	5
+#define TC9564_CLK_MAC0_ALL	6
+
+#define TC9564_CLK_MAC1_TX	7
+#define TC9564_CLK_MAC1_RX	8
+#define TC9564_CLK_MAC1_125M	9
+#define TC9564_CLK_MAC1_ALL	10
+
+#endif /* __CLOCK_TOSHIBA_TC9564_H__ */
diff --git a/include/dt-bindings/reset/toshiba,tc9564.h b/include/dt-bindings/reset/toshiba,tc9564.h
new file mode 100644
index 0000000000000..73af49a0a3bc8
--- /dev/null
+++ b/include/dt-bindings/reset/toshiba,tc9564.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#ifndef __RESET_TOSHIBA_TC9564_H__
+#define __RESET_TOSHIBA_TC9564_H__
+
+/* Reset IDs */
+
+#define TC9564_RST_MSIGEN	0
+
+#define TC9564_RST_MAC0_MAC	1
+#define TC9564_RST_MAC0_PMA	2
+#define TC9564_RST_MAC0_XPCS	3
+
+#define TC9564_RST_MAC1_MAC	4
+#define TC9564_RST_MAC1_PMA	5
+#define TC9564_RST_MAC1_XPCS	6
+
+#endif /* __RESET_TOSHIBA_TC9564_H__ */
-- 
2.53.0

