Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944381;
	b=IffUjurDr+fZaSxfV7sHfU0e3blBnSHpwVqWvOIsDHo9CWLhew6ZHVtDUum5Yq0fGMhU
	 I0aHDDdaFk/FtBk5TCoA644lzxfMB1qVBvKupTdN3OdwvHs+ibTaUPUsudG04aAXiv0+c
	 QvFneS6dUBOBRHJc1YtF5tsKNHPyKuTfwNY9jPZTOdq20hl5BNxPi93THvg9/qujpdhDf
	 fyhPSf0a4NkllAFcLDPwoUi0OyUG407GAafjFOIH5EhGf5hULuReYTsMcDy4+qUhjN2Th
	 FaeykxIFqfQ8zcavSDCKeAdkJynrlYjAJtw787JUV3pABQXgZT2esPmA5gZQQNytW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=79yIOd8mfDYnC5yQyaayPxH5Xu+XpLCTUPSLiMYSWlc=;
	b=Fcfjrc88D6z/XFyP1+NqbXGFI+ilIH3YHVwR8PoIzl/hEopI8WYQr1uRONHC8TIQXKyg
	 JMtw8h2yoB+bandrvosCKp466i+/m7CNpe+zVaZWWmQrAq6Y2cpDkGtWKc/eyPf/S+DGn
	 BJiqjMGvHepulo3JbBgqa0TYZviYP30vEbaQ7mml1w5ZN5Qau5qJwbmzk4Ei7aUf1P1JN
	 M8HOcOeI6M4Ml1/a7Itj/U7Appnxgbaai/HhvVch+F+0Ju6dewhktxiDeifcN4DwB77jG
	 d51kCND3FCYvnhYmsMBlXm19k7WK2OrLLyZ/U6MpCBzWnUz2mLpgdCtF2tqDwiMcrqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EGpyXqnu;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB45606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB45606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EGpyXqnu
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-48ed0b68895so94168fac.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796944379; x=1797549179; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79yIOd8mfDYnC5yQyaayPxH5Xu+XpLCTUPSLiMYSWlc=;
        b=EGpyXqnuQ/OOnbaQD1T4Jzb2aQ9iQgl6RiJXB71r+7M5vEBy6vDeptvXhTJaGShfXy
         8Xh99Uo6MpTQe9/GY9XAN4IMMe/n/ixDy9me2UvzzyprMFEDXFEIAJUlWU7uVWf9kzBL
         67KlaZPQjPVAcToxFXJDwY+6Tct9v2jXtEJMUsjShtIR9PKrHYw5QiLHREGbVdXgfiHH
         Ud4YkFHLfqXHiD9h2qHHOfGHPgbrLveB5MuZO8mNtkLEzjlmz5l1mEWxISM+zkVL5MQA
         xsM8SXeMAOd124ib/O0jpzeEtJwrxbn7kMe7GHnasa7IFPh8KQKuuvL5xZhRxofZ3fIC
         gUaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944379; x=1797549179;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79yIOd8mfDYnC5yQyaayPxH5Xu+XpLCTUPSLiMYSWlc=;
        b=GH7BtTiBmChPYiWXLCPkGDvYsF6C5Y+l7Bedu6MlQCOeqR4wHxrxHVSAx7HCga5XAc
         z80PbMXFlgf8JqD4rpFmQhAmV3P1D1XMXQ6OpMsQO5E1AWohG+cEVJkPSsOpMtKqwT6V
         m4lUIoVaCYzGTqhJCBMyx9esbRa64J2uT5sA37QtMeNLUiCoViOAgx/DK/oUZbRCjeo1
         jwwQSqDVVWNqRNIYqzxR4fSP5FoeTIhTMp54QfF6DmMaEpEgvoZ793/LWjc444+FVTs+
         a4Kf5JRa5s8dbArnwIuoz0fxNZ4dfUwU6GdZv6vF7Fj72WyhjwLv1NsHtqemFS1pZsA/
         VdGw==
X-Forwarded-Encrypted: i=1; AL+hErHfzup6aCEw/2SrCMEkIpqyxEs8NZ8BxpUpylAYVCHW1F/qb5Nxq9Y472xDk44LnpyG7y1ORa8tRNtQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+S8L8ZuF7t9dpyz0B9sFr+5cO6tETTeLYWAPVHlNIIz4O8S+IO
	ZSElma4e9j619NwxmaQIX3oZtdgVtfSepjuqFsiAdsFnzWrD2JpMnKnaO9+FrDTUMFQ=
