Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704857;
	b=S3HbPUdN7A2MgZG81cgCRmHTT7evNuSX54Lmn9YxsCVu0DDn4BE1hvNZwOa0QOX50xAa
	 U12nhEvX+s/1/qba2C9Y1oKVfI/vho5HbrEe82W0oaZD0NYkBlo7d9ecE+r0PC//VzbHl
	 ezhKupf8op+2nvpjI5p7VfKHUqayAHXL01DVf6AqTFdF1zzh8Ovp7gDcVswdyL1At3+qM
	 0KtAT0GzaAShDnfjKYMnvvKCkTZS1wI6wRJYgyjsYND8d3Hj2W3Ex7HW4LVfqVstQeBd8
	 uWm4+JfTtBMXGjJxjMkgA577fySgIdMehwMr8Bd8fsnoj6OaoO+mQraw+uiMdVeKRFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
	b=1ojEnV7fhf/s6GoRNbI5l/6qfieu1Ldkp31RZq9m9uZVrbt7JEjsTYQIygQxgb619XqG
	 GGPyQv8r1kGwl79z0XTdSY348j6O5cwVD23fRvhHqOy++fNK+ENa5JS/hf8FLFs02KowS
	 SAsVCZTNV9Xcslsi50fkAU/0hLOw2nPWsPypIjAsriLQKLCtcdr8TWpj2p+m5iLydJ6mj
	 UHd94WJQK/uq6dSfTBC8CXsTKk9Lkvroi6VKSV6qMNu9h5CODf+72N1r/N+IU3lBBydVZ
	 C1jKp71bJzxZ/d/p9UOkDLag2Prr2/ZIoG55NHwVmqndSvPfa0xhgazeVk6gfGiOYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=wDr1vRzb;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63548606A6A4
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63548606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=wDr1vRzb
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso8512801a12.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704856; x=1799309656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
        b=wDr1vRzbD66yRCz086HNxG6+ArO59Sncp+cfbZCWaRt6zs+dB1qui/RiHgjfDCgZ8q
         gqWeA3tmFwPXhh/dfeJ1Go0KtKqobjGI80djaahLHLlByEGgfhKkEGAN/uAaK/qNf8Em
         FhC7AnISrg/oDBUeiKqZ8J7MVtSJCGQDpG3kxv0FtncvbC6g7rhcr3hx2LIiYuXCvhhL
         iBqIMoAJrPzmopAnans/cnQ4Q2LEhym+36OegqQ5jwASAjrltV/LgTxpZkIRzAwBU0d/
         xvudRlIyCq6mJkixAX2A4uGSMfx1CK3JcUdomxlSxrayhh6PA5Y9YI93PbjWBBAbavKy
         7mWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704856; x=1799309656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
        b=j27A3bFcJhttVpMjVoQUCA6Nb9tNL2joTm02krSEsJyTokeAaAaJFYlunu2mML6DZn
         AQzu8z8aeSnBK3Fsy/F80bvwOHP0ntLTOuT7quPA/H1XOdOBgij1ZiZ/mBtXqt1mJqH4
         J0HmnVjbNGw5OLzxLIC53jJ0gXDRJO7y/1cMV3VG5cnvrO3v3eIyoDm/wrO63MbxBV1s
         QTsIjLAhdZw/lBonAvEv6ddKEu6qi9h+dUX59+xqoE4/6IaJCj23ZOVXnVZk+Wr857qj
         2fCJqwUtiYpvzl+HrpqrKUIRtlFnNamNiqkCsyx3yingg/LNuIrvCfcC7FxF51uRgcD5
         xETQ==
X-Forwarded-Encrypted: i=1; AL+hErHH10w3SxYhjd4ir68js4TfdW8b/hGHPZyLiBTDhmr3iaSCJs/UFEkHXOXmwuOBh3Zu6kUp1IJAQSuY@vger.kernel.org
X-Gm-Message-State: AB4q+uGuY5Ld1cAh8VsBBcc5JscgKEfh+AUV5MRfJRmGalCjRI2DctSA
	KPPbVtDh4NpURA2iLVHkW8TJYwirgw42/fSmIincyrcpaOyezeqorB6UTpcUfmTMACU=
