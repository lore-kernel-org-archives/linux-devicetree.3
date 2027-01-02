Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896658;
	b=GpMtnqtzjGAYkLPMbHZ1E3nLnRp2vVVDPe9ospBQuTrzmcOWjgJ87Y7II4ZnIowHheiO
	 xLsS7/LUv9Ey+SBoYyLEHgh3GpXIPTjEpeoDIYGjMDBVE+xRdWs9fyZzvSDejqCp4HOhY
	 D65QvIaVljJA/ict3u6eWP9CuGC7bHoBDlEAPaDS1NSOlz8PzJqGTZByuA2kfTJH41IlP
	 Xh12SbddXDzbu4x+5eCCJbqLwvSYTOqycsXYSAF1ZldessPmloLShS9ARKZh8uJsrLm7R
	 SojzJMU+w4ZqMdXJQtiUg/KZoQsqSBAFlM46aZNqo9EWP0l/uPPUUdfxgwON8cG6IUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f7PexhRnQ6FXPoEc76ye19EOcd/8w9coxK374rz7u+k=;
	b=CTZkIakTRh2XBNGT4tvpIR2xKse83sFDHt7wQWwdkSgjxJYeLZV3IovbOwjzs4efW5gh
	 bSszR5XsP0+VGF/79j0h6qQ/nA+JyQoBSiLROEdKwQ08YoDMOgQFPAFzXVPiOznvae50c
	 Z6D3KKPN8YczVFZfcZnBA7ETi+emgDQOMXbAMpel+MfS6QhTzVF058OOLYDJwVq5whd6f
	 n5MJfLG+EfksOdV5cNtbsoa4xjImc5yjk+M3Xy9Ph4n8RgVca1vmDSxsyUK/37f5QHUAL
	 ceDfofZ2j0ZMfRoyygh1Uxn1pqcTztX5QDPEs1p7Nz15jhZUUk1N9n/6vGz+Zd/A+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jr5uYhHg;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766DB606A688
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766DB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jr5uYhHg
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so19963995e9.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896656; x=1799501456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7PexhRnQ6FXPoEc76ye19EOcd/8w9coxK374rz7u+k=;
        b=Jr5uYhHgg5NAFjufzdzF//QNbVhJamaxzuKHuDlgtLKgFeBlx2jZTEFxSYDwbx5R2e
         cMRu5eYOzac9eWP6Y1l2HZYISxNXgSFkmwglFcHg5SVyfh8lB92yAJHtMgakg6qCwsHm
         88+JKfMCv7AjP+OmR/l/ZB6Hxa0apO/NsIUFDFPzvpblKz2WdL1QVAqYZuoeNsHhgzrd
         foGLLV4phBo9YFCyNu2lWyd62PZOzvJEyDsbolAM8kdqLffWLFG7wZBqISgwxPX6BcVa
         DQ4Sa3amHGiO2p/Xx312iICDjC5+854lrDj14lHVlGitfTkeWq+Nsq48Ya10hf8ObVSx
         lO6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896656; x=1799501456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f7PexhRnQ6FXPoEc76ye19EOcd/8w9coxK374rz7u+k=;
        b=T72LWNrMyQbGD6QwmczhMgbEs9h3T6x7BHMBA0CUjQfNX+TQoAMc8MwMUmq8N5xYVW
         XYdKOEgdcZI5ESFL4fBpOufrYpxWt0BSOwH+qpHm6qzPhBFc8Io3BMIptUTUecu5tloq
         RnmHZbahBh2y+rJ2IA+Pvj/ii+09ApvK2lhiiJE6rOj113sj0JSPQcqIm9eCxXdzbgmz
         +anTM/DAOxRNZLl65K/Azhiv76M7/tFZ+muCE7jN62hGNFub2C192Ize9AJBdQ3+6DBU
         2q9eq716Vi1TpeQqU9tO/oDUhstW47UUMEXFbRoRNdnFnOfBS88VwWRJ1YnBKCvWlMuy
         vTMA==
X-Forwarded-Encrypted: i=1; AL+hErE20FN5Ty+sm8ZVXKNOXupSmylKTrtp8KHDcbDzcgbG7aOcHGOHLc3IS9ziuN8C5Q1Wkq3mzCRlLzZM@vger.kernel.org
X-Gm-Message-State: AB4q+uGHH8EIC4YL+WKXudd4MqEL+26BzbYUxuXlIjcrVbvErPEeop+w
	SZhrGxWMCOcno1uVVXwB5gsPAVIXoGywMGlWCNiy97RokcOoHakhVkjn
