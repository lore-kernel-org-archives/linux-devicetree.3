Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339456;
	b=bHBviBFZJZxo4g5lN6coGsfoBEtpMmakUwC5ai6AibidpEOEjJSQymrM0cL+vSrUYJXN
	 dwZX+/WGl6eytrQwPh7INo4UZbcPZPyfyudc8bRH4aiZtPCKYYJZc3VtZFqU4aQgtxP8G
	 2OKdxeohIh0ASnRiSDgRl8sph+0z7K3MYD8HIh3LqIMXhxfznbjs6N4lK7jIinHYUURVg
	 MBTXPwebO3WfrYaX+gUDwJkDP+0oBoMpjgtFFJH25lnZT8s8Ya8OFLzj1GqD1OziyIoa/
	 qy4fX2pIZ3BPiVBrTMJtWMJK3ZT4xD0rGIeTIRXkaRmZ5qpOIk6TlQ0dXyX0KN36k9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
	b=Hh8fgOUjkj+X6nbhKhlEKE1WVygjnjAFNcO+b3luPZpPQWfgcmXWNzJ+Z4Eq+R116OUC
	 yQLem6sxcKGmilkW5nCgdAlf9vWukEJvMIlP5rJqnByFGxYFdxjAPqw6bghsFlOM8DWsQ
	 +b84dSJXwofjyRhmd8Y5EKb5kPgzFLYmzc7N5X77K8/pINpYU2VR104/N4s/1gXiA0Wd/
	 MDeXAwByAgg6o9XqWtAM/AeZdnSQngYOQ3MrA4Iy52fcwF1bamzY/PKvMYOoGSuLgMH3b
	 Zf3CwDFYSZk4IJjoteSq+TSqhQ3P6Pb3nkI7UBJsTAgvy5lFvipKBqmybfLpdFlpApQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dR8WtBdq;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A70606A6B5
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A70606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dR8WtBdq
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so755123a12.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339455; x=1797944255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=dR8WtBdqC5WShi+2sZA5af5cPyT5w31XItBI7+dQZSCXdmlAAgsuJgT76sBZ2VnAET
         StXf4yRV0KiZU8DNyLDfJ86te6oiABwmDbqsYf7ZB70AxnxYVkuyuoAScWMGg5KR1kc/
         W0iuBOiAVtrGAJvASnOW11A7c8MCXkI8gbFFvQEtQ6urZvKvlwWvp3mipa7W+Q2AE5lT
         EV5F6j1xMk4thlrDmSuZ/NljQe3RPji3L6jbNGqLjnxLEjk2vHVfbTQoyYyrLd+iiyvP
         j5je+IeZphBqj9cYNrYGcAEHTc6IJJG9FxawQAN414UWTsNv/iraE8uP27FO1We1v5Ub
         vs1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339455; x=1797944255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=olV5zqZXDFkdCIMswR/zE+VLepnYi8ewDqef0DTDB4ch1VNy0XsDFujYB2Ux/B868R
         3ZRfmhvXIOrZhTMuUZdw5SGCjD1iI1u35y5R0sl7+0Ec4DVA4tnQjgh6iu+lJPXneXr2
         JEOZps1XkRiH0ww1hafGjxipk2YDTP6elR0EpciRWY30m3B/gRtFj6DS8CvSoWub9TSa
         gR9TaVNyQ8pUmVF+KFBylcTvNht/GC/n9X7eNZl0mpfSF/xCBYAQAfu3jEh2Q8ZXxBXu
         Fq9q5dqpvTMglfGzdMefmMQqAyZtwGGD1v1lxw/Z4XmPtXkbp8kCITlZl986ubVHxHI8
         6EXw==
X-Forwarded-Encrypted: i=1; AL+hErFII+srVE1KIP9F+xRcwlbvuY90EEfCtvsn3ipKqkZes4SoZtGD4yh0pa0zvWd/nUy+NK95Hj6TT4u6@vger.kernel.org
X-Gm-Message-State: AB4q+uH4MbqmGGK7NNZgW4yW3qa5JueOw/nw2rbbeSN6Yzi3B6Td8aUk
	VJGKAnXcA2J1lvcguhqZIka7Wni6iPrnUPQAjJ/Ys6PW8+djs+IEVa9Y7JdnI8LjnVc=
X-Gm-Gg: AZFdTZc1L/XGIrR1FJqIxTqAACw1uf18hL0tY5kC6MqeCRvCcFCgWq73iuoQraOf/DD
	/k91YtGNqGYZHGaqzbqlRiqTxyF9iLK6MgNJLTZEmIadPVo3qrXJ3mz0ZML5nYnzkThFZSlZN1N
	rHv2qHluuITc+IFhD5KIpoLMdX6b8vL/kqbBABl+hte5gYxIvplclTD/eCCtSfVxIs4z/LmNmRo
	lEC7256/EwzUvj16Fqgqhu+KErBAKkH/NPJJT4HF4kN6HHWdDIAA1tiPTFgt3nskOk5aZmjPIcM
	H+Dp2+FVSparYw1qMG1QViikjb/kt27hlidWRb0Uul7/6cmS1mZXOPranE24NfnnbW7Kz7GpKgL
	a80fgM9FQwDqmWMMRxx5Z5axp0FLLVqvPxb+6wApVgDYYU+PCTd/THFJ5U9b5oUu/As5Scmd1E8
	kPlQVKc4t0N8SRPqn7mQ67+qixm4x4kSOgyQMmWsTrYMgGbPufcNyET1cxB4xQfpMPgTCvLQS+R
	AdsvR2xth0+ndito/nJBHmaOo9dEzjmXBpRHb3waaAxNqGKhj2Oji599sL1o1tPEd8RsnAV82eh
	Ayvnm/RMaH2BliExJYZ8JfC4A2Md+HZyCNfZXK94y0p19f7sSgoKJAS4GvYCTcyaFF0yUPLMYwY
	0eTsVXkVGuh3CPISHmIVMhJ1OIqBy4M0mVGuJegQpL+kbwST+Sn/i4FoeR/Pf
X-Received: by 2002:a05:6402:ce52:10b0:6bb:1354:220f with SMTP id 4fb4d7f45d1cf-6c7fae8209cmr965433a12.36.1797339454471;
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:30 +0000
Subject: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 4490602fa182..00e43746945d 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -419,12 +419,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
 
-static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
+static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
 	unsigned long mask = sensor->group->mask;
-	bool pending_irq = false;
+	u32 pending = 0;
 	int i, ret;
 	u32 val;
 
@@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
 		ret = regmap_field_read(priv->regmap_fields[i], &val);
 		if (ret)
-			return false;
+			return 0;
 
-		if (val) {
-			pending_irq = true;
-			break;
-		}
+		pending |= val;
 	}
 
-	if (!pending_irq)
-		return false;
+	if (!pending)
+		return 0;
 
 	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
 				sensor->group->id);
@@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 		dev_err_ratelimited(priv->dev,
 				    "Sensor %u: failed to clear IRQ (%d)\n",
 				    sensor->group->id, ret);
-		return false;
+		return 0;
 	}
 
-	return true;
+	return pending;
 }
 
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)

-- 
2.56.1.987.g2ec0ab4260-goog

