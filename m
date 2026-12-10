Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914730;
	b=Q5aycc7oSiBsjiDH1e37AJDTYj12tTuZ6qFditX1BVef51HOfO3LQQklA/ap+PUmpluH
	 TpZIKdJoAc6qEv3P+/fb7SRh6yLRgy8ctkqaRaboOQQFwBXZZqo3hP5rGjWSH/IV4Lgh9
	 MXgYc+y4h4PyA8Rw9holIdUrw7OcgCHYLBtoFEuli+3wui7l2t+GE9sZhwr86iCRHzVvF
	 atdbPevGhEPTTAGf8Lthl6oum1yOkLxgBz+EMpiDMWpZ1Lko+cn4VP598lYP/iObWFmLZ
	 ux++rbdxlcLzoCsL9PpdwzpuV7QYv1LWP56WhxBGGZavkpBj2piJEXiyKpLF4sSQkoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
	b=Oe1EqsgdJNeYzmeAPpl6OLvcyB2TE7SUyi+EoYmvO3jF6F+GeAZ9/Wnerbpl2hPDWchE
	 22duckSbC61kpPBwtB2TSDS83rdKlw8Q5gT4RwndFIqjg17ZtBoiXIiFXt0bQjcORKJnt
	 ZPWFv68bS7xLld7n4F6fSpd/DdAF0lwIpH9Z6tfjgwKfCx6DowoKe51whzt+2Yi4j12MW
	 XCtpFalhdMdTg8Hog88ErWsJLMdfCn1S6N+ST1wvCu6RsrT4brL0PbN6i9YN2+Q9IbaTe
	 cljdtRFLVwY71rJTxKIKhXBrFg/EWurKb7n6AuQQpKu00FcW0ROjUjwaGbpGN9CxFEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aNp+LUSf;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84753606A68A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84753606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aNp+LUSf
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso7032315e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914728; x=1797519528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=aNp+LUSfOzFms0gUkfXe3NQrkdCPTm2sAwRZr3wS3oZgnTelXmothHQdM3/jmnrmQ9
         7N4930O93kev9uDd8FxxhRrrFa8+D49Oc968MblbKYKinWAjiZSS/yltRNAfAgqcyV1q
         ZdNhWkdr79AwY6PcbC5pc9ADlOLQAoKK5tcYvJkt23oI9j0jmHx9YvU48zauz8fR016S
         GUp4yTa2pEqBc3vOvR63OMCbHC1/ZJZ6qOBlJvyxaB5UUhj5oqEbCg8z3xuLnmJg4rrp
         h5tsT/XaK/0RYYQkfI4X1wakNhwOW564CrqGNpPoLx7Orrm1HnYN7unB8PsNmST2H0BX
         fi5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914728; x=1797519528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=FHzScfRZF0hhMMb4z33rg88amxk0EgZ8x3D1frV6VrTbvB7WUjLsSaSjepyTTEl8cR
         hBLAIBss2Jrr5BRyE/+5PlRW+MMlgU9Ic9yc2Gl1xTPoeYS8kOC08V2FOrhceRyo3Zev
         DYKoEvxtnfTXyol7ZzqyQsyQxnWiHZGwHSJ+HfNvtqvIp5/pKDCrwAJ4Z1zpxEEkdAFj
         ueALb0kztNm+UQD/MK/EC4fSdeebEiEuLjk2FIl12H84wBkOZC8yFVoJ6/deE7s7NErR
         Iyrs4zuJlTArUcMBiU4DVoeSxa5HLFjqTzBjp9J1HD0DRNhTi5LqsUIrVT0p8WOlPyah
         Fe5A==
X-Forwarded-Encrypted: i=1; AL+hErHHs8kV4SAgNt/NcMMxzULaVRgKw4chKenSDLfjMU41/7dhn1Wm7s4wCtrxEIQWXej73DrWxpPSqP5v@vger.kernel.org
X-Gm-Message-State: APuU4Z9XDrytNaZuyU9zyUv1wV0W5mKtrwbclukuIhyWuJf66TraOPRS
	YnMq6a0fi1XBTRHjKnTWyuhbRPj2/a9OqhrCfov/+cI7nq4qqHSb8NqugiT4moGP5kM=
