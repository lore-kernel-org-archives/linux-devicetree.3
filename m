Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392246;
	b=D0Mkxc8IaGPfmL7kndFnPJmxhqfiz1OQEtO84U3MFwJKUo1KvUouBeGXzHxUOHSerKKU
	 41hRWlf3HT2+D0yA27atqKfzqnjKlAlVELbEr3B1nkDV6ZLa0UHwefx5AK5oj1S5bayqv
	 LMpMHo4aLifIE+QCJx/49TO/hlNJlwGfPpqwimd78IsxHlzzVc+DHp7a3H4uX9RjbcPpX
	 gbl/fgyJnTCIBdm58zQJHd/8mCphjvDaG7ZIN/Nto+zIgflS2GrVwdFoH6ULc/SmUNoDV
	 Ld0YfOpG1RPiuLzmQ6EKoV4UySJ0Aci49tLYAuznLuQzid9jAsG+g2aLwaQGqGIMm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
	b=Z4Apvzux3X24IZWSmKWhQ9I4IHoovzj2ecid8HwDbHHHew5qu4iO1lXgZ7eFlilXXpB9
	 +a11gaz22zokvs1aJAMoi4aNHpmxqdMAeyLNcq/5vn15UbrDI+mJ6jkZvvreSqg9JIdWf
	 G6f18QfmcPzs3fXM3x4T1LaKWZW+hVMWu/Q4VPvRV2MpnWBQN/+sLMpbDTui/0yRNdocs
	 e7zf73Ik7ejOs+68qo4Nw4Y5iL5PykJguXqnE/39x/legfb1MU4vTSWDahahYwK8YEB5W
	 HfZVYipjw2ilTgA2rejnKPPZMcAlFPuVYFccMNS08K6zqtipeCTLS3OLpfPnT/RDWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dya/nD65";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4872606A684
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 13:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4872606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dya/nD65
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b600fae14dso458085b3a.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392241; x=1796997041; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
        b=Dya/nD65DJGK3NOwWYgaAba4cGuscs3WFCdyjE2knZRt5i3u2kr6GNNxuVyxEqWmXV
         g4OQKrEZsCCwBuMJHo72ibliyATynWJeiJdP44lWt47VfRd65GJWK76UrOXI9sZzNs3c
         Q8iIerl/vDGmj/VubmSKoY1O/UDAkXSZW1HmNdaN+EyguvS5q0aMukc0wuXvuVM6rlFj
         72XTdiTWABqczLl33EBGa9UjaJMONUVPoH7KiaJTBLSEjxzIQq8wint38pp//kAU5tLk
         vsYux6EnSZdhKLMaV4hgjtUOrRoXVTwjEKQj5xxaKU3Xn6kabfPbQXeGm1NsBWNwGlAg
         bvfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392241; x=1796997041;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
        b=Nf/thJooXZTt1qT4j7DrpcR2mQ3kzasSXjDIVhfopENOSnHDcCBxlPXNsmbWjWCg1m
         2O9BImqu7+TqmG+V058pHWRwkNwPl4OSM6hFQJwZRLtw7KvTwwEt5B7WYoJ1G2wDae55
         RO5yWxzm9gvigaeyPRsnGRhc88sp7WV4+KsJRbS5tPmHTyzRD81Rb/2gErJMwLjXko8+
         uug4LzIxhitc7JBXjjxr5Ksxd2XatjSueYy/p+Mx/hF96xMvhDxuPb1tuTWXlA4kPF0e
         fuD3zUaAZaWNL9W/FuWznKhlOUfT9m9e7dXx1ycPo3mzUyWNIT4X4EBBM7PC/ljmr565
         Kb3A==
X-Forwarded-Encrypted: i=1; AL+hErGT9x6S++FjHLCGpVj1gpKYesABE/UIIoUcoXYMGxBfaFIHZWWGX1LbW007q69JH07vX1Bif0EanmY6@vger.kernel.org
X-Gm-Message-State: APuU4Z9RV+0lMRsKqDi2oHwkx7UONd0g0VDCg2U488luiHbU92EymujH
	JHE7CQC9Oj0pWm1I5kFyAa3JjHX7unJYNk/Onu5dXy9TxK8tBR+uSvWa
