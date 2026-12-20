Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790012;
	b=I8gVDv3eIuoC/4GvHQtdP5jeYb71nh94Cej6A5n/0Qoc89zJa8ZutMS/nnRDKbo/4+oi
	 M+Bn03r7oSppSS+/4WvlMzPL+3wX+r3LtQ1ERbEwkgJEa90L+iPzce1nnhMmeWjpAURGZ
	 6SMAbkZmqVSPqmGaQROyJgYGTeIwVmz9pnPinfbUFkIsxeCLWgsKkq7D5o7KB0/vtPfKD
	 0h9J3onBTdLuIwJgizUXIEIGab1g5hdpelyyfveMf/N2h68xqEejMKyURtP1gqfh/cxqv
	 XmNvjXIgwq+jnGvrtqO9zOHAlY/nNDN8HWsTwt/Lx65A1uVFgTMtlVcsQdCqPDb5R/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nQSS7CGKFxGMiWBfiUGud/EOE4xetUN7RoU1YX1+fhM=;
	b=eXWHsX975uTx7AIYhHRA5VoUZ8KkIeldo5AY2cegFQWYX87laEBVA/yGlZYiK+MXmnNB
	 l9a+Nw9Ed7OYCfHdPV+PgOJ9mjIoJk7K9oFl+5qlKqgFLk+nKnRufgVKZ0IIeNuiG9I3d
	 FxEpZcX09N5iMGRg17bvg7nlFg4Olk+NtZWUwt59g8lnhwBJkzjxRo7lEM5mqmjQkVdlB
	 VwZgLtCXuiyS4Fc5yBdpA0JHOU1dUoiXrMGlUzSlCr4cHtW9GbUKoepmURqEw+FEJw7Fu
	 WVrB3DVTWGqbDv5rICSjlqYB+tO303uH4NA/W3elcbIaG9LSBlVidpTCaxVfLvuRSug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T75cAkK/";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680C4606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 680C4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T75cAkK/
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso29518805e9.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790011; x=1798394811; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQSS7CGKFxGMiWBfiUGud/EOE4xetUN7RoU1YX1+fhM=;
        b=T75cAkK/bIV1Xq+KgMcekPbeeyu/GrvvXWp0pXZ2hlvuY1d84yCBcWk8Dsqa8qlFA3
         43GUMSwXqqms7Pr7vJB+AC224xZFRkozdNBEOZ8UrMr88vZsKM63YhkOonID9EWu7QPx
         IIu0ZzcRkrkCzo07unQCUUFTg5X3CcMBjQGANsEzqa664xnElU+ZlFLaUI7wOKoEfIJh
         igMlmYqvgRKvi+POrK0cnH3fvplFucs1L3yXIhnDBGb7v+MKFz0ZoeVQ6Nm3QR6R0QVY
         GSLJ5szfavu+YdnW41uZ/d4gQxJPGT2QieE3hrYlq6NtR5irXrT2XdAs/pVZob/PmC0S
         m+9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790011; x=1798394811;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nQSS7CGKFxGMiWBfiUGud/EOE4xetUN7RoU1YX1+fhM=;
        b=o6sRIAROYP5D/cR5iwgvbRxYqHKXB4Fm5syCgrS9hsskER7/XzsCWA9Mnnbzi3PXdB
         tqC1ftZLPcMBWBxfjP4QGcpuEuG7ln5GI48aYN3hrUcfCA3IT1AKYOFVxq5hryWNgHTl
         YvpivPJMrN9oH0cPsg8f2TYLLpDmx6pXqL3p9ES6hUD/IjKUpZfh9Oqcr1/37hrmRiEX
         t5ihtA3fX8XFTSkSoEqc7/oY/h9TXuOWfXHbMP7VMj0jDp/au64kUxrYUSjrLl+sUs5M
         nsCFomjqmYLwhnGA0pFvLokaN22gY4BnIfFNYQs2GW6p/td+fjhG0yIetYbfL1S+UJbd
         FTow==
X-Forwarded-Encrypted: i=1; AL+hErF+utmDsmtyeftBQBluH6FJgf6OthrMzzAwup4djYjHb6ACWKNai9+KR4B7NHA7LtX8YnVFRwJEbziB@vger.kernel.org
X-Gm-Message-State: AB4q+uEqI1q240hM77dPcJ8UqIG51iTgh+AV++REPKw6QUp4UiII0Y7a
	Hnbl/SmDrdd2OvJqEBQu9UJz2ZF0vlCmXyXQ0g4afLroRmdoxCbsioDS
