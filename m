Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546862;
	b=wXx0Xqmd/Y16g0HNyIAJLH77M0gi4OK0VVi+psYGOcM/tQM/oLJsqcCt6V0yDKRr30ON
	 1ARPMohdX9hdvQuDUpGpyfuVTspd1vti6nlYbcyc5phbWAe7wcc4vBMuLPDjm+FXAQl0Q
	 NG48RSF/aRs952U5jrpQOGFw7jQyvMdqABkpJADzruIKcwU9hi+JVUr8AQHsJ0Kmh6zL4
	 /AOLWTr2xzGbHY8sd1m6sqYWUDouggL1D+VrBgHpgIB8DOW2TNHBMa1ZlTRI8xv2cS6j0
	 J4z9lEGmXMRK/PJB8dWCiRlHVrhdW1fK5CCXsLemS9C2SLFA3Crou1L8c6Vpex7QyzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=o9J8hOPVSNYyBTNVnvWOAcC3HsPAKYH8D8TkmBIBu4o=;
	b=dz+fCHw1ldb3wcoaiIyE+zHpd7sLUHFOZOiQlR8cL61n+gfDTE7Prn1p/rWv6+VHBsDE
	 gNlfnNPbC8syZG6dKat3SUhR/fQMwaroFPN/QSaM521G67ZDBO4jKeHe/c1hvDLhufvoX
	 xzUjmybrQuuRXp6taoZje7eKbqQ7LV3N4ECU45TQwplb5CoXVaHMasdR/p6bAlUncHDze
	 GCL9/SGaKwTkT5ckHtfhbC9aWdItJkHUOJNrALUYwFiSCXrUwJF9gRH1xB23nrwLFtNsn
	 l4+9rS6yKkblD6U57NolDO5P3QWhX77KzFtw3OYyeNoPo88NY8b3513DAODTpVgtKEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gtzOwPxS;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FF360A261A
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FF360A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gtzOwPxS
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c566b9e2899so243822266b.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546860; x=1798151660; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o9J8hOPVSNYyBTNVnvWOAcC3HsPAKYH8D8TkmBIBu4o=;
        b=gtzOwPxSZ734KtMNqJFsbYMSpVCY5raXFWr6uGtI/H0I4uKKXqm8oVOgd2j0HrSva9
         zgmt0YM8j9CcfPAuex8ePLu5TIlntE0vaRRgrh6jQ3uI0ns2FJ11MV61W76sy/9nOrTT
         T455ubXZRQ/+txKSykWtIx7K6WuPIXpjnRe/n2WySv5b/loWJDmc7UjoD3jKFnAWZDR0
         MZPAs+s4s/Op75Ih3SAFG5qACQ63jCRrS1ihEWpADt08fR7eHFgs2bB0yd9vQCCVI4B1
         P0XhTVM30AaXYqCvynFqes8L9ymDbOa0P6vE4b7g5UWN1fPqZ4z26h/jAodqrtcH9OHL
         xm9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546860; x=1798151660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9J8hOPVSNYyBTNVnvWOAcC3HsPAKYH8D8TkmBIBu4o=;
        b=hKfANMOHne4s6gMFHoUXA+cb8xJEgfgB7kEfbdIgk7TDuODiHB2TJ5ogHNg/z7WBSy
         ZrMbNmQ6q8+3j6KtC/PRuReiyOJ9fgIan9zHXv3b6Q5re2XCwyU7SGuL2eMGeLa8wY7Y
         Dd8Vy08xOhzEM/8TMp6DtEGSD+xmbNWeyJVqF8lUrrEPChuCw750t87Zuwm5frjwZ0gp
         jVn+7kxjD7l30linyagUje2hh3mddDh1XwCHQSeNqiB6UWW5HHnyTIngCNobbl+UwgOF
         KnF10vPw0+wQ0C8Gj5I/IOI1S7d76gbqJpr9p6BnS9vbL+J2NpYSYZTCYuQqQqz/uQqU
         TAIw==
