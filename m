Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654307;
	b=fT9pF5x1zFkJH+tBrquVPQbRGwjjs+K7psIORnphAv4Q5JWiDyh+tbLSir28VAYFsKCS
	 3FZwiXfvjenILjMR7+jplpKfwqrDRIEavVotWRhPrQpUpLr03HThyZXagPrhk5fVtUfaa
	 ettzmvN24huTNhO3XUDaNEn6hltakbAvBoTj8m773QxtPW+RzbtSYop4zMsLlXNtmFkj1
	 yMI387AKPS3FwSYMmH9LAe7273+vkozdIlxSd9FqhkAkG9oU4QSX9mw0nD3EWvfqLhgGt
	 vFfOr8QD+acR5CoIj4qR3mjJb/PQe/Gy/R3NS4IjHiyEAy2fAgy85VKuL/5mg69xWQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654307;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mUyxDZle3/X7qIceFZjr2r999lCcbVuS+tkuQYTwrp4=;
	b=ilcnydOlNLjWLWmh9Heq8oCYhny1eOZqyRz3taBSah/RZFitHxHpdnSxt2YrzXa1nXfk
	 Y4UQYw2VybgaXXKgDNTLmT4CixbJMOTHehjDElotmoDZwkGed26LnHdEVWD/QSNetRj71
	 vcqifNhTkywG8jZIeSA/6HxdevOaZfWmVe5TrdnSO4HPhbYs2lRI6P+049y3h2BHV67iL
	 IzKxj0qTRemzkhYy3Bjj7LiyTCvAJFKQd2WX7Xt1IRZII7I9BLB7N8zI2B2u0w6k8hR24
	 LOp7er48G4mqpA1gfM5ySpAw0sHRymQ7HvArJ2+33JOFYyyg7fO37RpafiNoSaKn2yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJrorCAK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD627606A336;
	Mon,  7 Dec 2026 14:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJrorCAK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796654307;
	b=HDurIrQ9kI+fFxVIX0jpUN+ePNr6vBFL0zgxS8tqandraKsRU4VkPE095VPfR+2WKmX4
	 dI3rhy1osA6C0qFPM8pwOQ4vm3Revq5D/zfktq1F2HpOhlM7Q2npNDi2G6ConDeaCib8v
	 k0lctCKLgDK453Wxd9UJP59jOuMC4ZKTpgeROlEPnlTz0Os/hEUPIWTr751ivn/DRf0QM
	 u38qX8YJqVJWmU4UQZAvQuHk17D2u/ULN2O5/B6H4Q5PQb1i80+m++b7K3NNyBZkvrCyS
	 RmFqbmYRdFsY05uMpwzhADr4R0m65dDqHo7sdAhj5KLNtDuMVWIMRfbDQheZCEKOJ6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796654307;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mUyxDZle3/X7qIceFZjr2r999lCcbVuS+tkuQYTwrp4=;
	b=n80GvUbH+qAfKqzD69ukY43xk1GGD3FYZtJmpNz0i296mQHqBlnY38VwQgIS5/yOZYCM
	 zhcmYOfLdo1+W91adCmzS+rUgRePAaZynjOSDe+q5zY6GwXxrWFclgxLSCdoUPfYUQDlu
	 hn43jMaAC16jl7zunFA2qw03Kf+nSYxociHi3bBUJwBEJE9oHz/6ipLfhoGWEFcgnWOhE
	 wFOQvd4pa/13zg9o/uB8HnbQcQmKmr5fwpRauMwu8CWf7TsplA477tPKlfq2Mk3sBgMUL
	 4t2cFpeaEi5arrJKSLWOv+0zAqdkL65vj7+Z6wi/fqgmhVqTArHLmqAGYJecIt2OHjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D9CA1F00A13;
	Mon,  7 Dec 2026 14:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654307;
	bh=mUyxDZle3/X7qIceFZjr2r999lCcbVuS+tkuQYTwrp4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eJrorCAKLuQUfcJNfKmPlgqlk3tJYKhbYaoLe0dK06QN6OUJ0J7K8ObtpKfWMfVpK
	 aL7ANhZigWvhKWSJWyQ74o93A0Lp+laVTqz37Ho6sbSVeoLqwvUEmrb9LVYNPSQeP6
	 G5l1hELKi+XizF2nHNYPSTFVT5F1pyvFE8cPHSVzSDfcGQBYtXHqHlPdzAIAQlSEgA
	 /b2V9YDSx8m9Nii7yvPTGpEkfFrELl0aAT3cZRaiRu/nBiAJn92PwclO4t+/1hew/Q
	 tW0ws8SuYjYX67GKOWn5pump6Ga8IvHtNRBjXSYqC9q1nhXVMzixK3QFp5JX4xOY1u
	 YgEy55xYtHZsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F9FE50D9B;
	Mon,  7 Dec 2026 14:38:26 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Mon, 07 Dec 2026 20:08:22 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe PCIe M.2 1620 LGA connector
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
Message-Id: <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3623;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=O69HVIjhsdhByiqg31YTJIg07zXRCph2Vp8v0o63uQc=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrFsTfkYZpRfcung2bO8eObb2sq0ZSmhHuYlzlo
 qLuPYkRpxuJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxbE3wAKCRBVnxHm/pHO
 9YE0B/47lVQagGO9Q6hytyBFKYCWZt7dqVZMdbRXThB3FSDBoSy10VqgQCsqA6zb6GxxhlRaXu9
 U6KA2oc0GfATJiOdA21MHqVtMXrcBsqVw/ZtJ0wyzDMg/BcHX+AyEVLL/fwV56mTKjI+q1DLMwz
 Cln2xlS9mTLQWLkYLt18PVDdNKZurBBpHeEsBYlAtf1S27zRW5KnbxlvcYwgclkFeWsaTHeYcv2
 zCoXEB+wlD1BXC8IUjx7nuXoHvmTSZOwk0z6kQeLK4TsOs7yuzAYIzRM4NA3GDs6WNCdk/2I5E4
 phAxWKxncRzO+wW2GXEE3Ae0JVK8xgL4Qbm5pdB1vexN5A31
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Lenovo Thinkpad T14s is found to have a soldered down version of M.2 1620
LGA connector. Though, there is no 1620 LGA form factor defined in the M.2
spec, it looks very similar to the M.2 Key M connector by supporting both
WiFi and BT interfaces.

