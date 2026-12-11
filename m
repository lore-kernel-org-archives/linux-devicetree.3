Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986798;
	b=hZLdjKDlFiYqlJaRhD4d1vKzOpgrKvgiujYuGMu2M+mn3yspSovwdpHqCwZdH3kzWLR4
	 77VEo26O7K7JIe08YX21CGj20Ur3oeCfQEDELvgtYHBLW5IC5soCEkNpHSPyUVv9CgDJ1
	 3hqQ9QYuUI6nijhT99AXvAV2XjLeoFyVn8PFVUx/q/R7Ms5L3pb36WOYN6o3UKu0dQXOb
	 GdJH9imUYykw3HrQb4bP2AuEARlI+UXFButCixun1KP+jtO/uEwr3CsTTtuSB4AC4qYMP
	 bNqOvKTwouRYgQzIqQhld9REn5VO9Dtcm5ZyOA9DGDHrDbiQonVar0Vaw//Q2bgqmRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986798;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=7DBjfa0TWngdkuy6UWRFr6NtPkz2/slRiHtTkpTdVRs=;
	b=M1v5H2Rn7ihWx4A1KKNXeBdfZPBCBZLoEbh6XNH/oszXJroYf8oBaDKjYGIAwZobNGhV
	 W1J2smzcTpAw9ybGJyXFbSC318V3qCDm6WQpahl/RF6mOMxs4yC+QN+5o+mSgIfJgDSst
	 y5DVmVcKxvmPC0hYSOcrpKKAukRHrqEmDEkq5Bqw6QM+z9eFygkNRND9+a/2/SUZgbC7W
	 p0+sbiFrxSTwpU8qqwwuRwgZKK3JO+F5t2qQZP+QcCs9aBR/Hh2s6bvI9C5/8bgv5mz1d
	 xq3LdLlrqyntEm90ihTGof81nexYnJZgfrJJJGzr8N8AAI4Kl2ugkQVXzwCZ87175IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EEC606A33C;
	Fri, 11 Dec 2026 10:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EEC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796986776t8d0d9cef