X-Gm-Gg: AZFdTZeJg+6ExY5BAUzMaK04I4l/lqWEgYZNuMdh+KGCg3shQHQbCuNOkb5cN7arIi6
	BbomxT32Bnt831O1Q86swvjjYFWOCvEtylZggLjnI0Ri3VoVy32kLDU7aQ3czTastV/XUQ/mPSg
	D8DvJoghgszsUUVOtrLn/48jd/u0itRi2dm3aScrmch1pBKYgTBHJesKZFsY9nRvFOD1GQPCw5Q
	5UFII00f8ANflJiDGqBAg6WRIQ1EaTRUNujIl7CvRPtOtbUuQK8xTR6XhF4/eVHC56hdMH5+INl
	WyPxJy4ykYokXJK4uhWbB4CDTkNG3PV68QNwyFryn5Lf5ZrgOUr1O0TKyts0hE6B0aGCXlZ/2Rn
	w6b4LfftkA9wfZFkLj7Icjv1+2rnmUG/GbV2hKkBkY6ilyy9ZFCYe0CWBvUBowLAWn8hx5jSH6v
	1WyqK9bE7JPv/E9zOJ8qs6b9v3sRjkSjUCQm2kCZ4wiRfINzJfCoBa8WxI9L1OZdtYf6vDchAlI
	NrUGWSPknc3gcTnZS54lzCkbye2bM+f1T8A3reh3JuZv8BTHEWnkbt+v3kL4ysRQuOudGHvppeq
	wPusd2iidy6r7juKlhaWbs9iHueewqmOsA==
X-Received: by 2002:a05:6808:6905:b0:4ea:b0ab:b753 with SMTP id 5614622812f47-57fc62d9c05mr1007320b6e.50.1796944379498;
        Thu, 10 Dec 2026 15:12:59 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade98a186sm428455fac.13.2026.12.10.15.12.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:12:58 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Thu, 10 Dec 2026 17:12:34 -0600
Subject: [PATCH 2/2] iio: adc: ti-ads1018: support disabling the DOUT
 pull-up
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ti-ads1018-dout-pull-up-v1-2-a9857d195917@baylibre.com>
References: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
In-Reply-To: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Chris Hall <c-hall@ti.com>, Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3995; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=u6mDrvevveXKJhr5XbDZin6/l7I9AIEpmbrdojE6z5U=;
 b=owGbwMvMwMV46IwC43/G/gOMp9WSGLKlDd/2hl5ouDDF5Zed4Ky/T6T/WBfsedPZqmLUfKGxq
 ZWvfgJnJ6MxCwMjF4OsmCLLG4mb85L4mq/NuZExA2YQKxPIFAYuTgGYyGx2DoZu42taNV9fbeQz
 kq3q3DrzsHWT8e1iFVbZO9ptaltmXF38ls1NTTaSW7LvzflIizMya1nj7RlWmW1xFwl2O1daJHH
 k0rsnkizS5c/jJbL2+/iFtFd6XlWNa9bnrZ733+LyMZFoMYbt3c85qyS1cnojOB4bPnS9XRauNf
 2o3RoLHq8nlqL/nRU7d1mszDqxcN2bbzMFXr27tLFh2mPFHv0EgfLpdxNyGquYBV/O3XkgZm2O+
 wzf8In8WiozPR/vOC46h+e+UFSkgFTmvVeTa/h71vawlbH7CCzY0vPT2+JprNPzW+/nXrp99FJp
 LuOWzu+OTcoZ9+xcFkXM7MuLjPslq/LaY+9TU6EDFYH3AQ==
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Add support for the ti,dout-pull-up-disable devicetree property.

The PULL_UP_EN bit was always set. Keep the bits that go into every
config write in a per-device value, and leave PULL_UP_EN cleared when the
property is present. Also write the idle config during probe, so the
setting applies right away instead of only after the first conversion.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 drivers/iio/adc/ti-ads1018.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
index ba6c5434d786f..24d5773f436e7 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -14,6 +14,7 @@
 #include <linux/interrupt.h>
 #include <linux/math.h>
 #include <linux/module.h>