X-Forwarded-Encrypted: i=1; AL+hErE3b8CQM8XWC2EhMl+E3tLiS4ZXM4FuSVAOsLi1xXHMR0Q7USOT3rfWBUy8qh0orv6y6dN1GAp/WjMT@vger.kernel.org
X-Gm-Message-State: AB4q+uFniaL2YvmImAB24r5Cu2g9PI6iryBLesVQxAUPKn2vvgRVw3vL
	yXUTnBwWpWVUiefwW0SIYSwi39WwodD1xSfNmvuKCi7uH8m/KdqcXF6YVojhIPNPe7Q=
X-Gm-Gg: AZFdTZeIojjflccLLQgTmCZi7QFLY251hcazfg5ewq+0YaYcLTJ/YeQTtk1W6g8tQxW
	dmMogOCvnU9d/AQixXb618Y1w97kiUKYrgbF4dH8fV5/sZwqrRkgco/0/18zReoFod3qxJ2jRvv
	kUmlod9OG2g6wYh29AyX/N9p3Jm5h+D/xgYLahesfpelZqMoWVAyFYeQPr8P6qcsWprK7+1n5CE
	7gkbl+DFa6WalfrURQmhFGn/JunUKhGo7zeU5wQh7H/5qOTJuizFX0C/p5T9u2OVHdqXtyQzC08
	Zs0Sb6iq+0D+/oKkIjHLp3XVaV0uU2JMYOdwJIh4hYqXaMUgPNlxZsbvJ2xfOoW8c1FaqOnzb0t
	/5/L69Cj1cCkUyiGiQQujUpThz/UFF4nZ3zDqT46u8izf0ahZk74bBwHLQ6w8VYrCyk1YRFj4o/
	jspqEoMPL5zM5dkQMAmD8G2fjjpuh+aB2YhMsXWocfjwheK574zqQBXAyNf8ITNnnOMzm5UHOEI
	rKZIk7sMGuH2hyX5SmJGV/ZaZidYzf5K5ZLLAuSxYFIAwNYMq4AFCUFofV2OSJpjMwq+55vA5/z
	kehN8b3pWepbjzZAC384yk5BLoYzfvVo02CWDEXhFdkoJeTVZU4rf3YeV1nkqPKEULzruHgTPyk
	87FVfqjLkLUislgAXXQfqOYMpdtUjd1d7AQfBUsw=
X-Received: by 2002:a17:907:86a8:b0:c52:7180:8abf with SMTP id a640c23a62f3a-c56a378877cmr222936866b.49.1797546860377;
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:16 +0000
Subject: [PATCH v2 15/18] arm64: dts: exynos: gs101-pixel-common: add power
 meters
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-15-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Add the S2MPG10 and S2MPG11 power-monitor nodes, label all populated
common regulator rails whose schematic name differs from the default
regulator name, and describe the external shunt rails common to Oriole
and Raven:
  * S2MPG10 external: vsys_pwr_modem (VSEN2, 5 mOhm), vsys_pwr_rffe
    (VSEN3, 5 mOhm)
  * S2MPG11 external: vsys_pwr_display (VSEN4, 10 mOhm)

ldo3m, ldo4m, bucka and buckboost already use those names by default
and need no channel node. The mmWave shunt on S2MPG11 VSEN6 is not
fitted on sub-6 variants of Oriole, and no mmWave variant was available
for testing, so VSEN6 is not described.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 312 +++++++++++++++++++++
 1 file changed, 312 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index 13cc8a90a3b3..e6d6e0c90bb6 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -9,6 +9,7 @@
 /dts-v1/;
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 #include <dt-bindings/usb/pd.h>
@@ -137,6 +138,195 @@ clocks {
 					     "peri32k2";
 		};
 
