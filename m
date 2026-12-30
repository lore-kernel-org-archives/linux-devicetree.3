Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619077;
	b=xj9BWwPsG9PWQIZexBd7TGE/7970vgBKCQkg5GuWs9vtCpmBFFPZhMApr1lqVeKWXNOK
	 1xx1y5K5IBqYmzX3++UQHcLsStudaQph/X7DTjOQWoguB/F+sv2jLJ02LnucnqqRUt4jO
	 /EqJiUaj6mrFrf4OMQ4wFf6rcPjygLKA8zgnm+d1ny6EutfLOcwQ26f8j8EVsh/J74ZQr
	 yVJhiCMmexEu4vH/oXxco7mJv3z5g7vfLI49nzXVadgbN81UXTJnP0Ap+zYXxwkQ6OITx
	 Mdh9vA4Bu1XqWIrnXuzH02CW1j13alZXEA2O0JfqYWdeea/i4+RRRTcYpRxlSdxhpJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6mlHx36ma5kcrqPJ0UNbSlzCsKYZqWyZ6l2jzzUiLU4=;
	b=AsG3JpCkLtYJ4Z6/FAdC8zRT8XlW7Wq4b35FKs9O/2lsUHFf99tHJfS8wUBJE/jZuGO2
	 x/IHIW0HA2fC888U9jwePfkFoGM3fO+M+uSOf+/VkuWOkMcoUKLvfNYuskoO7jJ34DGQ1
	 m6CVOxdaLk1WPRZWxbrIJ9yVpPz2ZWNKrbfCeCzfiQlmyvAo9l8ojbF7HtdecS/BRB3P4
	 8FMAGhpc9MSTvgCYSiJY/2ULqVS0fgMXSECBLhX9fd52B9eJehmdKwvlXAR/ANVCGAM5X
	 OvsQ2N9pxlLWorf8DyCzMk+ZABC6yRe1lwAxOI/FbADDuJ6E7RpStOaNNRYYGE5EeUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGRO88dw;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57A5606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57A5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGRO88dw
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f717c96531so42089235ad.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619076; x=1799223876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6mlHx36ma5kcrqPJ0UNbSlzCsKYZqWyZ6l2jzzUiLU4=;
        b=aGRO88dwITi83wZJVwZxXCRdbqtQaDw7SX4b5935ZwmH6JrIEK46db+Et2OBX3evM0
         Ikqccff++yjkK29Stwys8ZZi5HOOR32QsB7vqkNx9/n17bywW0knFmrbBJ7NPtxyMCGq
         PkHLWVQzld/HCx+LWZ7Sm6aFdq2J4QAJdCQbfZj9LzJUX+zgBkX+jFFffjuUo3OHzmgP
         SJ5Uqfbw8YbQbDPHjTVreeblRiZ8JwCKL+kHS+FDCQwQz/dFQ0cHJIrtbE4j0KaY27O2
         jG5+flXT7km9c2fJa0rQ8IMyrhGZWUbaei37NAdzlTylJag8MXVAVHOodBT5nEf6YLbe
         xIYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619076; x=1799223876;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6mlHx36ma5kcrqPJ0UNbSlzCsKYZqWyZ6l2jzzUiLU4=;
        b=Urna60BF6FREkpYOClb0hUIRos4MdYcSOt9XBa3YZPd08N1T1paOFQum90MGmNm2Fp
         Sb8S7UAlZ1G8oy1zT2B+G9IpBtMnjhoDIy84poltsjQ59x1Fey5M26Fd1tt6ffsYdGRk
         PSvLmyTfhgTvrOA3aL1ySwFCN0kmS+Oh80LbmzfLJ8p/2BBWD7W6S4pVWAUPGafb8FIw
         MluBbuU4NLu2bzZaW8zaFcOIKgCJAepjEcgCxs4LKV5qgmhZiX1crUU1peuTfSITV5YB
         4s8cIHOZCSjzrH0PBpYVPrTG9R1XYXUUDqkc8KPdm5opnjTrW19FRrsI5nfJSxtiVy4q
         VrUw==
X-Forwarded-Encrypted: i=1; AL+hErE2AePQJD2UYEm468EofujhPBe5+eAwVaFBb2oEUDwY2wcmPmeZMlQcqf3WjZHkDnZMcgxQIx+ZpD5v@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Sjr9LAywzmE5JTOYz0i7dvhTAnatEEButruq8OOSQGMcImQe
	IqbxV5aF61cE2T954iUve0W4A+xauFdLbk6jEJklMCVsvLWQPGQXDIO8
