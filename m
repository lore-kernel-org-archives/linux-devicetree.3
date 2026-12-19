Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695698;
	b=TcDk6GHlmynjm9iwG5YajzX7gzPz3Gg23SfCLQZ/ltlqYqYO1xfoKC9EY+o7tHR3F3bK
	 bun+kdWoEGhRRGoHObSS0J0SaQR+KYA0qoYJ3xTRPUMDLG2f4uAw6+zUlEE6ICpL94p1G
	 xFjvNHqzjMj9FY4G2ZNE6NqHkWSiag/aOKVzDkciwSegEy/Hy+qDrxLzUMzUZqF1/AgXo
	 bTvyq6jdUskGstnZSyTJ/SGhGXTVUqmEf7sFGRSnoHizQCr8STG4Fc74PXD8DsSf21//a
	 cNQLYkPybTlrbmoKWpZHpOXSQg4x1XDep8ioAj3WB8nVCp/n5axj2RGkwa5eWkLDvGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
	b=FtQbP9WjE9HAWSUnm6bE/wUTLxNmVkgWuTaR1OtnhDj8sTPhBNkuPwEqFCLVRyv6ZHmh
	 QdLY0+K2SniOcmLaCJ3qUXmCGAT1sKpqKfY4C1zZlRiBFLlcmnkYs85JYCncGdQJPtP/D
	 QssDfCh/Tavn1NISKKFB+sCIKKBarHSR0KqJXQxFAaa3NNM8Lp9n2NY7l6QCPL03NCFgm
	 sMI+GiZxg6R4cCWRASAiWVBRysT+zAc/3NuRNJKC7i2uc9zMd+rO9UJG3rXUuIkNAh5Vb
	 vqYQ+5NL0k/XZ+ETphXCjMZGtBvw/6gzonFNYe8rjd7z3bLEaHn3P5qmJEBnRvW9q9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hb9pbdzp;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F7F606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F7F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hb9pbdzp
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1376095a91.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695698; x=1798300498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
        b=Hb9pbdzprIydcESsOoOE7FeKpEbYDx+h0qxKZJpvuwrHpAMMjCjU1w2VIO4PNlV0hN
         49yhFHVleCbq+fkwWE4skLFSgzgUTXBiYyP/BYP/xpZ+jFbxmB+l9Vm9j6DKmqjkOCUq
         Ef4QzA8RJao2xS/yjE1/UA3JqjQtYYP2BQP1YsgutUbY60V6+gkZeFSKgvSsiYxhGbIG
         O9rI3brp4equF7oIrFYN26eNjy4G3Ydqfi1mEcg6Ruw083bYUzSzisP2Oi9Vovuoc/3u
         NQCR8Hk18lyi8s3RlAqBQ18yN9UF3nhWB+xhU/NmsGp58ZRti/d2zCf3IY49E4TNQoKD
         gNTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695698; x=1798300498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
        b=MEeiagy44Zb1qOUYx8jx58htE3m6GCxyIU1Sxp/HysQXLSR+1/uKx9/WWZffLoqgch
         d8cEJsDKkxDJwZ1KMqUw1OAtYIZzNhdGKVd9dHx/sDzBWGw3/xam837EXDJYwbPL15AN
         o++vELx5cTMZTe4xMSOfAAaDsEFFoBrQyA5FbmJkjNfoWtb7q5s9d+pswJCSemz6gwnS
         SDgr8TnZr5IDmhNERiIl3x2/wZPtLwY1xY2V/fpdcgH7Jjvl0TFSzVhytWpAxknCG6qz
         TICH1KbO3ip13jVP/VYxDURKBCqg0qpow1dtrpLx7MpD8t+vFMk/zNm5iVjYwMZkP8/Q
         ceeQ==
X-Forwarded-Encrypted: i=1; AL+hErE6QyTJfXl+1IvrY5qtYX9FmrF60HqUlEOvC1WQcZsN5hM92FonoBl5i5wvmidqEO9kYHN+xM7wlmDn@vger.kernel.org
X-Gm-Message-State: AB4q+uH+mJHVhl3QKMAW3veCZsFCtPoL3YQJslQOYq+VbpioTDncBLcs
	Zy1r9v483uk+91QzKAtI883QWekmzeAOZMrEDq9xyAfv7sdlrN0S/PXw
X-Gm-Gg: AZFdTZfmUdV5JBBSnQ7RIxi0kXqYz2JIykbJ5pxmg0u57GtiX5n1j/WHLVWQFT2o1bL
	+loNm6POu0jqJz8rckX3eSJ+UXYjfOSvW8l66lm+CeHgM086Bsa3xnP1AiqTPy1rYRs7UEZ5Mvb
	i/88A8U8Fxsh5sV+r4ilFDJPUU8ppC2KkcWKk1Gfa13LzXFhn8JvC8x3I57/sGtpSmVPO4U/hEj
	Sos7dpA6hd2LAancMK7JNm5+w3oewAqiD7+zpLy28Bh2Z5kVY5RDW1C/WOrsKRlmL8kHUu7gOF9
	KbPzZIvUv/NCzYGR3Am+AKX5ixC+/9QBQlDXmzer9YjJDedT2bnn5eNNpxP0qBwy5kqL45e6tFU
	6Nssq10Hc6Mlz0g6gOcJn0PnGu5eX4xzwhhb9BofyyOlzHkoaNCSsLao0CdwivePmDVhC5D78PH
	7N0v/snZT67tmR5GlYxb3ZPOdXQkD/X4FLQGDRT6ZrYHmhSTocVxQYiu7OCEPvVSdqlSBt+8Ewf
	q16P9/tB8L8mYEnEvQhZj8rQUMMmPSMhWaO1/uM6c/OOxLsAoZgfaquNEBryfG9bUTxsEsABpJr
	UFy+l06+LKmSOxSXmJMkUMsk1D1fRgbjixOkKIN2C+Q0ZPfK/M4JYLrXEK8=
