Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888963;
	b=NSayrE5mqaWfPGq5xoVoDyWeC7OSGiglDWxoAE90ufqWPyEEr+EulBo4ENdXWnZkYeMi
	 9aZCA0G0n4daLjZ+fYvSLQK8YHngKfKFJySR0zKu2x4ijbk97VP8wy8jt+DMRcaMziguS
	 LuKU5k82QsFwdXIWvdzOfxLz5W0qvg0yEQ3a+M3kMYR/FZh4sFPArV6XSLcHVpcEWxMTz
	 0GVz26bwfGt47eAV/Rng5n+yUffJdPUeEZaWqo0cmrieD/AJRzWu8YaUJZyqB4/y4Vcb4
	 mTx8T0K5qvTf/nlEl1K5knmdLGLLe9EA89UzDBE6/k2Bajs0sx80Lww/xvjelhvVikQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5+J8uTjvZx1pPV/zCHaFyp98EtHXmMFJWwGcqPUNW6U=;
	b=hFvv6NXeeAvIya0lWDHBZXoiW1w8r/R0lGjzZ2xGJq2SkLsw/NKSlP6ydLRJ+A2QYbmh
	 NbpUbD2khkuqdOopZ6zbFA3wPFHU7hNzZCdFlUnrnZUbGg9eVi4aPcQQSHUhE5FV9nyJ1
	 7aKEfcew2PYy/ZYI6RLMSSp4LdDKXaA7a/aDpsZ7sJ4eKHkiZM+KsokwIAc12MQ3xG9K2
	 Dk6RGuZlyUiI3H6Ep/myS9LS1ghkGEoXU3uk5r9hhUwerNeUlWBtKL46mNT3Lnn12NIw4
	 VJII2FXfKgiTvKdHPsteYQZRQsvb/VFx/gkYDrovo8Hx7QrbIUqPqjEsOhatth4bMPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvcdgZ4y;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB5B606A688
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 11:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB5B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvcdgZ4y
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so66557685e9.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 03:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888961; x=1799493761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+J8uTjvZx1pPV/zCHaFyp98EtHXmMFJWwGcqPUNW6U=;
        b=xvcdgZ4yeaKEWhPV3IUiQsioNLQxSshXHNo+UETz+VK/5gHMnUYR6r0R91lcEPIRbU
         zxoNFRyLclKMjJ3i5PvEgKibDyrb9/1r4inlWkgYWoG+zJi52K4FiPFvuz8rd5DDDCux
         B7jEFHubMoCHJoW7ElNQTsqvP3QROVqiyJAdAwCKXwXiVXVXdFnWmdrHNTfHVX6NR91Z
         6FGzVhLEasSayDrowtpQ+pEH4xZYqIjPYI0d2e+WaxtUTF9O5RC/3/IDeq9qmoDTFP/d
         X39p1YOC7LEArpGE0quqdIZevwRyLX9UDfB9Bi5S1VQCSliuzPxZg2zGcdfrI1XgqAM3
         mkWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888961; x=1799493761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+J8uTjvZx1pPV/zCHaFyp98EtHXmMFJWwGcqPUNW6U=;
        b=J8+LNMALD7Z8uxhjm7kLN0FcAM3OJ/sZq2500bIVl/+4O3Jjrz7vVI5bLwSEqHZ0zg
         htS5KEr/cnfX5s0Udh7nSjHZJPkXbUUEZovazHjLVomn1Zcd/6yz2OH/iRIrR7fax0nO
         tZzeDn2f1oFWdHsJFWAZfR62HBNXqOnIDkRmcJmGo5zVCoW5m6heQUfy7RfUBpqBLPLW
         O8dnWky4SYtcog7TuiwRVBcjRniIn1VAGfGU7EXB2vVKn3LYZz25KICPDofrf0PLe9Xt
         wygrNV6u8YyFsmulVNmbnJiVNo3Fu6AfxVDQewloaVJHkbY6JR4/0vUyKbEHmZoPRlDz
         f7Ng==