X-QQ-Originating-IP: u3k4VBVoljF3HQzggEyzlBsGrQF4ymFbLlTQwfyyq0s=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 18:59:34 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12191988802654421212
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 18:59:19 +0800
Subject: [PATCH 3/3] arm64: dts: qcom: milos: Add the USB3/DP combo PHY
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
Message-Id: <20261211-milos-combo-phy-v1-3-a3676a0fb109@radxa.com>
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
In-Reply-To: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4623; i=sophon@radxa.com;
 h=from:subject:message-id; bh=Pnq4+6wqJcwKphVcdSiwxgaY3WCPb7Zerog7BJRoS/Q=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnS13s5L53fYJfrZiHK/y0vXuX28ajuVUnlzUnfAmS33
 UplUm3uKGVhEONikBVTZFGIZ5jLXpl77alYqR7MHFYmkCEMXJwCMJFZ2xj+u2czzlp56rTIJ0ZT
 q8vtNorbzxzYOlPXKKHg30fj/derlRj+mUhbCW71UfvppODwLjXEbN9W7f0iDkfEzt77n7c5o5S
 bBQA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OC0Q7tWN8iCRFUKQpx4FzZi+msjfvSa8+ylsiQjuVDix8c63jSBbGev9
	YI5E+7ImanVbX/K5Bad0MYik1LyiSwgAopg29C/sRj0XZeEIfRBHeXi7vEAZY24c51s5CRX
	irEkIQ/IOXEu9VPwFwlFQLfB/huLh4w3i2W/tfFFCSkP0n2teVwzKzs8eUu9OMXakY0Hoj4
	cfVVLhXOBPBADrg0DAgdu/jsMbDPyEo0dTdd60y31QcWzrI3lThJez4eQNHjnsk5SlR2Rvk
	aNtxm1rVsYuqV8yrYl5G3/J9YhutTg8a6zDqmSPk/kz+weFg77w6nhtwuDTmY7YDKsOtZgD
	ygkF84fJSEn2E0B9cKTzfMhYpVaJev6CnIyCzvGtrmjJfmPZ8gjtnCvP/bI/tKKZsSNGVMi
	dV5Xpnw5uUjCUqaMDP4sI8t/PyaMNCLEQyfOKqamcN+rV+dGpepvnhX4t2f3Yq4CCYwN+Vx
	53CIvNmopxPMib1pHW9vwKiG303B0HjE0vJB5UOS0+eG3sWNprMprdCjdSDvTTjmWjDg+SE
	yp8G7mqbhrl58PwykCZQFcF8DOuo2c+Ro74dor94oUuhy1p5XybT9D9PuNOo4V05O2PbmKh
	E6ZaBE0LA9eNZx3IiZzbcOIQ2Xn7ps5lnJxh9yfAXAzo14eoIi7WqZunIw6kcRvl1tQ+nas
	8GdiTe87BrUfrvVgXaDpzB1r97vcMezwawF6Tz+Umht/SrJHYxJ8ZCsMX1p8bjciaXP98Ra
	RlZjMlrRBAcjvRbM7BDaUjbzvhlthdh8DIGVGjR6a3Z01QAYXKWV19ZMe5DzM0oEUW7dbxX
	g0KH1ffM0ks7261HPbQ5PvjPmanAguZeAk8G2e4UeDICNQQSzutOmVS/eEkMChpDy8+2QKY
	FausvWwVxWYI/ciXb0KAiRDHISIQ1Ur9SmINhVOSRrvrJ5+ifYjX4SZXIh+xQnYrwgmPmJu
	oq8d4CFKZsT3YEvKObKcCmEdewVJVCFS3ZX3MQVc5iZU+GfC3xH+0Xp1TawHNOyVuc/dAdw
	zYO50m84WyGjwSH5HFa1PkCaHeR/cbHYX3uotrEFShajupHMACu4wcrxmP2b9RmWS9Wb5cC
	w==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Describe the QMP USB3/DP combo PHY on Milos, including its clocks, resets
and power domain. Connect its PIPE clock output to GCC and provide graph
endpoints for the connector, USB and DisplayPort controllers.

Add the USB3 PHY to the USB controller and connect their SuperSpeed graph
endpoints. Leave the combo PHY disabled for boards to provide supplies and
external port routing.

Override the PHY list on the Fairphone 6 and Nothing Phone (3a) to retain
their USB2-only configuration without depending on the disabled combo PHY.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts   |  2 +
 .../boot/dts/qcom/milos-nothing-asteroids.dts      |  2 +
 arch/arm64/boot/dts/qcom/milos.dtsi                | 68 +++++++++++++++++++++-
 3 files changed, 69 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts b/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts
index 0799645a4380..fe699bbe68e7 100644
--- a/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts
+++ b/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts
@@ -1148,6 +1148,8 @@ &usb_1 {
 	dr_mode = "otg";
 
 	/* USB 2.0 only, HW does not support USB 3.x */
+	phys = <&usb_1_hsphy>;
+	phy-names = "usb2-phy";
 	qcom,select-utmi-as-pipe-clk;
 
 	status = "okay";
diff --git a/arch/arm64/boot/dts/qcom/milos-nothing-asteroids.dts b/arch/arm64/boot/dts/qcom/milos-nothing-asteroids.dts
index 1ffd0aedfa0a..7e13c7143ca4 100644
--- a/arch/arm64/boot/dts/qcom/milos-nothing-asteroids.dts
+++ b/arch/arm64/boot/dts/qcom/milos-nothing-asteroids.dts
@@ -1210,6 +1210,8 @@ &ufs_mem_phy {
 
 &usb_1 {
 	/* USB 2.0 only, HW does not support USB 3.x */
+	phys = <&usb_1_hsphy>;
+	phy-names = "usb2-phy";
 	qcom,select-utmi-as-pipe-clk;
 
 	status = "okay";
diff --git a/arch/arm64/boot/dts/qcom/milos.dtsi b/arch/arm64/boot/dts/qcom/milos.dtsi
index 216254b51903..a563f7ca0ddb 100644
--- a/arch/arm64/boot/dts/qcom/milos.dtsi
+++ b/arch/arm64/boot/dts/qcom/milos.dtsi
@@ -20,6 +20,7 @@
 #include <dt-bindings/interconnect/qcom,osm-l3.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/mailbox/qcom-ipcc.h>
+#include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
 #include <dt-bindings/soc/qcom,gpr.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
@@ -1136,7 +1137,7 @@ gcc: clock-controller@100000 {
 				 <&ufs_mem_phy 0>,
 				 <&ufs_mem_phy 1>,
 				 <&ufs_mem_phy 2>,
-				 <0>; /* usb3_phy_wrapper_gcc_usb30_pipe_clk */
+				 <&usb_dp_qmpphy QMP_USB43DP_USB3_PIPE_CLK>;
 
 			power-domains = <&rpmhpd RPMHPD_CX>;
 
@@ -2319,6 +2320,58 @@ usb_1_hsphy: phy@88e3000 {
 			status = "disabled";
 		};
 
+		usb_dp_qmpphy: phy@88e8000 {
+			compatible = "qcom,milos-qmp-usb3-dp-phy";
+			reg = <0x0 0x088e8000 0x0 0x3000>;
+
+			clocks = <&gcc GCC_USB3_PRIM_PHY_AUX_CLK>,
+				 <&rpmhcc RPMH_CXO_CLK>,
+				 <&gcc GCC_USB3_PRIM_PHY_COM_AUX_CLK>,
+				 <&gcc GCC_USB3_PRIM_PHY_PIPE_CLK>;
+			clock-names = "aux", "ref", "com_aux", "usb3_pipe";
+
+			power-domains = <&gcc USB3_PHY_GDSC>;
+
+			resets = <&gcc GCC_USB3_PHY_PRIM_BCR>,
+				 <&gcc GCC_USB3_DP_PHY_PRIM_BCR>;
+			reset-names = "phy", "common";
+
+			#clock-cells = <1>;
+			#phy-cells = <1>;
+
+			mode-switch;
+			orientation-switch;
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					usb_dp_qmpphy_out: endpoint {
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					usb_dp_qmpphy_usb_ss_in: endpoint {
+						remote-endpoint = <&usb_1_dwc3_ss>;
+					};
+				};
+
+				port@2 {
+					reg = <2>;
+
+					usb_dp_qmpphy_dp_in: endpoint {
+					};
+				};
+			};
+		};
+
 		remoteproc_wpss: remoteproc@8a00000 {
 			compatible = "qcom,milos-wpss-pas";
 			reg = <0x0 0x08a00000 0x0 0x10000>;
@@ -2409,8 +2462,9 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 					 &cnoc_cfg SLAVE_USB3_0 QCOM_ICC_TAG_ACTIVE_ONLY>;
 			interconnect-names = "usb-ddr", "apps-usb";
 
-			phys = <&usb_1_hsphy>;
-			phy-names = "usb2-phy";
+			phys = <&usb_1_hsphy>,
+			       <&usb_dp_qmpphy QMP_USB43DP_USB3_PHY>;
+			phy-names = "usb2-phy", "usb3-phy";
 
 			snps,dis-u1-entry-quirk;
 			snps,dis-u2-entry-quirk;
@@ -2437,6 +2491,14 @@ port@0 {
 					usb_1_dwc3_hs: endpoint {
 					};
 				};
+
+				port@1 {
+					reg = <1>;
+
+					usb_1_dwc3_ss: endpoint {
+						remote-endpoint = <&usb_dp_qmpphy_usb_ss_in>;
+					};
+				};
 			};
 		};
 

-- 
2.56.1