+#include <linux/property.h>
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
 #include <linux/types.h>
@@ -31,7 +32,6 @@
 #define ADS1018_CFG_TS_MODE_EN		BIT(4)
 #define ADS1018_CFG_PULL_UP		BIT(3)
 #define ADS1018_CFG_NOP			BIT(1)
-#define ADS1018_CFG_VALID		(ADS1018_CFG_PULL_UP | ADS1018_CFG_NOP)
 
 #define ADS1018_CFG_MUX_MASK		GENMASK(14, 12)
 
@@ -93,6 +93,7 @@ struct ads1018 {
 
 	struct ads1018_chan_data chan_data[ADS1018_CHANNELS_MAX];
 	const struct ads1018_chip_info *chip_info;
+	u16 cfg_common;
 
 	struct spi_message msg_read;
 	struct spi_transfer xfer;
@@ -278,7 +279,7 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
 	u16 cfg;
 	int ret;
 
-	cfg = ADS1018_CFG_VALID | ADS1018_CFG_OS_TRIG;
+	cfg = ads1018->cfg_common | ADS1018_CFG_OS_TRIG;
 	cfg |= ads1018_cfg_input(chan);
 	cfg |= FIELD_PREP(ADS1018_CFG_PGA_MASK, pga_mode);
 	cfg |= FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_ONESHOT);
@@ -501,7 +502,7 @@ static int ads1018_buffer_preenable(struct iio_dev *indio_dev)
 	pga = ads1018->chan_data[addr].pga_mode;
 	drate = ads1018->chan_data[addr].data_rate_mode;
 
-	cfg = ADS1018_CFG_VALID;
+	cfg = ads1018->cfg_common;
 	cfg |= ads1018_cfg_input(&chip_info->channels[addr]);
 	cfg |= FIELD_PREP(ADS1018_CFG_PGA_MASK, pga);
 	cfg |= FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_CONTINUOUS);
@@ -513,12 +514,11 @@ static int ads1018_buffer_preenable(struct iio_dev *indio_dev)
 	return spi_write(ads1018->spi, ads1018->tx_buf, sizeof(ads1018->tx_buf));
 }
 
-static int ads1018_buffer_postdisable(struct iio_dev *indio_dev)
+static int ads1018_write_idle_cfg(struct ads1018 *ads1018)
 {
-	struct ads1018 *ads1018 = iio_priv(indio_dev);
 	u16 cfg;
 
-	cfg = ADS1018_CFG_VALID;
+	cfg = ads1018->cfg_common;
 	cfg |= FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_ONESHOT);
 
 	ads1018->tx_buf[0] = cpu_to_be16(cfg);
@@ -527,6 +527,13 @@ static int ads1018_buffer_postdisable(struct iio_dev *indio_dev)
 	return spi_write(ads1018->spi, ads1018->tx_buf, sizeof(ads1018->tx_buf));
 }
 
+static int ads1018_buffer_postdisable(struct iio_dev *indio_dev)
+{
+	struct ads1018 *ads1018 = iio_priv(indio_dev);
+
+	return ads1018_write_idle_cfg(ads1018);
+}
+
 static const struct iio_buffer_setup_ops ads1018_buffer_ops = {
 	.preenable = ads1018_buffer_preenable,
 	.postdisable = ads1018_buffer_postdisable,
@@ -668,6 +675,10 @@ static int ads1018_spi_probe(struct spi_device *spi)
 	ads1018->xfer.len = sizeof(ads1018->rx_buf);
 	spi_message_init_with_transfers(&ads1018->msg_read, &ads1018->xfer, 1);
 
+	ads1018->cfg_common = ADS1018_CFG_NOP;
+	if (!device_property_read_bool(dev, "ti,dout-pull-up-disable"))
+		ads1018->cfg_common |= ADS1018_CFG_PULL_UP;
+
 	ret = ads1018_trigger_setup(indio_dev);
 	if (ret)
 		return ret;
@@ -679,6 +690,10 @@ static int ads1018_spi_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
+	ret = ads1018_write_idle_cfg(ads1018);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to write config\n");
+
 	return devm_iio_device_register(&spi->dev, indio_dev);
 }
 

-- 
2.53.0

