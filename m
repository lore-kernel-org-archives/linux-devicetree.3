Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619107;
	b=Wa7Y9H2+Y4OUeVD/L8AyCVbOG7+dqS1EzZQ/HvneinjlBBlm56noCGv8z1Qx5THBv1EF
	 o/HI1yJQX1JTHQoZ5Yjdl89hNod+Q4K+uQyUmU0ynf6piigvjdVV+G90TN0y52M0d5OWw
	 mjxDalkKHf4sSbgArVmUtWDwft5tsfsqgwJhb5YDpr9UwbcTvQrY8tCOKSTd2LPF8lyr+
	 IVexfw+1GO44NmCGIMQeYIT1kSOMOkgURNZ2C2o3ehTItV7CecGjNv7tuH0e5nlip/jTt
	 6ChtO8Ysry6qVjxqbmjoQ9FJ56jGRmDrI8IR5WQGPqG8NeIIBT8zNhwhofm1hCG4PUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yoosd5XRKcnNUKvyH50QjLQ+DTO+3XtY+CH9Iy+lrAw=;
	b=z6Hb1exmcu6yj+rUh71b2YM/CNWbQosqbAeTc/GDGUzgzPAwTjljN6BvxyzI5VngkGR4
	 N0+Q5iTtubfzwrFlw1LMCKVs+wDCv5SotwvcmN6kiBLlMEP3pjwOKrs0ToRIEMxbTBiM7
	 WoNq2wSjhOh6G9G1v1d58jdqpclTkmohLSH0NjpHSNpFnjBIWTEhc1Cotx/yk2gXgPl8B
	 VsiiHLPeNlBht5eQWIeDAggts60CqqSND6garn8weYj2w1p9gfiOnle1J3CjMEoN7yZGx
	 0pWonJyFIDAGJQ10DSRd47zpFBniqvw2t+wPcEoLpGGi7qbj3wV3fl//NdxHZyakhDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4PNmdr7;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C5D606A687
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C5D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4PNmdr7
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f715e64388so42038325ad.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619106; x=1799223906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yoosd5XRKcnNUKvyH50QjLQ+DTO+3XtY+CH9Iy+lrAw=;
        b=u4PNmdr7R0h6A/y0T3S5+Z12ibBGClG4QzOJfOynrePGqidaUq7itX0QC1OPKkQ5/9
         25HuAk4z5JtIAzVca+Cv8BCACcySzLyd6InBuBkfh0Jv2JL7UBcQkMMciZZvLhCP4uZE
         SRrnvQJb/5KUICCAHNuTzH/8YpDEMizt+Ja1pjPEBPAfYpKl6Y1hBkzYRv8UEy/TMV/1
         Hb5Vj6s1DnsKr0u/tH8YjKAhPzD7I28ZTQVmIMh35nJt1bpNWmEqWy0ArSHMDTKnUmDc
         7SZlH7XSgBaT7Tbh837Xw/jme13Iq/8REDo9k7a875gJhyS4P/+MumxTAuLi0xAze8wa
         AaDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619106; x=1799223906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yoosd5XRKcnNUKvyH50QjLQ+DTO+3XtY+CH9Iy+lrAw=;
        b=MoOBbgwywrmeZ8DuaE6HPg5v3UtqWCn4hSYjc+i7RXzs7C2KJSn55SejWbKzl+MQr/
         JWgrpGfPD6PcTKDsBWlqGHM2lQ+j9oxjQgQFSVdMnBSxiD6UpzIf1lxvet2Gsx9sT2Iu
         LvNRvxPz9nxX5EFIYvWA6VlUR0nAW8w6oUZrlhYOdBZ3AJR3Kjo/4SOuP1xr6fxWlZnu
         0GDDOKM94T9FD2RJPBPmTg816mP7SicmYZlZaiGSDMF8vIMFt1NLJtCi57xayUjzLuJg
         +oi0ZUIgu11TMkOfn17g1djLtiXiq3mvLizO0hX0eCnqm4V7EvgBjfhd2Z84ZdXHlxjo
         OzXQ==
X-Forwarded-Encrypted: i=1; AL+hErFIcgC8m90kZgxNUiqI8rlnTedx0+p2vVfIVedte13xl8zJWaj3SMO3VyT64GqqhGLzGQcOumNCdEAv@vger.kernel.org
X-Gm-Message-State: AB4q+uHGBEt0CPTyihqvEGHWc459fWmRzKXSq1yaPUyBWUmLittiRYIK
	KpXXw54DVeGgLzEcJfzYKiiOIv7f/wraK+qPHK4tGwhUdEm9pYLlA+FN
X-Gm-Gg: AZFdTZewY67CzA7HiWy06aimqBSRmkgYugGmjwKlwtr+olZD0foyOsPelgUTXI7ngpC
	PVCr+29hItxIMfiS3zf39zJxZBpNa2c8L1rcLWnp8BttXA4dWBXhC76p89b7MLTcdg1m/noQ4bb
	hzptBgPMLq/voE28PAiFbxeJWgcVoqF4MKyyylLxFQR9BPyPhhtpoWguDUDCMkemXI/hy6/aKM1
	WZEASG+9U8eRw1hyHd4kZqVfeyPBM6vCkkI6FXQhHRYIy5doiFfjyJHTyc0APzFgLpNiCw3UOLU
	00TdUfVW5L71czV6WFZgyO2ywG29qfEZIv7nnnO5xNKccW3srQigro5bkAOFKP7/3EH5P8dtRAG
	DvN5oeHvb0FgegxJe84uTK+AFc45wM1mPMDsXX5SO4CoUeoL+Ff2/9lWiMKiOq80TG5zXmRns1+
	l0hPZlgBFTyjb5cYmpi12k9E8NGeDMgQo7Z6OSNfy282EAgCEHUnIjLiOP/t6m87JGPUDVNn1E6
	BhKdqAMqm56mHHdacJ6O7PKPQSxIQP7hwGC698ZKDRxy8jpACsb7QcOBpufABWuz6fJS7ZOI8sC
	ZebnZWfGoapDyZL1Y6gq4XJ0lUT+rb+y9zwY0mSkk4EsKNAuGaNJFpJR+XjmsHsNUCJ2LZRuN3H
	oeD1fqCD91FFmIsDfTPiSEw==