X-Gm-Gg: AZFdTZfTz0h4wPBH291JUtVoVxwoHXN1gqBDbBPp3ZrH+B8UTBDMgdmUmvkPSz4XkvR
	KV6nm3sldrvMhyZ8hPROLHImN8FPumh+Zs+7UWRU4PP4L8tW3PpEaiI23BIbQDlT7slPeEiSclR
	d1Rhp0v6vjc+Dt24a3Ax/yAsU+hf6Cns0+VRRYufhPWlAxykq8sg9DIY08MUvQvjzoOJh1DVEAn
	R1mHVw4Wq70aIM1N1CLyYLw2t7m1rlAdN3A/7bcMQtB4dyWKD+Db8jutvFp4WE7iy9hP7kvL7vp
	2XrFqOeIZs5EB1f6Fc7e7BBL6TowU41J5zZfwZhPL8njC9gJVvlwpZonEAYzVrds8pfAIT/oHIb
	qy9azhg6cAzEaOxLh2wWiS5+FwN3oQO6mQIFe18Iqo5ugZJEOa8Qhq7N2eARWLeIacAD7l4RBF5
	2yiFwWJKghKVfWjkKXH6M3ME2jq1w39na4jRMeHgdOa7/7ScAylHZ9oAaUdAfmckGU8g8JqsnQQ
	ytEwteL3CVloEjacj/B+kUA/y92INZh42Ml/05ACjAC7aCzC9GCywZgw9niiTXnlTsX5M/zSBeq
	L0TRh8qgkM1J3xn5gvPn2ShUJM1URun07HW1HF+fBvdX/AvTTau0DGIfxGFiUUjONP+SHx6TDv6
	heTR4Xj2cxMQVrLw+e7z91x0YHQVCE4yP4IcCkN8vBNTUe98p/p2uhoAlex2Pm6Gs9yN4MFAxWi
	dW0GC9tboOa/SUbkGL
X-Received: by 2002:a05:6402:4513:b0:6ca:743e:f29b with SMTP id 4fb4d7f45d1cf-6d30083af83mr15501425a12.36.1798704855044;
        Thu, 31 Dec 2026 00:14:15 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:14 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:04 +0100
Subject: [PATCH v3 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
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
Message-Id: <20261231-px8618-v3-6-6d62359c07c0@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3933;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=C3Kie5wWhm3m6SRQ13kLrASzwBHuBTX58cRK9dQ2bdA=;
 b=Je3GWUjHno0+fYLBKUgaaRVRNFfFI+fsnW9XwuObBAOCyvB8WbHkH0H1DQILTX8Z1xljxioAF
 26bzL33+RdQCgkwQbdi9vD+L22qZYjXoWKytlRCrEDbNEFU+8h58A7X
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
 1 file changed, 101 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..96312586379a 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -58,6 +58,7 @@ framebuffer0: framebuffer@a0000000 {
 			height = <2340>;
 			stride = <(1080 * 4)>;
 			format = "a8r8g8b8";
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -81,6 +82,23 @@ lcdb_dummy: regulator-lcdb-dummy {
 		regulator-max-microvolt = <5500000>;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 10 GPIO_ACTIVE_HIGH>;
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
 	vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -816,7 +834,45 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* PX8618 @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 28 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 49 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 8 GPIO_ACTIVE_HIGH>;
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
+
 	/* SMB1395 PMIC @ 34 */
 	/* awinic,aw8695 @ 5a */
 };
@@ -848,7 +904,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +912,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1159,25 @@ xo-therm@0 {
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
+		pins = "gpio1";
+		function = PMIC_GPIO_FUNC_FUNC1;
+		power-source = <0>;
+		drive-push-pull;
+		bias-disable;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pmk8350_pon {
 	status = "disabled";
 };
@@ -1231,6 +1306,29 @@ platform {
 &tlmm {
 	gpio-reserved-ranges = <13 4>, <56 2>;
 
+	px8618_default: px8618-default-state {
+		ready-wakeup-pins {
+			pins = "gpio8", "gpio49";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		reset-pins {
+			pins = "gpio28";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	qup_uart1_sleep_cts: qup-uart1-sleep-cts-state {
 		pins = "gpio61";
 		function = "gpio";

-- 
2.98.0

