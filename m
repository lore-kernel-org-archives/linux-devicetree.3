Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349474;
	b=mSd2gabEXQtAXP8iHWbNO6vHmyH+vd4PtwsKxD97c2ARwAPlb7lIIYk06mMw8biKzzTr
	 +LTW3V+Balnjue5WMPjgtEyZ8hQtptAqSO/Hmw8vJ0f8KDfHguprosS0xg5UGad3Z11Oj
	 p61RLUdrCYcHea1XuwItQeEzrzPY/EyQHm2mvxowGOirHRG3Mkdqeyj1ROQ7PM/6gEr/Y
	 +WOxQsLSrowDhINKFx4fn02VCKwt8BJitUNg8tv1zHTuBnuCTEI8W4tVwtq4DY19rZjk2
	 Ze7nSJtNcAleN/zdWSZtrkmMI7hgT4HgrZhIclyvkidJnMNkfdjIb4891p+KBejHWTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
	b=VS5FUXeZik7Fjr15lQQYd6GEnXTxuZCMGepTWpfbaISNo+V0+sAfZhhKmLfMe9nosGOe
	 S6UqbQ89ygfsCnJGdjHtlJzxsQndbG8p6xsUEfaPduStVyUsivcFHj5AQbTRlD26bSyiG
	 8Le4JJlB3+SYVxnCDcdfdKPO2FLhHnDQJ6HME9/DecbVDvIaUn4inJd6mnhwGjkogUSqj
	 YvvsaV4QU+Af/WrJN/PoQUrBo3EM86q1MPvdKAiLKQpyeke71OP5SosJpvgfSMJdtdRob
	 5hXlGkGpA+yzetHx7N891UUE3cyFDUOMUH/7NNyEyhnv8TdObx+jpP1Ar4YFAzK8nlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QDvg+unu;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B2460A3804
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B2460A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QDvg+unu
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c530a7692bcso133697366b.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=QDvg+unuV78x7y46o4sQ30Qn7gezMGoSMEvv1xfUeZSqJtmKZaZh21flQrBwHKvEwr
         MdocMv/+G6Fx7VNDNMGqR8liLhzToHuOu9/M1iKzTpgwB0+NncKZhiaKkY+L5zZ5XTXL
         H+SlOSSoN13cBMtFCfiEF65u0/WnVx+bWibIMShdF7P8zZBXqRQe4bnhAx4tQcOwf4ik
         r8sM28VNSF8wJiVmJCFGAi2GxFU9A7ZEAGHl9XSyxywNB9lQeY/IbIoww9Ci/3VunGaJ
         1cqb67pUFdJEaMpfBHedhxSpF5YTVlqJMfW2WSVy45hOptR3F8iMqD5j85bXUym+hh98
         evCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=b3T18iJ2rTRXvfSw9bJCt61kDoyfzTfj1jWQ21YrE04yg8SEX58V6HI4iVNBk11DvJ
         +6FuDTBGpfj72n6hHBmmDli/jPe5++MDunzpR0nfpY8hV5KtUHg4l4sXzbXse4WSeL/t
         Csq+8oBGBuq2m/45zXc6LSUG+70VM/HVzqN+zZD64M+fvpYqe2MD7TY3QF876O4h5+Df
         BalHT6z2zHX97hVtOv7e9BcJLUEwv+57q3Obms7beJKI2SqD3KK60VP6mO9dKK0X/i8A
         Gwupob6bTBO0rGzKE74CLHfQA5Uwp7wXuoAl8loZH70jCBh4LkYRJHdgwpoVgkw6buPp
         QOSg==
X-Forwarded-Encrypted: i=1; AL+hErGBYACH6D9JZbPkMxvV+GDTACuajealved4lq41qOI7ZCYtl4jI3T3QSMldSaDXuCUT/MuEuxkb8khV@vger.kernel.org
X-Gm-Message-State: AB4q+uE5i2lt430b++aF8PPDpn0SERNSB8fjDxgxUDSrNLP+Eko3Fp+w
	1rnTyIWglkLyvcTnGgxLv4/n+XkjKgdEOLaXTjTqeumWw6SrQJQogQkN5HdfSBuapPk=
