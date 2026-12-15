Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329424;
	b=KDlEs7yxPgIrq1wDbb1y89cZ60iFh5iUuQgQPUtkdxpe7cGTUNh3rwhL3zlgb+r4fSVQ
	 DbR/lrL72Y50p79kgukqSn4MQL15NaFVEmAQslOdE6dF6F46J0v7ozgZQcqYUPe0rcA0K
	 WmctnFud+2IAz9ToDXc1/VvpWmvE2f6OZnj53f9Q/uLuEfW4KRbnHDHVgCfYfTRvNLjJr
	 Exoe6bEUjNRlI/Zv8QQ56QxyskWu4F//5xHdVgxyElrrZrGnKptMGAZuiHc1qvr0fr/mQ
	 iudCI9C8hdMujq74afiVJSHhVyvEPeOIt6mdoSe7VGMShCbVYUfJHwFIEhaPgXrDARA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329424;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OJhNwLrb5owlo6EZcHFanC3pX9xb94edVjGiFzoHrYo=;
	b=hlRwQ4p/ZjNeDARA6GXjkvdWo+tGA277DV1OURKtNnerKYLQ9SQUQlpEhBggFL6vYW9+
	 JMvyqgOoW298lMuM1iKocABPQ1otZlQ9XanKetalbBq9C8ktQBy5uvta1qr/xOQfh+UZt
	 kXiUa0sPLoeEudNjdyV9lEzAXBrfwk2cSKw61gRU0XcI3ItwKMRU4vgWKuViPg4ffLlTL
	 RR3kF2tj2NhAxmdy2vJVOGJB79iFokGFjVB2WtZi9goZNku5jVC7H820uVMvpGfdE9EPf
	 2jDOGCWoc4QQQKO8RWo8iACGFxepuyhoKzpxK6cUQhVTcbisuxLDgvbBzoJO09H2rqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYSGDYoZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B36606A31D;
	Tue, 15 Dec 2026 10:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYSGDYoZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797329423;
	b=bjckF4OsUyJpL4H5Ngl5lCQ2sBfzV29YKGwpq1L5P1t77ItIZEZtXE7KzxB7wqHyH4W9
	 KCt/GrZsqUE6jHIm4szAUZ3d386ogtWfZbWz+26sR3+oJibKlkVNRxv5il68aqRaUWAUB
	 lryWT9wuu/Oiswz61W2XJpl8I87qB4qv1y3pvWOZWafk+//qAngcvB9pimfneTekLd4CI
	 Y3xUlNt/rSroTnredPcPOX086Ad7W0AZY0CJImDxLqox+G+73xr8pklsgGuuiddnB5SXp
	 bT+YhEwcB9fEBsk0gFPkq3MJ7tOqHL5rsak0pCaxWIeF1Rweu/uX5Yw62L2GOEJjLOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797329423;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OJhNwLrb5owlo6EZcHFanC3pX9xb94edVjGiFzoHrYo=;
	b=PskJyuFadvHSTMueyQBcTijL7avKlv3b58VdoHDfqzI4znQiXn5WU8ClG/YtaufKT0/2
	 nevu1OYeI4LOxWs+KMSzE8DqJ6Bxe1R8txdb83v8djjVFXOQ/DUNq5Dim3zibawCISdzi
	 NRFG+DgwmxTfHEjqcg2LLx02uhPs8+KYqQM+NltBM6xqtmrGNf5CBxSLWEDYJyU0u1L2H
	 4O1qs7zD4WXx6uOA+IdPHO+B3oWTTmnkzOd23pAYkIq9sC7OnoCALT8ldNwHH8r/4yWh0
	 LMzOz+XS4RIWVhpTu7OuG+ZHhYgXPVPeuYpDBCs1gyjpGgY0fQsDdd5eYeBvBXELwEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 736971F00936;
	Tue, 15 Dec 2026 10:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329423;
	bh=OJhNwLrb5owlo6EZcHFanC3pX9xb94edVjGiFzoHrYo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BYSGDYoZXnpOH4J8gupDuMc58ibHMvFmy9HtXZoKflIxlKeEInHvn6xNkTR+MFZsg
	 9dEsBBY83vRIMrPSrCz5MFco94nvMvmASM84r1Y4Nd286XlYPi1+jlLgrDeeFSHgl1
	 +QD5/6uTVBsf/iEGqUzNT/2S9V37fcypzvuNp9X0lwmpb0Sd0VmgiOhv5aD1TTuUG1
	 brSMN0+rQ+0C60y7VjgsnireZgt4zf7Oz/dF91gYE9vlXj7plLbXDX+ewSSfvbOtB+
	 9jJwG+HUvwMNJPlhPBqHeAKKLPAlAkXtdQfXXnk7jqGxa9C8HAbcx3RjgRD5vAHbXH
	 UU3GVP9gPvoaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1CBE5409F;
	Tue, 15 Dec 2026 10:10:21 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 11:10:21 +0100
