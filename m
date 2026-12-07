Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662398;
	b=JJ0UIZSSlLo23CaKt5zLCC0rDc/BcGDCaJ3k+u3ydwOPV9x/FKVHBr+4RcR7IGnqknY0
	 G/ADLAytqtVszwFXYkGCa9bLYxH6feCbJ0pn1MQpi4QVh+nTKwaXym9FOAXUBGWyPakRa
	 X1NZn70v9ORrXToLmqOA2SR26K2/HErJ5KSb5P0DK8KFISLD5x9Pq8h48SMtfdoUIwlie
	 4SAbDi68zZvi/I1htRRzDPB5BaNQBGd9OircIqUiapLoaEj4+Uc3RWOfR4J2xPm458j0h
	 hIBx9cdAdlEAdx5GLH0dMDEbbzS6UqKWOgZYpuJdeWRC6HMlV+XGXwRijnkLKw2GiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1Hq1a44NOMvJJ8mmAm5HmTJZLROkfct3LrKLCLPuUks=;
	b=r+Iy5gs3GDhg71JA18SCpAzwWSZNIaxiT3qbTlkLE4JA3W3kzP9b40bo8NaNEyOd7p19
	 7ts4xF8+bxersBGNaQ3hMofMDuQmKuy2ySOZKYJfqzlBT7GtTbJI4F8h8OnCVhwdYK61m
	 SSnDkE0CX0F1GWeC8cqDlKa6DaIfJb8eYaJrN1Aip8fnCcA+RPhXzVu04ON0JHZ60ONWA
	 d70s78VNZEOw+DBRDHkJxIpQrKncAqFBYcecwPfiIgwzj8O5LG0fvzBfKaLKA7S1tro8F
	 H96shCGDUuSnUVXj1Qx3ArU9ZVRucMFQRzbOWKv0XQWuvQoV0x8iUbEYWsfRv6cmSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bx9boGUF;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CE160A2613
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CE160A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bx9boGUF
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so4597893a12.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662396; x=1797267196; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Hq1a44NOMvJJ8mmAm5HmTJZLROkfct3LrKLCLPuUks=;
        b=bx9boGUFBM1Xu3D513wBnkR+ND+gRNH56+zVQNe8+LA6CyBCz13I7yVVs53q80dQZt
         OmRQVFXnjYTFa54GAM8BTbQwvv17f77zlHvJ3yDHEwliI57IFhcFXSPhPFX1YLfcHQiE
         WWycjUW9AgvPUd1BIxzoKbHt0msGsGzHyzzQekx5Y6TO0YKIGK0cNq5FdrwZxKoIycfl
         MaZ7v8NMAvJ5X/lO9b3REn9USQwOKCEPqe3gTRIKhOp2gRfCYAqf+1qZHMxOz+1EbDvp
         6KKeF3mdUxghfVlP++STqp17zuUCR8yIc2w2Lz59HSI/3IUr4pbEwr0xuUHazTgVI/us
         g4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662396; x=1797267196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Hq1a44NOMvJJ8mmAm5HmTJZLROkfct3LrKLCLPuUks=;
        b=cDZeobsgZg6HV0DHlA/3utVDBowCtfjLTK5vauYSjCvj5ywZWCr80v/FY/07rusz5o
         QBfNHN0lajjy4J435QdYMTa553dca6c7Lz7uVwUAoo9Njn5DLwvPLZPIO/hmwEvEjk9B
         AeykKoZmDrz+ZaZrue8VMp3OKxvQCTvv9WVrpRnoGFOCFkXhkSSjIjP5rCwCFLx/ICJG
         Xnrn+3ahuMveaA45VzeKdpvDtI6kKTboBpcrPGYCp59INLyDyoR7HZCKyMaH2lhX/PkS
         JYH6M3w8ESlyDqSEX222ObZbqw5FM6+gbYsbLMQ4BWenXZU6SKGJkZ6D94lQkF4UtWLc
         FBzQ==
