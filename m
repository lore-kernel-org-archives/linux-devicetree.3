Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242593;
	b=mcP0XHbEgKLcPnLelAGnOYIhO2Q850QcS6k1kp9ZUZdoyXQpPb+gq2CdX0EXJ+Bi/ULJ
	 DSfpF/pSGQ/Z823ervrCOeusoLQ7ta1w97HA/B1sUBbnM+2sOeH+Z41bHOVkEAKNA7WRb
	 fXtNpM5/EblZCdftirDniwH/LqR98L8LbTLQAwlaz31KHPWLTGno/uxUpoaFp/u7fu2wx
	 K0+SZHxHU0hME9eoYSNf6RUjid/FSOapH/gcIEyLd2jF+q7kFvwB8TE7oWw9ggBt8E0p8
	 D5TKbCdOM13j0Fdez4GkqYeTUPJxRpEpIaDysLnEccjFJ4+G/5yoDwD+3CVAmMv032g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LwJR8SmWPzbQS6wnKWhljw9vroJMe6zMXjC6hnIcgfE=;
	b=xB5xeyNU0jjf8Mb58jmiGxu1VVJOb7W5jR4+9XYMkRIbn+0lKBNyzbF1NLEH92Ag0FD4
	 LKmr6IlzKYrf/CuFdEb15S1Q+Zy4MSh+5a9C10oOHIblr+ad82HirR0QkNl0Y07O30Z7X
	 QtBan9rq9Sgbsrq9lD10rC1Lskzska4lHWTunNxeaAsiDq6Lx0kRq+haw3TWcFfAlEZrk
	 ZjH4ALm8QColXrYEY8RUF8ZwUL49UzCtZVxasUyqIKm7p09PG9YLW9TiqVtlSE4Ur8iUj
	 yb+iQs2PPXwkfyaNOnMYhD5EeKCPaWm2i7r2iv1ZsJbPlQ/0Fg2HogNDJ+kSxs6YwWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urjSFs9B;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3020E606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3020E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urjSFs9B
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso4769574eec.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242592; x=1797847392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwJR8SmWPzbQS6wnKWhljw9vroJMe6zMXjC6hnIcgfE=;
        b=urjSFs9BN9siXRyzOiytOnZWHgobZgaWonc89SCOFJ93gZhJPhbbiyTcSb5COMKlS7
         lvQNBFnrUnfzIFE95mLOSzLBohD/OQjyA4TT/O3qzXXxapZ6suSBTJUNFANJUSUVnOg4
         rPG1MAR6W6xElLy38EWsjQPnMgkJ52eMEQyDYY2gsrA6uEYh1XZm6Stm1vLYfJKycpgw
         j1Lzd+UnCxMCTB2mnW+ydQZbzu9WNNAae/dNPrWSZIx/Ns/0uF97NeYPPHPijKSNWbxc
         +w1FFrx+Lx+9c3YNMT0I2kF+zd4C8kXL6ZI+e2kAInAOG2Z2Fo3kolAoxTHxWK/C39RX
         wGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242592; x=1797847392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LwJR8SmWPzbQS6wnKWhljw9vroJMe6zMXjC6hnIcgfE=;
        b=YCfeManZEOlgD//hvNTc/rGBBw0xRkksq2VCkHNIXQqqGvOIzXt7rPzZQJ8B8SIuB0
         ZdY3b6yC/VX0ZOberbF1peGigVed0OXCKTnmHMBWiljBlSkATls0Cr8e1TrSdudVmAvq
         bmxfR301nxpPYLfvmMIDlsoHZvVPECFdexMdR7T79fQ2af5odSqT0NHTiM9sGDHeb4gg
         OxoJV7cVmDDIrExA2fVrtOhwMesTCTLu4dh1RnC42FVrPxfk77PfBozrwr4MVky0ra9b
         5bxU82ibtFZVtJh4UMp3RZ54eB8KNcFStXKWUZI6fkHi4W7fmmut8SepRdUHfPdv1yMO
         TpuA==
