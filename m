Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378731;
	b=CFVkU5SSYIPD2Zacv4k3y6JkajAmEnWfDKora33VaaAB3LPbyWmQkwc6pbbqmpmyN+aA
	 mDwdzHPjXsB17Yiv4HSqYrTtvzGmbrtdRiAQ61ZbkqH2f0BDJxxGQwZjcHbp4OC9xasfp
	 OUk4RCTA6rb3JUwpcy2nkxCx3qE7WluFN4oDlLoijBa1db17bSg4xIid6v+iw2G1oWL1t
	 DyedUWAP9zt4LNsABqp8W7XgmJFB2ihqSFSbSyY/5iAL4u74PddPahC3ANCJw0Nmxh5fw
	 Pmt6PFmiJbpUSPwgQgq960/c4MXPWchSHcw9PrwYd1iSJU1fheolEcDKZ9wnqfud0TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
	b=UcjlUWX3cuge+s0KkLv1nWXr4U+YzuJZDYtPpwD0+PYt/Fy/gERiiNQzi3GfOQxhGUX8
	 vljWnye6l2+LiEjMMqFpj4FMcHjeKjr0zTdeT68x0iZ0Cf+v4G9/LslW4rm2tOO1AQ8F7
	 SUwrurWYPUbxpADVe11b2Fh/pNtglgkQ8MMUNS6ejFyGC36xEUlA4mAgv2Nt7w1glrVsJ
	 CDLkuCTnRo+TCB33ksfmbfA1BoQC1Lk+J0BLhHxoh4R3hXROtCKTGUbpj9Yt8j4OXk2ym
	 Lq44qgoNnLex0ZgxAIo9DBOJbgqSi7SxoMk1aP8O1xo52ZuXcxJDYo13TR3DFwi5OXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GjWKwNxu;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C09E60A260E
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C09E60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GjWKwNxu
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c513a854320so85318266b.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378729; x=1796983529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=GjWKwNxuwRmmCuKjhLDi73m1qk1uSctopNuye6um4QiqBdmrUnRM9zaTB3rVdctNdw
         1uQ2QM8xB3PdTRRwcBNToLGOP1LZTomxhmZ3yek4y8QT34eTzXtjqOTCYh0NkG0MhImM
         JiWilhgmNFiyOJ/c2KTKBalRv/9Qwh8rO1Ua0d3s6BCsKZthmuK0pN35epe7r9lLmq4t
         WNLq4j+rhb78tMOTOAyykn+rwNS7W9xIHdLK7OLKQIe8vDCRyiZEDtL5Fj9LkA5wtO0P
         h0VBCG68bZSpu31iVpG0+0nwPE8V0JIfNRZd/d6KG7sPIsvjpEYBeK4jcUbKppdO1mQ7
         bkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378729; x=1796983529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=zsc6VvZ48PgPCOjPBAJzxky6A8bAzNdTic13ytK6YayKZGQWRRUynoda9yZ2H2NjvS
         79HiLFXztWytwtDeztt/EWtiSdgL0nCvA8YkWI+f1RkY5ELhy0j0qE6h0v9ramD0QbJZ
         4F9PTejYxEPtrANIwKetCsUTs9yoykzCBBqod3jsUK4NP7smXNSq+LNFgapF0Bumnwwy
         VK3ipc2oyvqZ9sUkcfHDETmxqp3QH+iTa3p/3SeN1b5y/wBBa5+Yaw2tl4l7V/hb/wBT
         Jp7pDp72HiTE96NYi5wwkG3idoyYKiEjM7h4blP9B3s02SWJqOhxsKDHJH5/H3nnaM/V
         m8pg==
X-Forwarded-Encrypted: i=1; AL+hErFuwdxYBrlfhLrWC8vAzTZrA364i49nBxA1oT/5fiajiTrWn9el+TDRD9IrqFmLS9EHbrjsF7WJctDd@vger.kernel.org
X-Gm-Message-State: APuU4Z/GPZAsGbP2fMsdrYC74qFkjZkgYfqdxbVSCAqTIWRldN1zpbKO
	BxLIpOj2fj2qhYPFS/+Far+LmL0auvuOVZEN6E/W6o9eKzBcgUOJO3vR4NLynEFJ5l46QbiUIuF
	DBHlAJ8A=
