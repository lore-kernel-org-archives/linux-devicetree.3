Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822409;
	b=EBhfp5CjjckQ0Zh0G/KbPpYYeuqr20NxVcct60/lYJf/N7fDkRGjZaXPVlC2gVGCk2zt
	 SAf0JcaM5g3nhUTiQY3KqLT3jBiCz+edjbb3Iyr8AKvhnjmpoBZwZFciXQolQprCjxTo+
	 m/2OKe567SR2nkF+pSF5d/LwuqsrGQM+2uylp7wiP7yohad8TSx92xAJw3jYA2fcavcGx
	 s9PiihvU8KHsEgJk1/CQb0ALfUQ6/305KffwrbzKWKEoxbP9I6FyLcsIKWGXTjwGL4GtV
	 +WuBSvmN4aMi7ZWQK4ec3IP8fQ94EGDJjjg2YbGqM0NUb+ofuSkiFyh9UwSol3k1naw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+vj3jeZZ111AY+rqX5+JDVLCJwaiEJTRntHqb+j+Ds=;
	b=cgTDf+XP0N1azVnkBl+I0MkT8KPFLK38ev7nd+DvfJ8UKA+X5QwKRXX3P8D44InwPZx9
	 Y3lIGDa7NNQuvLMbmwCY3qdfVt+iwRgRATAdGDnO68FECPy6iXhyaq2fcWepJzABCM8Kw
	 eNrhLAS2B/+Zzy2mdS49BuvwHdXRHdmFKna7HEnCatG+6YLpfZiWTsCZeF8sZo/b9q/6i
	 nTAuloyF/reV9rs8795nAIeZoCqyaWvAj+nClxX1elpIcqNrej/kerU0K8xNKZfZUgGvh
	 q4Q7GdDV+RyihY5GKwkZWpGjpKtDNdLLhNduRmMGh864ryTuliWVIv8QxfBr61qVW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=SqZ0Ru5e;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF8C606A686
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF8C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=SqZ0Ru5e
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ad047710aso546510eaf.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 05:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822408; x=1797427208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+vj3jeZZ111AY+rqX5+JDVLCJwaiEJTRntHqb+j+Ds=;
        b=SqZ0Ru5eleRHK1jBPt0uwed0UzwMqOAQNvxIXt+3K4OPQ/NfcgmSzs586FkvQEO2eL
         6wfkTyLQL7s5XQqoVs6bVjMjj/I6BSRORXFo5O2f+AeY12QH0ERvMpaWzY3sPpbejlEX
         TNS3kmETD97gN7T+JAle/1d+luxRPmNPhAiS/kM6K82V08kZ5QRAsxuNkz2O6z3hSAKi
         Cu4ehGhIA86pZy8kh7W9Av2iXarb4PaZg4JzofA8meLLSyA3SMVAUZe/9+dDCZ1Elhds
         zWgTN2PB3tO2LMlFVz9y4AtwT0XsW5ghOqpeJnZSdEGA9hPJolDJX1WrDbFLa5LYH+L+
         mMMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822408; x=1797427208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+vj3jeZZ111AY+rqX5+JDVLCJwaiEJTRntHqb+j+Ds=;
        b=IXfIVL0Vk2ke/Mr272ZBQgXdYTm3bKwJO87DVWYZRhayQz9rIG2kZF2VkEipWRzd4k
         BskSdcpujbySSXRUjzdyiDhBX06shOKiGNgXfgfxrFvBf1/RQXpSwp82ZjJoiQ0yuwkL
         JrXeG+CodFuaExIGyc6fzUB10wa34VoX4nI2SKx9+1EWD6V810DisfwVhSt6WGYsbSbN
         5XK4/ahgSvmFAIcD2Td65BWPG+fCWg6MVy7V1Qm2EwRGfZXltnLVXFatDYuwiD1fOeya
         Szj5/0l173QQjE7cY5P4IrESlFNPOtJuDHxCD/9yr4x82/puFYc/QnijDP6lrpOMFAer
         9TGA==
X-Forwarded-Encrypted: i=1; AL+hErGNT6/gtkzaldg4jLTXI/BYEH3bbc1hXacB+RghpvyshIoyeVgRqOF9vf2FpOE+7iDJf3+2x8dgSwWv@vger.kernel.org
X-Gm-Message-State: APuU4Z926XZAYK2D2lpoRxH3vTJzu35tkkAmorIRYPRTFYiSZJpZYKpd
	diDCqWUmK5Kp3fu/Ccf5x9ZvUPKVa3JnD+Ch72Rfd04zzZC0a4jea+5206bEX9UiFQY=
X-Gm-Gg: AZFdTZdnuu+PGj/xcF1lCJVw2DB3zYQVVuWBzmYt3uVPUULzQuskK5P9rO4YhK8H5KY
	mdctladFQea9f1swMFGgvrqvVv7lv3qYSffw8LkBIVYbI9P0BYYtF1BqgIa+g3SzOyEqyYM0RKy
	b0y2n3cb0wSeWe663HztstQXQOCR7GXnn3cjhKElmZTIrKvAnEMyDuWCBoLIb+lnNJ9bXv3je0Y
	WWBrHFNiUy0IBP/7vBHalXcKf2Ymo7XgJICf0ZjjTKN5Lg8cmUd+uN9Sio0WdyLDIZ3WDFVcTld
	0Ru1yarh5v0I2qe+GTQAtKAklnLoZ9/4ebxOmlsCmhXiiCmHz8sh5EB9lXHNqOg78tZ1BoQPDrR
	uKM60YIabuYMvsr1iqV8PlMYcLQn3AF/Inzu6usRXfvqF+8SfZMhTrs2tz0C3ln695AqE3Av0ba
	rWAlQVuYvJ65jXOXahw5bhTQG1t/pN9uqnAF0S39ir3hMtydqY9uDtKYPIccCDdKEJ5buEUAiDC
	xqSqlutzjIoLJTGTmAMUfNHuV5xosLtJZgpcuy2yMfX4D0NhhodXS2sp5yme42jFgpq/VjmmZuK
	QTaw8ZSbs2PRX3Bv1lRSH36g4epbtef0Z1s1
X-Received: by 2002:a05:6820:3510:10b0:71a:fb85:d06b with SMTP id 006d021491bc7-71c29bd9b58mr1298255eaf.60.1796822407574;
        Wed, 09 Dec 2026 05:20:07 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:07 -0800 (PST)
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
Subject: [PATCH v6 1/4] dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
Date: Wed,  9 Dec 2026 07:19:58 -0600
Message-ID: <20261209132001.1163105-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - Dropped a sentence binding that talked about two clocks being
      critical.
    - Added ">" to the description line in the binding so that lines
      are folded as desired.
    - Added Rob's Reviewed-by tag.

 .../bindings/clock/toshiba,tc9564-clock.yaml  | 72 +++++++++++++++++++
 MAINTAINERS                                   | 15 ++++
 include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
 include/dt-bindings/reset/toshiba,tc9564.h    | 22 ++++++
 4 files changed, 135 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h

diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
new file mode 100644
index 0000000000000..4bb3eadd7ffc2
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
@@ -0,0 +1,72 @@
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
+description: >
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
+  is provided at this time.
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
index 4ce4a9725d01b..7fbe970eb8bff 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28877,6 +28877,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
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
@@ -28884,6 +28892,13 @@ S:	Maintained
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

