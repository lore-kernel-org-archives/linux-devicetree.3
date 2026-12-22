Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949950;
	b=Z0I3ArxX3bi7gWazmSjStjgrYq8eo0HGvH2al1jj53oDMHbGpjUYSrwyXk0IPgOU3lHk
	 E/m4SiYmMCfO4qB2wnWqwBFlGHYMYb4xcVX3g/WnRkPdtKf3FsJJAdeyh5rCibYf+qkNE
	 KKlj3agU0f1AV6Rm+qeMFt9e0NVVtsuLnXTsCgrhEcjfEYgu9VeKDwon1SgpBmiLM3XB9
	 BdXocfCiPo+HWHF4FKaIlrGQtHh4xftY79AVpzZq4PLCX5k2CZPx82SW9Fv5hhbwW7fLE
	 H6twb00QL91Af6jm+GX5y+AUv/VqZi6zMZC38FpbnjfeJESqKeWnlTLTvbuoqQLDm0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
	b=sxfxMTK1KP7YeqcjJoQCD4KBfqPYjCU5JaOejdRS2hMacci+hGhaGMYGYuC8JC6oYdyp
	 MAhS49Tyl/dym7XMXK2+E4M4O9W/qmtO5U8RmLar65LNQ+6MIvAXp61vu5y4s0rksxQ46
	 /RVB7ava5yVMVWjmvKabYAZrLlQVDyzF4fyaXU4rGDMdUaiQe4wc1Tc8qMvoOhtU3HGKh
	 rEOY8kJ/P9fTLBe7B0eDhXpZAGoaHIdvctT585aYsFCIPHSQsbxLJ/7gav1n7Xo54Jc0V
	 kadDpnyUuZ2J7fxw05waq2VXM7hxNykhYj4i1n0ReODtfk1RO4VcQ6bgtcWljF2Dmbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=d4oS7ne4;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0DF60A262D
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0DF60A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=d4oS7ne4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598afac7ebso134875266b.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949948; x=1798554748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
        b=d4oS7ne4QTMrOyRA1o/iJsidv+ABuw+t9Jlx+BOF1oH++EGJTnY7kfafuen0uhFz2/
         BInvb1CVxQV6TRDw5cFX7M9EkFnuiJT52Abtl9qqrdQK0WpvxTyyat6e+MJrYkIMdjch
         9R36Sjz20ck1qZG4aHoT4/Ru8dpA93LR20JxkO4ZXDJriS8OMbpIfXWD90zJrJk5phbo
         B1p3qoK/5jqQAC9JqlYgYplhG/l6pLO8MI9qA86LzoWiqNyZwz5HzMv8n+1Xkn6jrQfI
         mcuUfC9meHucUuQlUyo8mNdu1buQ50QiZCqA7HgHCAUjCX2cDvHKu/IzAfnVHzWYlrCs
         97UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949948; x=1798554748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
        b=VTpTJ1rTn7nD9NxmolkCoxtdMo/3RxrYGjg5nEzPc2i7UMS2wPX5I6mx2fwkHMMxf0
         cknNayZ3KB+7rG60UdLraw6IQ9FUfyRzSNVlTHI0ZGlvK4meb5qHbX0tp4YCZfVj0mOm
         WMdpMKu/8ltlVnhOYSPh2ggvEC/khRdixTvw61TVslPzjWZZGPFT4Jjq+8FHrH6y8Z/o
         +WPrbsxtG7NdIYrX/76tswb9Sm5AvHVb1yzYKnbHjL2zW4Kj53lD4DyCETdVih816crJ
         wwE6Zj6/U9RYLyBkcPxVrH7AYnXRKP73jQPlGlL8N7+yRaAY5oBmNI0Mwn9eMVSWGcId
         KRPw==
X-Forwarded-Encrypted: i=1; AL+hErHmTyx5jo3/3EpCI5JEVGVGQ+dbsU9oM+2OsQDMEmT0lynh94e7CIIQZBzPENloIMRS3Tv0DPKBllVt@vger.kernel.org
X-Gm-Message-State: AB4q+uHO7bXU/Lim1l+vzxI+cBtGPSQEtkHweyP6xANK7VD7sf+M61NF
	Z2eYDJr4c8gOtH7e2DQddrChzqBT7wrs9AoDRJC5Akj37Mu5OPOYzLcjywj9hZBvEL8=