+		s2mpg10_meter: power-monitor {
+			compatible = "samsung,s2mpg10-meter";
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <2>;
+
+			/* VSEN_P2 / VSEN_N2 */
+			channel@2 {
+				reg = <S2MPG10_METER_EXT2>;
+				label = "vsys_pwr_modem";
+				shunt-resistor-micro-ohms = <5000>;
+			};
+
+			/* VSEN_P3 / VSEN_N3 */
+			channel@3 {
+				reg = <S2MPG10_METER_EXT3>;
+				label = "vsys_pwr_rffe";
+				shunt-resistor-micro-ohms = <5000>;
+			};
+
+			channel@4 {
+				reg = <S2MPG10_METER_BUCK1>;
+				label = "vdd_mif";
+			};
+
+			channel@5 {
+				reg = <S2MPG10_METER_BUCK2>;
+				label = "vdd_cpucl2";
+			};
+
+			channel@6 {
+				reg = <S2MPG10_METER_BUCK3>;
+				label = "vdd_cpucl1";
+			};
+
+			channel@7 {
+				reg = <S2MPG10_METER_BUCK4>;
+				label = "vdd_cpucl0";
+			};
+
+			channel@8 {
+				reg = <S2MPG10_METER_BUCK5>;
+				label = "vdd_int";
+			};
+
+			channel@9 {
+				reg = <S2MPG10_METER_BUCK6>;
+				label = "vdd_cpucl2_m";
+			};
+
+			channel@a {
+				reg = <S2MPG10_METER_BUCK7>;
+				label = "vdd_int_m";
+			};
+
+			channel@b {
+				reg = <S2MPG10_METER_BUCK8>;
+				label = "lldo2";
+			};
+
+			channel@c {
+				reg = <S2MPG10_METER_BUCK9>;
+				label = "lldo3";
+			};
+
+			channel@d {
+				reg = <S2MPG10_METER_BUCK10>;
+				label = "vdd_tpu";
+			};
+
+			channel@11 {
+				reg = <S2MPG10_METER_LDO1>;
+				label = "vdd_l1m_alive";
+			};
+
+			channel@12 {
+				reg = <S2MPG10_METER_LDO2>;
+				label = "vdd_l2m_alive";
+			};
+
+			/* ldo3m and ldo4m keep default names */
+
+			channel@15 {
+				reg = <S2MPG10_METER_LDO5>;
+				label = "avdd075_tcxo";
+			};
+
+			channel@16 {
+				reg = <S2MPG10_METER_LDO6>;
+				label = "vdd_pll";
+			};
+
+			channel@17 {
+				reg = <S2MPG10_METER_LDO7>;
+				label = "vdd_hsi";
+			};
+
+			channel@18 {
+				reg = <S2MPG10_METER_LDO8>;
+				label = "vdd085_usb";
+			};
+
+			channel@19 {
+				reg = <S2MPG10_METER_LDO9>;
+				label = "vdd18_usb";
+			};
+
+			channel@1a {
+				reg = <S2MPG10_METER_LDO10>;
+				label = "vdd33_usb";
+			};
+
+			channel@1b {
+				reg = <S2MPG10_METER_LDO11>;
+				label = "vdd_cpucl1_m";
+			};
+
+			channel@1c {
+				reg = <S2MPG10_METER_LDO12>;
+				label = "vdd_cpucl0_m";
+			};
+
+			channel@1d {
+				reg = <S2MPG10_METER_LDO13>;
+				label = "vdd_tpu_m";
+			};
+
+			/* ldo14m is board specific */
+
+			channel@1f {
+				reg = <S2MPG10_METER_LDO15>;
+				label = "vdd_slc_m";
+			};
+
+			channel@20 {
+				reg = <S2MPG10_METER_LDO16>;
+				label = "vdd085_pcie0";
+			};
+
+			channel@21 {
+				reg = <S2MPG10_METER_LDO17>;
+				label = "vdd085_pcie1";
+			};
+
+			channel@22 {
+				reg = <S2MPG10_METER_LDO18>;
+				label = "vdd18_pcie0";
+			};
+
+			channel@23 {
+				reg = <S2MPG10_METER_LDO19>;
+				label = "vdd18_pcie1";
+			};
+
+			channel@24 {
+				reg = <S2MPG10_METER_LDO20>;
+				label = "vddq_aoc_pdm";
+			};
+
+			channel@25 {
+				reg = <S2MPG10_METER_LDO21>;
+				label = "vdd_dtls";
+			};
+
+			channel@26 {
+				reg = <S2MPG10_METER_LDO22>;
+				label = "vci_disp";
+			};
+
+			/* ldo23m & ldo24m are unused */
+
+			channel@29 {
+				reg = <S2MPG10_METER_LDO25>;
+				label = "dvdd_tsp";
+			};
+
+			channel@2a {
+				reg = <S2MPG10_METER_LDO26>;
+				label = "avdd_ts";
+			};
+
+			channel@2b {
+				reg = <S2MPG10_METER_LDO27>;
+				label = "avdd_udfps";
+			};
+
+			/* ldo28m .. ldo30m are unused, ldo31m is board specific */
+		};
+
 		regulators {
 			buck1m {
 				regulator-name = "vdd_mif";
@@ -441,6 +631,128 @@ pmic-2 {
 		vinl6s-supply = <&s2mpg11_buckboost>;
 		vinbd-supply = <&s2mpg11_buckboost>;
 
+		s2mpg11_meter: power-monitor {
+			compatible = "samsung,s2mpg11-meter";
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <2>;
+
+			/* VSEN_P4 / VSEN_N4 */
+			channel@1 {
+				reg = <S2MPG10_METER_EXT1>;
+				label = "vsys_pwr_display";
+				shunt-resistor-micro-ohms = <10000>;
+			};
+
+			channel@4 {
+				reg = <S2MPG10_METER_BUCK1>;
+				label = "vdd_cam";
+			};
+
+			channel@5 {
+				reg = <S2MPG10_METER_BUCK2>;
+				label = "vdd_g3d";
+			};
+
+			channel@6 {
+				reg = <S2MPG10_METER_BUCK3>;
+				label = "lldo1";
+			};
+
+			channel@7 {
+				reg = <S2MPG10_METER_BUCK4>;
+				label = "vdd2h_mem";
+			};
+
+			channel@8 {
+				reg = <S2MPG10_METER_BUCK5>;
+				label = "vddq_mem";
+			};
+
+			channel@9 {
+				reg = <S2MPG10_METER_BUCK6>;
+				label = "lldo4";
+			};
+
+			channel@a {
+				reg = <S2MPG10_METER_BUCK7>;
+				label = "mldo";
+			};
+
+			channel@b {
+				reg = <S2MPG10_METER_BUCK8>;
+				label = "vdd_g3d_l2";
+			};
+
+			channel@c {
+				reg = <S2MPG10_METER_BUCK9>;
+				label = "vdd_aoc";
+			};
+
+			channel@d {
+				reg = <S2MPG10_METER_BUCK10>;
+				label = "vdd2l_mem";
+			};
+
+			channel@e {
+				reg = <S2MPG10_METER_BUCKD>;
+				label = "vcc_ufs";
+			};
+
+			/* bucka and buckboost keep default names */
+
+			channel@11 {
+				reg = <S2MPG10_METER_LDO1>;
+				label = "vdd_g3d_m";
+			};
+
+			channel@12 {
+				reg = <S2MPG10_METER_LDO2>;
+				label = "vdd_aoc_ret";
+			};
+
+			/* ldo3s & ldo5s are unused, ldo4s is board specific */
+
+			channel@16 {
+				reg = <S2MPG10_METER_LDO6>;
+				label = "vdd_prox";
+			};
+
+			channel@17 {
+				reg = <S2MPG10_METER_LDO7>;
+				label = "vdd_sensors";
+			};
+
+			channel@18 {
+				reg = <S2MPG10_METER_LDO8>;
+				label = "vccq_ufs";
+			};
+
+			channel@19 {
+				reg = <S2MPG10_METER_LDO9>;
+				label = "vdd_gnss";
+			};
+
+			channel@1a {
+				reg = <S2MPG10_METER_LDO10>;
+				label = "vdd_gnss_rf";
+			};
+
+			channel@1b {
+				reg = <S2MPG10_METER_LDO11>;
+				label = "vdd_gnss_aux";
+			};
+
+			/* ldo12s is unused */
+
+			channel@1d {
+				reg = <S2MPG10_METER_LDO13>;
+				label = "vddq_mmc";
+			};
+
+			/* ldo14s is board specific, ldo15s is unused */
+		};
+
 		regulators {
 			buck1s {
 				/* multimedia */

-- 
2.98.0.rc1.299.g237ac43ce3-goog

