Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604826;
	b=Bq4qtPwzycAn3su7bx+7L8F/UzXVEC8NMojrNBbr7n79NNxKfXGqqynOG/F+VT71o5G1
	 kDH7gqXMSMRqMgnZSFGIkLy0iUK87MZUoYM9FpeDfkjs6GwyY7IA/Xe26e1XtfDdPMCIP
	 7hfCO9/ogLtJD8kMMwBPJzhnljGOam/e6CRUJrKnC8Z8U5EJIkwuCZ7UaBXCia8hAOMr+
	 7+RAEGpoJ6QxJr8SY+2PJjuGluUzCHTDJGLSmJ3B0PUw1LjE3g5B1Bd5t/dxrAFOb0q3h
	 D5gyIC1s6kq1kkGGYXb24x0W7/LTbr7fC4xAsQeNFiZEkhWN5P7eqo77WyPSM0fWpHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GsiCuOjJtybhKGH9kwrOUj5eKYxvP4v4FTfJ38WVRG0=;
	b=OybLX+biSPmCkrT+55JL8D0cq4u8TW+SQtryAsozq5NX9cw9MfwD8lnV1LfFwGKEHibA
	 gqRTN+821CXJTLQBahHLJZ9SfNZVyOA1ikyuV57nlSraFwzrNneZSx40P66zXOlvrXPW4
	 MzUZMGwpyqm5YJXGs0uiMwzH/I9ptaQFFdaF3zaFCM4m5CJEsoqrkgwI+YkNNS/LtbV3I
	 WGiwS/p7WmTjtghu7qO6Su3PoPR94pucDoULEpv/FNx6oQoCUVQNprWbeJHE5vo5yo3Hd
	 8EI0SHwJE95WC9bEiPVt/7TgMkg72klmUC9/T8OJ34c9FCKY8OVGj8L5GCUktxtNamA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHo3ea1M;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D914606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 04:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D914606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHo3ea1M
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce48c455f41so1365205a12.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798604825; x=1799209625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GsiCuOjJtybhKGH9kwrOUj5eKYxvP4v4FTfJ38WVRG0=;
        b=OHo3ea1ML6n9zQ1fZWJj2NUW+iurn8Ko6lLPQzRNwv5LPhYD+GjWtyBdK9GUYCzbz3
         cSDX1gF0ANQwbgGgzGSdSV1Pe43FEkLMBq4/bBSXJ3rIR1FKvw3WRbOg39Jo2C+5DbJy
         v9UjxZI8/WoL6XbUArIDvgrsCi2ov/LTG4/uf1qy/r2AxPZ1FsBLNmE0chsbMwpWNQYB
         owhejHEoet8LIpB4/vdCUpvSUcqtJksCQOOnbjxyHpspD4InfDen95GNfucws+nNF1tU
         LKQeos6UXDDnkzP9VakHxEdUkUisBK2bARw32n916W29PLwtNzInutsUxma/gGW+is8n
         mc3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604825; x=1799209625;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GsiCuOjJtybhKGH9kwrOUj5eKYxvP4v4FTfJ38WVRG0=;
        b=hn7KrbRnRxVkH7ncAXafzVfmhPcZMM89f4TsUZAYefraP9k28uBt1xuxh38uGYcpnA
         P6i5eouIpEMrMPV/RjtratnoS2+hmGt8sG3JtoCCpGSVQPj0iRqYvSUFuBHOXp3XPPbx
         g+UR1goYApnhKcvoSvZviA+o+0z2/DVBy7iqQorjfpdz0p7yqfIfrGcMQFTRnUbvmHzN
         00lYIYwL3pcC1dfZX/7hPn0aSfayxtq7NvMPRKcVw5WnPEbkrzvPPJ9ELn0ZTGLR5Sdx
         3DCW4zG9RFZPF7toigUDTygD15ya7Qwue4yNvhT0MaNXkKyulvYu4iijW6SHy5m5vCuW
         9GiA==
