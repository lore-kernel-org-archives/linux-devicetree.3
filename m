Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639476;
	b=15pLbkAlJIK9nFKC/oAAZAV6lXQGL6Wui2OnL6zshkkC+atUjwQ0mqua/K+6CrnkdsG8
	 s/s4NuMVDunObxEoncbn61gc+cm49xAwP1+Ao5n4iWR+4lVGj5QQy1ZBQy0p6oQxqrQq0
	 BpbvJaHuTKBC77EMm6NmBGKhFL/RtnrmDLl6oJ7DtC15QxrvE8EZHEOenmm4VQr6WE/KU
	 cann0WDytLK+ecikuRXdnv7ri/ljmxeGh1uyVv7Hzb9namZ0jboBNTt8mLhdGulfSmDhH
	 YQtGmd/l1+NN23S9nlioTodbtaMPJ0JU8g2cBoEBrF80ms4xjvKWRFtE1dYplLQJrIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
	b=bKjbb0AuNt29nP6+ECWIDvhi5T7KJi7gZHHyNx95hL70vYBmcfmUmCvwxyGc52TJlyLZ
	 YRi1tUtXjEYnT289YZYhR982Fe0+eoIbR49lXzEO0JZKnzvEJIQHrAnOvIanXOIHOHryM
	 fIISMkcf3j2AgiPhmtO4eB3Tby9yvpd8PUDb9s0UBdcXbAznkr4Ufcv0xGgDFru0gIECk
	 pjXedbcsMdKWQBiZLavHrdNXka3Ra76+O41LKLR6gnD212WZfK74fedcTFka3TpOdnqNi
	 w1NewK+FU0VTOJdyUJwkC11fgp1QTG/D6KDkEpy5iec9OtLI5e8p8b4WsITqGG2BhHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHl7Be4k;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5B2606A6A9
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5B2606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHl7Be4k
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so56647335e9.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639474; x=1799244274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
        b=GHl7Be4kvvge6Zrv3MYHpLN1Jb9qk0nY8NffQXMy2iVEOGLARoBOglM35Ucl0VXDRg
         I2GJ8zsBpv6fM4Jj35nZ1g7zz4GGeKQYXx5WZIZerGMWBfeq0D5YG6PbLfvhBZ0BO0GW
         S9vmQCEr+0GS//3fZTPReCfFTSQbcyIqlLoPKqrqeuA62YIDQVHA6gxqWzbG3YHT+Zs5
         SYm/F+SQJMmYcLHoHDVnwx072dO3VtWRNoVL9NAQAJJYfF2aharQg5C2tDeMeta4zGmv
         PzmelBotKo9ZD+GLyrXpkLmZpHyfuLqaex4glx8UVo2jG8KV0ZCX+lLB6a1CWC225aSU
         Setg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639474; x=1799244274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
        b=uq42veY/iELUxKzqEXdoh2Hy9Y0oDryLqxWEsNz6cUxQbWBsDic5ac3A9VeumWrEl3
         dixAWE4BGBRVFSIEHTO2bA/ZsA3tQ+2uwgFveoMljZCMBijVnwk45jhrFu5tv2UyTO0c
         lr3KTNSq+UPGr7Ce4lktNX+P7Qy/kBxTJuqlAnfHFWQJj6yLYE0MLK74dttIWYXU/9gW
         4GLKLEcGf/iI8ZjWcNopH9z3DTjFoPMAEU+CNYcxhva6ejQAReh4vvXYgnlLt8dP/OlX
         KPjt98KXOIzSeO00qoLKZfCWjyMAfVj6g6bbxa0ukG4SKAMnQPbatHkrXkDaNliyjaHw
         40fQ==
X-Forwarded-Encrypted: i=1; AL+hErG31zhlggBsCCxFqairvPUEeTJwvZc2TjbtDd+ED8FVTGOKp89xYvUccnN38FxGJaaydkbjEbSYqgZX@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ6CHiMHQlXaq46xt+BJiIaTx6uD9sfNNN+3X8ZEjnqRsUDAxd
	iBUeUGxK6XJL4mAxft+L0E5MLOp1tQdGOb07exJozuw0jPiOHMWmE+Dy
