Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697310;
	b=2Muy86l1NF6akqGcT5FIpdvbf8BWEbUzgpmtxybDt95FNnEJBfT41XEyhw06ez/qwvzJ
	 acTJzSLzYSa2/jrq+LAVGcYTSyhkBg3fADedUhCDRL+aOwiA7uUm7vpFgksn+jlfl2Zu8
	 llAUX6DkMF6vA1pic5Vjaa1dJH9+bU2UFI0lS4IqreRhjCDx8clgtLvl+MTT076AG+8Zs
	 bzhuMuXb+wJBTjZ7LmyOZzQdNXt5BSvdi/5bQ+mAhNWd8A8HQI8g+ISTEPBmLoPcWh1ZS
	 qzvNUqBr4qm27+KQ9DC2UA4/tkqt2dcpKl0b7hXDmlZ09tJ6Nn63MOR4h8z7p+PzDSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wf4Y7G0FGHjVxmiJNu0NKENflgzDNMMmE8ly/zzSvJc=;
	b=w9mrfr7Dm+wetytERlN5EOcw/iPCNUkYz4iV+OnvMzVDK2UpG4CT1Ar4YqxnSWklBAuR
	 85nwnxnLiOB2bPp9bpWP8M2UgjfBYcQ4ZxkxOh+3ZQZ4aKysPel7uMGy5xLWB5jMmPhdT
	 6B8GMzOJ24H/xE3kZ+bunkxKB5Ym1VRtzlCxd2677w5Obexf8tJhVom00Eiya3UFM0PFR
	 ZqLogQNO0R6YtLFpA81IULgyJurnIyw5lRh9MPvZST+C58TfSLyqEO0KncS8U5m47U/KN
	 BRjgwLVbU7NwTn0n4tURdufXAzi3SuGsjMrCYJAby4LkWEexBx5JXUTGt5igx7IxHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lpo6eHmT;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A75606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A75606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lpo6eHmT
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c649bfeb0so291540385a.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697308; x=1798302108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wf4Y7G0FGHjVxmiJNu0NKENflgzDNMMmE8ly/zzSvJc=;
        b=Lpo6eHmTzr3aD6IJiLrr/HvNpSSujlmUB6zyWFkJQc81WitEP8Z/D6HM+fYhw3PZdq
         Tu+EDd8AJIzEE9jFMWPoL2Ymvqry8BvNiuXd/7/I9phkRPsdVei5h/Y6oJZFaw4uNcpv
         zVDJAK2EnBZX2RVpHdAZsp+S63SUIUD6QFD+d4nuiUgXMK9JkiRPfFrlqfU1oqmNVWDj
         pXh3CPlmzEoUWlG7Yhkz3AeTzU1Ty3rU9CJnUsz7fy6dHuyV9eEjodMOJoohbLB7lJ8a
         ouAhQkq+XDL4ffA+TuGpxfvjJ4zVFShphk78PPsc8AOhSDc+JdCM0ZQ80QnRXmMf7IHO
         cnYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697308; x=1798302108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wf4Y7G0FGHjVxmiJNu0NKENflgzDNMMmE8ly/zzSvJc=;
        b=OkUbloavZUmClPBy+udR3FT9lD1stSxwKwwjMgNZWEmgqseWpP0BjVlFRRvr0oJupv
         6OvrPjuiiCX0pYFD+W9dIvUSqXPJDi2nmVC3DegMvSS81NBQXOQLd1I8KI02KQ97Lgp0
         mgWgNlrC14HMy1+zKIqR23vgdiXKY4agcFWFDKCSt65xxG2E5KTw2cuOk0p4TCLT9Y2+
         5EoEAtobRXgFTjxGc3fB7UMXk3ubndEo6kk1m3r/1UU2LQZyO8ETEK7NSlK09WoweYLE
         JXQvCiBM1U98GH16JCg+5pd7KtUT7j+jDT1udDuVh91Y73ee+ikwjegAwLkE/n5oLiMo
         xh3g==
X-Forwarded-Encrypted: i=1; AL+hErEW++hJn6+eiaaVv6U7t7B1lJeGu/f/hOAIRZTkMQ144aSIkc1Gjrd991/8qSyZVLMTAuxl8YD9pHNN@vger.kernel.org
X-Gm-Message-State: AB4q+uEgABBY29rQN8wxGlrinj1FMBRijCgeX++bj5XoMInmKu8LQRlt
	PhN5qlDSKanV7HKi9+1SYibsHsroX3qj/wCD3/o72yhYMhLJMILC5vwB