X-Forwarded-Encrypted: i=1; AL+hErHQSeJ0ck04RKQS9UVHj1c0opt7UUbRGXHbmasjELU22wUHmnHwcxkBBSK1ilHO8jntalhyhAIOyX7z@vger.kernel.org
X-Gm-Message-State: AB4q+uGWx961UQaQrChwqfwLhc+m99t/w4HD2CpGMciOAF0nqW487sRQ
	jEya04Tj/97l0/hQPc62itzadYp3unEEDDu7WymACFt0W5vIicBkg2Fl
X-Gm-Gg: AZFdTZfBt05Usx/sQ2cI8Ho2EsLsr3lXMnIpgA+78JdQ+mdWvzwsVU5Lj2rKrj4HILU
	r8CWSdEEzjxFeGKWDIQSxqnyUCxyipFFU3Y7idavMkdUjGNyv+Yg5eH3e3nDzpj/YCAiGED6vE1
	6yAFcV7hONO0LIWUCwnuXbLnqPXOOGG+o2ulhkpupokIXaPmU9I7AAtL33EirhWFkxMdd1FQiIX
	rymuveuJXN4/l8tuUSVQhp2vLhZb4GqVNrl5JCbBKZOPOZ3nWpi728E3wFvyqS+Nx1fZp+dcPrF
	wjTEouHPkxE+iXyZvO55LL3jKSH/LkH1Ol+F+cfHejssw0YClvZXRpB1iJ+C9zWCbsN//5/aM9c
	0GGFlzT9TM/P2XXQcdPZW3E2WhLCrA2EOheA5VXLuabM1zWn0hxAA+yIF1UKKtOkExw94NhJoGA
	rSj+SAT2rlHrXgDKzo/c91TTjj+LXBMFXMcKkrq/18NxlsS4jVSm/3vNBBuhOrcCUgarVgjNaZx
	Qf1JM4svU2eyF+dTTiwIf1nP/r3BA9Z/Od3Hi/rSBwq2fij69OyYA/xI9vkyDcn/QEZUGXox1w6
	K3V6qam5m2OedLs8AVTtsAL0iiqPfvY3tgyi7ql/DZWvkfgfQBpOq1Pco8/LXh2pNhpZiJ22dwI
	bvfIQ
X-Received: by 2002:a05:7300:2215:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389fc991ccbmr7361758eec.39.1797242592181;
        Mon, 14 Dec 2026 02:03:12 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:03:11 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>,
	KancyJoe <kancy2333@outlook.com>
Subject: [PATCH RESEND v3 5/6] arm64: dts: qcom: sm8250-hdk: Add support of QCA6390
Date: Mon, 14 Dec 2026 18:02:24 +0800
Message-ID: <20261214100225.2115624-6-dc_redstone@outlook.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214100225.2115624-1-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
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

The sm8250-hdk has a built-in QCA6390 WiFi/BT module
which hasn't been added in the dts file.

Enable the UART port of BT, add the bluetooth node.
Add the QCA6390 PMU node.
Add the wifi node of pcieport0.
Add the missing regulator node of PM8009 which is used by QCA6390.
Add the pinctrl of QCA6390 enable pins.

Co-developed-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 121 +++++++++++++++++++++++-
 1 file changed, 120 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index fe89af067..f25447f1d 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -48,6 +48,67 @@ lt9611_1v2: lt9611-vdd12-regulator {
 		regulator-max-microvolt = <1200000>;
 	};
 