X-Gm-Gg: AZFdTZdJnlqtMJYsCAnigxvo95monTWpHkXRedi9NNl7qsDDiPunjf2ITdtEgTJ/6yW
	3eXo0VqpfQVKZol92pi4iAlwoFGix3Xh0AppAGxF15x6HaJgC+VXL736T/0X9CZD6XF0E8QJ99l
	rOtn/naQ+ABShocQJaVRQUVfwPpFHQa40RxKtQg6BmUXCp1DpS2iHDfVZMB7Er1153q+lAOqmsd
	0TEbCM0Tzgu26sk3qe9TIBRCfuPkrQsRkAqNsyDb/86nbqUIuuodRm3g2hRpgT+h7IBSk576ula
	c3vCYeEiaVJkTLQB2+AGibxPRZs6uFqDmOy/OI0++aj5A4jMxc6vbtY7o1gffdPYCmhqruYnfA2
	VA04X+/FmPMq5Ki8QrL+SurVeWgxa//KgDltKcO4znTVAbPbqkfTP0eYPSLplwAxELjHFsQu37M
	IHdFBlXvI4msUR7e8/2/co0W2ZKCYqh3aDhIPAtBSO7InVK2CHYPxe4z2rcKLSz12yLSKQ8Um4t
	QRsSLNZqt5qKDw8S+IKH3Gw+qrsruD9PqoGPLzFUmJXTRAWz3Njq6vInCI8HDR6l0PqItCww++T
	a7CnweOdv2ZlUNkCpggjd8fxQbQJWxVzniEmpgPI2P9rGdkJfRTCGXfHPtnrktiSrO24B+sC1nV
	neY7ICLYLd6jWsNrsh/SNpafqL3VSDk+wzGguXdNk32o4jsEOl/686U8OvQ==
X-Received: by 2002:a05:600c:1d03:b0:4bc:1cf8:7e26 with SMTP id 5b1f17b1804b1-4bc1cf87f1cmr37777875e9.4.1796914727946;
        Thu, 10 Dec 2026 06:58:47 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:47 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:37 +0100
Subject: [PATCH v2 1/3] arm64: dts: amlogic: s7: add the SCMI firmware node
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
Message-Id: <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The firmware of the Amlogic S7 SoC family exposes the clocks it owns
over SCMI. Add the SCMI node, its shared memory and a header with the
SCMI clock IDs.

Acked-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 +++++++++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 29 +++++++++++++++++++++++
 2 files changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
new file mode 100644
index 000000000000..1e3c8e7c5530
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 BayLibre, SAS.
+ */
+
+#ifndef __DTS_AMLOGIC_S7_SCMI_CLK_H
+#define __DTS_AMLOGIC_S7_SCMI_CLK_H
+
+#define CLKID_SCMI_DDR_PHY_OSC			0
+#define CLKID_SCMI_USB1_PLL_OSC			1
+#define CLKID_SCMI_TOP_PLL_OSC			2
+#define CLKID_SCMI_HDMI_PLL_OSC			3
+#define CLKID_SCMI_USB0_PHY_PLL_OSC		4
+#define CLKID_SCMI_USB1_PHY_PLL_OSC		5
+#define CLKID_SCMI_USB0_PLL_OSC			6
+#define CLKID_SCMI_ETH_PLL_OSC			7
+#define CLKID_SCMI_ADC_PLL_OSC			8
+#define CLKID_SCMI_CPU_CLK			9
+#define CLKID_SCMI_DSU_CLK			10
+#define CLKID_SCMI_GP1_PLL			11
+#define CLKID_SCMI_ACLKM			12
+#define CLKID_SCMI_PWM_G			13
+#define CLKID_SCMI_PWM_H			14
+#define CLKID_SCMI_PWM_I			15
+#define CLKID_SCMI_PWM_J			16
+
+#endif /* __DTS_AMLOGIC_S7_SCMI_CLK_H */
diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 64440df4f542..69dec312e7d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
+#include "amlogic-s7-scmi-clk.h"
 
 / {
 	cpus {
@@ -109,6 +110,34 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	sram@50f6000 {
+		compatible = "mmio-sram";
+		reg = <0x0 0x050f6000 0x0 0x100>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges = <0 0x0 0x050f6000 0x100>;
+
+		scmi_shmem: sram@0 {
+			compatible = "arm,scmi-shmem";
+			reg = <0x0 0x100>;
+		};
+	};
+
+	firmware {
+		scmi: scmi {
+			compatible = "arm,scmi-smc";
+			arm,smc-id = <0x820000c1>;
+			shmem = <&scmi_shmem>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			scmi_clk: protocol@14 {
+				reg = <0x14>;
+				#clock-cells = <1>;
+			};
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;

-- 
2.56.1