X-Gm-Gg: AZFdTZf4QwtGURj+h1Vl51SN0GqPcnXSbUU+ZuNhB2wtK0SeFoSzHFQ0ecSNkzKkSqA
	1Oq60ARvNW1c5OJ8hUdec87ZpdUat1RNdzZkVG9vEhGucXAIJlJReli6ZKiShAdKNynQvJ+hP3x
	3GruK/Hg9vFmVPNh8695LybvmADKUoFPfc0MkNwOWkZveXQvIsE/nIw80MtPsj3vm4wQEZtt97X
	B3F1minkxFfM2yOiPM/GCMt1YKdujlvlFjjYUZ4w0NBOPSRAFh+kHPcq99WA8LuCADbOOIP7BUl
	fNOx5BbHlyn6osnkATx64AmDZThfBBE066d0gR4AABbK8D7r4Kt0o7ZODbW+AYw6rwoZIC7wM7I
	J/QlUiSGKU/R5WOCVXVGsuyW2hxC5N7mSlhmpc/gr5RAjnjah5pXnZVBjgdgE7u6l93x2iqev1y
	UOsJziFPr2GucmcPIcpdIHCzJHwoTCwdZIDF3rCD4oZkMmSBnGfhc6nf+x+7f+2LHwD4uKGVHjB
	W9lhDgFq0VV59bDPx7x48fkDBoB74o7y8m1lRHt681jZoQXz8sptMfxuKN8aV8u8BCdud0l7x4C
	cS1EVw5NnZJf/Y6vWkuo752FWwMMVarDXN30qusY5Etq7SWp3NqNm56LQIzGXp2usRsGrxVyWoe
	k+JxFXBBQ8HJ8X9gcpeVYng==
X-Received: by 2002:a17:903:94b:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f77210e773mr178884775ad.15.1798619075889;
        Wed, 30 Dec 2026 00:24:35 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:35 -0800 (PST)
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
Subject: [PATCH 04/12] iio: accel: bmi088: add data-ready trigger support
Date: Wed, 30 Dec 2026 16:23:25 +0800
Message-ID: <20261230082334.1664618-5-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer driver only supported direct sysfs reads,
which prevents using the sensor with a triggered IIO buffer.  Add a
data-ready trigger and a triggered buffer so samples can be captured at
the sensor output data rate.

The data-ready interrupt is mapped to INT1 and the pin is configured as
an active-high push-pull output.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 174 +++++++++++++++++++++++++-
 1 file changed, 173 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index 995eaba4784a..ea4c4acc5eed 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -11,7 +11,11 @@
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/iio/iio.h>
+#include <linux/iio/buffer.h>
 #include <linux/iio/sysfs.h>