X-Received: by 2002:a17:90b:4ad0:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b9b35f174emr1925245a91.6.1797695697723;
        Sat, 19 Dec 2026 07:54:57 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:57 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 5/7] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V3 board dts
Date: Sat, 19 Dec 2026 23:54:03 +0800
Message-ID: <20261219155405.37268-6-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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

Add minimal bootable Device Tree sources for the Phytium PE2204 (E2000Q)
SoC and Phytium Pi V3 single-board computer, describing the big.LITTLE
FTC664/FTC310 CPU topology, PSCI, GICv3/ITS with PPI partitions, ARMv8
architected timer, memory node, and PL011 UART console with its fixed
100 MHz clock.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v3.dts  |  33 +++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 226 ++++++++++++++++++
 4 files changed, 262 insertions(+)
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi

diff --git a/arch/arm64/boot/dts/Makefile b/arch/arm64/boot/dts/Makefile
index f2d7cd6eb569..4605ba7f0fc8 100644
--- a/arch/arm64/boot/dts/Makefile
+++ b/arch/arm64/boot/dts/Makefile
@@ -28,6 +28,7 @@ subdir-y += mediatek
 subdir-y += microchip
 subdir-y += nuvoton
 subdir-y += nvidia
+subdir-y += phytium
 subdir-y += qcom
 subdir-y += realtek
 subdir-y += renesas
diff --git a/arch/arm64/boot/dts/phytium/Makefile b/arch/arm64/boot/dts/phytium/Makefile
new file mode 100644
index 000000000000..e7d9cbff5710
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_PHYTIUM) += pe2204-phytiumpi-v3.dtb
diff --git a/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
new file mode 100644
index 000000000000..fbd6915f9266
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Phytium Pi V3 (PE2204)
+ *
+ * Copyright (c) 2023-2024 Phytium Technology Co., Ltd.
+ */
+
+/dts-v1/;
+
+#include "pe2204.dtsi"
+
+/ {
+	model = "Phytium Pi V3";
+	compatible = "phytium,pe2204-phytiumpi-v3", "phytium,pe2204";
+
+	aliases {
+		serial1 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial1:115200n8";
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		/* Populated by bootloader via standard FDT memory fixup */
+		reg = <0x0 0x80000000 0x0 0x0>;
+	};
+};
+
+&uart1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/phytium/pe2204.dtsi b/arch/arm64/boot/dts/phytium/pe2204.dtsi
new file mode 100644
index 000000000000..aecf8d3cfd2e
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204.dtsi
@@ -0,0 +1,226 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Include for Phytium PE2204 SoC family
+ *
+ * Copyright (c) 2021-2024 Phytium Technology Co., Ltd.
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	interrupt-parent = <&gic>;
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	sysclk_100mhz: clock-100mhz {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <100000000>;
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu_b0>;
+				};
+			};
+
+			cluster1 {
+				core0 {
+					cpu = <&cpu_b1>;
+				};
+			};
+
+			cluster2 {
+				core0 {
+					cpu = <&cpu_l0>;
+				};
+
+				core1 {
+					cpu = <&cpu_l1>;
+				};
+			};
+		};
+
+		cpu_b0: cpu@0 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x0>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b0>;
+		};
+
+		cpu_b1: cpu@100 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x100>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b1>;
+		};
+
+		cpu_l0: cpu@200 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x200>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		cpu_l1: cpu@201 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x201>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		l2_b0: l2-cache0 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_b1: l2-cache1 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_little: l2-cache2 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x40000>;
+			cache-line-size = <64>;
+			cache-sets = <256>;
+		};
+	};
+
+	psci {
+		compatible = "arm,psci-1.0";
+		method = "smc";
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		dma-coherent;
+
+		uart0: serial@2800c000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800c000 0x0 0x1000>;
+			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart1: serial@2800d000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800d000 0x0 0x1000>;
+			interrupts = <GIC_SPI 84 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart2: serial@2800e000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800e000 0x0 0x1000>;
+			interrupts = <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart3: serial@2800f000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800f000 0x0 0x1000>;
+			interrupts = <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		gic: interrupt-controller@30800000 {
+			compatible = "arm,gic-v3";
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>;
+			ranges;
+			#address-cells = <2>;
+			#size-cells = <2>;
+			interrupt-controller;
+			#interrupt-cells = <4>;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			its: msi-controller@30820000 {
+				compatible = "arm,gic-v3-its";
+				reg = <0x0 0x30820000 0x0 0x20000>;
+				msi-controller;
+				#msi-cells = <1>;
+			};
+
+			ppi-partitions {
+				ppi_partition0: interrupt-partition-0 {
+					affinity = <&cpu_l0>, <&cpu_l1>;
+				};
+
+				ppi_partition1: interrupt-partition-1 {
+					affinity = <&cpu_b0>, <&cpu_b1>;
+				};
+			};
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};
-- 
2.54.0 (Apple Git-157)