X-Received: by 2002:a17:902:e5c3:b0:2f7:3c06:465e with SMTP id d9443c01a7336-2f7722eac7amr203251775ad.44.1798619105946;
        Wed, 30 Dec 2026 00:25:05 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:05 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 10/12] iio: gyro: bmg160: move trigger setup into a helper
Date: Wed, 30 Dec 2026 16:23:31 +0800
Message-ID: <20261230082334.1664618-11-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The trigger allocation and registration are currently inlined in
bmg160_core_probe(), while the interrupt setup code is about to grow
with trigger type parsing, interrupt pin selection and output mode
configuration.  Move the trigger setup into a dedicated helper to keep
bmg160_core_probe() focused on device initialization.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 91 ++++++++++++++++++++--------------
 1 file changed, 54 insertions(+), 37 deletions(-)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index 4246042606a8..cb2c9393aa46 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -104,7 +104,6 @@ struct bmg160_data {
 	int slope_thres;
 	bool dready_trigger_on;
 	bool motion_trigger_on;
-	int irq;
 };
 
 enum bmg160_axis {
@@ -1059,6 +1058,57 @@ static const struct iio_buffer_setup_ops bmg160_buffer_setup_ops = {
 	.postdisable = bmg160_buffer_postdisable,
 };
 
+static int bmg160_trigger_probe(struct bmg160_data *data, int irq)
+{
+	struct device *dev = regmap_get_device(data->regmap);
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	int ret;
+
+	ret = devm_request_threaded_irq(dev, irq,
+					bmg160_data_rdy_trig_poll,
+					bmg160_event_handler,
+					IRQF_TRIGGER_RISING,
+					"bmg160_event",
+					indio_dev);
+	if (ret)
+		return ret;
+
+	data->dready_trig = devm_iio_trigger_alloc(dev,
+						   "%s-dev%d",
+						   indio_dev->name,
+						   iio_device_id(indio_dev));
+	if (!data->dready_trig)
+		return -ENOMEM;
+
+	data->motion_trig = devm_iio_trigger_alloc(dev,
+						   "%s-any-motion-dev%d",
+						   indio_dev->name,
+						   iio_device_id(indio_dev));
+	if (!data->motion_trig) {
+		data->dready_trig = NULL;
+		return -ENOMEM;
+	}
+
+	data->dready_trig->ops = &bmg160_trigger_ops;
+	iio_trigger_set_drvdata(data->dready_trig, indio_dev);
+	ret = iio_trigger_register(data->dready_trig);
+	if (ret) {
+		data->dready_trig = NULL;
+		data->motion_trig = NULL;
+		return ret;
+	}
+
+	data->motion_trig->ops = &bmg160_trigger_ops;
+	iio_trigger_set_drvdata(data->motion_trig, indio_dev);
+	ret = iio_trigger_register(data->motion_trig);
+	if (ret) {
+		data->motion_trig = NULL;
+		return ret;
+	}
+
+	return 0;
+}
+
 int bmg160_core_probe(struct device *dev, struct regmap *regmap, int irq,
 		      const char *name)
 {
@@ -1073,7 +1123,6 @@ int bmg160_core_probe(struct device *dev, struct regmap *regmap, int irq,
 
 	data = iio_priv(indio_dev);
 	dev_set_drvdata(dev, indio_dev);
-	data->irq = irq;
 	data->regmap = regmap;
 
 	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
@@ -1098,42 +1147,10 @@ int bmg160_core_probe(struct device *dev, struct regmap *regmap, int irq,
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->info = &bmg160_info;
 
-	if (data->irq > 0) {
-		ret = devm_request_threaded_irq(dev,
-						data->irq,
-						bmg160_data_rdy_trig_poll,
-						bmg160_event_handler,
-						IRQF_TRIGGER_RISING,
-						"bmg160_event",
-						indio_dev);
-		if (ret)
-			return ret;
-
-		data->dready_trig = devm_iio_trigger_alloc(dev,
-							   "%s-dev%d",
-							   indio_dev->name,
-							   iio_device_id(indio_dev));
-		if (!data->dready_trig)
-			return -ENOMEM;
-
-		data->motion_trig = devm_iio_trigger_alloc(dev,
-							  "%s-any-motion-dev%d",
-							  indio_dev->name,
-							  iio_device_id(indio_dev));
-		if (!data->motion_trig)
-			return -ENOMEM;
-
-		data->dready_trig->ops = &bmg160_trigger_ops;
-		iio_trigger_set_drvdata(data->dready_trig, indio_dev);
-		ret = iio_trigger_register(data->dready_trig);
-		if (ret)
-			return ret;
-
-		data->motion_trig->ops = &bmg160_trigger_ops;
-		iio_trigger_set_drvdata(data->motion_trig, indio_dev);
-		ret = iio_trigger_register(data->motion_trig);
+	if (irq > 0) {
+		ret = bmg160_trigger_probe(data, irq);
 		if (ret) {
-			data->motion_trig = NULL;
+			dev_err(dev, "Error probing trigger\n");
 			goto err_trigger_unregister;
 		}
 	}
-- 
2.56.1