+#include <linux/iio/trigger.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/pm.h>
@@ -126,6 +130,12 @@ struct bmi088_accel_data {
 	struct regmap *regmap;
 	const struct bmi088_accel_chip_info *chip_info;
 	u8 buffer[2] __aligned(IIO_DMA_MINALIGN); /* shared DMA safe buffer */
+	struct {
+		__le16 chans[3];
+		aligned_s64 timestamp;
+	} scan;
+	struct iio_trigger *dready_trig;
+	bool dready_trigger_on;
 };
 
 static const struct regmap_range bmi088_volatile_ranges[] = {
@@ -443,6 +453,12 @@ static int bmi088_accel_write_raw(struct iio_dev *indio_dev,
 	.info_mask_shared_by_type_available = BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
 				BIT(IIO_CHAN_INFO_SCALE), \
 	.scan_index = AXIS_##_axis, \
+	.scan_type = { \
+		.sign = 's', \
+		.realbits = 16, \
+		.storagebits = 16, \
+		.endianness = IIO_LE, \
+	}, \
 }
 
 static const struct iio_chan_spec bmi088_accel_channels[] = {
@@ -494,6 +510,133 @@ static const unsigned long bmi088_accel_scan_masks[] = {
 	0
 };
 
+static int bmi088_accel_set_new_data_irq(struct bmi088_accel_data *data,
+					 bool status)
+{
+	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT_MAP_DATA,
+				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY,
+				  status ?
+				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY : 0);
+}
+
+static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
+{
+	unsigned int mask;
+
+	/* Enable the INT1 output driver, active high push-pull */
+	mask = BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
+	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
+
+	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT1_IO_CONF,
+				  mask, mask);
+}
+
+static irqreturn_t bmi088_accel_trigger_handler(int irq, void *p)
+{
+	struct iio_poll_func *pf = p;
+	struct iio_dev *indio_dev = pf->indio_dev;
+	struct bmi088_accel_data *data = iio_priv(indio_dev);
+	int ret;
+
+	ret = regmap_bulk_read(data->regmap, BMI088_ACCEL_REG_XOUT_L,
+			       data->scan.chans, sizeof(data->scan.chans));
+	if (ret)
+		goto out;
+
+	iio_push_to_buffers_with_ts(indio_dev, &data->scan,
+				    sizeof(data->scan), pf->timestamp);
+
+out:
+	iio_trigger_notify_done(indio_dev->trig);
+
+	return IRQ_HANDLED;
+}
+
+static int bmi088_accel_data_rdy_trigger_set_state(struct iio_trigger *trig,
+						   bool state)
+{
+	struct iio_dev *indio_dev = iio_trigger_get_drvdata(trig);
+	struct bmi088_accel_data *data = iio_priv(indio_dev);
+	struct device *dev = regmap_get_device(data->regmap);
+	int ret;
+
+	if (state) {
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret)
+			return ret;
+	}
+
+	ret = bmi088_accel_set_new_data_irq(data, state);
+	if (ret) {
+		if (state) {
+			pm_runtime_mark_last_busy(dev);
+			pm_runtime_put_autosuspend(dev);
+		}
+		return ret;
+	}
+
+	data->dready_trigger_on = state;
+
+	if (!state) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
+	return 0;
+}
+
+static const struct iio_trigger_ops bmi088_accel_trigger_ops = {
+	.set_trigger_state = bmi088_accel_data_rdy_trigger_set_state,
+};
+
+static irqreturn_t bmi088_accel_data_rdy_trig_poll(int irq, void *private)
+{
+	struct iio_dev *indio_dev = private;
+	struct bmi088_accel_data *data = iio_priv(indio_dev);
+
+	if (data->dready_trigger_on)
+		iio_trigger_poll(data->dready_trig);
+
+	return IRQ_HANDLED;
+}
+
+static int bmi088_accel_trigger_probe(struct bmi088_accel_data *data,
+				      struct iio_dev *indio_dev, int irq)
+{
+	struct device *dev = regmap_get_device(data->regmap);
+	int ret;
+
+	ret = bmi088_accel_config_irq(data);
+	if (ret)
+		return ret;
+
+	ret = devm_request_irq(dev, irq,
+			       bmi088_accel_data_rdy_trig_poll,
+			       IRQF_TRIGGER_RISING,
+			       "bmi088_accel_event",
+			       indio_dev);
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
+	data->dready_trig->dev.parent = dev;
+	data->dready_trig->ops = &bmi088_accel_trigger_ops;
+	iio_trigger_set_drvdata(data->dready_trig, indio_dev);
+	ret = iio_trigger_register(data->dready_trig);
+	if (ret)
+		return ret;
+
+	indio_dev->trig = iio_trigger_get(data->dready_trig);
+
+	return 0;
+}
+
 static int bmi088_accel_chip_init(struct bmi088_accel_data *data, enum bmi_device_type type)
 {
 	struct device *dev = regmap_get_device(data->regmap);
@@ -579,14 +722,38 @@ int bmi088_accel_core_probe(struct device *dev, struct regmap *regmap,
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_put(dev);
 
+	if (irq > 0) {
+		ret = bmi088_accel_trigger_probe(data, indio_dev, irq);
+		if (ret)
+			goto err_pm_cleanup;
+	}
+
+	ret = iio_triggered_buffer_setup(indio_dev,
+					 iio_pollfunc_store_time,
+					 bmi088_accel_trigger_handler,
+					 NULL);
+	if (ret) {
+		dev_err(dev, "Failed to setup triggered buffer\n");
+		goto err_trigger_unregister;
+	}
+
 	ret = iio_device_register(indio_dev);
 	if (ret) {
 		dev_err(dev, "Unable to register iio device\n");
-		goto err_pm_cleanup;
+		goto err_buffer_cleanup;
 	}
 
 	return 0;
 
+err_buffer_cleanup:
+	iio_triggered_buffer_cleanup(indio_dev);
+err_trigger_unregister:
+	if (indio_dev->trig) {
+		iio_trigger_put(indio_dev->trig);
+		indio_dev->trig = NULL;
+	}
+	if (data->dready_trig)
+		iio_trigger_unregister(data->dready_trig);
 err_pm_cleanup:
 	pm_runtime_dont_use_autosuspend(dev);
 	pm_runtime_disable(dev);
@@ -602,6 +769,11 @@ void bmi088_accel_core_remove(struct device *dev)
 
 	iio_device_unregister(indio_dev);
 
+	iio_triggered_buffer_cleanup(indio_dev);
+
+	if (data->dready_trig)
+		iio_trigger_unregister(data->dready_trig);
+
 	pm_runtime_disable(dev);
 	pm_runtime_set_suspended(dev);
 	bmi088_accel_power_down(data);
-- 
2.56.1

