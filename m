Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156289;
	b=SLF03IO7W9Eg/6UbynIWuyDImGJS52pkla0Zc8cS9IfOO/7KPCHlioxLnDyKQVEOTxgS
	 YmnIsHFPlQZpRpwKqlPb4RDsDRsD8+p1MmSxZO17P0M+T5iJIPt/GdEKrpw8/Bjc0gb6U
	 qWjgRAOJSb5hYSZC0hcxEMvdwJp6WZqCivUBSt+tkh3gqu1WV9UyafKlqzFI7bRPGsP5Y
	 xmxJ4T7ByLxc5RV4wNVYkjNo6VHfkLVLqmSiJCvXq2kuAPOhC4EMQOtM4OYTaxCXF+OK8
	 WgZjUongS8UxecBueNLcjSwHuwjDsOLSYvCZn0nOjC20z7g9wP0n6JDEHQYUiLrUq7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156289;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
	b=pVp2Xw27pURfjhNa2FGoyos8Q4dbO/zn/O6zitFKZD71xyUKYKZunVRS0wdAVo2kZhWq
	 xjCCsVb2qgsnRbxGKYtteyRB7XP5nSGLS/1t/7qAeWXK7XhPk65k/VMmzpx5hSbL+Z+q/
	 4MfwncBY+lgDGZ2dO4DeWFhyVRi8kLadbcTKyuPmUpnsjXSXoFEQAINk5pj3O/l9KA/U5
	 dsL0eTNxgxJdUDFKujpOV3eCFPXdb9xMzfd6lwAkqO9x3JrKHzL7yJSFpM7QPPp1g+2AR
	 Sb4N/KxCdj/Zs3BqBOZXQCATIDNylD+uloA9FAAsa6eRzfG+lcniYuOb0AIIGzEwFSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F498606AD36
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F498606AD36
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so23793645e9.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156288; x=1797761088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
        b=fosvTD0uAuJcKU/5Er7zCRHZpjz5VqPx7Vmybe9XaAU1p3kHqZ8pI4nO71fS8F5+Vi
         d0YMsC6KOn86t91PQnoN1XWww/FvaqT7tnF8aKsAzbWD8faETretIYL2CFn7ZcGY6+Pv
         fd8wImVSV+g3afAt+uwH8HHqyu3JRuc0GnxGt+/Q35opL6c9k57ULmNlV24SA51nd+pW
         pnS0TRoEcSnV2/s19r7O96oG5uWhLjo0kZgHzoJzqyTIh6wxmTPn61Wtu1hAMbl112Gn
         2oBQezkqMaZyZqXxIoYrsQ1sXSYncCgkLnAJGidTuXZptIe5XDrQWGt4+DINh+4MHerS
         40xw==
X-Forwarded-Encrypted: i=1; AL+hErGfV8StZQ0oBaKAF+oq4gjZMBhMPH1fyVTXNEswYlH7I2u/+b7vYtKHF2yU3neHF8bmFF792i2U7fE+@vger.kernel.org
X-Gm-Message-State: APuU4Z/su5QX+EzQ8Cxd3pD7q0ILCP1zZNjXHc1NcZY1C+dU5RCXhqVP
	MoI2/ItGseChYpMCdiEa9Lc064iSPEEGQXoW2s9UH/Ft7JDSvJiOY2CZ
X-Gm-Gg: AZFdTZe6oiGomVb08eVDC/ABEy0/hjyH4FwD6Load7L8Tq3npb9H/GXFod2Djkn7rIY
	dGqkYNxXnglYnKoUQMwpjUdoFOSSLgR+DpKg2MZUE2mE3clBGDeNOIMA4SZasI6CxZPlYrifAH8
	fuT5/IJTX+4BFdQBPlibVgrE79Yr6JBen31RjfUwVru+ps69G3/ZeR7aKl+t4RHwLsnGWHsn3JV
	71yy8D1DALyJpw+OAayYCRoAtouUqdyT09V6PvL/r/CMvscqZrLoqxedfQbjylUPPoVpa8jXbM/
	q0+4aana41K9Cua9BREr3BIWUyOEFeEcSubxquWqfQ1uMDwut0g6u/ixkSIGR8XjUWAvopbK8Hw
	TZHd7fQ71kHB1JoSdP1vARqBb8NZuFJrQIPEHuIBbAWbCApfOVQf6XtFqvht0b/0X4rVLhVWifn
	LPso44j6VRTC1xw5OhPm2gmHFQHhTwl0J3qRVmO8xs1vBAIeShTuZqZUDozCtbY2cyujlIwf2tX
	gepUhbZqQrjurXuVQDWtDYXwkph9fKjwK7QVLeN6FhUS/lCRriTHroboMK2RByXYyx6S4KWjD46
	+bhJW9DGCyMt/uGSNh0PcYGwAgAGl0TyShZmr9GFDXzokuAlfjuiKRIEQLPjDaywo1/Ts8ujHyh
	rjzLUPFXv89VHZWTsAC6j79yvgFgGpdIeo/37eGfE59/VOA==
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr58561895e9.28.1797156287958;
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 21/22] arm64: dts: amlogic: t7: add the Mali GPU
Date: Sun, 13 Dec 2026 10:04:20 +0000
Message-ID: <20261213100421.907799-22-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

As on the G12B, the GPU is cache coherent. Without dma-coherent, it
reads stale data and its jobs fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 43c4a2f5ab94..89561a07616f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -242,6 +242,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -921,6 +950,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 
 		vpu_hdmi: display@ff000000 {
@@ -1135,6 +1191,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1