Hence, add the M.2 1620 LGA connector node with fallback to Key E.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 .../dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 91 ++++++++++++++++++++++
 1 file changed, 91 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 00b69124f35b..4ef8f2534c47 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -20,6 +20,10 @@ / {
 	compatible = "lenovo,thinkpad-t14s", "qcom,x1e78100", "qcom,x1e80100";
 	chassis-type = "laptop";
 
+	aliases {
+		serial0 = &uart14;
+	};
+
 	wcd938x: audio-codec {
 		compatible = "qcom,wcd9385-codec";
 
@@ -360,6 +364,22 @@ vph_pwr: regulator-vph-pwr {
 		regulator-boot-on;
 	};
 
+	vreg_wcn_3p3: regulator-wcn-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_WCN_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 214 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&wcn_sw_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+	};
+
 	vreg_wwan: regulator-wwan {
 		compatible = "regulator-fixed";
 
@@ -525,6 +545,45 @@ m2_pcie_ep: endpoint@0 {
 		};
 	};
 
+	wlan-connector {
+		compatible = "qcom,pcie-m2-1620-lga-connector", "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vreg_wcn_3p3>;
+		vpcie1v8-supply = <&vreg_l15b_1p8>;
+		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&wcn_wlan_bt_en>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				reg = <0>;
+
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcie4_port0_ep>;
+				};
+			};
+
+			port@3 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				reg = <3>;
+
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&uart14_ep>;
+				};
+			};
+		};
+	};
+
 	thermal-zones {
 		/* Sensor in the charger area. */
 		charger-thermal {
@@ -1279,8 +1338,16 @@ &pcie4_phy {
 };
 
 &pcie4_port0 {
+	compatible = "pciclass,0604";
+
 	reset-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
+
+	port {
+		pcie4_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
 };
 
 &pcie5 {
@@ -1746,6 +1813,20 @@ wcd_default: wcd-reset-n-active-state {
 		output-low;
 	};
 
+	wcn_sw_en: wcn-sw-en-state {
+		pins = "gpio214";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	wcn_wlan_bt_en: wcn-wlan-en-state {
+		pins = "gpio117", "gpio116";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	wwan_sw_en: wwan-sw-en-state {
 		pins = "gpio221";
 		function = "gpio";
@@ -1754,6 +1835,16 @@ wwan_sw_en: wwan-sw-en-state {
 	};
 };
 
+&uart14 {
+	status = "okay";
+
+	port {
+		uart14_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
+	};
+};
+
 &usb_1_ss0_hsphy {
 	vdd-supply = <&vreg_l3j_0p8>;
 	vdda12-supply = <&vreg_l2j_1p2>;

-- 
2.53.0


