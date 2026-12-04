Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378728;
	b=g2eEWdfyAwUVg6MDjeDTg6drW6Tprr3FBTMqF0elEh07U8QaTh6Cg/y0gzy9MLhTAGg9
	 M6zyLhmNkPJ/U26OgZlmf06SQDO3KoT5yHVwyvyLV0FVUeyEqOaIsU8aDWPn9YVzsZzdn
	 esq3CcQNsDyYz2AXY17OR4rk+Y+9JSM8PE6OHN0n5E/2rpVfSaHuKeaMT3h7NmqzkLOu0
	 QsJRSoh5ODwdmlXB6XI2Bmj9sjD9K8yWlFftUdzY+la6TcbJka5WaHYj5jNu8dO1rGE5R
	 dbIAX6TrWZrQ52q/pn5aZ7mINodfRCAoeenxDsY0a1EAKeKB28QolxjnApg5bL4uUKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
	b=TaXCYi3w0jQs6alpNm2WMkbL3BKyFhOYILM6LQoKYX7lzpRENPHRpMbUM7bvY3n3PjPC
	 n5UEsw2pxdyA/LrzVStqEMUqycdPJtLGSYSm3MCDqMXtHjiVJdv0tearmiffxV9BAvhqV
	 xTCOvjJ98h/D9Ua6Z9S+EuPAoTemnVBxd4kZ7IouLe3vKL7qfjZB9lpbmNWvOd3vp39FQ
	 Rpjc31eiRQDqttKtprKvbK3xJtd6Hst8rzbuyOTSLD/ivm3Y3f07Xwi+hdXNoaIKIqHZr
	 anPGyjTn4Rw4eb7zUC9MV/BhaGcnyaSglG78dpQtJQo+LZdEeRCujQhxW0P/ESuct8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="wJSpw/XD";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3715E606A33E
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3715E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wJSpw/XD
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5127c7abd5so139937366b.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378727; x=1796983527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=wJSpw/XDbcZPH5mpVMucbXocc5h+seCojElZ+aKiFzHl8sThY5ZYDQFW8TWTdRYBUl
         FEtnoH/EVV69uS9Wl02NNSCMa840jKBK0w4gyU6P4woo3KEFRifkXls/LZcGFiogkFhe
         75dx+pTCzWb6ilk4VfaPQsQgzSTr7ACrgzyZowNOLGskmFiCoaI/Mwp/YCkO8X4/8m9w
         dX3tDNw/ClQ4sBGEf3e3yzJkRWaguZHQ0KBQlZH7dAGYiCI2juFgQxy1jJmqOT2HKTg7
         DotEO32B2E3b1JgmjWnkIsJzrS4awIPCkX0Y13tIifcnJZz64DhlqEmsHKIav5Ty4Pm5
         2cww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378727; x=1796983527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=dt4eVJwOzpHA72xfcPBeZOI82kSJ9xxr/YeCLZ9k8BDiU5RCjCq1rCUOhh8jyhEw3i
         YQX02iWBA4opGR6i/gSgd4zJmDgfGJorbVH9AtcRCXWkppQCoBReBTMtmfhdSuBSTqfY
         wJzrkT3EZGELdGwm7a+70VSYImLdRTI8Dmt5VKMgXcmuneTISnFAX1Rmp0HQJIebYuXm
         a1rDBRnilDmn0xvb01GLaQrj148qp+uzF5lB19h+wmTSy5Z+3uRAffKzaOZwIHQ6kswC
         HtxK2LEKaU/Y8ha38gLIOhHc7nAxOfI5L94rWS1eFRoUMDn3W93jce5k2jXfqpceYU7p
         Je4w==
X-Forwarded-Encrypted: i=1; AL+hErHAFrH6ZikNONLXi2pkgtHxPnVnhln1yp8V0O8rZ8qGdMjxlTEO+ucCp1flV5q/d1yeo1kJl4aM0WPv@vger.kernel.org
X-Gm-Message-State: APuU4Z84+wsd3aeFu9k2qsALoWq/D+Rcnc1J2rdyvTyQdRyP7HoBCi0N
	LVy4TU4iY4m4QJA7zGaf/vgI/FWcLMm9ApLt1AfhwBYEvvLu1VbnuLe+QELWrEcp2Is=
X-Gm-Gg: AZFdTZcnXbPk88VFwFugNua0w4JKivzoAniUft7nh3ZkIh0wAcLU6WZTjNY/eMozOhO
	CcPMHb3hwvda99Sk7X7pAMBk4OPAqaN8/V/hSNGo7g5rprl1bWbuI+oX5ZUzdPvnUp9gmrDE3jm
	kQ4d+kP31GdxsnsTjr8Q4YGl/xCcs3C3xZNPqEdcbDsTD+hxO9bUJ4PmBkCSQlrNTOTbmbm14T9
	jd+CVFFYYpuSvqJ7Zzw97fI9Te42KAi0jIvAuV5AzDt7kARZJYJ3JaW+wl9B/lscV1WJfJg8PG2
	kf88Z3mJa/OTWgdBErFLGQS/cGda/QTqPwXxNYzZH70tSwCWQRRWY8SxwaW3lG+8/YY3SF5lo96
	fOBkZcX78Z7OdaLoQqoNqCIJ6A1Z837h1MrTa3pKeC9+QbtAYAa45aEK84I1Sq1FuUQrydLd7Dv
	oRFil9h//rQE9C1LDDd7yM5R7ijuDjB4N3VotE5w/ww1BaFr1NvELxxWkbzoeUph65OMBt8j2iK
	xUfv4KBPvs1tTWkasyNowFaMBUdptdXjlMsN41qHCwL9s6e7n/6GxcnDDpq7kakqeDAg8kFX94q
	ZQvSouYj0opIG7qCvFuElGl/xh7AQkZfu23XfJSmjQ50Zn0dEUsDm95PWh9pl9bOiWDT714JNQF
	JsPpNK+91wrj5+Hp+N2aKSrYrNfjdaArBRkVb/B8=