Subject: [PATCH v2] arm64: dts: qcom: msm8937: add interconnect nodes and
 wire consumers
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
Message-Id: <20261215-msm8937-interconnect-v2-1-42faed6566be@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6CMBBFr0K6dggtWMSV9zAsaDtITWjJtDYaw
 t2leACX78+fl7+ygGQxsGuxMsJkg/VuB3EqmJ4G90CwZmcmKiG54A3MYb50dQvWRSTtnUMdoTo
 3qpGtNLWs2P66EI72fWjv/Y/DSz33anblhhoCgqLB6SlHqS0bIN1CzvN9siF6+hy7Es+ePxMSB
 w7GGBxFVytZ8dtCPnpXzsj6bdu+NZkzZ+oAAAA=
X-Change-ID: 20261214-msm8937-interconnect-054b4676d360
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329420; l=9455;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=i7sR92RazyP1ePkzxI0gGHI6nLl3y2v4G8YelyDbKzw=;
 b=1dWkMo4gyR3N4QxtECtFfABbw/W1bJ7tcSarwo/XQwXD3P/zFHD3u78tRP5ZWn1GDEEXXIErM
 VG5xi9rsykEBMwWbaYxvfICxPHRIf5i6lWM0BOAZdZPTa6bhEHEFDg5
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the MSM8937 BIMC, PCNOC, and SNOC (including snoc_mm) interconnect
provider nodes with #interconnect-cells = <2> and RPM tag support, and
wire the interconnect paths for CPU0-7, MDSS, GPU, SDHC1/2, and the
BLSP1/2 UART, I2C, and SPI controllers.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Changes in v2:
- Addressed Konrad Dybcio's review feedback:
  - Include <dt-bindings/interconnect/qcom,rpm-icc.h> and switch
    #interconnect-cells from <1> to <2> on bimc, pcnoc, snoc, and
    snoc_mm, adding RPM_ALWAYS_TAG / RPM_ACTIVE_TAG to all paths.
  - Wire remaining SoC consumers: cpu0-cpu7, gpu, sdhc_1, sdhc_2,
    blsp1_uart2, blsp1_i2c2-4, blsp1_spi3, blsp2_i2c1, and blsp2_spi2.
- Addressed Sashiko review fixes:
  - Trim bimc, pcnoc, and snoc reg sizes to match msm8937.c max_register
    (0x5a000, 0x13080, and 0x16080).
  - Move interconnects and interconnect-names from mdp to mdss and add
    the missing cpu-cfg path.
  - Add the cpu-cfg path (MAS_APPS_PROC -> SLV_GPU_CFG) on gpu.
- Link to v1: https://patch.msgid.link/20261214-msm8937-interconnect-v1-1-dddef293b601@proton.me

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 77 +++++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..752b33193 100644
--- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
@@ -6,6 +6,8 @@
 #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
 #include <dt-bindings/clock/qcom,gcc-msm8917.h>
 #include <dt-bindings/clock/qcom,rpmcc.h>