X-Forwarded-Encrypted: i=1; AL+hErFFpGSPKhJ51kI9paYTFhzKH1iMWblPVtT9PHgGAuLTZH98VsrJSb7VvUusFhrFM0uH7ABtUUWSQ7XK@vger.kernel.org
X-Gm-Message-State: AB4q+uF+X1Jb8p8YuREQ9L1ATTDYr01KDWGeoe0pUQu0JgXZX6t1APZl
	8ksTtauzOS0m9TicWdw4+SQ0kVGa/CgWGmZoyhC4wx5ZrZoHOxI7BuPC
X-Gm-Gg: AZFdTZcFeU1AP8DuI7lJZg/KQZETY+0W2zU2RanFeaorB59JP4XcRICiSb43fpBsvdx
	ByBjnqOZPpx/tst66emw1nniQLSuRCsrueVB5OAlKcBPahetF7DUoMPjS0wwt+SLtmCUXYEgqsv
	p0V+n+CUoi0W2MSl26fCVhoZVNdz6qILVN6shz8UV/TigCl9f1vK6IM9RpixzuB7Xe275ejpCWg
	WH/s5tskzXByiQjT5jHRxSMXpfTcFkfe/I3BGWB7WOlcPj+Ga27GptclQQbganwFJLaYrkIQz7L
	blSjiFwW3gBbET41O+lS21bDmbcNH5FUZAKz8Lee5KsH3dDJX7CKraAqzMRNiY6sVhRWbXMdlXq
	0hjRpOqQ8LCIl7sQjQ6tzb3YgqNy2DfUSNgrXy3rRWKOy6FI+rllEz5ZU00ejgL9kjIUqRA9OUw
	4alHRkr2tk9RmnTy8hjidE9okGvpdrAFnPNY5Ct1TZES/fuNgIVXZAgTdO8JP1LLDLVYjL9kB6V
	OYTne2LxFdronz6KcfO+tNrqCmV2Z1Wr/e7yJAoJzIHiu/74U3FNRUAujVAAR8OQgyhFKFxXOEN
	A8M/FqK5Pqhry+QGni8euZUB1aW+HdlpaDoEEZE2Esmcmz3j5J1Fw55IF09aVRE+60LBcLJwDnv
	Xur3eTV+wvMFqepGHMNBMyhrSVWuFRxBo4vagXyrQnhhARC3HJ9cFugI3S9RZngWFjPnFb+mFT3
	KjWFsaRTJjuH2p
X-Received: by 2002:a17:90a:e16:b0:3bb:bc2d:6fd with SMTP id 98e67ed59e1d1-3bbbc2d1c8emr14525025a91.36.1798604824823;
        Tue, 29 Dec 2026 20:27:04 -0800 (PST)
