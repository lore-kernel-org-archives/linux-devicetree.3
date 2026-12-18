Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624503;
	b=T2Nl7PEtT9AomgJv/Vk0ICr0IYRGsff9HYFsdmEQxd+sin03tBrRTAaFlfoh5wJgfddx
	 s+sE0NkGZ1fHFs4gx5wV9TDr225xygk056z7unciaxptipACskrfv93W4vO/h6ZTDh129
	 A6ban0ZUcL/v9cZ+M9tvATL105mvBaZfyLqQRKZGubcSepM54x0L5R76uDgNo2HMlJ2/Q
	 XP/Eh4hfjfOW0zz0uqatlJMuMIrNqpcQ5bY9DCmFdWGqbonl4GlxABTprxwGZzrFjkQ20
	 0wMEF0bV4XTMkNDYs584+HDEmAY3EiOAutKgvua+FgMJxEu6t9PJd70cfhukAvb9Heg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S2biN1+fMnAA2YC30XD068df4tQrPELKwTh2kI6QXI4=;
	b=5Anrkzg2jUHs9CJOfYZmJxKmjp3oWbUdYiBOauhrzuRACpgdXP9BFqtGU5Eap5t8F380
	 y8BwpgHJ07ItL5LXoig8Cm8GzEICaCoiLtm+ijGhEoaRS4AQBkVOCkBgTMwNcQioKDYpJ
	 y+qdfhxJaVjjpSoYWfzTUW2YmmLmnZfa2BOoGoEQnLe7RRwx1Fs/sWs9U9BKeWBwmz8tl
	 l8Up4YOTAuFlK+J9rwz+2CQ7XL/oE6vemVq6Csbs/FjsA9kxXttJhNFQFr97JSkCd6Dj3
	 4eGvlxzrg/3dTXK7+t03yI+VCUL2Yu1CFoMQ1uwA1JtYJHj9HubUABtwkdrf3Q6ilkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bsjS6X/C";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D4560A2612
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D4560A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsjS6X/C
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so1393554f8f.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624501; x=1798229301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2biN1+fMnAA2YC30XD068df4tQrPELKwTh2kI6QXI4=;
        b=bsjS6X/CB7qX/TX5SefzfB83Mu2KNCDigdhkHnUKXEKK+31wJFMY3dVLlqrDnS3OAv
         xyIw7M1EXhOLf6XU6lPe06eSpfhD8X2DpZ+w48Kp6Xr6HYoDX81HEFfFRBzOnG7bannB
         8nl/ofwwl8jyRtpVz6EP6uGenevK5RmJgjZdZLXz8rl2ku2MnruqZhXE/oaMJmr66Djh
         dOl1ZPo1oJISXs3XhBOqF6suyXAd7WXJSsggOidG9iY2WxLOngXAotZQ5aEGpjjFXj1u
         Fl9lOAigoYHNOnEeOOfx3pqXoNOvZzd/8QbkqRIGTQnvsAxCHbjaPt35JLTjJGZDc2pD
         O4aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624501; x=1798229301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2biN1+fMnAA2YC30XD068df4tQrPELKwTh2kI6QXI4=;
        b=kUnFwX6WMYbQtMY7HzDH5LUWlxgRUL05XHMkfgVlAT980ddjR7Av2XtGzjTRysEZ8P
         kdBAUe84Ftmz0ufrQb5Nsy4ztNznUkRSKPARhQqAyha1SzDcEVlzHH8PGsW/AsfZsrwY
         7tjEqikq/tgffyk6l+8s4DWr7PtC3ZrCsG0XCEPdx6s5LkhmByjr4TpgRKdxtwGifsGI
         EEHK5/bUdso300eMEiE1qo/hCkJ2x/g8zetnafgJnJ4SiExQvhpuNQZl/x6idhzcF8b9
         HBSPSsmvtt4GURBfWL2z2sBbdbI0hiZ/OSx6TnpaY8UpQaEVEm3Z2ZUWGdEz9t6iai2I
         Qv6g==
X-Forwarded-Encrypted: i=1; AL+hErFX9WIJtmNwvRDCtyEU8xT/oIT6GlZezaw7CGwv++iSKKCuwUKINg6tpmcgbliqypVLQ2iZhQnPj3F+@vger.kernel.org
X-Gm-Message-State: AB4q+uH7E8N1P7LpNnYXtZ2VQv41MsEV2J/Riy5Dv6JX8QlLuiMiLGGn
	8wg7Ey/YW2T7ZHZWAyzM4sF6rupfCuRZOhV8UsHuTtvhb0XDwPB/ScJg0Q0dXA==
X-Gm-Gg: AZFdTZfC/JcRIJWPV5A9bybChj+clIj204lJ2bH2VnzTtnwfv/TOru01AXTQjdXrw7o
	C7lGIRV1mDUVAaQjxGtvNeaZ8Ry6T3Sjv5OXV0o0srSURHiOSCyc1dPCYF+hdsn/pkEpvcMOp27
	cTZ1Iov86d652RBLIWl/fsIzDmmxIT4Y1QkWtHPN6S2rU5t5lOqNEdJztdHQ9mGOx30waFfcmTQ
	xr2ZmRxnmDfnwm1LC8RJP5FV0IFOfWkzzZZIV6FS4cWlh2Spd1qn+UYY+kr29L62/O8i1Aralrg
	x2N7cS97XHcQAeUbw8WMVcnXiA88j/1VDtTob5rT7t+ZxwZEltocUTLe/EKin6PeWTe/sZIeyNQ
	OZpUWOnQsd26pDZFgLJIRXLyR9K2NpWokO7O4rwK4rj0SOe9WNmyA2/QK8dhsgsoBiVeDbbqS65
	e7cQrR4dhtSC2uguD/ZFWm2eAk2fh8MEIAWQ4zcNNIVpK4OHhRlomCJA0cKOulBq5iLdx8GKPia
	nxLDfcRpjJIchpwyUZpFUDXPDEv42Ezh/P0LQRy3BlsfTceQDIBia7a2aN4mmzZzyjUsH3tBq5d
	GYFeZRHw41Y9zcKENeWyobXXg9GdH6yfLrT85LdXpGvwDQZI2cp5PJEhhINN209ymZlElmy4SLc
	lL1IhusIcEVE=
X-Received: by 2002:a05:6000:29d3:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4ec1c92bd6fmr8913000f8f.18.1797624500890;
        Fri, 18 Dec 2026 12:08:20 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:20 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:17 +0000
Subject: [PATCH v2 8/9] arm64: dts: renesas: Add initial SoC DTSI for the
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
Message-Id: <20261218-t2n_bringup-v2-8-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=4124;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=rKd9Mhv8jV7Xijt/FVH9NZyqJuMSbSe70GBhJBkz1Ww=;
 b=HJFS5e0RngoN7qPEkzmR+MtWBP5pUqHvU/1S5QAfgkYryMv4VIHQEUNldVewiXozNk+14Nkdj
 52hwz+KA/QgATHSY5CZJTXipbe/lHFMgXsHPpo7VK1a+qnxlmVBG3g+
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
- Added tck clk in cpg device node
- Added *_clk suffix for external clk labels.
- Updated serial device node with fallback compatible.
---
 arch/arm64/boot/dts/renesas/r9a07g076.dtsi | 124 +++++++++++++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g076.dtsi b/arch/arm64/boot/dts/renesas/r9a07g076.dtsi
new file mode 100644
index 000000000000..5d09526e1ac4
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
+	sciext_clk: sciextclk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/* This value must be overridden by the board */
+		clock-frequency = <0>;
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