+	qca6390-pmu {
+		compatible = "qcom,qca6390-pmu";
+
+		pinctrl-names = "default";
+		pinctrl-0 = <&qca6390_pins>;
+
+		vddaon-supply = <&vreg_s6a_0p95>;
+		vddpmu-supply = <&vreg_s2f_0p95>;
+		vddrfa0p95-supply = <&vreg_s2f_0p95>;
+		vddrfa1p3-supply = <&vreg_s8c_1p3>;
+		vddrfa1p9-supply = <&vreg_s5a_1p9>;
+		vddpcie1p3-supply = <&vreg_s8c_1p3>;
+		vddpcie1p9-supply = <&vreg_s5a_1p9>;
+		vddio-supply = <&vreg_s4a_1p8>;
+
+		wlan-enable-gpios = <&tlmm 20 GPIO_ACTIVE_HIGH>;
+		bt-enable-gpios = <&tlmm 21 GPIO_ACTIVE_HIGH>;
+
+		regulators {
+			vreg_pmu_rfa_cmn: ldo0 {
+				regulator-name = "vreg_pmu_rfa_cmn";
+			};
+
+			vreg_pmu_aon_0p59: ldo1 {
+				regulator-name = "vreg_pmu_aon_0p59";
+			};
+
+			vreg_pmu_wlcx_0p8: ldo2 {
+				regulator-name = "vreg_pmu_wlcx_0p8";
+			};
+
+			vreg_pmu_wlmx_0p85: ldo3 {
+				regulator-name = "vreg_pmu_wlmx_0p85";
+			};
+
+			vreg_pmu_btcmx_0p85: ldo4 {
+				regulator-name = "vreg_pmu_btcmx_0p85";
+			};
+
+			vreg_pmu_rfa_0p8: ldo5 {
+				regulator-name = "vreg_pmu_rfa_0p8";
+			};
+
+			vreg_pmu_rfa_1p2: ldo6 {
+				regulator-name = "vreg_pmu_rfa_1p2";
+			};
+
+			vreg_pmu_rfa_1p7: ldo7 {
+				regulator-name = "vreg_pmu_rfa_1p7";
+			};
+
+			vreg_pmu_pcie_0p9: ldo8 {
+				regulator-name = "vreg_pmu_pcie_0p9";
+			};
+
+			vreg_pmu_pcie_1p8: ldo9 {
+				regulator-name = "vreg_pmu_pcie_1p8";
+			};
+		};
+	};
+
 	vph_pwr: vph-pwr-regulator {
 		compatible = "regulator-fixed";
 		regulator-name = "vph_pwr";
@@ -346,7 +407,6 @@ vreg_l11c_3p3: ldo11 {
 
 	regulators-2 {
 		compatible = "qcom,pm8009-rpmh-regulators";
-		qcom,pmic-id = "f";
 
 		vdd-s1-supply = <&vph_pwr>;
 		vdd-s2-supply = <&vreg_bob>;
@@ -354,6 +414,15 @@ regulators-2 {
 		vdd-l5-l6-supply = <&vreg_bob>;
 		vdd-l7-supply = <&vreg_s4a_1p8>;
 
+		qcom,pmic-id = "f";
+
+		vreg_s2f_0p95: smps2 {
+			regulator-name = "vreg_s2f_0p95";
+			regulator-min-microvolt = <900000>;
+			regulator-max-microvolt = <952000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_AUTO>;
+		};
+
 		vreg_l1f_cam_dvdd1_1p1: ldo1 {
 			regulator-name = "vreg_l1f_cam_dvdd1_1p1";
 			regulator-min-microvolt = <1104000>;
@@ -519,6 +588,23 @@ &pcie0_phy {
 	status = "okay";
 };
 
+&pcieport0 {
+	wifi@0 {
+		compatible = "pci17cb,1101";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
+		vddaon-supply = <&vreg_pmu_aon_0p59>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p7-supply = <&vreg_pmu_rfa_1p7>;
+		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
+		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+	};
+};
+
 &pcie2 {
 	vddpe-3v3-supply = <&vreg_3p3>;
 
@@ -650,6 +736,24 @@ rst-pins {
 		};
 	};
 
+	qca6390_pins: qca6390-default-state {
+		wlan-enable-pins {
+			pins = "gpio20";
+			function = "gpio";
+			drive-strength = <16>;
+			bias-pull-up;
+			output-low;
+		};
+
+		bt-enable-pins {
+			pins = "gpio21";
+			function = "gpio";
+			drive-strength = <16>;
+			bias-pull-up;
+			output-low;
+		};
+	};
+
 	sd_ufs_cd_pins: sd-ufs-cd-default-state {
 		pins = "gpio77";
 		function = "gpio";
@@ -677,6 +781,21 @@ clk-pins {
 	};
 };
 
+&uart6 {
+	status = "okay";
+
+	bluetooth {
+		compatible = "qcom,qca6390-bt";
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
+		vddaon-supply = <&vreg_pmu_aon_0p59>;
+		vddbtcmx-supply = <&vreg_pmu_btcmx_0p85>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p7-supply = <&vreg_pmu_rfa_1p7>;
+	};
+};
+
 &uart12 {
 	status = "okay";
 };
-- 
2.47.3

