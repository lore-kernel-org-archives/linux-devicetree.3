Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611999;
	b=bGI6XmOp62RduwYFdoHtHHqT8FZRd/4/qCp6h8LOqpFJKFCJJZa4xLZ9y9p4Z2Xxml6b
	 aVAE266p/F1ccxWBgIK3cwBrPX2aYaCeMvDjzlVyPQFMGBHW8kwhsSReVVLZfkqLu6f2e
	 wu6H4yhL51j9kAM51oDio9RwrCsq4y5fIlLG3BouSjcCzRFpKQW5IUn590Gg3hM2YkEh0
	 Mj73n6kmk5dsytfFtIBpwPjMuZCtaxE+NQisgHdVSqta6I9lgCHcE21yBMxJAtwrPWsAz
	 6UsQQkeQPpCq7NKVyRSUsXc9s+lQsX6oVLFZ23e+wmimbKlhctRrnKNTumMI43MogSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
	b=VEFxM9npJO4qRPpa7Efq2v3gR9weA2TSDGyuDaTqx1AGVsJaXbn7l6J3UPYV7hh8xBkz
	 XrpIXalUc6fO+qndqjPoUtBFX5Nw3iL9Ttzz1OC4KOMyk8xspvWOYKcxXkTfllYvDqQ6K
	 lCDD4z2j/8UWBMzsBq6RO564SF+/tlGfYNCIThnRjdFS/xWTstsdj94uMqpwncvafpSvA
	 3ngPp6B+VgEh1owdSuiUQYqCEiDhcZQaXHXhrBeIhk8ZtBo7cfPxqAv3qeGQ2PtlZYdQN
	 NSER8aXwNxV/27Ku4BF0TgjVLboJUIjeh3fzkHSvreivkMLpKM3+EGCPJ6bWOmkhrjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TSpP5Ozz;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B988060A2637
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B988060A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TSpP5Ozz
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso379832566b.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611997; x=1798216797; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
        b=TSpP5OzzZl1P/fTQ1rTqyO5lGzva7Sos7AVbjkBABgpHcl1IeUWHVUnj84GkOPUfLE
         1P0xQQXaQtIisuwp6xohvM34LLGTWHpLGPFlL2IS/fDyt4hyk4KlFRmgRUPNg9GKpd9f
         X1YAjl9DQrTCEu+xzHJ5HQ/oiL+kAQKHA1Lg42FFjwOWwHZTpr3Q3n8TxNI2H7tlf9gW
         X7ZMdK56J6sOeLD7w+kohKqpgeP8t8hKrFuoXaLi0aTocyOLYPtJyrlvuhNGXbq6Qsp8
         A8Zl76a4m0FR/GEwQM1eLQGQQzCKmyeDCneIU+2UVp2M4AKrBUJhi5Eu+3DSFSu2kVY2
         pwuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611997; x=1798216797;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
        b=k1yw0Uiz+K9nffptdrvBNZws5Vi7xaBUyMiMC1baTnmteGK8M+9SXCAzrCbi+sCgAJ
         S+i1PwAtBizQSWIQzVwrfg/hNsagxunFUPPFBQJcdiHQ3oZcRc9iRyTNlqvqMN49WAa4
         SHE8bGgXWmW18tOGHcvq5o+MgbHhJ/iHDo6j0E8OxAD61mBmkjhCnICyIk33S2vC58La
         hILhZuh5zGCVO0jjy9TSzVmf3yZ4n0v5tzZhri4ffOvIObn/pz9I3wcir3d/7ggU3Nqq
         T1jtxvfC+LcG6gPbbd0gD3izfiqRyC+FgAFWBDs6spVAhBukrI84BR1vlWMbW90DYAJg
         i9ug==
X-Forwarded-Encrypted: i=1; AL+hErEGhTsJsWwxnw4/mtRcJoWsjsl8QzLHweBf0Y0JWCh+QILgvcml2yv14FJGJSjYP+0l3KyEm8/yAI7H@vger.kernel.org
X-Gm-Message-State: AB4q+uG0i0bYO3SSbpTgQ8BOclnzgPhvHTD0HYkUoTW9qOHktljvC6Oy
	hj42/BHXmqQ3HJGoD8pB5pPxUoKESwKkdF0JZMxhJUwp2CV0qpSrtLFhaXRetVzrm94=
X-Gm-Gg: AZFdTZcj+7Q/XdAyLK/7sKBW4nQE3urCINyyMlO9Tnp1Pc7Taogkc+l4jNWUuXPL1sf
	rJMcY51oUwJnzJcc2d077oIRotIxdFgH99dxjALWvoD/EI2FpL+B01bY3DtCE4placAXMIC0LMm
	1b4BtOxpcXCjReQ7i9zjKwjYu0EYdDCqywAUiG6Kbvgbl3scr+Mk139qjfYQo2o0UT5LOiT0yb3
	VVCHBR/e29+1EQFkyvyB0/wJsyUg/G4wYjmuCBhm0MGaUEjQzEI/sitrJL6kdZw1pJl97+w4LFf
	jt5oC4kwodE4HQpkzbS4MHiTRnBBeh03vw4KAOMk07EacWtmLM3KBJUF4CAj4aL3UBaNAKw+REW
	oEEBQv8oB2So7Hw2puiQ+AlWDRPPAFjhiFBxrIq0gi7QmonsN913W94qwtT4RHCsxUr3zDEGMGw
	xXCYMN47b8Hay4OAjBQLsMShXpTKEztPFctU04ReMOYQFHuTtEgY8VRWkTb52cP4H9EC/Y3hjGi
	UFadQv3MA8AMVutCfNb8cjmzh5H3yWCEaVWdHX3ejq2dSO05mpA+NA7ND/R/QXl5kBxotcBPvMJ
	EmpvwH6txhwKivh5ABR5IbvLrInh+yFLtpgJk9rAl+bdDIEPs0Qk7/FZik/i/DwPfmlZnbqd19u
	L0sxllBrL8tXrL+Z9E3O91Dl5sZd9
X-Received: by 2002:a17:907:3d9f:b0:c56:397a:cbdd with SMTP id a640c23a62f3a-c56a35bce92mr424008366b.23.1797611997136;
        Fri, 18 Dec 2026 08:39:57 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:56 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:45 +0100
Subject: [PATCH 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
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
Message-Id: <20261218-px8618-v1-7-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3782;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=WsudWWJ+yNuxWbYLthJQJF4mB1PVLPX3Qvx17OwGHkw=;
 b=KtSNYdyMHlS8eReC9jWx6w+zc4vUDuUkS9UFnECfX6BS/FAv5q+IOMNyREkIev/mJFcCN7yQM
 jWMGzc7RDnxDNlxuvyClRyxj5aC2YuBp7iod9XcO+2lwxHNLdjx92+j
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 101 ++++++++++++++++++++-
 1 file changed, 98 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..e2ac546cf26b 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -180,6 +180,23 @@ vreg_oled_vci: regulator-oled-vci {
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
@@ -885,7 +902,44 @@ vreg_l7p: ldo7 {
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
@@ -1035,7 +1089,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1097,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1229,24 @@ wide-rfc-therm@4 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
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
@@ -1462,6 +1534,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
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