+#include <dt-bindings/interconnect/qcom,msm8937.h>
+#include <dt-bindings/interconnect/qcom,rpm-icc.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/thermal/thermal.h>
@@ -38,6 +40,8 @@ cpu0: cpu@0 {
 			device_type = "cpu";
 			enable-method = "psci";
 			operating-points-v2 = <&cpu_opp_table_c0>;
+			interconnects = <&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &bimc SLV_EBI RPM_ACTIVE_TAG>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 
@@ -55,6 +59,8 @@ cpu1: cpu@1 {
 			device_type = "cpu";
 			enable-method = "psci";
 			operating-points-v2 = <&cpu_opp_table_c0>;
+			interconnects = <&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &bimc SLV_EBI RPM_ACTIVE_TAG>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 		};
@@ -65,6 +71,8 @@ cpu2: cpu@2 {
 			device_type = "cpu";
 			enable-method = "psci";
 			operating-points-v2 = <&cpu_opp_table_c0>;
+			interconnects = <&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &bimc SLV_EBI RPM_ACTIVE_TAG>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 		};
@@ -75,6 +83,8 @@ cpu3: cpu@3 {
 			device_type = "cpu";
 			enable-method = "psci";
 			operating-points-v2 = <&cpu_opp_table_c0>;
+			interconnects = <&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &bimc SLV_EBI RPM_ACTIVE_TAG>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 		};
@@ -86,6 +96,8 @@ cpu4: cpu@100 {
 			next-level-cache = <&l2_1>;
 			enable-method = "psci";
 			operating-points-v2 = <&cpu_opp_table_c1>;
+			interconnects = <&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &bimc SLV_EBI RPM_ACTIVE_TAG>;
 			#cooling-cells = <2>;
 
 			l2_1: l2-cache {
@@ -103,6 +115,8 @@ cpu5: cpu@101 {
 			next-level-cache = <&l2_1>;
 			enable-method = "psci";
 			operating-points-v2 = <&cpu_opp_table_c1>;
+			interconnects = <&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &bimc SLV_EBI RPM_ACTIVE_TAG>;
 			#cooling-cells = <2>;
 		};
 
@@ -113,6 +127,8 @@ cpu6: cpu@102 {
 			next-level-cache = <&l2_1>;
 			enable-method = "psci";
 			operating-points-v2 = <&cpu_opp_table_c1>;
+			interconnects = <&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &bimc SLV_EBI RPM_ACTIVE_TAG>;
 			#cooling-cells = <2>;
 		};
 
@@ -123,6 +139,8 @@ cpu7: cpu@103 {
 			next-level-cache = <&l2_1>;
 			enable-method = "psci";
 			operating-points-v2 = <&cpu_opp_table_c1>;
+			interconnects = <&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &bimc SLV_EBI RPM_ACTIVE_TAG>;
 			#cooling-cells = <2>;
 		};
 
@@ -659,6 +677,12 @@ rng@e3000 {
 			clock-names = "core";
 		};
 
+		bimc: interconnect@400000 {
+			compatible = "qcom,msm8937-bimc";
+			reg = <0x00400000 0x5a000>;
+			#interconnect-cells = <2>;
+		};
+
 		tsens: thermal-sensor@4a9000 {
 			compatible = "qcom,msm8937-tsens", "qcom,tsens-v1";
 			reg = <0x004a9000 0x1000>,
@@ -700,6 +724,23 @@ restart@4ab000 {
 			reg = <0x004ab000 0x4>;
 		};
 
+		pcnoc: interconnect@500000 {
+			compatible = "qcom,msm8937-pcnoc";
+			reg = <0x00500000 0x13080>;
+			#interconnect-cells = <2>;
+		};
+
+		snoc: interconnect@580000 {
+			compatible = "qcom,msm8937-snoc";
+			reg = <0x00580000 0x16080>;
+			#interconnect-cells = <2>;
+
+			snoc_mm: interconnect-snoc {
+				compatible = "qcom,msm8937-snoc-mm";
+				#interconnect-cells = <2>;
+			};
+		};
+
 		tlmm: pinctrl@1000000 {
 			compatible = "qcom,msm8917-pinctrl";
 			reg = <0x01000000 0x300000>;
@@ -1046,6 +1087,12 @@ mdss: display-subsystem@1a00000 {
 				      "vsync";
 			resets = <&gcc GCC_MDSS_BCR>;
 			interrupts = <GIC_SPI 72 IRQ_TYPE_LEVEL_HIGH>;
+			interconnects = <&snoc_mm MAS_MDP RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>,
+					<&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &pcnoc SLV_DISP_SS_CFG RPM_ACTIVE_TAG>;
+			interconnect-names = "mdp0-mem",
+					     "cpu-cfg";
 
 			interrupt-controller;
 			#interrupt-cells = <1>;
@@ -1292,6 +1339,10 @@ gpu: gpu@1c00000 {
 				      "alwayson";
 			operating-points-v2 = <&gpu_opp_table>;
 			power-domains = <&gcc OXILI_GX_GDSC>;
+			interconnects = <&bimc MAS_OXILI RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>,
+					<&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &pcnoc SLV_GPU_CFG RPM_ACTIVE_TAG>;
 
 			iommus = <&adreno_smmu 0>;
 
@@ -1458,6 +1509,12 @@ sdhc_1: mmc@7824900 {
 			pinctrl-names = "default",
 					"sleep";
 			power-domains = <&rpmpd RPMPD_VDDCX>;
+			interconnects = <&pcnoc MAS_SDCC_1 RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>,
+					<&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &pcnoc SLV_SDCC_1 RPM_ACTIVE_TAG>;
+			interconnect-names = "sdhc-ddr",
+					     "cpu-sdhc";
 			mmc-hs200-1_8v;
 			mmc-hs400-1_8v;
 			mmc-ddr-1_8v;
@@ -1488,6 +1545,12 @@ sdhc_2: mmc@7864900 {
 			pinctrl-names = "default",
 					"sleep";
 			power-domains = <&rpmpd RPMPD_VDDCX>;
+			interconnects = <&pcnoc MAS_SDCC_2 RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>,
+					<&bimc MAS_APPS_PROC RPM_ACTIVE_TAG
+					 &pcnoc SLV_SDCC_2 RPM_ACTIVE_TAG>;
+			interconnect-names = "sdhc-ddr",
+					     "cpu-sdhc";
 			bus-width = <4>;
 			status = "disabled";
 		};
@@ -1521,6 +1584,8 @@ blsp1_uart2: serial@78b0000 {
 			pinctrl-1 = <&blsp1_uart2_sleep>;
 			pinctrl-names = "default",
 					"sleep";
+			interconnects = <&pcnoc MAS_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>;
 			status = "disabled";
 		};
 
@@ -1539,6 +1604,8 @@ blsp1_i2c2: i2c@78b6000 {
 			pinctrl-1 = <&blsp1_i2c2_sleep>;
 			pinctrl-names = "default",
 					"sleep";
+			interconnects = <&pcnoc MAS_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>;
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -1560,6 +1627,8 @@ blsp1_i2c3: i2c@78b7000 {
 			pinctrl-1 = <&blsp1_i2c3_sleep>;
 			pinctrl-names = "default",
 					"sleep";
+			interconnects = <&pcnoc MAS_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>;
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -1581,6 +1650,8 @@ blsp1_spi3: spi@78b7000 {
 			pinctrl-1 = <&blsp1_spi3_sleep>;
 			pinctrl-names = "default",
 					"sleep";
+			interconnects = <&pcnoc MAS_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>;
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -1602,6 +1673,8 @@ blsp1_i2c4: i2c@78b8000 {
 			pinctrl-1 = <&blsp1_i2c4_sleep>;
 			pinctrl-names = "default",
 					"sleep";
+			interconnects = <&pcnoc MAS_BLSP_1 RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>;
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -1636,6 +1709,8 @@ blsp2_i2c1: i2c@7af5000 {
 			pinctrl-1 = <&blsp2_i2c1_sleep>;
 			pinctrl-names = "default",
 					"sleep";
+			interconnects = <&pcnoc MAS_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>;
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";
@@ -1657,6 +1732,8 @@ blsp2_spi2: spi@7af6000 {
 			pinctrl-1 = <&blsp2_spi2_sleep>;
 			pinctrl-names = "default",
 					"sleep";
+			interconnects = <&pcnoc MAS_BLSP_2 RPM_ALWAYS_TAG
+					 &bimc SLV_EBI RPM_ALWAYS_TAG>;
 			#address-cells = <1>;
 			#size-cells = <0>;
 			status = "disabled";

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261214-msm8937-interconnect-054b4676d360

Best regards,
--  
Devon Openheim <devopenm@proton.me>