Received: from localhost.localdomain ([171.83.83.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm57114051a91.10.2026.12.29.20.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:27:04 -0800 (PST)
From: Zhang Zichun <zichun.zhang.dev@gmail.com>
To: jic23@kernel.org,
	jagathjog1996@gmail.com
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 2/2] iio: imu: Add initial support for Bosch BMI423
Date: Wed, 30 Dec 2026 12:26:34 +0800
Message-Id: <20261230042634.107495-3-zichun.zhang.dev@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add initial support for the Bosch BMI423 6-axis IMU over I2C.
The driver provides basic accelerometer and gyroscope raw data
reading and fixed scale values. The implementation is split into
core and I2C modules to allow adding SPI support in the future.

BMI423 differs from BMI323 in register layout (two 16-bit registers
per 24-bit axis), FIFO framing and extended register access,
so add it as a separate driver instead of extending bmi323.

Tested on Raspberry Pi 4B over I2C.

Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
---
 MAINTAINERS                          |   5 +
 drivers/iio/imu/Kconfig              |   1 +
 drivers/iio/imu/Makefile             |   1 +
 drivers/iio/imu/bmi423/Kconfig       |  19 ++
 drivers/iio/imu/bmi423/Makefile      |   6 +
 drivers/iio/imu/bmi423/bmi423.h      |  13 ++
 drivers/iio/imu/bmi423/bmi423_core.c | 311 +++++++++++++++++++++++++++
 drivers/iio/imu/bmi423/bmi423_i2c.c  | 132 ++++++++++++
 8 files changed, 488 insertions(+)
 create mode 100644 drivers/iio/imu/bmi423/Kconfig
 create mode 100644 drivers/iio/imu/bmi423/Makefile
 create mode 100644 drivers/iio/imu/bmi423/bmi423.h
 create mode 100644 drivers/iio/imu/bmi423/bmi423_core.c
 create mode 100644 drivers/iio/imu/bmi423/bmi423_i2c.c

diff --git a/MAINTAINERS b/MAINTAINERS
index db097828036f..b30018fac92c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4953,6 +4953,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
 F:	drivers/iio/imu/bmi323/
 
+BOSCH SENSORTEC BMI423 IMU IIO DRIVER
+M:	Zhang Zichun <zichun.zhang.dev@gmail.com>
+S:	Maintained
+F:	drivers/iio/imu/bmi423/
+
 BPF JIT for ARC
 M:	Shahab Vahedi <list+bpf@vahedi.org>
 L:	bpf@vger.kernel.org
diff --git a/drivers/iio/imu/Kconfig b/drivers/iio/imu/Kconfig
index 8b91426f60d0..77a82fadc42f 100644
--- a/drivers/iio/imu/Kconfig
+++ b/drivers/iio/imu/Kconfig
@@ -80,6 +80,7 @@ config ADIS16607
 source "drivers/iio/imu/bmi160/Kconfig"
 source "drivers/iio/imu/bmi270/Kconfig"
 source "drivers/iio/imu/bmi323/Kconfig"
+source "drivers/iio/imu/bmi423/Kconfig"
 source "drivers/iio/imu/bno055/Kconfig"
 
 config FXOS8700
diff --git a/drivers/iio/imu/Makefile b/drivers/iio/imu/Makefile
index 6eeec1ee387f..b02f8a3e402d 100644
--- a/drivers/iio/imu/Makefile
+++ b/drivers/iio/imu/Makefile
@@ -19,6 +19,7 @@ obj-$(CONFIG_IIO_ADIS_LIB) += adis_lib.o
 obj-y += bmi160/
 obj-y += bmi270/
 obj-y += bmi323/
+obj-y += bmi423/
 obj-y += bno055/
 
 obj-$(CONFIG_FXOS8700) += fxos8700_core.o
diff --git a/drivers/iio/imu/bmi423/Kconfig b/drivers/iio/imu/bmi423/Kconfig
new file mode 100644
index 000000000000..1169b769f589
--- /dev/null
+++ b/drivers/iio/imu/bmi423/Kconfig
@@ -0,0 +1,19 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# BMI423 IMU driver
+#
+
+config BMI423
+	tristate
+
+config BMI423_I2C
+	tristate "Bosch BMI423 I2C driver"
+	depends on I2C
+	select BMI423
+	select REGMAP_I2C
+	help
+	  Enable support for the Bosch BMI423 6-Axis IMU connected to I2C
+	  interface.
+
+	  This driver can also be built as a module. If so, the module will be
+	  called bmi423_i2c.
diff --git a/drivers/iio/imu/bmi423/Makefile b/drivers/iio/imu/bmi423/Makefile
new file mode 100644
index 000000000000..09f30eaae3fa
--- /dev/null
+++ b/drivers/iio/imu/bmi423/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Makefile for Bosch BMI423 IMU
+#
+obj-$(CONFIG_BMI423) += bmi423_core.o
+obj-$(CONFIG_BMI423_I2C) += bmi423_i2c.o
diff --git a/drivers/iio/imu/bmi423/bmi423.h b/drivers/iio/imu/bmi423/bmi423.h
new file mode 100644
index 000000000000..83dec56e0698
--- /dev/null
+++ b/drivers/iio/imu/bmi423/bmi423.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+#ifndef _BMI423_H_
+#define _BMI423_H_
+
+#include <linux/regmap.h>
+
+extern const struct regmap_config bmi423_regmap_config;
+
+struct device;
+int bmi423_core_probe(struct device *dev, struct regmap *regmap);
+
+#endif  /* _BMI423_H_ */
diff --git a/drivers/iio/imu/bmi423/bmi423_core.c b/drivers/iio/imu/bmi423/bmi423_core.c
new file mode 100644
index 000000000000..f39448b0c1e5
--- /dev/null
+++ b/drivers/iio/imu/bmi423/bmi423_core.c
@@ -0,0 +1,311 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/module.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+
+#include <linux/iio/iio.h>
+
+#include "bmi423.h"
+
+#define BMI423_CHIP_ID_REG			0x00
+#define   BMI423_CHIP_ID_MASK			GENMASK(7, 0)
+#define     BMI423_CHIP_ID_VAL			0xAB
+
+#define BMI423_ERR_REG				0x07
+#define   BMI423_ERR_FATAL_MASK			BIT(0)
+#define   BMI423_ERR_ACC_CONF_MASK		BIT(5)
+#define   BMI423_ERR_GYRO_CONF_MASK		BIT(6)
+
+#define BMI423_STATUS_REG			0x08
+#define   BMI423_STATUS_CMD_RDY_MASK		BIT(1)
+#define   BMI423_STATUS_POR_MASK		BIT(7)
+
+#define BMI423_FILTER_CONF_REG			0x25
+#define   BMI423_ACC_FILTER_TYPE_MASK		GENMASK(1, 0)
+#define   BMI423_GYRO_FILTER_TYPE_MASK		GENMASK(9, 8)
+#define     BMI423_FILTER_3RD_IIR		0x3
+
+/* Accelerometer/Gyro data register */
+#define BMI423_ACC_DATA_X_LSB_REG		0x09
+#define BMI423_GYRO_DATA_X_LSB_REG		0x0F
+
+/*
+ * Hardware sign-extends 24-bit samples to 32 bits, so the invalid
+ * sample (0x800000) reads as 0xff800000 (datasheet sections 5.6.1, 5.6.2).
+ */
+#define     BMI423_INVALID_SAMPLE		0xFF800000
+
+/* Accelerometer/Gyro config register */
+#define BMI423_ACC_CONF_REG			0x26
+#define BMI423_GYRO_CONF_REG			0x27
+#define   BMI423_ACC_GYRO_CONF_MODE_MASK	GENMASK(15, 13)
+#define     BMI423_PWR_MODE_HP			0x7
+#define   BMI423_ACC_GYRO_CONF_RANGE_MASK	GENMASK(6, 4)
+#define     BMI423_ACC_RANGE_8G			0x2
+#define     BMI423_GYRO_RANGE_4000		0x5
+#define   BMI423_ACC_GYRO_CONF_ODR_MASK		GENMASK(3, 0)
+#define     BMI423_ODR_200HZ			0x9
+
+/*
+ * Scale factors for 24-bit samples (datasheet Tables 4 and 7).
+ * Accel (+/-8 g)      9.80665 / 1048576 * 1e9   = 9352 nm/s²/LSB
+ * Gyro (+/-4000 dps)  (pi / 180) / 2097.152 * 1e9 = 8322 nrad/s/LSB
+ */
+#define BMI423_ACC_SCALE_NANO			9352
+#define BMI423_GYRO_SCALE_NANO			8322
+
+#define BMI423_CMD_REG				0x7E
+#define     BMI423_RST_VAL			0xDEAF
+
+/*
+ * Typical time until the serial interface is ready after power-on
+ * or soft reset (datasheet Table 2 and section 5.11.5).
+ */
+#define BMI423_RESET_DELAY_US 1200
+
+struct bmi423_data {
+	struct regmap *regmap;
+};
+
+const struct regmap_config bmi423_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 16,
+	.val_format_endian = REGMAP_ENDIAN_LITTLE,
+	.max_register = BMI423_CMD_REG,
+};
+EXPORT_SYMBOL_NS_GPL(bmi423_regmap_config, "IIO_BMI423");
+
+#define BMI423_ACCEL_CHANNEL(_axis) {					\
+	.type = IIO_ACCEL,						\
+	.modified = 1,							\
+	.channel2 = IIO_MOD_##_axis,					\
+	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
+	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SCALE),		\
+}
+
+#define BMI423_GYRO_CHANNEL(_axis) {					\
+	.type = IIO_ANGL_VEL,						\
+	.modified = 1,							\
+	.channel2 = IIO_MOD_##_axis,					\
+	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
+	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SCALE),		\
+}
+
+static const struct iio_chan_spec bmi423_channels[] = {
+	BMI423_ACCEL_CHANNEL(X),
+	BMI423_ACCEL_CHANNEL(Y),
+	BMI423_ACCEL_CHANNEL(Z),
+	BMI423_GYRO_CHANNEL(X),
+	BMI423_GYRO_CHANNEL(Y),
+	BMI423_GYRO_CHANNEL(Z),
+};
+
+static int bmi423_get_data(struct bmi423_data *data, int chan_type, int axis,
+			   int *val)
+{
+	__le32 raw;
+	u8 reg;
+	u32 sample;
+	int ret;
+
+	switch (chan_type) {
+	case IIO_ACCEL:
+		reg = BMI423_ACC_DATA_X_LSB_REG + (axis - IIO_MOD_X) * 2;
+		break;
+	case IIO_ANGL_VEL:
+		reg = BMI423_GYRO_DATA_X_LSB_REG + (axis - IIO_MOD_X) * 2;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	ret = regmap_raw_read(data->regmap, reg, &raw, sizeof(raw));
+	if (ret)
+		return ret;
+
+	sample = le32_to_cpu(raw);
+	if (sample == BMI423_INVALID_SAMPLE)
+		return -EAGAIN;
+
+	*val = (s32)sample;
+
+	return 0;
+}
+
+static int bmi423_read_raw(struct iio_dev *indio_dev,
+			   struct iio_chan_spec const *chan, int *val,
+			   int *val2, long mask)
+{
+	struct bmi423_data *data = iio_priv(indio_dev);
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		ret = bmi423_get_data(data, chan->type, chan->channel2, val);
+		if (ret)
+			return ret;
+		return IIO_VAL_INT;
+	case IIO_CHAN_INFO_SCALE:
+		*val = 0;
+		*val2 = chan->type == IIO_ACCEL ? BMI423_ACC_SCALE_NANO :
+						BMI423_GYRO_SCALE_NANO;
+		return IIO_VAL_INT_PLUS_NANO;
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct iio_info bmi423_info = {
+	.read_raw = bmi423_read_raw,
+};
+
+static void bmi423_disable(void *data_ptr)
+{
+	struct bmi423_data *data = data_ptr;
+	int ret;
+
+	ret = regmap_write(data->regmap, BMI423_CMD_REG, BMI423_RST_VAL);
+	if (ret)
+		dev_warn(regmap_get_device(data->regmap),
+			 "Failed to reset device (%pe)\n", ERR_PTR(ret));
+}
+
+static int bmi423_init(struct bmi423_data *data)
+{
+	int ret, val, chip_id;
+	struct device *dev = regmap_get_device(data->regmap);
+
+	ret = regmap_read(data->regmap, BMI423_CHIP_ID_REG, &val);
+	if (ret)
+		return ret;
+
+	chip_id = FIELD_GET(BMI423_CHIP_ID_MASK, val);
+	if (chip_id != BMI423_CHIP_ID_VAL)
+		dev_info(dev, "Unknown chip id: 0x%04x\n", chip_id);
+
+	/*
+	 * Perform soft reset to make sure the device is in a known state after
+	 * start up.
+	 */
+	ret = regmap_write(data->regmap, BMI423_CMD_REG, BMI423_RST_VAL);
+	if (ret)
+		return ret;
+
+	fsleep(BMI423_RESET_DELAY_US);
+
+	ret = regmap_read(data->regmap, BMI423_ERR_REG, &val);
+	if (ret)
+		return ret;
+	if (FIELD_GET(BMI423_ERR_FATAL_MASK, val)) {
+		dev_err(dev, "Device failed to boot\n");
+		return -ENODEV;
+	}
+
+	ret = regmap_read(data->regmap, BMI423_STATUS_REG, &val);
+	if (ret)
+		return ret;
+	if (!FIELD_GET(BMI423_STATUS_POR_MASK, val) ||
+	    !FIELD_GET(BMI423_STATUS_CMD_RDY_MASK, val))
+		return -ENODEV;
+
+	return 0;
+}
+
+static int bmi423_configure_imu(struct bmi423_data *data)
+{
+	int ret, val, error;
+	struct device *dev = regmap_get_device(data->regmap);
+
+	/*
+	 * Per datasheet section 5.6.3, FILTER_CONF changes only take effect
+	 * after a subsequent write to ACC_CONF or GYR_CONF.
+	 */
+	val = FIELD_PREP(BMI423_GYRO_FILTER_TYPE_MASK, BMI423_FILTER_3RD_IIR) |
+	      FIELD_PREP(BMI423_ACC_FILTER_TYPE_MASK, BMI423_FILTER_3RD_IIR);
+	ret = regmap_update_bits(data->regmap, BMI423_FILTER_CONF_REG,
+				 BMI423_GYRO_FILTER_TYPE_MASK |
+				 BMI423_ACC_FILTER_TYPE_MASK,
+				 val);
+	if (ret)
+		return ret;
+
+	val = FIELD_PREP(BMI423_ACC_GYRO_CONF_MODE_MASK, BMI423_PWR_MODE_HP) |
+	      FIELD_PREP(BMI423_ACC_GYRO_CONF_RANGE_MASK, BMI423_ACC_RANGE_8G) |
+	      FIELD_PREP(BMI423_ACC_GYRO_CONF_ODR_MASK, BMI423_ODR_200HZ);
+
+	ret = regmap_write(data->regmap, BMI423_ACC_CONF_REG, val);
+	if (ret)
+		return ret;
+
+	val = FIELD_PREP(BMI423_ACC_GYRO_CONF_MODE_MASK, BMI423_PWR_MODE_HP) |
+	      FIELD_PREP(BMI423_ACC_GYRO_CONF_RANGE_MASK, BMI423_GYRO_RANGE_4000) |
+	      FIELD_PREP(BMI423_ACC_GYRO_CONF_ODR_MASK, BMI423_ODR_200HZ);
+
+	ret = regmap_write(data->regmap, BMI423_GYRO_CONF_REG, val);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(data->regmap, BMI423_ERR_REG, &error);
+	if (ret)
+		return ret;
+	if (error & BMI423_ERR_ACC_CONF_MASK)
+		dev_err(dev, "Invalid accelerometer configuration\n");
+
+	if (error & BMI423_ERR_GYRO_CONF_MASK)
+		dev_err(dev, "Invalid gyroscope configuration\n");
+	if (FIELD_GET(BMI423_ERR_ACC_CONF_MASK, error) ||
+	    FIELD_GET(BMI423_ERR_GYRO_CONF_MASK, error))
+		return -EIO;
+
+	return 0;
+}
+
+int bmi423_core_probe(struct device *dev, struct regmap *regmap)
+{
+	static const char * const regulator_names[] = { "vdd", "vddio" };
+	struct iio_dev *indio_dev;
+	struct bmi423_data *data;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulator_names),
+					     regulator_names);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable regulators\n");
+
+	fsleep(BMI423_RESET_DELAY_US);
+
+	data = iio_priv(indio_dev);
+	data->regmap = regmap;
+
+	ret = bmi423_init(data);
+	if (ret)
+		return dev_err_probe(dev, ret, "Init failed\n");
+
+	ret = devm_add_action_or_reset(dev, bmi423_disable, data);
+	if (ret)
+		return ret;
+
+	ret = bmi423_configure_imu(data);
+	if (ret)
+		return dev_err_probe(dev, ret, "Init configure imu failed\n");
+
+	indio_dev->name = "bmi423";
+	indio_dev->info = &bmi423_info;
+	indio_dev->channels = bmi423_channels;
+	indio_dev->num_channels = ARRAY_SIZE(bmi423_channels);
+	indio_dev->modes = INDIO_DIRECT_MODE;
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+EXPORT_SYMBOL_NS_GPL(bmi423_core_probe, "IIO_BMI423");
+
+MODULE_DESCRIPTION("Bosch BMI423 IMU driver");
+MODULE_AUTHOR("Zhang Zichun <zichun.zhang.dev@gmail.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/iio/imu/bmi423/bmi423_i2c.c b/drivers/iio/imu/bmi423/bmi423_i2c.c
new file mode 100644
index 000000000000..d32db2269485
--- /dev/null
+++ b/drivers/iio/imu/bmi423/bmi423_i2c.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/regmap.h>
+
+#include "bmi423.h"
+
+#define BMI423_NUM_DUMMY_BYTES 2
+#define BMI423_SCAN_LEN 15
+#define BMI423_I2C_MAX_RX_BUFFER_SIZE \
+	(BMI423_NUM_DUMMY_BYTES + BMI423_SCAN_LEN * sizeof(s16))
+
+struct bmi423_i2c_priv {
+	struct i2c_client *i2c;
+	u8 i2c_rx_buffer[BMI423_I2C_MAX_RX_BUFFER_SIZE];
+};
+
+static int bmi423_regmap_i2c_read(void *context, const void *reg_buf,
+				  size_t reg_size, void *val_buf,
+				  size_t val_size)
+{
+	struct bmi423_i2c_priv *priv = context;
+	int ret;
+
+	if (val_size + BMI423_NUM_DUMMY_BYTES > BMI423_I2C_MAX_RX_BUFFER_SIZE)
+		return -EINVAL;
+
+	struct i2c_msg msgs[] = {
+		{
+			.addr = priv->i2c->addr,
+			.flags = priv->i2c->flags,
+			.len = reg_size,
+			.buf = (u8 *)reg_buf,
+		},
+		{
+			.addr = priv->i2c->addr,
+			.len = val_size + BMI423_NUM_DUMMY_BYTES,
+			.buf = priv->i2c_rx_buffer,
+			.flags = priv->i2c->flags | I2C_M_RD,
+		},
+	};
+
+	ret = i2c_transfer(priv->i2c->adapter, msgs, ARRAY_SIZE(msgs));
+	if (ret < 0)
+		return ret;
+	if (ret != ARRAY_SIZE(msgs))
+		return -EIO;
+
+	memcpy(val_buf, priv->i2c_rx_buffer + BMI423_NUM_DUMMY_BYTES, val_size);
+
+	return 0;
+}
+
+static int bmi423_regmap_i2c_write(void *context, const void *data,
+				   size_t count)
+{
+	struct bmi423_i2c_priv *priv = context;
+	u8 reg;
+	int ret;
+
+	reg = *(u8 *)data;
+	ret = i2c_smbus_write_i2c_block_data(priv->i2c, reg,
+					     count - sizeof(u8),
+					     data + sizeof(u8));
+	/*
+	 * The BMI423 requires at least 2 us of idle time between a write
+	 * and the next register access (datasheet section 6.3.1).
+	 */
+	if (!ret)
+		fsleep(2);
+
+	return ret;
+}
+
+static const struct regmap_bus bmi423_regmap_bus = {
+	.read = bmi423_regmap_i2c_read,
+	.write = bmi423_regmap_i2c_write,
+};
+
+static int bmi423_i2c_probe(struct i2c_client *i2c)
+{
+	struct device *dev = &i2c->dev;
+	struct bmi423_i2c_priv *priv;
+	struct regmap *regmap;
+
+	if (!i2c_check_functionality(i2c->adapter,
+				     I2C_FUNC_I2C |
+				     I2C_FUNC_SMBUS_WRITE_I2C_BLOCK))
+		return dev_err_probe(dev, -EOPNOTSUPP,
+				     "Required I2C functionality not supported\n");
+
+	priv = devm_kzalloc_obj(dev, *priv);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->i2c = i2c;
+	regmap = devm_regmap_init(dev, &bmi423_regmap_bus, priv,
+				  &bmi423_regmap_config);
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "Failed to initialize I2C Regmap\n");
+
+	return bmi423_core_probe(dev, regmap);
+}
+
+static const struct i2c_device_id bmi423_i2c_ids[] = {
+	{ .name = "bmi423" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, bmi423_i2c_ids);
+
+static const struct of_device_id bmi423_of_i2c_match[] = {
+	{ .compatible = "bosch,bmi423" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, bmi423_of_i2c_match);
+
+static struct i2c_driver bmi423_i2c_driver = {
+	.driver = {
+		.name = "bmi423",
+		.of_match_table = bmi423_of_i2c_match,
+	},
+	.probe = bmi423_i2c_probe,
+	.id_table = bmi423_i2c_ids,
+};
+module_i2c_driver(bmi423_i2c_driver);
+
+MODULE_DESCRIPTION("Bosch BMI423 I2C driver");
+MODULE_AUTHOR("Zhang Zichun <zichun.zhang.dev@gmail.com>");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("IIO_BMI423");
-- 
2.34.1

