Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349473;
	b=QzTSWXiVEX2fHkWjj6WEnZPY89GxWg8y0hZ06YwhWQCbf6K8uRSUUELHAQMCIBLGCmTL
	 upfCy33ZtBukgr1yJpKZPSvhlEI7JpyrApz6yrR4dsjfYHD7SeBjzhOQ7Prz6Wck634y9
	 x3V1O4e+ZZSoXyxv31C/fH3bLslwvQNFiTgz7a3hnfYcGw69IWuohlHc6fUyp/LYUqFtl
	 S8yNUUMZb7CtqPKBS27lgzjTfgiCFRrUE1Xwrkgo1nmjNVTyN9LfrD1Py1GLJaETWTUet
	 kmzr+S+pZSaoZYyO6mXU8MM4BEyTn6ONebfywtACmG6K4NszZGVVu5iLlqmpT09+K+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
	b=yJySm/rBaq7XWPAva0S6VChPr8if4edLm3W0XFPxsHnBiqzPrAS82PX8/MNrFjGNqOca
	 ZHRK+abIuAQrWQI/0XxFF0hD9CDgqniMDtkPCJTniza1EzLlldRAJQzDJJNNaqQLzxfcx
	 gmOd+kjjkblAS2fyGd8OSRuPJsR2WJg5afNFg3HeKzUMM2uCXo8MEZNoGRHVKA3BAcUsU
	 t2TtfpdRa5/btxua2NAM/SEDOd7iTUrW0RInz5U2wNSfNBc1n2WGD8631YvuwepUM8oQK
	 doXaYc9nMjbg+wIV8GZ2JqqJy/V1KWL6mtKiTNU+q91ojkanOebvr0dtYSEZRO1MgIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLCqIQ9h;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B9C60A3819
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B9C60A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLCqIQ9h
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c521de65d01so163145566b.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=HLCqIQ9hxvumZhdgEmaefLxtShgxdYDwM6VAB0WzU/bpWPk7kx+Qo1qASwToBvykb1
         i2Y/6Hn7R/3VQ71LggE5ye5VxrRD0xAGMzrBdP8RtlrjAZ/MedSzk9QyWXGDbS/X2c1y
         H6MB2I4OAEsoRmBM2tRjYIj/KaQa10KQ3zksODUMcCmyFw6yQsc44d5/xg6AOID1ylU4
         og+GcuiTqQEczmsIQJYS/vw5bRdL4nq29TGR8hkQRevEU9JGmbQ52Z/gab11xIShVk16
         OpzYEeQAiwYEZZ2WsnrDcykRS6upW7e02/GEpvbRx7VyPg1XMdxh8w7SUXaoUL5Y3cxU
         8YXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=Gimp+IohfiaVDG1i7PZKTT2bqo1nSXExjcGqJR/B+76tXoDnMz77C0ZnA2xhMGH3tC
         Vhhc+AGazKM8na2ImIRWK7kWHgeVrqasUCDPzD+Nj4gfjixUqRxUbevrNyCRF6WmzOiR
         jhes7GLJZnvP2Tdgy7sofDrIlOT+gRhF7sMuh7u68gMQKFvbpX3K/QdDu0/zfGgV14wB
         z7plkxMPzsJaBFBJssGxFBtwYUj9+wR0mp4cWYyhyWEABBBC1nxf3lXDUGVQa6hmWDwm
         JcEBEhclqH+lvm5aYDQqRSEwyFRzWzqObkSCQeffw7cJ9o035Z4nb16NSYZCZONl1Uxe
         S1ig==
X-Forwarded-Encrypted: i=1; AL+hErE6Rpc9mmM4mKdJf0HxHgH1eCZLp+6mML5domwyDHM+OnE//XRNoEwOUcm4boeJFookCKuB83FGeb86@vger.kernel.org
X-Gm-Message-State: AB4q+uH4StqQ1LD9UkEkJ99QOfxQHR7giYC+9zMpKydg5DujNYDpz3iM
	QkHjRua9xQhdJSvc36NcwYYF2yCb+2pH8deP8hOVNs4KzLXwyxOxwVTnqZko/VgJGJ0=
X-Gm-Gg: AZFdTZe385EzGyMzBDafifTzibaC2rTI+hQSDeb4uDvmi0yvb30wyCG70jXu0Ow499G
	IzSdIghS1ICgihCbcFByi/n3NjCtTICCCcAkvYpmSSQAC/KpDtqYEtsU8M77oXYBxW0dRYkJAA2
	/CbHBcyiJRcLWGk7YHVyY+NhVcpGv2lk20yowpgplNggt2gDweAG1sMqAU8DNrNQnoIizBljW8p
	t/0ILMhbJ1Dxu5ZU2bGmG67tlhWdR8nzAe9SO6ypu1YyopFTIDnkHarIPYA0zkcZHiDu9089XqI
	63MIfdUX7J7tEdJWqWwp8ENDUT0bM46pOvGMXIjsVuZ74RYWfQM8pCAWxc0tiaUmUhgipY+U4++
	dts0W+3ZO/81eq+z9m3ZsIYzLBXVJQ2gjURqRRG4kJoh/Fonr0l45BRzYMnCKTyo9IBuiPXCxgD
	6wJy184ylsVVIfcNK4y18FM0v/zmE04OIwEnDv7ftk6RPMKuoTTxamFdhWGUC11wllSZzx0g9Fq
	s5xYjfRtelKoSppsNtknMaRhIe0TRo2aCznHZDeEQIRSvn2fXXzCW72hobW/EmL/bbkQPWCSFAl
	eRUsBVX2PMaeOktrP4AhKc3hbe75JGIV0+y4/eUeSKxe3E3Z3ul/BvjnRWtS/g5FupBxGoig4xF
	whAoUAn/Ut9UtWOa+kR7cxVp9lZ31kdA98U801WpB
X-Received: by 2002:a17:906:4796:b0:c52:1b7a:5e5a with SMTP id a640c23a62f3a-c564afe44c2mr236104966b.5.1797349471551;
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:21 +0000
Subject: [PATCH 11/11] arm64: dts: exynos: gs101-raven: add power meter and
 hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-11-4e28d6b77caf@linaro.org>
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

Raven uses two board-specific S2MPG11 LDOs for UWB (ldo4s as vdd2_uwb
and ldo14s as vdd3_uwb) and leaves external sense input VSEN5
unconnected.

Label the two UWB LDOs in the S2MPG11 power-monitor node and add
Raven's iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem,
vdd_aoc, vdd2l_mem, vdd_aoc_ret, and vsys_pwr_display.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
index 7c4273796a22..d2ecaeac3e52 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
@@ -13,6 +13,32 @@
 / {
 	model = "Raven";
 	compatible = "google,gs101-raven", "google,gs101";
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
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>;
+	};
 };
 
 &acpm_ipc {
@@ -47,3 +73,15 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg11_meter {
+	channel@14 {
+		reg = <S2MPG10_METER_LDO4>;
+		label = "vdd2_uwb";
+	};
+
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "vdd3_uwb";
+	};
+};

-- 
2.56.1.987.g2ec0ab4260-goog

