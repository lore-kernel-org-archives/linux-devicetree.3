Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662394;
	b=0P7GMKxYu6bV/HAC/wpf12pdoayqNO4NqyVMCF17PujgWMEma0XBxisGHfxIZMnuHzbw
	 85cu1v6AnxW2uBz535vG8K07kcHcLUsjxa4bnmB2347Z9p93RJ9ybos2zTa2TkVd+Kt5T
	 wI2YuPyXpzMHa5fF6vduZfutjGVEWGx/JisAIjYRUP8OeaMnc1bjIcl+lyS0d1ky8nDBi
	 XuaIZJ0LMcC59bxyP9Xuo1/mbei978GXYnE9eNcE0IayLCokuOb8whRl8WOkbR4fCodGA
	 niM0hfkWTPIYBx7+M+3atuSbaFlJTBBZYWRbritAaTIgzRQiFhd82z5VRydxad23xnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
	b=dzdNu6egXfWVggTEDbJmqQH8oYuzsXYFRnD231tNjy5tidmjEilGKQJ0yAzZW1rOjVRY
	 YVR917U/C0ac7fX/jY3NyYD1h8AfRz4x9ZPVQuvxbO7KYTmQmIL/Lq3qFUwCwDzmYqUoY
	 QeJNvobHOzZcnQJ+YqMB/YfNVL+Qo2EQ0/dL7ZRACXnvN4kt2zqYiASyem13RPb0ShydZ
	 4OT+bK5N9uUyaLkIRNahIZ5zfa/l1cq02gQCV+7loVGeNVYDOC0q7zY9+abwm0JNhzAHb
	 wJHK9TLqcD1iFysmMaldv7JnQc+4jidSk7IvnZ2Bu1RGSreBDEzFswXcLfLQ/qkSgVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97318606A6B1
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 16:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97318606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso138634a12.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662393; x=1797267193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=jVgOzlleY9W6T3nn8CNl0j1nRm50vOdnQ3DeNciagtdC72NPyxSZDGMulau72eUfZk
         1zC7+Eyj1xmfnELuCsYiMGaJEMJnVuCxm6NqoT0u5u38jGyJsxvJbVj2GKii82JzL6oU
         V1dAwFUska+A7GX2IHXAK4D1Ki85ypI35MocIKRmv+qhoGQMlNNzKwLWR6GhFD2cIam+
         gOh9yZB5NWhnj/ap9yWzwjO3nvMCUwJbiZSHEoeaoJtwvlPlJ1ixl0kUcDHFZwjQF2NX
         7DWhIm51uOAknvyizg56fsOBRhUH5VJLWG0bVV3iQy1PJP+Emw9cgQWGF1Ik3rl8j+R8
         YuGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662393; x=1797267193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=RX4JHFm3YgZy4X4grCWYBSI6BRVX8+3caIGs6czUNSqlTR3garwyEzkQSVqNdd8o3A
         pcGZsajwCf9JDRJN20gkuioN/X0Cu0jF8uQOd2m36eNCnQF++tpZ3G4A1QHyRs9pyD4Y
         FxCmmBpjP1IOdcWPrHbhUJ5A3etR5aWQmllwq1zYoNuv8ONp+9PcywnE7yZJNH7ww7YM
         z4nWA64pP5JmsFS5+BhM7Tq9jeMiu9v6fC9uFaXn/4E6VBGZ/qFdrlERCaO8q6a+P1gD
         ZdAKs1eycMVpD9HVreMVUbKXbRs7FjHa19kMT8iV1r4hnhA/a4ls7g/8/J8A585FLg8M
         Lvcw==
X-Forwarded-Encrypted: i=1; AL+hErGo7docpPBndc6VQRhoOlLdqhoHdT2XquOHII/fsvlnxaQzEtFnQKkoBUE77UE/7AoHCFqfXmOm3/pO@vger.kernel.org
X-Gm-Message-State: AB4q+uHeqqzcJz4VBNtsY16Ff5IU9R//fRTfqvTSsuOm7nqdb20iegbT
	FSxQzbYZBDesO6pBhaXEUMGBmhdAkXjPYxRBi2wJ/iMrETfkWtHjbEbhJG6X7RNpWYIeZqPRiXm
	NzTC97N5wkQ==
X-Gm-Gg: AZFdTZeUgyx9un/Z/32IMbZlR8MdK61h9Qx2qFDikfqyM+JTBivsT0HIvA0uaQb7/3p
	hiSWBPCA7F2IQUHwscHJ+/MUFJtp8Lyry9N+O+EZjdN74Stqyg55Z/XaDFz1yOMXoK/lUWyw1v+
	U9ZlSUatpbtSDW3ET/1l4FkAD5Nfk8HFZMdn/bNH4dXAcaY+s4uAVlx9OLlXJtQyJ5rqo6H8GGe
	sDfD0DnEz6HCcEZAUorhJH7IOy+o+HHLlyqlrW3S0XSXBFgjfGy0zq9En+eDUfgxaU57ifePBv+
	8CC2EA3JvFT1Q1HzieUPeBhM/dabhE92Jy7Ex2l2kasTMovZXvc7SXs+b3yLDsPUVOImY9OoW8f
	l5vkgPCDCK2Sf5P10isSEu4Pi90r0ezR6quL0ciP2sDOPnbYTt0HCWbWq1qfcguSfn5IFA8Jwhe
	chA8aIVqIB5V9E4ltC9un8lah8weDpB4UDr8Y2Ff2UrYrw9fr+0vs/DLc+3a2PHFnEqiEFUGHlF
	9H+H1/EpsZmPX0wxMhCYlvSzqDo2Ov+HXlAFjrCLsXm+G5LfaaKfvilR10untWm1d0o0H5zXK0T
	09sj9MdfQhuT8dRCOknMzEV1Z4z0b44LicLc/LWzhx3feZ2n9sLVoxBGe4B9wwof7HZLbZTbhZh
	OUp2l3svlm335rvVGTLo=
X-Received: by 2002:a05:6402:24a0:b0:6b7:cb04:7370 with SMTP id 4fb4d7f45d1cf-6bcc0c4d1d2mr6491316a12.12.1796662393127;
        Mon, 07 Dec 2026 08:53:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:04 +0000
Subject: [PATCH v3 4/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-4-cf7a288d17cb@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core, so this is marked
for stable as well.

Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 08856d713d5d..56f0b6c70519 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -393,12 +393,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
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
 
@@ -407,16 +407,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
@@ -424,10 +421,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
2.56.1.915.g69d5ec7298-goog