X-Received: by 2002:a17:907:790b:b0:c41:960c:8c62 with SMTP id a640c23a62f3a-c52625b552amr87400666b.30.1796378726686;
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:24 +0000
Subject: [PATCH v2 2/6] arm64: dts: exynos: gs101: tune CPU thermal zones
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-2-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The GS101 CPU thermal zones are polled every 250 ms while a passive
trip is exceeded and have no sustainable-power.

A 250 ms polling period is too slow for these clusters: on Pixel 6 with
both Cortex-X1 cores loaded, the big cluster zone rises from 85 °C to
above 100 °C from one sensor reading to the next (about 13 ms apart).
With all eight cores loaded for 60 s under step_wise, the big cluster
zone reaches the hot trip at 100 °C, where the hardware throttles the
CPUs. power_allocator recomputes its power budget only on zone updates,
which outside TMU interrupts happen once per polling period. Without
sustainable-power, it estimates the budget from the lowest OPPs and
keeps the big cluster at 851-984 MHz for about 90% of an 8 s dual-X1
run.

Poll every 10 ms instead. Add sustainable-power, lower the switch-on
trips from 80 °C to 70 °C and raise little-mitigate from 90 °C to
95 °C; these are the values of the vendor kernel's gs101.dtsi
(sustainable_power, switch-on and control temperature), and boards can
override them.

The vendor kernel polls every 50 ms. 50 ms suffices for step_wise, but
not for power_allocator: with the gains it derives from
sustainable-power (100 mW/K above and 200 mW/K below the control
temperature of the big cluster) it oscillates at 50 ms and at 20 ms,
and is only steady at 10 ms. The vendor kernel's own controller uses
60 mW/K. Using the vendor's k_po/k_pu/k_i/integral_cutoff gains via
sysfs stabilizes power_allocator at 50 ms (5-7 interrupts, 92-93 °C,
1.05-1.11 M iter/s), but those gains have no DT binding.

Pixel 6, non-debug kernel. Columns are TMU interrupts, peak temperature
of the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second. Measured with
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" and
"thermal/drivers/samsung: acpm-tmu: add .get_trend()" applied; all rows
but the first have sustainable-power and the updated trips applied.

Both Cortex-X1 cores loaded for 8 s, 2 to 10 runs per cell from up to
three boots:

  polling (ms)  step_wise                  power_allocator
  250 (before)  2-6 96-99 °C 1.01-1.12   29-30  81-89 °C 0.48-0.52
  250           4-8 95-99 °C 1.01-1.12   30-32  91-93 °C 0.80-0.87
  50            3-4 93-95 °C 1.09-1.18   97-116 91-93 °C 0.87-1.02
  20            3-4 91-93 °C 1.06-1.15   5-202  90-92 °C 0.79-1.09
  10            3-4 93-95 °C 1.08-1.18   4-6    89-91 °C 1.03-1.14

All eight cores loaded for 60 s, 1 to 7 runs per cell:

  polling (ms)  step_wise                   power_allocator
  250 (before)  11-75 100-101 °C 0.68-0.74  368   84 °C    0.42
  250           44-46 101 °C     0.69-0.73  162   99 °C    0.52
  50            5-6   95-98 °C   0.75-0.80  573   97 °C    0.51
  20            5     92-94 °C   0.71-0.79  5-389 91-92 °C 0.62-0.78
  10            5     91-93 °C   0.70-0.79  4-5   91-92 °C 0.69-0.77

A zone is only polled while its switch-on trip is active (above 70 °C
until cooling below 68 °C), so an idle phone is not polled at all. With
the switch-on trips lowered so that all three zones of an idle phone are
polled continuously, polling takes less than 1% of one CPU at 10 ms,
and the battery current rises by 42-49 mA at 10 ms, 20 ms and 50 ms
alike, and by 24 mA at 250 ms.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index b81c332e6c42..4be34b4087c8 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -12,8 +12,9 @@
 / {
 	thermal-zones {
 		cpucl0-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <200>;
 			thermal-sensors = <&tmu_top 2>;
 
 			cooling-maps {
@@ -28,13 +29,13 @@ map0 {
 
 			trips {
 				little_switch_on: little-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
 
 				little_mitigate: little-mitigate {
-					temperature = <90000>;
+					temperature = <95000>;
 					hysteresis = <5000>;
 					type = "passive";
 				};
@@ -54,8 +55,9 @@ little_critical: little-critical {
 		};
 
 		cpucl1-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <1000>;
 			thermal-sensors = <&tmu_top 1>;
 
 			cooling-maps {
@@ -68,7 +70,7 @@ map0 {
 
 			trips {
 				mid_switch_on: mid-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -94,8 +96,9 @@ mid_critical: mid-critical {
 		};
 
 		cpucl2-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <2000>;
 			thermal-sensors = <&tmu_top 0>;
 
 			cooling-maps {
@@ -108,7 +111,7 @@ map0 {
 
 			trips {
 				big_switch_on: big-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};

-- 
2.56.1.915.g69d5ec7298-goog

