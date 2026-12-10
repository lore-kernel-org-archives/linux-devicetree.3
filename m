Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871431;
	b=IAyCz/gqfZ9ZGSf9MZx4wvuk5HSY91TaiUULT5V66LNjoBwUSChDsKxoidEKsx5IYon6
	 x+n3LNsiJXwhAsPJLNGMtTSqIHZkUGYFpsTyQdjUZpeNotQs6prPYB4psBahCid0r1aKD
	 xIOcXw2Smay7RCGlKN1WsJBY9Tm5sXiOImplzMEzbb65G08hD0NMAEYyBOllH8tzqyJAf
	 GBvNq+QwbWVXxaiCZxMPlB+2u0rQ462rH2LLspPIkZEMxFn+za4t+f7eOI8QuT4X5rN0Z
	 sxtv3dLxM+lrOP+P1tg271OurUAIc07uRTqj8uB9IeHrajHp+wUiEgCM0yP8tt1UInw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KfBHz30L3D6lCFu7rcb5GttdjUnmi4zfhNN72SeAZ0=;
	b=FDQ7SN8uSloPsSoeqObTqm54pG5Xsa9YvJUY7ui73NSWQUcmDUUnixs2XqydLspGj+qJ
	 bmG3JNmlJedWR9LK/oaXdgZli36e4My+g3CBEyngbQAyTR3trAa+mGrDO/tTe1kRwO+63
	 t8Vg0W/A6M+IP8C6yxlqBWSPIW8bEQcKvCIj8jkaRcQAPOwVkpiOivMCleBzbO6oVXn+l
	 Ck+J6BBKtpJKPlIbU/Mc7RsTc9cxy9NOlNoWiclyxJnbUeojpbLw6YGq4oX3CdMz/YAD7
	 S/eNL5JbewaR4CuA798NtoAxsrnDoY15D4hUiOd3dxtUwOj7kxDeym6KT60645CCA8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIwUcRdd;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DF5606A334
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DF5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIwUcRdd
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-89ecfdbe443so253323b3a.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 18:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871430; x=1797476230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KfBHz30L3D6lCFu7rcb5GttdjUnmi4zfhNN72SeAZ0=;
        b=PIwUcRddcujV4czsAtKh9ZypZu3oGBo7r/PUx7bt9JLYaoa92rUNnAVfoqk6I+FKU4
         FxxlXdHtV47vZJrdrbYlS6qSRvaB12GBfpyUorp/2s97LjnKdu3bMNLPCxOlf+hf8Ltp
         auFEeA8mzolFixIpHoZmDbYcv2tl8fcyj4QOOo3ccteQACwiGy8ZK6c7ITrEh54dACuC
         QMQe1CPGCqkD1LxU+8Kw7AljUthVu0Q9itP/WRn/daJrUjNhgrd34elK3eRVgXSij2RX
         f/dzQuLTgxuBz2xvMdorPTYihHDq2ltc2c6i+TJcljWei6fv7Zh+SthMqvWQQFTQoxD2
         fsdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871430; x=1797476230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KfBHz30L3D6lCFu7rcb5GttdjUnmi4zfhNN72SeAZ0=;
        b=HGUm8k+JuvLdvSySU2Zuw/zjecmAXBIviKS92Mxd0xKYQ2mvZPRcOQcYg8bJw+sdAS
         0bSRcA2M3vmigwvCgdsToBhdAE+GlZuYSCLrZBI39VpHAARL1fQrOSlgVWPo7ewLwjFl
         mxzgXsj5aOM7uLwWCMST4vrfx9VZHcJ17hhexXQMrPbkX+8dcNs3jPKfMnWNDo+MlRo/
         BsMIyYmIVsP1cH5VLCrVm3L0q1ZIcJQaPK3sHeI1t3Nz46TqvFlRyPgoOPy+jHiwz6y0
         c7Z6zZ+Fpd1d3SNH0JaSnaJKAGXH+fOQZXVdk6JT+ZMIBCHFcTWOWGHEJkLyfgfI9YEj
         RQlQ==
X-Forwarded-Encrypted: i=1; AL+hErHuEvscuNvet0+k492Z2bEM+damNicQaD9K5ThBPItb/oEdHowZUqAnHKXx7fzGGtf1mwxvasZLUlWE@vger.kernel.org
X-Gm-Message-State: AB4q+uG5Wvx4UsdG6pefM7cYwaSkP1mp8x6V+WYBuSYEEvygslkgEkLf
	G8MJphgwjqcWli34YgFgOuq/BB29Zu+yvQg7+z9UlGEsUWmICsrj7GpJ
