Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662391;
	b=hzjRTijyaaGrCJGazPF/AiOJ/yBB2TUkSxUKpBiQ7lOoEwbs1DJ+bW6uOfgYV7LSiCIu
	 xPjykCRg8AWQhSG+oKW2m47TxvZhZvlqD1ZrKIsRnTev4sMkynNNdEvVb9rqRZqWC2Fi7
	 V0IMxAE01s5jXL0jh0qQHvjbdJN1DtRJPEKB5K+4MuupdZK444mGSnsWa/wQqdbOGOnDA
	 3RBBGaUbudB6s2A/QjzHa1C+CC8bJgkaKQ5BuRDUMxOZ9hfYWZI/lnkevaN0txkx69Fw0
	 dB0n4NcAmsf6v97pcp5+D+P2jUI9f+8Bl5J5G5fxGj1P1s6jQYf0W1nNAkGBBxhNtTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
	b=eqwGEzgiBdeBuqDmXHSoE1TJl1sTaGBok2W4kEnOmjiT3I4zfmccTMwOySIR/vI9Cdpv
	 ysPc+fwNQIR8tLMIAGpcbDrb2hgHINVYaKJ+UbXwdaBIJ07LwdGNTFhICsWvhae/nxEvR
	 z2Pyz/9lmZ5Lku3ZvaCk2zsS+dxEiNRgxcxWRb8Fe3RSgOn+bENC+SfnXlH67MGXmNQqq
	 Z9rv5pS+C5ESJg+ZdZEveq3ZIxzcgiNi0o5lPVJE2COMP9FHJJalnJa4Vu87cPB3toDfG
	 D284wlhiSYN/vfqv4pwfx/DRNkVbFESqCmeSuY1BisQEX/mXmd8eoIhJFSJyyXpipzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Am5OTGhx;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0D8606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Am5OTGhx
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so3943716a12.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662390; x=1797267190; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=Am5OTGhx2A3hRv1//z/oBhnJ2sDnTOREP5GFSyevMAqm96QoDdvrLiYTfgS0p8Q0uO
         gcvGds13AGH2tkCptBTfzgS2zfjUbwMEdYHuyC31tbVX206/hAQlcMVBlparkUqsPYAZ
         RM3SMRcPq1YBAF6CjsfIN6kNVK0iDjhSADwRvsDOQF7QYDT5MtHLhEb1+9OSk54ZOQje
         BU5C8x5PkuSVh+ItBV+R8Wy5U5G4Os2ww+RpI46ILx9G0/te5q7bolkPLzUJaiaR9XPZ
         ToBvU+XWhKLHcxl16rrs3Qc8Fw4lDJ4GCG/PdCp/mQURbXzY+nywxPZw6Q6jk4nXWJoy
         tW6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662390; x=1797267190;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=n+yeb7m++9vGfrcrKT18t748vY5xebR6Anoz9MSMpintX7YhA+buY6PxrUVL4RyeUf
         19FYqPauFxYWjuEgKN5Y0lLmf4I/+kmrAQ1lC6zoX5HylobIzQiljS9VurkP+TEu1MrF
         56Mj4+SU/3gvITd6Y8KP+TXuNQ+voxLxfHFgLvFfIJhKYb9Xc826sQqHYCA5MZSRPLTM
         rhAaAWge116MC9HqMe6LG/6U6V1w9XS21wFTNc+Nk+Y5/KULIrOJgUdMnoTws46Z9RGi
         iafyPUp94z7uIOz6QwlJODZE/26q05gT3ypWexOtwXkYWN3p3al3JuT4uCy4O5g0Fa67
         OfzQ==
X-Forwarded-Encrypted: i=1; AL+hErE+XPvMdRtVgkzBs6ITEJHWF5RRmdz5Nt6NHMIKIfyGjUYJMakEAtRIKhFAR7uCPanJZQb9Fu0wzhII@vger.kernel.org
X-Gm-Message-State: AB4q+uFFt87YitQu1sdHWDUmhLt2sPN7P5qt2XQZcZopzsE/H0E/73+G
	cDGbsw4LZmbtbcmiH/9mBnQMzNxudZgUHkei+kHRvYhCyTvgrr6edkmL7Kt0/WaihrM=
X-Gm-Gg: AZFdTZcOn8BPCBnCc+AEipxIFHoWtrXZb2wLqMX31LW0VzEEqJqDK+FaSZPJySU0fZW
	39aylN56a/DOriQddfb+iC17a5BtrerZwcjBLpN5DODUvWC3RcA1WtR8MGuiFKkUYGeFqNhM6hE
	m+4aUhdvwsd/+oMUoqHZcIhCzZzcEIWvFBYB2J3YmC29mlzArACm/gD83FXPnVMJ9sCtVcoT5q6
	5LZJ/YNWmqgjiZ2VPwzEFzatQpfnc1UwbrEs9fYy8SKkgQrDuIBBqGspV5mHgME/ijkOY5D3Tbu
	NiECCq2ZwJhvuGja28e7LnpF0QJQBPkwC57G/8c/CUFvp02xJyzGJK/w1T2lBtz9jlas8WmbssY
	7CI637LyKXTOH577riIWATZV/8REoZj2mZR0kUd3/b7jDGYJmP829N03AfnKmtBSqnxoqiagw0O
	LtzK3ypOGqElyEyp3qD1KUC8/oy3PWlsggA0TeVOmfnyAbdp2RzyDJrhjAeAirfhRCI+7XlFyZR
	ztWGzybr2npvGDby7QNBvi9O1MnLjoCeYKWFf6bgFk+X2JakY5VF8kBYPQMfN/jg+bYUdlORATi
	QARSR+nIPgLpruOILpA/+KohRaq+DgNb0DuVPTurz5lR++5kQ94SiiiDvhTyvzITAqKnal5uAlr
	1vM4N3YQt7fw3yoFBtA==
X-Received: by 2002:a05:6402:2353:b0:6bc:5f9e:cee8 with SMTP id 4fb4d7f45d1cf-6bcc0c29c8dmr5782239a12.12.1796662389731;
        Mon, 07 Dec 2026 08:53:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:02 +0000
Subject: [PATCH v3 2/7] arm64: dts: exynos: gs101: tune CPU thermal zones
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-2-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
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