X-Gm-Gg: AZFdTZdbdENOnh6bX7bgHecuBixd0sndlTv3dK+LSEhKSC2/vyBrywemNG4YE9TBVXL
	3+viRFF/lL4as1Y3CLCpG/nWwEL7s9Ah/dntzW03ah7CmSAHx1vM78xzhIdJL8pqpdc5slFP5lw
	8PZNjRJysCeyRVANiU/Y6eSXgHH6RYCWCKmzTulzG4niVNhKRgEG8OduRkKqnzNsvqIY4chCDWM
	B3tozjG/f2sl/U44FepradcqI7H2nh3tG/HbSvksVVbN+qd4EL9yudcy5p+z5gH1kBYtcHPA96E
	T9gHhnX3uRoXp0WPx3x7hUPf1HSjwGHoXSGPekihycPkGew90Fed0XVLkp05GZJZkddjc+QzsuY
	RZNuhYtdv+gVmRv09bQg1cfynRbFhonkQDq4qYBnkNwIFRDMNgIOs6uyslI5MTzLExF+bJ5+P7Q
	F+Rxchf27b+XFjV6inO4CySIE62oLbezqVHrDJQrgOBrF+eoYULZZrPduYOHox3tbJEZAOB82Bu
	3q3mhHeWp4SRUGeSLCng3czfaOEYs5nvg4NIcxLeSSdnUJof3dHPspbXeMxENZBalLkW471xX8u
	8cGc7ghz/tRW5dZw1DCvO2e2M+ppOoeJ3ZUhD6YWVg==
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr413384105e9.28.1798639474102;
        Wed, 30 Dec 2026 06:04:34 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:33 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10 camera node
Date: Wed, 30 Dec 2026 14:04:07 +0000
Message-ID: <20261230140407.72041-4-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 86 ++++++++++++++++++-
 1 file changed, 85 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
index f11e4e244..96f49a2b4 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/arm/qcom,ids.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8250.dtsi"
@@ -79,6 +80,17 @@ bl_vddneg_5p5: bl-vddneg-regulator {
 		regulator-boot-on;
 	};
 
+	camera_wide_vana: camera-wide-vana-regulator {
+		compatible = "regulator-fixed";
+		regulator-name = "camera_wide_vana";
+		regulator-min-microvolt = <2800000>;
+		regulator-max-microvolt = <2800000>;
+		regulator-enable-ramp-delay = <135>;
+		enable-active-high;
+		gpio = <&tlmm 31 GPIO_ACTIVE_HIGH>;
+		vin-supply = <&vreg_bob>;
+	};
+
 	gpio_keys: gpio-keys {
 		compatible = "gpio-keys";
 
@@ -342,7 +354,14 @@ vreg_l1c_1p8: ldo1 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 
-		/* L2-4 are unused. */
+		/* L2 and L4 are unused. */
+
+		vreg_l3c_1p2: ldo3 {
+			regulator-name = "vreg_l3c_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
 
 		vreg_l5c_1p8: ldo5 {
 			regulator-name = "vreg_l5c_1p8";
@@ -401,6 +420,62 @@ vreg_l11c_3p0: ldo11 {
 	};
 };
 
+&camcc {
+	status = "okay";
+};
+
+&camss {
+	vdda-phy-supply = <&vreg_l5a_0p88>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+
+	ports {
+		port@1 {
+			csiphy1_ep: endpoint {
+				clock-lanes = <7>;
+				data-lanes = <0 1 2 3>;
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				remote-endpoint = <&camera_ov13b10_ep>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	camera_wide: camera@10 {
+		compatible = "ovti,ov13b10";
+		reg = <0x10>;
+
+		avdd-supply = <&camera_wide_vana>;
+		dvdd-supply = <&vreg_l3c_1p2>;
+		dovdd-supply = <&vreg_l1c_1p8>;
+
+		clocks = <&camcc CAM_CC_MCLK0_CLK>;
+		clock-frequency = <19200000>;
+
+		reset-gpios = <&tlmm 93 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&mclk0_active>;
+		pinctrl-names = "default";
+
+		orientation = <1>; /* Rear facing */
+		rotation = <270>;
+
+		port {
+			camera_ov13b10_ep: endpoint {
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <560000000>;
+				remote-endpoint = <&csiphy1_ep>;
+			};
+		};
+	};
+};
+
 &cdsp {
 	firmware-name = "qcom/sm8250/xiaomi/pipa/cdsp.mbn";
 	status = "okay";
@@ -498,6 +573,15 @@ &slpi {
 	status = "okay";
 };
 
+&tlmm {
+	mclk0_active: mclk0-active-state {
+		pins = "gpio94";
+		function = "cam_mclk";
+		bias-disable;
+		drive-strength = <2>;
+	};
+};
+
 &usb_1 {
 	status = "okay";
 };
-- 
2.98.0