X-Gm-Gg: AZFdTZen3uN+Gd7fPJS56scthb0melrIIMXq29Mn82hO0+yo9XWLuTEpueLHwrKub0k
	qvysQAvY+dasXOnStYpDI7z5ISsvA7kDcdJl02g/YGlvL7D9KnB7PvyIKftRu21jPGUC/Squ4W/
	kZhwFxIboMG4LSyloH2hBww2KMovSa3IaENnSAq8m2tfVT3Ghpu9C8sdOmFTG9I67uigTAZ2ygl
	yDRw+NfdE3S48ddlD1td/hFAsDGjbDulya93tJ8jhRr/iz+7bOTjLyX0Pxr/nsKoVZ6RDvH/BBA
	zaZ/iMs3KnJ15HHNBWcJe/X1tbQBY8xq314f1KCth7iRcy8lVJEci9S4eKEfzc+JqLjF29z5dIC
	dLAVNbG+QwVazjKFTHLBOGI221mKMvIE/J71sQxH9bqEHJr2t/s8wu5W8SNoQDzRE4GeGZUnAdv
	YdyJcoKnbzaWi657y0i6+vbg7Mrt/WnnoTaN7WpUX+juUvZtWUSjCKrU/KnZCV/cRRuXKum2ZIP
	501pN4cNzXfOG/PyTn1/Y7ul9JYnTJGeJt67hbh1GaBmHpzPsMS5Z0Sog5a3x2LqTTxHxSYpuaW
	QXAWxx0zBvPJdUu5FndpBXzHqgIJlHeEe5QuK+Z3Y0VKJhOgEp4oRJObh9Y2mAQWEF/FzdnbKq+
	m
X-Received: by 2002:a05:620a:44d4:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-951de27c94bmr372710385a.78.1797697308148;
        Sat, 19 Dec 2026 08:21:48 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:47 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] hwmon: register inputs as IIO channels
Date: Sat, 19 Dec 2026 16:21:01 +0000
Message-ID: <20261219162102.25791-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

There is no API for kernel drivers to read hardware monitoring sensors,
so a driver that needs one, such as an e-paper display driver needing
the panel temperature from its PMIC, has to look up a thermal zone by
name.

With CONFIG_HWMON_IIO, register the voltage, current, temperature and
humidity inputs of a device whose devicetree node has #io-channel-cells
as IIO channels, so that consumers can read them with the IIO consumer
API and reference them with io-channels. Using the property rather than
a driver flag lets a board use any hwmon driver without changing it.
These sensor types have the same units in both subsystems, and reads go
through the driver's read callback under the hwmon lock, as sysfs reads
do.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For hwmon.

 Documentation/hwmon/hwmon-kernel-api.rst |   7 ++
 drivers/hwmon/Kconfig                    |   9 ++
 drivers/hwmon/hwmon.c                    | 138 +++++++++++++++++++++++
 3 files changed, 154 insertions(+)

diff --git a/Documentation/hwmon/hwmon-kernel-api.rst b/Documentation/hwmon/hwmon-kernel-api.rst
index c3eb433a78f6..cc84ed4707f6 100644
--- a/Documentation/hwmon/hwmon-kernel-api.rst
+++ b/Documentation/hwmon/hwmon-kernel-api.rst
@@ -105,6 +105,13 @@ the sensor is attached to a thermal zone, it also notifies the thermal
 subsystem to update the thermal zone. hwmon_notify_event() returns 0 on
 success or a negative error code on failure.
 
+There is no API for other kernel drivers to read hardware monitoring
+attributes directly. With CONFIG_HWMON_IIO, if the devicetree node of the
+device has an ``#io-channel-cells`` property, its voltage, current,
+temperature and humidity inputs are also registered as processed IIO
+channels, in the order of the chip description, so that other drivers can
+read them with the IIO consumer API through an ``io-channels`` property.
+
 Using devm_hwmon_device_register_with_info()
 --------------------------------------------
 
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 247507a4ddde..8a550f106aba 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -36,6 +36,15 @@ config HWMON_DEBUG_CHIP
 	  a problem with I2C support and want to see more of what is going
 	  on.
 
+config HWMON_IIO
+	bool "Register hardware monitoring inputs as IIO channels"
+	depends on IIO=y || IIO=HWMON
+	help
+	  Say Y here to register the voltage, current, temperature and
+	  humidity inputs of a hardware monitoring device as IIO channels
+	  when its devicetree node has an #io-channel-cells property, so
+	  that other drivers can read them with the IIO consumer API.
+
 comment "Native drivers"
 
 config SENSORS_ABITUGURU
diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 73a818806d3d..9fad19a7e52e 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -16,10 +16,12 @@
 #include <linux/hwmon.h>
 #include <linux/i2c.h>
 #include <linux/idr.h>
+#include <linux/iio/iio.h>
 #include <linux/kstrtox.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/pci.h>
 #include <linux/property.h>
 #include <linux/slab.h>
@@ -311,6 +313,133 @@ static void hwmon_thermal_notify(struct device *dev, int index)
 	}
 }
 