X-Gm-Gg: AZFdTZe66mSDv6J8RP6PCAoFMIof9lwQdqcSq4U4+sKJyeiZKPqgy342kq4PVIsIB3N
	Ovi3tJGn2JTkUCLb3Tx1k0hTKBK6n2YVnPYiSXDVtCG+i9apdquQ6IlTQ/y6cm3zmHYDs0y5ds6
	gMs206FX4ItJgEi8Is76J4mjrrayn+1gI4BR1AvIpYXp9GsYH4/QUCHPs+Oniv8doPAcplboNZK
	2a3jaAN3JGu6fWa3IyzRVw2kpQrUrxCVR0UWYAdRoIpLSMRpChvMyZ8oE3m/4Tpcx4nQBm07RVP
	TW7UZ+SjBZVLe8LImUK1VBN4zx3kxX25/WwdkoMTJ80q9CaXB4eMqKHibwx0ondsVlNQrdd552A
	bnadCJQVGohWay9aSyK1icIG0uQg9I2kL1EMDLMBvRvmCiBahc6WC8VeTx5nMaG5HUHeo31y7N0
	IuI1ATkqM42edBy8ifxHmcanCFFpCQ9xk82YOWhch7M9+hnDRy6iRnXc5+bTBz6RQWgzPDK8PYQ
	odScH4aF8rqjAF76QyWYdIk9jyND0M0e2P5GJ0D1ZcZfB7HxrGCSOJu9PqH1gJS2/VKIeUdKcOf
	IyVTJ2KMfYD2mtoj/NGD7oETJ6mRYW1tRXw=
X-Received: by 2002:a05:6a00:b4c:b0:892:fae5:f979 with SMTP id d2e1a72fcca58-8de2e7c3d4cmr1938663b3a.55.1796392240815;
        Fri, 04 Dec 2026 05:50:40 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:40 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:55 +0700
Subject: [PATCH v6 3/3] arm64: dts: qcom: msm8953-xiaomi-tissot: enable
 front camera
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-3-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

Enable CAMSS, CCI, CSIPHY2 port, and the Samsung S5K5E8 front image
sensor on the Xiaomi Mi A1.

Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
index fccb9c4360cae545b52fbff06bc5ba024a62da75..3fe1a2486bd132bccbaf18d71dbde93a51cfa2be 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
@@ -76,6 +76,57 @@ vph_pwr: vph-pwr-regulator {
 	};
 };
 
+&camss {
+	vdda-supply = <&pm8953_s3>;
+	status = "okay";
+
+	ports {
+		port@2 {
+			reg = <2>;
+
+			csiphy2_ep: endpoint {
+				clock-lanes = <7>;
+				data-lanes = <0 1>;
+				remote-endpoint = <&front_cam_ep>;
+			};
+		};
+	};
+};
+
+&cci {
+	status = "okay";
+};
+
+&cci_i2c1 {
+	camera@2d {
+		compatible = "samsung,s5k5e8";
+		reg = <0x2d>;
+
+		clocks = <&gcc GCC_CAMSS_MCLK1_CLK>;
+		assigned-clocks = <&gcc GCC_CAMSS_MCLK1_CLK>;
+		assigned-clock-rates = <24000000>;
+		pinctrl-0 = <&cam_sensor_front_default &camss_mclk1_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+		vdda-supply = <&pm8953_l22>;
+		vddd-supply = <&pm8953_l23>;
+		vddio-supply = <&pm8953_l6>;
+
+		rotation = <90>;
+		orientation = <0>;
+
+		port {
+			front_cam_ep: endpoint {
+				data-lanes = <1 2>;
+				link-frequencies = /bits/ 64 <420000000>;
+				remote-endpoint = <&csiphy2_ep>;
+			};
+		};
+	};
+};
+
 &hsusb_phy {
 	vdd-supply = <&pm8953_l3>;
 	vdda-pll-supply = <&pm8953_l7>;
@@ -169,6 +220,7 @@ regulators {
 		vdd_l4_l5_l6_l7_l16_l19-supply = <&pm8953_s4>;
 		vdd_l8_l11_l12_l13_l14_l15-supply = <&vph_pwr>;
 		vdd_l9_l10_l17_l18_l22-supply = <&vph_pwr>;
+		vdd_l23-supply = <&pm8953_s3>;
 
 		pm8953_s1: s1 {
 			regulator-min-microvolt = <870000>;
@@ -302,6 +354,13 @@ gpio_hall_sensor_default: gpio-hall-sensor-state {
 		bias-pull-up;
 	};
 
+	cam_sensor_front_default: cam-sensor-front-default-state {
+		pins = "gpio129";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ts_int_default: ts-int-default-state {
 		pins = "gpio65";
 		function = "gpio";

-- 
2.47.3

