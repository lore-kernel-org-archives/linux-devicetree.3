Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131190;
	b=Hfp9ppU5HPBA2xQFRaXTCnJtaMCynsdETpPi85GzKg1MMZVzgfa0rvCD0SHb7yOfrXq5
	 h/tpjgf7kS3HZkXNUwBw4ffGLM6G7xR64GGwJ9QkzdrJP1iroX415QiPgZa4EEg5biirf
	 9gk4EKuzbOProxcSr/dtpOEe3eMigx3aBaAV5/eKLqqajpwKQbTxZZW+4BjnJIAlkyeq/
	 BMzmkIRPXZv+2sysZwX8dtGp0j/6NUdW1x7WHiKDXLfCZufh+BKNI6ixQUM/yfO5MzJz6
	 +LvcyMVP/5UVrf3rXNJkU78s/MVIXJM23y7regYAyEsCAkR4aN5SKdxt1ulC4hMBkTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=c7YnRgUDDwG1IJQjVtyKX8+7fj2a+KhjS1hrwtJwJUM=;
	b=1aVaKJ2NCEOj36phZuCKi8fwjF2kcGORuAp309fW+rvkNp0IxuIzFI0wAiml7qaf9eRw
	 FVPkuGgQFJe3/bkkEjKrTBL9PseORCbmDFy15b/rwXQB0faph3fiyz7lc0MBT5vw1uO/q
	 8I1v52rwf800EpkDT4d/oGoRvieOAKzMWp8r1UYMslL6ddA9XrAU5Nk2Sa5Jw4i1CpiiK
	 HtVNGAAfrdReWp+g3tbw8M+K0x7lnI9yMuaMVMk+oQowLA6La/51Eeu6Fg9aIb751OHwK
	 SpY5/lSgTm/XeowFmLjmguw0PJ3Ps19xaYxonA0OjPEZJjcEfGocxi5nS4RvCVBdfWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rPzaJULy;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE87606A682
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE87606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rPzaJULy
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c51bf011392so788976066b.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131188; x=1796735988; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c7YnRgUDDwG1IJQjVtyKX8+7fj2a+KhjS1hrwtJwJUM=;
        b=rPzaJULyZzNd6E73QOmi6PRhjhlKz1s+J1T9H8ASoDFTh0yoM0DZgyH6JViWYMLBlH
         FO23FTDIbDDMS80VXavxF5dyp9Q3ZVn1v3CtO0nMsVEhrxpTRzUmbAZatuMXAe3iumey
         JC/hHJ11zGb2GcNBtU2z7ZgZeB6sAQAxSHbZAnq3NFnwOVlbv2+g10Akz+kVkVXTq/FY
         t0RWEfwPZKMNBDGQWrst1ICyURubVmVpIZeBRezxr/BO2GkEqz9NT7StX3uQ2Xw8kzXE
         wsgMKp3RJoJOSsaku7oZGV+LQdSNnItUlidFYviaiS0u2Gcd0GJHwZroA9xj436PcvBi
         w7tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131188; x=1796735988;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7YnRgUDDwG1IJQjVtyKX8+7fj2a+KhjS1hrwtJwJUM=;
        b=r1TlnUcKDPuGLQqDXq4ykP8+opHTyKtRZwMJQqZL5SJbnq6tMXbwaan0kqmXx2kozc
         lOU4+sIIaInf2AQG72ZvOaA/oU3ZhxfJ4PYbBO3Hs8vRJk7AzW1smieo2d82/eQn/fN4
         Ywxkt7T14jjbscFVsm8PJx+XZmnTf9QNEs8a1/x0dMXKURR5frzLpljuPAgolDbtkqAK
         /uxK2TjFYDI9lSuGxMNO31m34P83NeSOMY9WA9d4vU3+4Q///nkEftPgrBSz945zNWsF
         BQacx92PobcG9UB6vmsicFXzjIkQ0IR80bsaZRKm5RdRvlrpU+GxQAdz8KzbVlIIweVt
         7xeg==
X-Forwarded-Encrypted: i=1; AL+hErFlbmd+vE1+KCFc9l9e2xg+wVSi7sYlt5kIFJhIOgQdRm6XFCbpSeVsqAr71n5LFOrd/swvhsTQyWS7@vger.kernel.org
X-Gm-Message-State: APuU4Z9Mvd0Ml+7Kwt0QI2AIKzV6Ni8WMDLzONSho5eHk0CZda/K9Mgi
	H2d8iknYxWZTUeXdvSppnqlUd1GTJYM57tArReIwMXmDXic7sNB8cmN8JhCGAt+6LZpDMqiHjCV
	aLAh+LzE=
X-Gm-Gg: AZFdTZdEDVoigFWfc2tHVSi1YoPm0UGSO2iInBHcXM1jiQpyOIYulHKXbrlDqf29pxM
	Je8+EOyqonpp0kj6e5fAEZXSqPIVSjVo9H1lMUrJJqL7iYibgFiAq5UM7wgnKsmPeOUJBnnmot4
	sKsw+oTy8vsNeBPxp05poOn/OapiU49twkEFvRaIXrwEAU4qPucvqOqqMGvx3oSfHAJTUCkm7Wh
	xXMghfjVCD0qPWcQvbJLjrK50wwptCqcR5T6rMeeQUZ360ZVc/TJTe/4CLDzy4ZZcC6np+mYk5R
	QJ3zDuzb8sGZc4tVZlHrZmafKPA0xBfmoEepLoGROhpgHXvy5Wa48ZmY7anT4s6SI47e1+krcPu
	SYgFHOHu4oHcNOykUzoCTDEOoxqbubldx0YrhQGgHeWQPCyxBLZ4skclAzrgPw0pRQFLd/F0Omv
	ChgZ7iN3BPFqkmPdlzp23vAe7voVPuY3STweVeLxSy+N9FkrMjgbXAvlLkFbtqxA8XXSPQnhWJ1
	+RIPgDeQ6+xUVIlEVTaub51BiMj8EzX/515rf5ngh2/+6AV4hWSF7+KB7pF+77IduKom5zipzMM
	tBxmJ+msxpRmrQR4zrNO9tuyEAR9FNtddtbriENPBXjBz9VRsC/RbdwyYnGINNIOVSKl8XjJB1M
	OYGLpMl9pANXol97lzw==
X-Received: by 2002:a17:906:7d42:b0:c4c:d6a3:f4bb with SMTP id a640c23a62f3a-c513a999e3dmr2470204366b.10.1796131188127;
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:46 +0000
Subject: [PATCH 2/4] arm64: dts: exynos: gs101: tune CPU thermal zones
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
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-2-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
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
above 100 °C within 8 ms. With all eight cores loaded for 60 s under
step_wise, the big cluster zone reaches the hot trip at 100 °C, where
the hardware throttles the CPUs. power_allocator's control loop runs at
the polling period, and because it has to estimate the sustainable power
from the lowest OPPs, it keeps the big cluster at 851-984 MHz for about
90% of an 8 s run on the two Cortex-X1 cores.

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
Cortex-X1 cores in million iterations per second. Measured with the
acpm-tmu IRQ-storm fix (patches 3-4) applied; all rows but the first
have the other changes of this patch applied.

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
polled continuously, the polling takes less than 1% of one CPU at 10 ms,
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
2.56.1.839.g22a8290db9-goog