X-Gm-Gg: AZFdTZcnhdpfcp+JUyn1PtaQ6X1OT++x/KzGvvLUpcmeOuQ/daTjIUhAHOUhaPAn6ef
	VjByRNd9fAcjrE4cwK8P9Dx/SRykarYO9XHcRw2wCQkPCq4iz7AQi6ZihrS4lYZtQgGfz5das6W
	Qrf5BepMPWXpUgJTPOuix+rcKvSCEmxyMtnmzlviwGR1iU/d3NC9gDw2wUnAM6egmOMxMn1FbiN
	KctswiN8zE9ahPgMd1aCUJjHUlfuIuoO9Gx8Ky4SHHIQiseooHGBF6s+gmktT05GaCdHRjAEccm
	eXMsN7yMr23BgWXO3UU2InJYq9MP/oRGAQN6bGU3V+oWMJHmclU1sJMOjIR6U21Xf2wOJc45wyc
	F6ipeVyYehjXNFe8Dv9TPRl0Qf5fjtqgvrGR+arvt8PTly0AUZTWsOYfKFGo1OKETEZ4Zi7aEyo
	XNTLnGsV5/W+OrjxGFmFURF1nno+w6qY08Vh3+1FRuBx+ElzaVjaF2oiVm1gT4ggFrvGoztRv0z
	gPoUJMGlX7wepUpes+k9y4nciYTHQOsMyjgfkqm4Cd+DoYADaclN3FAJemBL6Q9l5S+91EGA6gW
	37ZgmOtuIjYhexJY5QdoZiq1dk18wMAH5PQpa4xB8u7z+pYLPakTdcHmWaSRnmYI8powVW9waWy
	rOUKz8yxdJ0Kf8EwR9g==
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr64155666b.30.1796378729053;
        Fri, 04 Dec 2026 02:05:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:28 +0000
Subject: [PATCH v2 6/6] thermal/drivers/samsung: acpm-tmu: add .get_trend()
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-6-614fe39140ce@linaro.org>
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

With only the upper bound of the trip window armed, the thermal core
only polls a CPU zone at its passive polling period while the zone is
inside its window. Because cluster temperatures swing by 15 K or more
within 15 ms (heating under load or hardware-throttling at the hot
trip), the core's two-sample trend lags the zone and step_wise lets the
big cluster run into the hot trip, where the hardware throttles it.

Add .get_trend() to report rising at or above the trip and dropping
below it, caching the last .get_temp() reading under tz->lock.

Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
cell. Columns are TMU interrupts, peak temperature of the big cluster
zone and the throughput of a busy loop on the two Cortex-X1 cores in
million iterations per second.

Both Cortex-X1 cores loaded for 8 s:

          step_wise                    power_allocator
  before  85-232 101-102 °C 0.87-1.10  28 82-83 °C 0.50-0.51
  after   4-6    98-100 °C  1.03-1.06  28 83-85 °C 0.46-0.49

All eight cores loaded for 60 s under step_wise:

  before  3700-4450 104-105 °C 0.64-0.66
  after   9-95      100-101 °C 0.72-0.77

"arm64: dts: exynos: gs101: tune CPU thermal zones" tunes DT polling and
sustainable-power for power_allocator.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index ff7a07dbd58a..5c3285f0bd20 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -77,8 +77,9 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested upper bound, protected by the thermal zone lock */
+	/* Protected by the thermal zone lock */
 	int high;
+	int temp;
 	bool enabled;
 };
 
@@ -232,6 +233,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 		return ret;
 
 	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
+	sensor->temp = *temp;
+
+	return 0;
+}
+
+static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
+			      const struct thermal_trip *trip,
+			      enum thermal_trend *trend)
+{
+	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
+
+	if (sensor->temp == THERMAL_TEMP_INVALID)
+		return -EINVAL;
+
+	/*
+	 * Cluster temperatures swing faster than polling can track, so a
+	 * two-sample delta is unreliable.
+	 */
+	*trend = sensor->temp >= trip->temperature ? THERMAL_TREND_RAISING :
+						      THERMAL_TREND_DROPPING;
 
 	return 0;
 }
@@ -414,6 +435,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -569,6 +591,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.915.g69d5ec7298-goog

