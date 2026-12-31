Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704858;
	b=sq6bgK1o2qY2sjjF9bBDj0lnAJcAgsO3ktEil3r5hUUJO+KVYimL7stzoIh6VaQCdRn5
	 3n/MTXN2I2vovVUCdtdWLCKVF6/H5xDhoMznj11ou5dWuLN3CeEvvFpbUAySwu9aBusMs
	 bmpzGMs5PHHJiW7Bkt8gRVXyjmbt4P67a7ZzRMJQkbUoI85rytbxnA34Z8m8krAqkgxFd
	 fjJfxP8/oGxjuUkqO6Hyw8xHugorXiYrkvfeNuWMNJNBCTvz2QOlMVjGC6RG5zPjnZDxx
	 cPGP0ebEp0z3Lm7Eccf2xXD8Jix0em9vnT1pU41ifmEcgkn3Iiuy6Qc/5lQZabXNo9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
	b=wvHgZyPqQgAXXl7p9AinpS2Bxg0/UyvxzCO65u7R6Kyscz0tDgAH6sH/k98VmAAEoV2H
	 4+gy+x0OHSgePg5uq0LcsP8iROhpRKtJKU3cjVU8p4Yt2R2FdccT4LAR/+xF+dvqU1imk
	 D8Npp6EHTHnRKEhy7mNYDw/2Wnumnwnesq3dX23KiHtxFxzNrKc6TBRUOceG/GO0IvJcU
	 7Wr5xYoZnXTruQS7cBzK033DFZubKcPd9gcToccfdJJ0T+YQxIEmH9JRZh68sdBbZFKKE
	 mpKpWz7j4mAxk5ZofZPu8/YqQj2LchQkEFuoaH7cZtIFBI8g24jCeicfD6F99ziRuxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zWbiws20;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148AD606A6B7
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148AD606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zWbiws20
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso8195051a12.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704856; x=1799309656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
        b=zWbiws208bUhniO2wf5+43VL+x2IrDxhIgkLE3N5qqd1SDSqIqjqyVjfA4fidkaXaN
         zn0EfEvhJFWXAnvubf/b6/8RWwcyTut6hh4+N3S47EVetJwRsaAx4+lkqNQjDPaq9Vxb
         zEAUthQ+8ga7xDItaTk+Qn+QThvhS+w4ES0pSFAniw+Wd6mCqvUm99FtpARIEVBs/uTC
         pTucyOuWqkik/RCEMZ8Sb2UMFdAo7gfZi827sf3888HUOG+Vzz/ybkLi6NArWc/2Tema
         7xiBjrQtuTKowHujbaqAmek1AbZVzTIBoa//PLoQ0loU1rrK0i0rI0TylfDQ/K4PYhaQ
         dptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704856; x=1799309656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
        b=b8c7FRlKaA66hkq9VTn8Nii6ajK0//Yd4xt2idqNnzBTx7s2VWTShsNL8BDCFJUjSv
         C3SJx4mZKfM1j2uxelAxy+CcYGEbtxWvxtByefRK9fgdYt9OfuyWCrfv8cHyPO5A5uIW
         EvOLchUFrTp17I5mUE/1P+du3PQqsLznqk33LTWyXmNNXLB1IB+jkZQSApa0MEL24eQQ
         sES5Uf3NXqK5Jj1KJhgDoWRh9OlfPXeGBMSwU22DrS/Joa9GM2o0zUc5tLzBqjlqjuEa
         ux2/8Rc186cvXSKDS4XIFaF/LlqwG26ooFjcV9qG74rHwNWesMoHpTKlc7LWjACIb+Fr
         VteQ==
X-Forwarded-Encrypted: i=1; AL+hErGGxWbYxaTebRGwyfiSxBGGzpfyPyPsjASfXoxcpjiQnAMkFbijil8lDlPbuTpwWTJAqqkcSmj0beTL@vger.kernel.org
X-Gm-Message-State: AB4q+uGi0rP/L4se0JwTtSlG8F2HbQmPBd9s4KzOpmQkevbMAVNSG7nV
	GEL9dGNIPNTD8UjpVlmtzCBo1qzzxE5dc9si38RiIdmU0seUKDhcNxEMh/m6o4mdc88=
X-Gm-Gg: AZFdTZdVSWumHQ6HJScMn/I7WsE9FfZ8IDo7wIIEkELo+ZTa4IE9+kJPh4+AQqYpty4
	Hsey/gJON+arIXV1id4IODZ7iCp5AEYdlm0JUDzBFm2GHbzdEsMuNXqbZzHIJZqyNFaRvQd/CSo
	ThhOTqnDgXTWtahVx2l7IVA4hs+TLsvUVQc3PMjqpfjudaRkGEzOrUbJFAffFLtbSpFZ0tVXhRF
	FVlmNNH+ZsVEeJstWDBbuHRsjDsi2lTpqs2Fwq0IyyToBJD3Hb8nRMr8xy6bhdakx63PO4NBEj7
	4PQC/c0F38sVM1wXn9IdiTwvRzrNI3Mrbw09gQ/NsDBGcEUR5ABcBLNYoP4loFFMcNI6MGeH6cr
	OhxcW7yVSfUF6ukFaK5oNW7yAVDpXK7DZX8+Sok+45RWvjfHoQq7T/HkTbi3jM8/BfehUhZRDcz
	1C/OOWtp3Z0vC1zCfm1V78f4Iw1z3TUJOzmTT0d4r6L0B6EZBMaMkr+DDptWLi/B8rUviWddNOl
	J5PoYKn6Xk6W2l6cRjJOkPJzZwG+GbVX7Co+ri3x8wuqxJsJOPF6lDRJhgJz7hUX97SfxRNGktA
	zIPf9Sy+SWHXSgrvY75hLmJzjznoH41YkZVgjyAluWd3yp6c370wYxL69LutoJ33vYkC+Oug0l6
	jIkVNdasTowTnt7/CcIP8uo29iWl2jORSnM1QFcCWz/M9f0dDjCEmhtz+ibLksnjUYtu4vsA=
X-Received: by 2002:a05:6402:1952:b0:6bc:a904:b397 with SMTP id 4fb4d7f45d1cf-6d2fce4bc05mr14898305a12.1.1798704856578;
        Thu, 31 Dec 2026 00:14:16 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:16 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:05 +0100
Subject: [PATCH v3 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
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
Message-Id: <20261231-px8618-v3-7-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=4079;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=deygcbgXuGIwKu4TcnGXEg4MULjxmuBhsDvF+nEaAZc=;
 b=zxTkgctcmka1Pu9UYhHQp3mp6mmiyIoD8I+u/1wweU5islF2bTy8V+nsdMEk/VpnGd6CgGWd/
 nOiVbg74H25D69x94xgxIDNNlVkrdEkcvcYm2eqAres6XiH6W7U0imd
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
2.98.0