X-Forwarded-Encrypted: i=1; AL+hErGTNl//YOlK15/zqhYMSjMcvwRxvvin99wZGoUghIrVLlt68a1ex9pIv/9GoAT9OxiJzD4NyWFE1ab8@vger.kernel.org
X-Gm-Message-State: AB4q+uFuuUy1wKGzePYT3QKkupIOH6gQ83ipFwmFqRreiYVR/RxutKXy
	Rl7AXOnJeiandztqjLVC1AEQcnf4AcerqblPUzu72qwYKuZ/vDRDQE89pVsl4U7aK4InT7kcdrU
	p/ezL5xA5Zw==
X-Gm-Gg: AZFdTZfOrMAwu1++nYdHOKWWoFEGP4vyHkC1uaCLl03MKxqoRZjE7bCD+s/Wq71bh2G
	vhfB/X6Eialr7SK6i5p5EKg/f8m5l+b7wQ6T0we6gZoF9clS3p/3p9/IF1sWZb5PiNEhcniC27S
	AtwKV7EjYXtnFvmx8TvT2Yn0VOlyjugHxyA7NBJeEwWV6SE9mz4bmpQIiB3VVfVYWD84dms2WtO
	xH9pHWDoNu+wrXbUBFDMh3ssZMNDHJqdHI1Z+j2D1y8Ua4fPkMlI0khxyA7vprr97lqS3gSxX7f
	QCAs8edfiLuafO/NHH/XjlfUcPeZ6XH9FBsFIwHnW6Mamf491wgSSYW3GqxSc3hIMp16m8va+y/
	K59SjXPrNyhVuo5es6nqih0oUfwAdOXgj+ByWRQRaomUXxPYYJtx2RyKmlws1D0EKN5qDxkMaUl
	tSOba4O2um8zTE/Ive9eU/gEpI5czNKOPrzXrddem/O9Rjoq1cazKKD9hxCV7lHxnfQCvUahztJ
	X/oTe7+XCQgJz+NnX6hj5NUGAJ7yUNuk7pc/2ml8ZYYKUvFLfLTO+/2Kvn58jmFKIkMVlMsXQFl
	1dPwyxwDodqOiovGB9rZccwA9bQjvCItMj+OoFh5gkjSevtY8CutON9hU40ZxF0UgnCCFi8JWWq
	K+ky9AbHS7pHeWD2whw==
X-Received: by 2002:a05:6402:4515:b0:6b6:f5b0:88b3 with SMTP id 4fb4d7f45d1cf-6bcc04e3f0amr6369682a12.3.1796662396411;
        Mon, 07 Dec 2026 08:53:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:07 +0000
Subject: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add .get_trend()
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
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

While a passive trip of a CPU zone is crossed, the falling comparator
is parked and the thermal core only samples the zone at its passive
polling period and when the zone reaches high. Because cluster
temperatures swing by 15 K or more within 15 ms (heating under load or
hardware-throttling at the hot trip), the core's two-sample trend lags
the zone and step_wise lets the big cluster run into the hot trip,
where the hardware throttles it.

Add .get_trend() to report rising at or above the trip and dropping
below it, caching the last .get_temp() reading under tz->lock.

Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
cell, measured without
"thermal/drivers/samsung: acpm-tmu: honour low if unpolled". That patch
never arms the falling comparator with the trips used here, so it does
not change these runs. Columns are TMU interrupts, peak temperature of
the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second.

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
index 6331bec60b43..c6dd81d529cb 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -80,9 +80,10 @@ struct acpm_tmu_sensor {
 	enum thermal_device_mode mode;
 	bool enabled;
 	int fall_low; /* -INT_MAX while FALL[0] is parked */
-	/* Last requested window, protected by the thermal zone lock */
+	/* Protected by the thermal zone lock */
 	int low;
 	int high;
+	int temp;
 };
 
 struct acpm_tmu_priv {
@@ -235,6 +236,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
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
@@ -444,6 +465,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -624,6 +646,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->fall_low = -INT_MAX;
 		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.915.g69d5ec7298-goog