X-Forwarded-Encrypted: i=1; AL+hErEOpTFLYlcMQN2swNC+M55RHF6sLqmHKxMopPAmO/Sys4j5h4sAv8n1X4NW5ggtu9QU/96QNTxvj4KT@vger.kernel.org
X-Gm-Message-State: AB4q+uGA2wkFI1kvBL1zfD4jkdTcd4N1VNV700RH9GAVbo+G+xWUdSqW
	W/bHDkL809mbcoTVB5Q84+Se1xezMRna6KcqN2mVCHNSo/W5vRjpbc+4
X-Gm-Gg: AZFdTZdNslJ1R0D+irLzsCnWqmVaZUo/8xg3My0tZ+ZVHyblDxU8Le5N8EfDfH92Z96
	aG3dlS7nXj95tt4KrPMJFTmm+6Z2wAWuNIF1YQsszxHOzUW/XjVM+/ChloG1IBvxGdmLnZPZfwW
	Jo2aIeYx0cleD/J+/Ep9eP3h9/kPyGjR0UtRD9GY97j+MPP8lDIHhh2Byl/IxIRNiWtqQEAICA5
	r7U0gnj6+cQ2s9oC3MPdS9e5S942n7m+mDz/c1dJ7+XQp4RfqlfOCxazaHBjo3Rlb3fRpVzlN2S
	sks19FDh7Sg+ARcGyQPKx6qU0hV23nlHPTvNQ2gWvkOVX9wTFhKwJ/ciDxQMVk6ebY1LF8QZDxZ
	it2h8K23visHA5gaHD8B5Gn/ejDZSWiYdJbSUTaIojMZAvYjneRn1slLyaSrnXivBMiKYfLP5wA
	fSR/3t6e296wWUV+O/gJiW68Cvpfpiov2ppZLQibWfSUzj3xZMBsHLaHB7a6RlFuSKaTROdHbs8
	WAkxIKy1tlXjP1qSUal70zrV6Pgt22oq4tBphFDQYI6nO9ja56Opi5+MudWeYHpnl0GEMzU1zQ0
	ceMO7pRAEXRvKZ4hMoHZZE4zr4CETFSjyrxX+xElrKKh
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr532946785e9.3.1798888961503;
        Sat, 02 Jan 2027 03:22:41 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:41 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: enable display
Date: Sat,  2 Jan 2027 11:22:21 +0000
Message-ID: <20270102112221.5509-4-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102112221.5509-1-illania22@gmail.com>
References: <20270102112221.5509-1-illania22@gmail.com>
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

Enable the display subsystem for the Xiaomi Pad 6 and describe the panel
supplies, dual-DSI controllers, panel endpoint graph and pinctrl. DSI1 is
the bonded slave and uses the DSI0 PHY PLL clocks through
assigned-clock-parents.

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
index f11e4e244..0a94a3b00 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
@@ -79,6 +79,26 @@ bl_vddneg_5p5: bl-vddneg-regulator {
 		regulator-boot-on;
 	};
 
+	display_panel_dvdd_buck: display-panel-dvdd-buck {
+		compatible = "regulator-fixed";
+		regulator-name = "display_panel_dvdd_buck";
+		regulator-min-microvolt = <1300000>;
+		regulator-max-microvolt = <1300000>;
+		gpio = <&tlmm 36 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+	};
+
+	display_panel_dvdd_ldo: display-panel-dvdd-ldo {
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
+		reset-gpios = <&tlmm 75 GPIO_ACTIVE_HIGH>;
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
@@ -498,6 +595,31 @@ &slpi {
 	status = "okay";
 };
 
+&tlmm {
+	sde_dsi_active: sde-dsi-active-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-high;
+	};
+
+	sde_dsi_sleep: sde-dsi-sleep-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+		output-high;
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