X-Gm-Gg: AZFdTZdk/4qBDgRG3S4mH4YlWHgSWA4p4bv5M6e0MNtvA0cLDPdao3aGUVYjzZp6u2F
	qkI9pXaovfityds6KSKZ/ewsorBTYM8CzyagJ3TSw8kOhNH3d3ijnL9pIqbnqIidjcOWIjbmbAh
	hlymAWOZzhd7tppKCpub4pRbi0Zl4MxuWMH6xFCfFoNmBxdB3ZHMJ9qVY+lradZXme+2CFR3FbD
	Jf/NRikKPk2j8i220dDFxPKZdCC4jGQ8QO1LhYLmLRevJPA2ZpXHhA2BdDbWJT7IJzNIUZgqz/G
	9QjlM8mGRpQ/YXz896j2e4naM+CW2CttP9NtsVjf6ttIST6P/iVW5Jlqg8nnBeqCmtlDoGkn3WC
	26FMO1d6MuZubpdNCmtovf6iaSxyqgrFbGttmn8LCSfuiBv7twZcnrS8Q2/grEYAyGXnP7F66ML
	lzldUmpmQi8Wm7kKbtziqCWx4VBDAQM/hrF97xaRuA0Ru0dTWX/ntXz582ivn/caZpxs1+97TXa
	/EhMgrO3JBG8iftxft3S+bqYUSQOromjZJjM5A2nEEiIruZR5fMstPA5KGPDwCz9JATtazH0Fs+
	+Ee5Cz092lbrXI3lszUvBfku3287+6JcRdXQ2cah5NwKD2CnkpnRYnaXwLhWOz5LMg==
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id 5b1f17b1804b1-4bf39370c50mr254803555e9.3.1798896655700;
        Sat, 02 Jan 2027 05:30:55 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm900657255e9.1.2027.01.02.05.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:30:55 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH v2 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: enable display
Date: Sat,  2 Jan 2027 13:30:37 +0000
Message-ID: <20270102133037.6712-4-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102133037.6712-1-illania22@gmail.com>
References: <20270102133037.6712-1-illania22@gmail.com>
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

Describe the Pipa NT36532 panel supplies, dual-DSI master/slave
controllers, panel endpoint graph and panel pinctrl. DSI1 is the bonded
slave and uses the DSI0 PHY PLL clocks via assigned-clock-parents.

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 120 ++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
index f11e4e244..759326080 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
@@ -79,6 +79,26 @@ bl_vddneg_5p5: bl-vddneg-regulator {
 		regulator-boot-on;
 	};
 
+	display_panel_dvdd_buck: regulator-display-panel-dvdd-buck {
+		compatible = "regulator-fixed";
+		regulator-name = "display_panel_dvdd_buck";
+		regulator-min-microvolt = <1300000>;
+		regulator-max-microvolt = <1300000>;
+		gpio = <&tlmm 36 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+	};
+
+	display_panel_dvdd_ldo: regulator-display-panel-dvdd-ldo {
+		compatible = "regulator-fixed";
+		regulator-name = "display_panel_dvdd_ldo";
+		regulator-min-microvolt = <1300000>;
+		regulator-max-microvolt = <1300000>;
+		gpio = <&tlmm 13 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+	};
+
 	gpio_keys: gpio-keys {
 		compatible = "gpio-keys";
 
@@ -447,6 +467,83 @@ backlight: backlight@11 {
 	};
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_dsi0 {
+	vdda-supply = <&vreg_l9a_1p2>;
+	qcom,dual-dsi-mode;
+	qcom,sync-dual-dsi;
+	qcom,master-dsi;
+	status = "okay";
+
+	panel: panel@0 {
+		compatible = "xiaomi,pipa-nt36532", "novatek,nt36532";
+		reg = <0>;
+
+		vddio-supply = <&vreg_l14a_1p88>;
+		dvddbuck-supply = <&display_panel_dvdd_buck>;
+		dvddldo-supply = <&display_panel_dvdd_ldo>;
+		reset-gpios = <&tlmm 75 GPIO_ACTIVE_LOW>;
+		backlight = <&backlight>;
+		pinctrl-0 = <&sde_dsi_active &sde_te_active_sleep>;
+		pinctrl-1 = <&sde_dsi_sleep &sde_te_active_sleep>;
+		pinctrl-names = "default", "sleep";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				panel_in_0: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				panel_in_1: endpoint {
+					remote-endpoint = <&mdss_dsi1_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	data-lanes = <0 1 2 3>;
+	remote-endpoint = <&panel_in_0>;
+};
+
+&mdss_dsi0_phy {
+	vdds-supply = <&vreg_l5a_0p88>;
+	status = "okay";
+};
+
+&mdss_dsi1 {
+	vdda-supply = <&vreg_l9a_1p2>;
+	/* DSI1 is slave, so use DSI0 clocks */
+	assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+				 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
+	qcom,dual-dsi-mode;
+	qcom,sync-dual-dsi;
+	status = "okay";
+};
+
+&mdss_dsi1_out {
+	data-lanes = <0 1 2 3>;
+	remote-endpoint = <&panel_in_1>;
+};
+
+&mdss_dsi1_phy {
+	vdds-supply = <&vreg_l5a_0p88>;
+	status = "okay";
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -498,6 +595,29 @@ &slpi {
 	status = "okay";
 };
 
+&tlmm {
+	sde_dsi_active: sde-dsi-active-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	sde_dsi_sleep: sde-dsi-sleep-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_te_active_sleep: sde-te-active-state {
+		pins = "gpio66";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+};
+
 &usb_1 {
 	status = "okay";
 };
-- 
2.98.0

