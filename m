Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546865;
	b=14u/CRTANmX6SWGZyn+7pxeGOhqvmV4i7IQnA5VtK65E1+x/qmjay5P7jez/wyc7yElJ
	 ntWzMlJuq2UyiIXIDABAk3k4ip/DscLBfzgSNhnMutM04RCNy+2ECkKBA/hSOpD3H9PlV
	 +KG/y3Zx0kH4/Gnp+EKjiDp8HWVPKTpWPFSLyOf/aO5NVNoaf0StoPc1nK1RMjbgZlabQ
	 yG7T9t0VfUm5JIpKKRT1G7IuQe5C9wYPJUZasKXpdq8EdoHbO5sK6VoHiFUZ4s0QOtNxT
	 KbMGsSgGMlxkSwTJh8Lv6AfOTwmWnPghqggre5Bex81k3E4HGGEyXXZYJ+X30vAlZmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
	b=1fOp880Iq7qjk1G+KRGI5gJZLl3cPSZF8qfJ564+/u71aVFcFXufeCjNuFWb6Tt4qH9q
	 NAi2t3ZEzwTMSY3F5iEc3D9WFE6Cs2dWjkoNmMcWq8gsmDvHFvb3cwt6SZzJj4jmRH/f2
	 UgvBKycVacBbep5e5JXt/UNfS0Lc6fJjHhuF3eJ1FgMgqa8JI8CGXCR5yNsfE7x+ecsun
	 uPCvNJUavVQgVINt9s1FKvMmrpBoW1rqcd5WEYzpzO/qqlzDazE12dM/rsnpMvUbwT29j
	 QKTgLWiyzK491AsLnbVe/Jps6CWWsiBOFz8aeI5gksLeiZ2tUdyM51jphy08RS+FiKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qxvq3TLX;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F5560A5BCE
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F5560A5BCE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qxvq3TLX
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so1673072a12.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546863; x=1798151663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=Qxvq3TLXzZqgJGUZVz12a7A2noEcjE0Hz3WmDc01KTSOS+sR0icfbYJSY1FjsojdNK
         37hZie/IzfEIE7LVx6yGsWpzH6YZKDQ3JuT/PrelTG7ZnvFIHtEC50jFG0a0q9cPWIBX
         74iG0dAeDnsZuljhFs1ewY2IwsQfxlbFnic4Mq2PHb1LQ/SpgMVXESsSeoEuafLaezvC
         rDVq+O+md4D0w3H2AUX7vXgzzGmjpJ3YayQvONHXfFqKivxSZuMEGWxOKtkkYlsUmT4w
         InB8hGdsPL01gQ3As4jOkC7QxBnOVZF2jie3dvkClxtHz4nDMGnfxSO0VOq/7wTD0gGY
         c8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546863; x=1798151663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=A7i0oxWmIYi5LBAfzJtBKiZ+4E8F6vtoDpJHLIPumcMuwB5eHv0sVsNSHPKBNk5Hv/
         HrRL3WHmCmR23RHTJefb1HLGhyR0BqN3mNh8mcsORTSZxB4Ld6XGahoZerMvsHHDgxDv
         Nw7goVLpAs7nGJm/cXcPpmztTkK5pXH1jKtUFZm1/cvtVhJoMcuHhKH/8aZ85o55mdt3
         4HkBx5cKSkamyJD2le6cdTseK4bCLRcEzQSf5wAPx+8g2sg8oD/Ll71oZcSvVp8o/E7Q
         KoCiJ3l5nAFeWtIqjUJJ5ja4P5fmLzyk8XZCX8jvLUVF+OVl6SAKi1kMemSyAEXw4uuv
         H/xA==
X-Forwarded-Encrypted: i=1; AL+hErGHq7fZXHla0pTf2H+iUD22hmPbupYuOwLhVvd398HSMNJVo7EhX44Kw4cr4wnJxYIaSSY3etAYAInr@vger.kernel.org
X-Gm-Message-State: AB4q+uFJt4byF/4ZGZCeGk19FBSGhgTT6vCczP3BpM2/L7QkXKq2HQwq
	CQRSbRYnZtZXUD8hoaoo6hIY5bbwxMFAs4gTtWGj3HKwYny3z8gL29iu7/wpbFZlX/c=
X-Gm-Gg: AZFdTZeZ0Nms9Fw2A5Wboh7GdnMtpWhWXBc85l8aoTeWzqzUv7xGXJaDSpvWacglly5
	jAiHh372bjM0VGR0fblJxcZ219YtQNOc1KhxUDIY4dnPSYv/xWR4UDEIGI1k2o1PoBrXNZdBWpo
	cfWfP1aObIBHgCpvcWxXX+SeZ7yKEjOHl6dhi4xF2ObLOEyePwxDdP1/9Tl7Grt3Mo8NyVmEyJc
	tnaxOjXiyBOpnecvP5QhQRJI4C4NkVzZPSi6PZzjkl177eROQA+k4Aat6higQigD9gYVWbWDkKy
	6Gc4gdmU2CGu2uuS7ElzCERN4pZ3SC1Tn17fth+2C8/r6e32incysiuMS8x5pb6WF99mAKTPluC
	bPajNQY2iRLYk/uiJwAATQx8BIwb00qY+Yc6iVJ/VA0aW4+z46o3WSRQoTHCmPZxhrZ23bWJbh5
	jbfflytyiyYm1WPlj9bDIzSIcYmDb2OjnpevEOKlB/41hzWwiesVBH1jOogI4otaqoAw6BO763b
	dAmZjSHQoNhYxrHGxfa9OoGNc3gFbbHbz7DoCX8Pw/dWvp0uujz+aWAEpMIYWeAz0hTe5HSp7fP
	xXvAvJZppiBsrnXRl/fRTooMxTvBAxYL7ebzf618/lZLLlGWAWQrC9LMKpp/SdvCyRktYDuImk3
	yfShu5I3oBw/Eq1pPkY2zbXoAb3HhkTmKAEQlETU=
X-Received: by 2002:a17:907:c13:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c56a35c7923mr230381766b.20.1797546863372;
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:19 +0000
Subject: [PATCH v2 18/18] arm64: dts: exynos: gs101-raven: add power meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-18-662d53412758@linaro.org>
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
2.98.0.rc1.299.g237ac43ce3-goog