+/* IIO channel handling */
+
+#if IS_ENABLED(CONFIG_HWMON_IIO)
+
+/* sensor types whose input attribute has the same unit as the IIO channel */
+static const struct hwmon_iio_type {
+	enum hwmon_sensor_types type;
+	u32 input;
+	enum iio_chan_type iio_type;
+} hwmon_iio_types[] = {
+	{ hwmon_in, hwmon_in_input, IIO_VOLTAGE },
+	{ hwmon_curr, hwmon_curr_input, IIO_CURRENT },
+	{ hwmon_temp, hwmon_temp_input, IIO_TEMP },
+	{ hwmon_humidity, hwmon_humidity_input, IIO_HUMIDITYRELATIVE },
+};
+
+static const struct hwmon_iio_type *hwmon_iio_find_type(enum hwmon_sensor_types type)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(hwmon_iio_types); i++)
+		if (hwmon_iio_types[i].type == type)
+			return &hwmon_iio_types[i];
+
+	return NULL;
+}
+
+static int hwmon_iio_read_raw(struct iio_dev *indio_dev,
+			      struct iio_chan_spec const *chan,
+			      int *val, int *val2, long mask)
+{
+	struct device *hdev = iio_device_get_drvdata(indio_dev);
+	struct hwmon_device *hwdev = to_hwmon_device(hdev);
+	const struct hwmon_iio_type *t = &hwmon_iio_types[chan->address];
+	long v;
+	int ret;
+
+	if (mask != IIO_CHAN_INFO_PROCESSED)
+		return -EINVAL;
+
+	guard(mutex)(&hwdev->lock);
+
+	ret = hwdev->chip->ops->read(hdev, t->type, t->input, chan->channel, &v);
+	if (ret < 0)
+		return ret;
+
+	*val = v;
+
+	return IIO_VAL_INT;
+}
+
+static const struct iio_info hwmon_iio_info = {
+	.read_raw = hwmon_iio_read_raw,
+};
+
+/*
+ * Register an IIO channel for each visible input of the supported sensor
+ * types, in the order of the chip info, so that in-kernel consumers can
+ * read them with the IIO consumer API.
+ */
+static int hwmon_iio_register(struct device *hdev)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(hdev);
+	const struct hwmon_channel_info * const *info = hwdev->chip->info;
+	const struct hwmon_ops *ops = hwdev->chip->ops;
+	void *drvdata = dev_get_drvdata(hdev);
+	struct iio_chan_spec *channels;
+	struct iio_dev *indio_dev;
+	int i, j, n = 0;
+
+	for (i = 0; info[i]; i++) {
+		const struct hwmon_iio_type *t = hwmon_iio_find_type(info[i]->type);
+
+		for (j = 0; t && info[i]->config[j]; j++)
+			if ((info[i]->config[j] & BIT(t->input)) &&
+			    hwmon_is_visible(ops, drvdata, t->type, t->input, j))
+				n++;
+	}
+
+	if (!n)
+		return 0;
+
+	channels = devm_kcalloc(hdev, n, sizeof(*channels), GFP_KERNEL);
+	if (!channels)
+		return -ENOMEM;
+
+	n = 0;
+	for (i = 0; info[i]; i++) {
+		const struct hwmon_iio_type *t = hwmon_iio_find_type(info[i]->type);
+
+		for (j = 0; t && info[i]->config[j]; j++) {
+			if (!(info[i]->config[j] & BIT(t->input)) ||
+			    !hwmon_is_visible(ops, drvdata, t->type, t->input, j))
+				continue;
+
+			channels[n].type = t->iio_type;
+			channels[n].indexed = 1;
+			channels[n].channel = j;
+			channels[n].address = t - hwmon_iio_types;
+			channels[n].info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED);
+			n++;
+		}
+	}
+
+	indio_dev = devm_iio_device_alloc(hdev, 0);
+	if (!indio_dev)
+		return -ENOMEM;
+
+	indio_dev->name = hwdev->name;
+	indio_dev->info = &hwmon_iio_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = channels;
+	indio_dev->num_channels = n;
+	iio_device_set_drvdata(indio_dev, hdev);
+
+	return devm_iio_device_register(hdev, indio_dev);
+}
+
+#else
+
+static int hwmon_iio_register(struct device *hdev)
+{
+	return 0;
+}
+
+#endif /* IS_ENABLED(CONFIG_HWMON_IIO) */
+
 static int hwmon_attr_base(enum hwmon_sensor_types type)
 {
 	if (type == hwmon_in || type == hwmon_intrusion)
@@ -1028,6 +1157,15 @@ __hwmon_device_register(struct device *dev, const char *name, void *drvdata,
 		}
 	}
 
+	if (chip && chip->ops->read &&
+	    of_property_present(hdev->of_node, "#io-channel-cells")) {
+		err = hwmon_iio_register(hdev);
+		if (err) {
+			device_unregister(hdev);
+			goto ida_remove;
+		}
+	}
+
 	return hdev;
 
 free_hwmon:
-- 
2.53.1