X-Gm-Gg: AZFdTZc96YnEr8yWjLQEBGBeWBfH8oRx3WsgWdaY+64PqgPiOY35eIYApCaoVcBiN5K
	hYy3/jxTRQm0zcq6zrzhRAHBuvFB1N6o13mM6VKvd5hU4ue/urEMw0XckPqxF5/lSWmxa3PLwsa
	XccVOUK1QYUQqsXe1pQWW6StD1fYbSHl8Gv2YQQE9fM5njjY+sdEviCN+Yc6gph5z9SSNxg36Qr
	gh961+4DiSOXCEbpCZBSIRZXXgmOdP18hX9y/QEayu+BkPDpSDiUbacTmgr9Hg6t0+YQXGJUPo6
	PeKXSQPuqt6x5iST4JnW72Xcdc1NQ+3lfTxCYcZnIArMNK9IsqBlAvP8FNY4Qb4kYtwBrJnhhY5
	2ok4N1L3CIYPEnOc0CnpdYEcGhGdrDHQc5dTwN6BpR0qiM+ocxkted/9Jpun2lQ79hddFH3Dxaw
	FsiIQgtaBliPfYAEVEYVOdlNjbYOec90NovMImCMr0OCaGgvm6yjNhbPTTH4Uv8rbX3GG7MNBk3
	7tZSLVfo5cShVgMU8aYwGA8JFBJGBtMsfBcEi356W3exXvrFqW9tIq2avRBCGHX51e43IkY0ory
	oWEOH0umE7DFIE5WGm8f+d6+E/lRGRDW5SYkpQlyt4ilnNnc2u7trbFYsmhzmMlOduSTZSOAQ7g
	QRnR1S8tj1lyVvLdCwORMSMpBV3M7qmDUwE91+sY=
X-Received: by 2002:a17:907:2d29:b0:c55:9a54:403e with SMTP id a640c23a62f3a-c55f3a7bd67mr747277966b.15.1797349470714;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:20 +0000
Subject: [PATCH 10/11] arm64: dts: exynos: gs101-oriole: add power meter
 and hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-10-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Oriole has two board-specific S2MPG10 LDOs (ldo14m as avdd18_tcxo and
ldo31m as nfc) and an additional shunt resistor connected to external
sense input VSEN5 of its S2MPG11 power meter (unconnected on Raven).

Label the two S2MPG10 LDOs, add the VSEN5 channel node
(vsys_pwr_wlan_bt, 10 mOhm) from the downstream DT, and add Oriole's
iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem, vdd_aoc,
vdd2l_mem, vdd_aoc_ret, vsys_pwr_display, and vsys_pwr_wlan_bt.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
index c5a3958c2320..f3ad7a1f8f49 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
@@ -14,6 +14,36 @@
 / {
 	model = "Oriole";
 	compatible = "google,gs101-oriole", "google,gs101";
+
+	iio-hwmon-s2mpg11 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_g3d */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd2h_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vddq_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_aoc */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK9>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK9>,
+			      /* vdd2l_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vdd_aoc_ret */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_LDO2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_LDO2>,
+			      /* vsys_pwr_display */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>,
+			      /* vsys_pwr_wlan_bt */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>;
+	};
 };
 
 &acpm_ipc {
@@ -51,3 +81,24 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg10_meter {
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "avdd18_tcxo";
+	};
+
+	channel@2f {
+		reg = <S2MPG10_METER_LDO31>;
+		label = "nfc";
+	};
+};
+
+&s2mpg11_meter {
+	/* VSEN_P5 / VSEN_N5 */
+	channel@2 {
+		reg = <S2MPG10_METER_EXT2>;
+		label = "vsys_pwr_wlan_bt";
+		shunt-resistor-micro-ohms = <10000>;
+	};
+};

-- 
2.56.1.987.g2ec0ab4260-goog