X-Gm-Gg: AZFdTZcFSEhSGwK+lhWnqsPZIdmY8cCo0lHAiBQnWrupOwX5r/rsHlyZCQGwYoSoXmh
	K9f2mHv7al9DOj/zQefaU6RjPLEBxlwM443wQnhOMbuJ068jVq5JcOepDj0sw6y9Ikd17PT8e3l
	x3/TqONEXJQBRV25TYNeoxi7QpsTQZ3fmJNXVWu2ZLB3jVEuxccHG+EoPvcTFWNh/4r4nqX36xu
	xWfgVruMx+sKp4/Y0+hvAs/ORCxmcq2fyzDdPhhBVORDbtCyhnHuMjCtyRop78QRxIeq/lQzHTX
	I57wk64hnuzZDuqbt8h5Wc5quwswALHwMVd+q2LueZtUatE3L3NuMIlB/N+Oowk2+unmaQnFxra
	2gsAbEliLrreJBpLdTIT5Tn8vdNgLEjg1e0PmCxnm1+AloWDoxuUIPHj5uzWBoYuQreuJtVExoI
	UtLz98kkmoWOfr3WMX7BXSgwakCO+TybF7IqExZcK8WiLG0Ie2sG5WvXArjuw3N5/SxUpKYbOaz
	CFAHrnjZhXe4uoQpFgFR7+MZ/gySXoqvYHW8zXI5Gx7QareWromIBIxsLh06/6PxZ7fy277kLEJ
	QXgpxptmY8C3Op0R3n+5K2O9YLevBWQ0QyuN7ih9pLqocEj/vTNZRD53B3XwEoX4Sln3Hv5Plu5
	sP1dqiB28jCAVcscVQiThuGpE7zXF
X-Received: by 2002:a17:907:3ea3:b0:c59:dcc9:e7f6 with SMTP id a640c23a62f3a-c59ea93b7eemr177275166b.41.1797949948094;
        Tue, 22 Dec 2026 06:32:28 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:27 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:22 +0100
Subject: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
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
Message-Id: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=4012;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=z2Yis1YRqCUpzXos4e+tSO8JPprmty58VtGhMBSeCxA=;
 b=BLVM2LLuBcv4u/oifd2OY1CM6xmA/xbVJz1fazQjDFfhdmVYV6Q5cF1H0DC5dKS/XqFoq0yte
 46GLFZvNAEwAvAfRXT+KleIqk/++/5ATclUat54SgWGrviaobFZtzu6
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
 1 file changed, 100 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..dfc6081cf0b9 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -51,6 +51,7 @@ framebuffer {
 			clocks = <&gcc GCC_DISP_HF_AXI_CLK>;
 			vci-supply = <&vreg_oled_vci>;
 			dvdd-supply = <&vreg_oled_dvdd>;
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -180,6 +181,23 @@ vreg_oled_vci: regulator-oled-vci {
 		regulator-boot-on;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 42 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		vin-supply = <&vreg_bob>;
+
+		regulator-boot-on;
+
+		pinctrl-0 = <&px8618_1p8_en_default>;
+		pinctrl-names = "default";
+	};
+
 	vreg_usb_redrive_1v8: regulator-usb-redrive-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "USB_REDRIVE_1V8";
@@ -885,7 +903,44 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* Pixelworks @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+		vdd-supply = <&vreg_px8618_1p8>;
+
+		pinctrl-0 = <&px8618_default>, <&px8618_xin_default>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				px8618_bridge_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				px8618_bridge_out: endpoint {
+					remote-endpoint = <&panel_in>;
+				};
+			};
+		};
+	};
 
 	typec-mux@42 {
 		compatible = "ocs,ocp96011", "fcs,fsa4480";
@@ -1035,7 +1090,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1098,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1230,25 @@ wide-rfc-therm@4 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+
+	status = "okay";
+};
+
+&pmk8350_gpios {
+	px8618_xin_default: px8618-xin-default-state {
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_FUNC2;
+		power-source = <0>;
+		drive-push-pull;
+		bias-pull-down;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pm8350c_gpios {
 	pm8008_reset_n_default: pm8008-reset-n-default-state {
 		pins = "gpio3";
@@ -1462,6 +1536,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
 		bias-pull-up;
 	};
 
+	px8618_default: px8618-default-state {
+		reset-pins {
+			pins = "gpio40";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wakeup-ready-pins {
+			pins = "gpio43", "gpio47";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio42";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	disp_reset_n_active: disp-reset-n-active-state {
 		pins = "gpio44";
 		function = "gpio";

-- 
2.56.1

