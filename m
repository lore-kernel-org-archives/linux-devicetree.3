Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914730;
	b=WuzS+TEOsLGr6kFBT2YyjkJJXPdNRLU1M4JzBd98KcgNUqFLe2bzj2Ge1K50q1JYoNin
	 TQtVg8tY0Us/3rpQM/C7f5LIp+3QPVpmmxCi8QXL8UjFXnpdsNTnv3UNZ534IkS9LVbDv
	 ggfb94Ojkg89oAduYcLBdcz6rmkj6j6YDhfa50DhWl+8WVGbVPyhEZtUOODWzKfvGpikK
	 Iq/itxIXyF+iuaDycFVPVfpTxo/6rU8KJCyVXuC08O6+BkElWo79KGFUocsdvBjQOwu/K
	 zqY6KVVeoabZpki1wV5QIsncyOx8MyW97hsAaTl5X7B2tQiai6RKtYm6eVf+9E5Q3FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
	b=Mp0It6HRTfdeUG3xPfZ4e6baEj41fTV7Gldgq0zdMsXUv1HSUQG/bmOHJIszRuOxLpKu
	 Rc7DXqJzCW+/u7y5khGr81rXtGCiN/UnHD9XyM9saGQ5r72b46hGsmLwGyXWS8+OXeqS3
	 Rb/yiXAlgdo1bZV/+u/4lrHuTDWG3413EBicSak8HQ5R1SGhyiGG3IN39DSqdWIrCp9y6
	 WeM0SnyRBxp299e5NRUoCNzxM61/EAEF1gOnF1PeXxTFPVVTP1DKjZCAEOVNNCmn84cOB
	 AWYEFh/YyzhpTcHCuebUMLbd+ZdM/wAq2MfeOuBGhe+YZuusoZlUSMjR+OmOyRoI74w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d9CnZBOz;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7013560A3835
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7013560A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d9CnZBOz
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso19087195e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914729; x=1797519529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=d9CnZBOzZt9lp9AfQQT/0fIFJxSSChc/8dh0hVvkCVupsITVNUAjdtKnmCPaZ0C8b3
         b9ZmorbfLgYSufnljdGX74yheyK+BhjbxFfPn9qaTcU0ZHJg3KN33t22ys3NrzJYWdw+
         Ev8JrkEZTPlvyWGnRantAfRyHzL0MzBz6hyPA9WqJxz99rY8t6D4jbPU5+6t0Qk5CvK+
         rriRiK9taJPgQK2OtwFYbX8iy9Vbk/RVEIV7bMpPeIe2X/27wha8teBWv0Ko4WplDrpF
         umNgGtAYJiQq1XJosDL8rzABzTZJ4qksuMx73ffRy/U3EksvnrESsAmFIfM60Gkh1z7/
         +hJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914729; x=1797519529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=jKbuP/xG3uYymPp0NeIFfHFdgoevJ6mcTNM28B6YsDxcDMoxXAD8E62J6HFrF+C+qf
         E4etQdVCb9ewTRu9unsXB41POksGRUyuzeb9CFw573PGPcDt508ZJrpK9apQPiF+GmaD
         wmbhKDAye5ETngyY0u96Vrxyl0Po0u88ExB76Q5AFBr86C2OA84MbkY8TJYzXOzVgsH3
         CXuORJ1Em81eTiAMNbq5NMiM1jywJmJDuZJgABJ5Eu8pyVGbaZMk01HRNOXgg9MJKXNt
         69fJYCgkzgMuBr59FvcyAG7kMHKshHr4gLDSrdOxoTTTqhPFOVMGKeUIfPH34y08RDT3
         GnnQ==
X-Forwarded-Encrypted: i=1; AL+hErERLPjNPHppOkY9FBKyoC7ujpnOfmV/cdjjsZdIrcUM8huXORgyKhPNlyliv52ipVxGDEnsnsGLGh+R@vger.kernel.org
X-Gm-Message-State: APuU4Z/Gkei1zaJFnumc1VPGK6h/LLkgnupV8Zu9wvageqiHnCSCEJhW
	DhbednJsGGZ7Ou/Hl0fHItouEpx78QIBipnWaYMTXLX4YMHE955tlW42g5RJf2NqT58=
X-Gm-Gg: AZFdTZdHpffdnvNxqWWhQKUi1milYDtnEdWbfVPWwYTT86nRnQp4c4ZAr37mpU1uyn6
	nKTD8ZCuwb1T/P+3FJShZxTl0uhjPWDb7FUQzes8tA/Yv9nMJvKJXYDrJQteSBL+kFe+lFpFVqw
	3XJfHfvsyGsHmZRQ18WNjBOKCMfPh0j1LpEywM213Dfs51dHaIdXuHienpAY8BiJdDtXNEO7n8d
	uPiNhMg5uKlhMtWACenzVP3MNiZcEX14LRPoYsOvyHcAZsGZxXi/DiznNeEiClmD+6ZGpuLKHUv
	Yh7syK5xEsKqDPCfqY4A/ydFIyudkIigDmrYQ8dDSXbYwFQgUWAMWI7EqgT2ca9+1gxcFJyAuXX
	7dcrDp2nthHS3cdz0q4INXmc0+u25RFc7/69tDSeMFfZjWsROUyjAf/qcDrCbPvzJFcWNo9pBxF
	DQYcVGWj0Vmm0LE/gPw6vMxHi/vlJiR79OukJr1fkQyohgExIfHH/0WkMdnHrCk2YYhXNUPNuaX
	VjHnAVTkrHeaK9AT4LyCx+9nMAK+HIjZh2Y/B1VGkmreTERpBWLIyTCGTZjv01c6xh3GbYRDmJG
	4RiR0sV5XkX+pF94KDRK/QHaS3zVtnxkphyh+OoVeVN/1SC6PfT2elaPb45YgEKZhJok5fKu24K
	S0tOY2kbc+U8afW4sQQwytYET9hpyv9Viru7n
X-Received: by 2002:a05:600c:4694:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc0ed24d49mr116870415e9.14.1796914728944;
        Thu, 10 Dec 2026 06:58:48 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:48 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:38 +0100
Subject: [PATCH v2 2/3] arm64: dts: amlogic: s7: add the PLL clock
 controller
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
Message-Id: <20261210-upstream-s7-clk-dt-v2-2-1b6840d5905d@baylibre.com>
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

Add the PLL clock controller of the Amlogic S7 SoC family. The fixed,
GP0, HIFI0 and HIFI1 PLLs share one SCMI reference clock; the HDMI PLL
has its own.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 69dec312e7d6..79bfa03ced9d 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
 
@@ -161,6 +162,22 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_pll: clock-controller@8000 {
+				compatible = "amlogic,s7-pll-clkc";
+				reg = <0x0 0x8000 0x0 0x1e8>;
+				#clock-cells = <1>;
+				clocks = <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_HDMI_PLL_OSC>;
+				clock-names = "fix",
+					      "gp0",
+					      "hifi0",
+					      "hifi1",
+					      "hdmi";
+			};
+
 			uart_b: serial@7a000 {
 				compatible = "amlogic,s7-uart",
 					     "amlogic,meson-s4-uart";

-- 
2.56.1