X-Gm-Gg: AZFdTZcKQA4Xneb2NSG2BOr71ZePPxls/6mKfX7KnJi3IROfZk+Q/EF18Ifz+WdQP/n
	60jCaBpTFiieWpX0iPkN2CCZ5mhiiDR4NjX9fR0C2ARmpnNHBDtx3SUBKFqP69zcsYPBus3RTF3
	t5fLFZNszj0596hDBT+h0q92gHEBF2q2GHW8boImBAM+FA4Wy4TRE/mb/lT2vpORfanj0VguC7c
	/BU3B8Fq2H4OH7x0yxBxR2+4nwdnaFFyctMlHLwW4yjT8LnvcmQp7rexPZyATxLXs31o+p9j/6N
	FGG/pCtcfxtu8t505XH8FKg6Wap+FjVKLkf05wKaj18F0OX1V0Rc8lB7RqdSTVTInegvpDo6NjE
	0iTjybrXLykI4b9+bRxJz5geMYh3FEbfGUX/pwLLEYvUV6W7510lDvtsUpSIm0LeIchD2cRdzZb
	zaed9wKua699aGCfKt7QNOTJI1E0dXUdcVPRc8KP7Fo/e1oab2U8jSJo+VKAnEtEfVqxg+8SLSl
	IHq5dO4T8z7jlsTPBVzwcDzjdT5kNpXzVn9CD19IPB+m2rWh45detT8ePFEMFZFFUJY7gpVpFu9
	9t7tH7NlUQTUPljTxHocj92zrnMQUeW80PEzJb3FAus1Ta8AvEnO+9loZ0aTcqF5wPbNnpxU1Dd
	jmBG/wYQakdE=
X-Received: by 2002:a05:600c:a48:b0:4bc:316f:8cac with SMTP id 5b1f17b1804b1-4bdb256b635mr87140885e9.5.1797790010777;
        Sun, 20 Dec 2026 10:06:50 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:49 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:42 +0000
Subject: [PATCH v3 8/9] arm64: dts: renesas: Add initial SoC DTSI for the
 RZ/T2N SoC
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-t2n_bringup-v3-8-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=4154;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=smUQP283k8QdPhrifK3LJm5GriqfeUluud7UHR7EHEI=;
 b=kp22oeTfuSV4/yRj82U2V2Rh+0KRye2uu/QarHiutmlPVcSqXaMPZ0PB1R4oI70jJVy1LgJeQ
 o4fQRlzR18zAM4dpKUSenntvKzgAAP2P8DFniII2QwJpOsrLz/Qcj1O
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the initial SoC DTSI for the Renesas RZ/T2N ("R9A07G076") SoC, below
is the list of blocks added:
  - EXTAL clk
  - SCIEXT clk
  - TCK clk
  - 2x CA55
  - RSCI
  - CPG
  - GIC
  - ARMv8 Timer

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- Sorted sciext_clk.
v2
- Added tck clk in cpg device node
- Added *_clk suffix for external clk labels.
- Updated serial device node with fallback compatible.
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 124 +++++++++++++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
new file mode 100644
index 000000000000..09044cd5f480
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Device Tree Source for the RZ/T2N SoC
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h>
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	compatible = "renesas,r9a07g076";
+	#address-cells = <2>;
+	#size-cells = <2>;
+	interrupt-parent = <&gic>;
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			compatible = "arm,cortex-a55";
+			reg = <0>;
+			device_type = "cpu";
+			next-level-cache = <&L3_CA55>;
+			enable-method = "psci";
+			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C0>;
+		};
+
+		cpu1: cpu@100 {
+			compatible = "arm,cortex-a55";
+			reg = <0x100>;
+			device_type = "cpu";
+			next-level-cache = <&L3_CA55>;
+			enable-method = "psci";
+			clocks = <&cpg CPG_CORE R9A07G076_CLK_CA55C1>;
+		};
+
+		L3_CA55: cache-controller-0 {
+			compatible = "cache";
+			cache-unified;
+			cache-size = <0x40000>;
+			cache-level = <3>;
+		};
+	};
+
+	extal_clk: extal {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	psci {
+		compatible = "arm,psci-1.0", "arm,psci-0.2";
+		method = "smc";
+	};
+
+	sciext_clk: sciextclk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	soc: soc {
+		compatible = "simple-bus";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		sci1: serial@80005400 {
+			compatible = "renesas,r9a07g076-rsci", "renesas,r9a09g077-rsci";
+			reg = <0 0x80005400 0 0x400>;
+			interrupts = <GIC_SPI 469 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 470 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 471 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 472 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "eri", "rxi", "txi", "tei";
+			clocks = <&cpg CPG_MOD 9>, <&cpg CPG_CORE R9A07G076_CLK_PCLKM>;
+			clock-names = "operation", "bus";
+			power-domains = <&cpg>;
+			status = "disabled";
+		};
+
+		cpg: clock-controller@80280000 {
+			compatible = "renesas,r9a07g076-cpg-mssr";
+			reg = <0 0x80280000 0 0x20000>,
+			      <0 0x81280000 0 0x20000>;
+			clocks = <&extal_clk>, <&sciext_clk>, <&tck_clk>;
+			clock-names = "extal", "sciextclk", "tck";
+			#clock-cells = <2>;
+			#reset-cells = <1>;
+			#power-domain-cells = <0>;
+		};
+
+		gic: interrupt-controller@83000000 {
+			compatible = "arm,gic-v3";
+			reg = <0x0 0x83000000 0 0x40000>,
+			      <0x0 0x83040000 0 0x160000>;
+			#interrupt-cells = <3>;
+			#address-cells = <0>;
+			interrupt-controller;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_LOW>;
+		};
+	};
+
+	tck_clk: tck {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 12 IRQ_TYPE_LEVEL_LOW>;
+		interrupt-names = "sec-phys", "phys", "virt", "hyp-phys", "hyp-virt";
+	};
+};

-- 
2.43.0