X-Gm-Gg: AZFdTZc35mMWYuTQyzfR3Ao8KwXOzluh4AdJWWYclDjAFO9J1FWpQbeieJshVYQWMdR
	NiAjZt7ESsrG4i9mPIEL15o4xiQ+0OKmhcAvl9pfHv0jYEYXowCxtB0P2RZ1qxe6Qspuxn+BoEz
	Ifztn0/DKxG5FQI6NUdwqk9gLvtv/JZFzmps0oJdN2c6mAECBFT3DMFuMBYYSbCR7uJzJKAIO4/
	jUtHMfkkG0NvgYsovj5L3podzQYbpm0KbDRHZGen+hC7t5Om+gt/bYjFJGRhbT6kSvZZYgtOg6R
	EfuiMsnB6StTr3vB+q+Ukq9J8z1bfiBhYIU7zBvA6RJy8gXegjx7e2v2zFIx1H282l2Xv3HX3Z2
	m1zC9qCgQUPX9YSHmqp3Sj20KTcR5G1FtZIw5Tz0mbrBwDi2KIO1Mcwuybxu3MFOuFhog1QTTbl
	Xh+jomI7Gzs5RQ9loqawIimCj8kS8ehVsPp3mp/rXmct+SklLeYgkaCicIRQzEcZAe2O/LK4zF8
	STT9S5PriselkAv6XFAPJAvNQ0tAvb2RIoJJtt1YTYFYn839RAUV5Q9W1kaV0F+gFK/gvyrNl+w
	FJ5JDR4p4enIzv57YQ0De4EZcdekWGyq
X-Received: by 2002:a17:90b:4fcd:b0:3a8:9db2:a59 with SMTP id 98e67ed59e1d1-3b87f08f3cfmr5564701a91.0.1796871430332;
        Wed, 09 Dec 2026 18:57:10 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:09 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Subject: [PATCH 4/4] arm64: dts: qcom: sm8250-elish: describe the board keyboard MCU
Date: Thu, 10 Dec 2026 10:56:12 +0800
Message-ID: <20261210025628.3190701-5-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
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

Enable the second USB controller in USB 2.0 host mode for the onboard
keyboard MCU, and describe that MCU on port 1.

GPIO127 (KB_3P3_EN) enables both the 3.3 V rail and the S4A 1.8 V
load switch. Describe the two fixed regulators that share this GPIO
and give them to the MCU as vddh and dvddh. Leave GPIO155
(AP_SOC_SLEEP_N) as a pulled-up GPIO. Describe GPIO83
(KB_AP_I2C_INT_N) as a rising-edge interrupt on the MCU node. Keep
the USB2 PHY supply properties on the PHY.

Cover state comes from the MCU's USB reports. GPIO83 is the
notification pin and is left for a consumer that needs it.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

 .../dts/qcom/sm8250-xiaomi-elish-common.dtsi  | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
index 945127dacc822..289459eaa6012 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi
@@ -170,6 +170,27 @@ vph_pwr: vph-pwr-regulator {
 		regulator-max-microvolt = <3700000>;
 	};
 
+	/* Both MCU supplies use the same KB_3P3_EN signal. */
+	vreg_kb_3p3: regulator-kb-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_kb_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		enable-active-high;
+		gpios = <&tlmm 127 GPIO_ACTIVE_HIGH>;
+		pinctrl-0 = <&keyboard_mcu_supply_en>;
+		pinctrl-names = "default";
+		vin-supply = <&vph_pwr>;
+	};
+
+	vreg_s4a_1p8_mcu: regulator-s4a-1p8-mcu {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_s4a_1p8_mcu";
+		enable-active-high;
+		gpios = <&tlmm 127 GPIO_ACTIVE_HIGH>;
+		vin-supply = <&vreg_s4a_1p8>;
+	};
+
 	/* S6c is really ebi.lvl but it's there for supply map completeness sake. */
 	vreg_s6c_0p88: smpc6-regulator {
 		compatible = "regulator-fixed";
@@ -954,6 +975,20 @@ camera_front_active: camera-front-active-state {
 		bias-disable;
 	};
 
+	keyboard_mcu_default: keyboard-mcu-default-state {
+		pins = "gpio155";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-pull-up;
+	};
+
+	keyboard_mcu_supply_en: keyboard-mcu-supply-en-state {
+		pins = "gpio127";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	wlan_en_state: wlan-default-state {
 		pins = "gpio20";
 		function = "gpio";
@@ -1004,6 +1039,40 @@ &usb_1_dwc3_hs_out {
 	remote-endpoint = <&pm8150b_hs_in>;
 };
 
+&usb_2 {
+	/* USB 2.0 only */
+	qcom,select-utmi-as-pipe-clk;
+	status = "okay";
+};
+
+&usb_2_dwc3 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	dr_mode = "host";
+	maximum-speed = "high-speed";
+	phys = <&usb_2_hsphy>;
+	phy-names = "usb2-phy";
+
+	keyboard@1 {
+		compatible = "usb3206,3ffc";
+		reg = <1>;
+		interrupt-parent = <&tlmm>;
+		interrupts = <83 IRQ_TYPE_EDGE_RISING>;
+		vddh-supply = <&vreg_kb_3p3>;
+		dvddh-supply = <&vreg_s4a_1p8_mcu>;
+		pinctrl-0 = <&keyboard_mcu_default>;
+		pinctrl-names = "default";
+	};
+};
+
+&usb_2_hsphy {
+	vdda-pll-supply = <&vreg_l5a_0p88>;
+	vdda18-supply = <&vreg_l12a_1p8>;
+	vdda33-supply = <&vreg_l2a_3p1>;
+
+	status = "okay";
+};
+
 &ufs_mem_hc {
 	vcc-supply = <&vreg_l17a_3p0>;
 	vcc-max-microamp = <800000>;
-- 
2.47.3

