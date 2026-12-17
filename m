Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546856;
	b=duhVCqDNVKLb2VrItN0b+8VbQBk5Va4XIotAADlmwTigYOLGF4gRWiAMtcFuxaNkXT8x
	 7trWBPNP+eTKL3zdZB92+1n567caLD/HJO3hs0s+0AjYOSf07kCmVpQ0TRMdEWc5G96/m
	 3vcv2CAbwNo6A00B5eZBhv6CgsFYi18WbBCo6nubk+DnSDdOZF/3PbQdlFSvEMQjpJDvm
	 +FIguZkiCPmd1R5bGZXQ/tNkreNBtLrGsBHtdkO0u623z7hHsAIQPdhd7zTDdqdXHH3Rc
	 RKqt4id7Rj2DYP3Y5Wean9BnlF+cSq8ZGi3oz+QRcffBVQWzZuRL/K7PjaHEkHTH25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TmFM90PYMIYr5XNjm3oHVcKaqXbYPOpMfTsTriqvd+c=;
	b=L824vamHooWZatviVcGMV9Wqe4WC0zhfp/H8Amv8UeEAZObVvAX8us8ladgWlOYaC6N3
	 XUU5pX+nxasRUVr+K26ktvtezivXQ2x4KeJH3PMskJjsLEWbby7+i1MdsaRZAIIoRGO96
	 Ts9VQ/14W9VpL8j9dZvDdpezzy7qYPmZvKcTXpZ0r6b5Pms8U+yNTWy2n7Q3BNV079CO9
	 RhVPzFV+iJCoVbEn9jDaQ6dCn/4201VRfZNDr5zfxRZqOZdzOnk/6nIeVwdCGQkqdcA0t
	 7JPzT24dtcamJTUKsAiR02Vf2kGnmCtmNvSyvEmX0JqXUHutiUb5nTOsXLhzj3GUrKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pRvQ9d1X;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5387606A69C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5387606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pRvQ9d1X
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5336a723adso193041966b.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546854; x=1798151654; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmFM90PYMIYr5XNjm3oHVcKaqXbYPOpMfTsTriqvd+c=;
        b=pRvQ9d1X8TPHk3GNHUd9PSFkPImZRcIN63QOzwyZkwt/LtCz+pVogLnFVovqR/BOXk
         CryRgXgV0j37sFJKemVjkTpQ1F4Sti3bi+95XQv6KVgf9ttqWzGi7E4werRZuklhAoQq
         rH2BH49I5BxAZKQeikTNK1KOt6YYCC04CFdVVOP1ug1hhJgp9KtOZn3WJc4FOexHKvkg
         OjOuk0qpxtXtV+GwsRthR+JP0YuZ/mFazcc+TO5fAn75tD37QTKgZ/LZqM5yf/Y3zzv1
         agq8m40NdcprVbUAAXJjk2ScYdsmuD8+shua+9TiBQBmbozAx+wn0Eup27dM3gUgzEse
         tkXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546854; x=1798151654;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TmFM90PYMIYr5XNjm3oHVcKaqXbYPOpMfTsTriqvd+c=;
        b=kxBLq+HlZAIqs6HLkp+MBgM6RgsNZmkraWmK81iFEh20ORKnjjBdeLwK2OvpxNTzvn
         SJoSeBq6DoEmOOCYx8LhZIh3bMA9mzG5hN/m82yk5oLSnM+8fhFp5XQthTD83YKtggFt
         ywYGYZUhfUFRn3IOXTQt05PRVzGt/biwjzc3hRyMfZJoGhwXXJ9EUxTJpil2f6T4G99u
         2DZHKtVJr3nM2F6KTC8Sc3cWBAZK7OqLWd83/Ha6aP7t9oMwQwXNFEqhIBvhvp0q8mwp
         wB39+NRfEbnENbphoeXe/ALpHfwUt17SIu/eSCS+sMkuxjFA4xfmjel5+zH6BmRTZ/lU
         mdqg==
X-Forwarded-Encrypted: i=1; AL+hErFQ31nH9iZgZWHmgbcLOOxsKwZgxRyzp6/dXmA8/7GqLXWhryDLcUjDZnxTG/D+rTEIy8F2h54+wKFX@vger.kernel.org
X-Gm-Message-State: AB4q+uEUjmIwF0KOPy5DGLiz7rGj6GgeIVsFsHl/4cpQMbjGszvG1b6c
	WuOz5fQPHhxy+M4HHkSq/v/KmEMvjbyMHU+cJSa579l+FaQ2CfpIuFrzusVHetvZxos=
X-Gm-Gg: AZFdTZctrv6381OjpRVXQQmsNjKKetwAdZVVZBltrBAfOiyg5/hu5z75PAFf/ISjawE
	dK1Y0Af7AaTd8CRNrBwNHjlekl/rar/GtCLqZg1Y88RNnhc+zQ8y0NZFsNejDawWCHfs2aQQkhM
	GWRt2tXBSxsp6zMdIbBTNdEIVey2F1THSqCjafWtyEKaydeCW3BsUadmrO8lf8MR56R4K/Qh8E5
	rVGdyYzCxLJFC1MXpDOTRMrByFvcjuXXoXdTNd82Kzdq+kVGu6Y+CbpXQofzsVLVsIDI8UY+gR3
	tKiZn9TDu3WU3cGhLV+QD7rjbTe2TzcSzL8+VzK85z3eRoJ+psUQRvWYrDk0bDrLreZD0iw6D2R
	raLH9HIUDPVRCBKMKSwAn6kmmOo1ipCK0W7i9k5yoihDj2yfh3RqdNIkXUxgMb9ucHag2pnf/iv
	J32rfahMmqWOsFrWP+O+HxaCt0AKXrJGDdMCbQZ9cKjCrfCL1TjC3jC9Epz1qdvuQQUwA7/rl1p
	+aNkzh85JWy6zGpzf6FU3Z4brXw3Gop3CH5+NG/kMRngewjtZ8OtLkGEizU/4ci3VV92OqgRm1n
	fWX3+FE6g9//1kGvSNi046elFL30kF29Hox93YR4jXyClTDSXEUak/utwVsybSvClCjLNI4k0ql
	+8tvrL57Sw4Sl5NNU5f/E4MdWCd26bPqFh0NXk2E=
X-Received: by 2002:a17:907:96aa:b0:c54:db09:c7c6 with SMTP id a640c23a62f3a-c56a359e2e3mr235991866b.9.1797546854457;
        Thu, 17 Dec 2026 14:34:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:10 +0000
Subject: [PATCH v2 09/18] iio: adc: s2mpg10-meter: add sampling frequency
 control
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
Message-Id: <20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Expose per-channel sampling_frequency attributes via info_mask_separate
because the internal ADC and external delta-sigma modulator use two
different rate domains: internal rail power/current and voltage channels
configure the shared internal ADC rate (7.8125 to 1000 Hz), external
shunt current channels configure the shared external delta-sigma rate
(7.628125 to 122.05 Hz), and external power channels report the slower
of the two as a read-only effective rate.

Track the active internal rate in hardware: after an increase of the
internal sampling rate, the meter reads zero for up to ~132 ms on
Pixel 6/6 Pro even when INT_SAMP_RATE is updated before METER_EN is set.
Wait 2 sample periods plus 140 ms after a rate increase, and at least
150 ms plus 6 periods of the external rate when measuring external
rails.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 192 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 177 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 2929c02472f3..1bed1bf27f90 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -13,13 +13,13 @@
 #include <linux/bits.h>
 #include <linux/build_bug.h>
 #include <linux/cleanup.h>
+#include <linux/compiler.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
 #include <linux/limits.h>
 #include <linux/lockdep.h>
-#include <linux/math.h>
 #include <linux/math64.h>
 #include <linux/mfd/samsung/s2mpg10.h>
 #include <linux/minmax.h>
@@ -71,15 +71,9 @@
 #define S2MPG10_METER_INT_RATE_DEFAULT		3	/* 62.5 Hz */
 #define S2MPG10_METER_EXT_RATE_DEFAULT		3	/* 61.025 Hz */
 #define S2MPG10_METER_INT_SETTLE_PERIODS	2UL
-#define S2MPG10_METER_INT_SETTLE_DEFAULT_US \
-	(S2MPG10_METER_INT_SETTLE_PERIODS * 16000UL)	/* 16 ms @ 62.5 Hz */
-/* Measured external rail startup settling: 150 ms plus 6 sample periods */
+#define S2MPG10_METER_INT_RATE_INC_SETTLE_US	(140UL * USEC_PER_MSEC)
 #define S2MPG10_METER_EXT_SETTLE_BASE_US	(150UL * USEC_PER_MSEC)
 #define S2MPG10_METER_EXT_SETTLE_PERIODS	6UL
-#define S2MPG10_METER_EXT_SETTLE_DEFAULT_US \
-	(S2MPG10_METER_EXT_SETTLE_BASE_US + \
-	 S2MPG10_METER_EXT_SETTLE_PERIODS * \
-	 DIV_ROUND_UP(USEC_PER_SEC * KILO, 61025))
 
 /*
  * External rails: the datasheet gives a VSENP resolution of 5.4 V / 4095 and a
@@ -157,6 +151,9 @@ struct s2mpg10_meter {
 	bool shutdown;
 	bool dsm_trim_applied;
 	u8 dsm_trim_orig;
+	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
+	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
+	u8 hw_int_rate;
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -238,6 +235,42 @@ static const char * const s2mpg10_meter_ext_names[] = {
 	"vsen1", "vsen2", "vsen3",
 };
 
+static const int s2mpg10_meter_int_freqs[][2] = {
+	{ 7, 812500 }, { 15, 625000 }, { 31, 250000 }, { 62, 500000 },
+	{ 125, 0 }, { 250, 0 }, { 500, 0 }, { 1000, 0 },
+};
+
+static const int s2mpg10_meter_ext_freqs[][2] = {
+	{ 7, 628125 }, { 15, 256250 }, { 30, 512500 }, { 61, 25000 },
+	{ 122, 50000 },
+};
+
+static bool s2mpg10_meter_is_ext_rail(const struct iio_chan_spec *chan)
+{
+	return chan->channel >= S2MPG10_METER_EXT1 &&
+	       chan->channel <= S2MPG10_METER_EXT3;
+}
+
+static bool s2mpg10_meter_is_ext_current(const struct iio_chan_spec *chan)
+{
+	return chan->type == IIO_CURRENT && s2mpg10_meter_is_ext_rail(chan);
+}
+
+static bool s2mpg10_meter_is_ext_power(const struct iio_chan_spec *chan)
+{
+	return chan->type == IIO_POWER && s2mpg10_meter_is_ext_rail(chan);
+}
+
+static u64 s2mpg10_meter_freq_uhz(const int freq[2])
+{
+	return (u64)freq[0] * MICRO + freq[1];
+}
+
+static unsigned int s2mpg10_meter_period_us(const int freq[2])
+{
+	return DIV64_U64_ROUND_UP(PICO, s2mpg10_meter_freq_uhz(freq));
+}
+
 static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 {
 	static const u8 zero[2];
@@ -266,6 +299,7 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 			       const struct s2mpg10_meter_slot *slots,
 			       unsigned int num_slots)
 {
+	const int *int_freq = s2mpg10_meter_int_freqs[st->int_rate];
 	u8 mux[S2MPG10_METER_NUM_SLOTS] = { };
 	u8 lpf_mode = 0, ext_en = 0;
 	unsigned long settle_us;
@@ -319,12 +353,11 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_CH_EN,
 					    ext_en) |
 				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_SAMP_RATE,
-					    S2MPG10_METER_EXT_RATE_DEFAULT));
+					    st->ext_rate));
 	if (ret)
 		goto err_stop;
 
-	ctrl1 = FIELD_PREP(S2MPG10_METER_CTRL1_INT_SAMP_RATE,
-			   S2MPG10_METER_INT_RATE_DEFAULT) |
+	ctrl1 = FIELD_PREP(S2MPG10_METER_CTRL1_INT_SAMP_RATE, st->int_rate) |
 		S2MPG10_METER_CTRL1_METER_EN;
 	if (ext_en)
 		ctrl1 |= S2MPG10_METER_CTRL1_EXT_METER_EN;
@@ -336,11 +369,28 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	if (ret)
 		goto err_stop;
 
-	settle_us = S2MPG10_METER_INT_SETTLE_DEFAULT_US;
-	if (ext_en)
-		settle_us = max(settle_us, S2MPG10_METER_EXT_SETTLE_DEFAULT_US);
+	/*
+	 * Measured: after an increase of the internal sampling rate the meter
+	 * reads zero for a while (less than 134 ms on 500 -> 1000 Hz), also
+	 * when INT_SAMP_RATE is written before METER_EN is set. Wait 2 sample
+	 * periods, plus 140 ms after a rate increase. For the external rails,
+	 * 150 ms + 6 periods cover startup and rate increases.
+	 */
+	settle_us = S2MPG10_METER_INT_SETTLE_PERIODS *
+		    s2mpg10_meter_period_us(int_freq);
+	if (st->int_rate > st->hw_int_rate)
+		settle_us += S2MPG10_METER_INT_RATE_INC_SETTLE_US;
+	if (ext_en) {
+		const int *ext_freq = s2mpg10_meter_ext_freqs[st->ext_rate];
+
+		settle_us = max(settle_us,
+				S2MPG10_METER_EXT_SETTLE_BASE_US +
+				S2MPG10_METER_EXT_SETTLE_PERIODS *
+				s2mpg10_meter_period_us(ext_freq));
+	}
 
 	fsleep(settle_us);
+	st->hw_int_rate = st->int_rate;
 	return 0;
 
 err_stop:
@@ -415,6 +465,7 @@ static void s2mpg10_meter_stop_action(void *data)
 static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 {
 	u8 lpf_coeff[S2MPG10_METER_NUM_SLOTS];
+	unsigned int val;
 	int ret;
 
 	lockdep_assert_held(&st->lock);
@@ -423,6 +474,11 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 	if (ret)
 		return ret;
 
+	ret = regmap_read(st->regmap, S2MPG10_METER_CTRL1, &val);
+	if (ret)
+		return ret;
+	st->hw_int_rate = FIELD_GET(S2MPG10_METER_CTRL1_INT_SAMP_RATE, val);
+
 	memset(lpf_coeff, S2MPG10_METER_LPF_C0_BYPASS, sizeof(lpf_coeff));
 	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_LPF_C0_0,
 				lpf_coeff, sizeof(lpf_coeff));
@@ -500,11 +556,106 @@ static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
 		default:
 			return -EINVAL;
 		}
+	case IIO_CHAN_INFO_SAMP_FREQ: {
+		const int *freq;
+
+		if (s2mpg10_meter_is_ext_power(chan)) {
+			const int *int_freq =
+				s2mpg10_meter_int_freqs[READ_ONCE(st->int_rate)];
+			const int *ext_freq =
+				s2mpg10_meter_ext_freqs[READ_ONCE(st->ext_rate)];
+
+			freq = s2mpg10_meter_freq_uhz(int_freq) <=
+			       s2mpg10_meter_freq_uhz(ext_freq) ?
+			       int_freq : ext_freq;
+		} else if (s2mpg10_meter_is_ext_current(chan)) {
+			freq = s2mpg10_meter_ext_freqs[READ_ONCE(st->ext_rate)];
+		} else {
+			freq = s2mpg10_meter_int_freqs[READ_ONCE(st->int_rate)];
+		}
+
+		*val = freq[0];
+		*val2 = freq[1];
+		return IIO_VAL_INT_PLUS_MICRO;
+	}
 	default:
 		return -EINVAL;
 	}
 }
 
+static int s2mpg10_meter_find_freq(const int table[][2], size_t n,
+				   int val, int val2)
+{
+	for (size_t i = 0; i < n; i++) {
+		if (table[i][0] == val && table[i][1] == val2)
+			return i;
+	}
+
+	return -EINVAL;
+}
+
+static int s2mpg10_meter_write_raw(struct iio_dev *indio_dev,
+				   struct iio_chan_spec const *chan,
+				   int val, int val2, long mask)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	bool ext = s2mpg10_meter_is_ext_current(chan);
+	int idx;
+
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ || s2mpg10_meter_is_ext_power(chan))
+		return -EINVAL;
+
+	if (ext)
+		idx = s2mpg10_meter_find_freq(s2mpg10_meter_ext_freqs,
+					      ARRAY_SIZE(s2mpg10_meter_ext_freqs),
+					      val, val2);
+	else
+		idx = s2mpg10_meter_find_freq(s2mpg10_meter_int_freqs,
+					      ARRAY_SIZE(s2mpg10_meter_int_freqs),
+					      val, val2);
+	if (idx < 0)
+		return idx;
+
+	guard(mutex)(&st->lock);
+
+	if (ext)
+		WRITE_ONCE(st->ext_rate, idx);
+	else
+		WRITE_ONCE(st->int_rate, idx);
+
+	return 0;
+}
+
+static int s2mpg10_meter_write_raw_get_fmt(struct iio_dev *indio_dev,
+					   struct iio_chan_spec const *chan,
+					   long mask)
+{
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ)
+		return -EINVAL;
+
+	return IIO_VAL_INT_PLUS_MICRO;
+}
+
+static int s2mpg10_meter_read_avail(struct iio_dev *indio_dev,
+				    struct iio_chan_spec const *chan,
+				    const int **vals, int *type, int *length,
+				    long mask)
+{
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ || s2mpg10_meter_is_ext_power(chan))
+		return -EINVAL;
+
+	if (s2mpg10_meter_is_ext_current(chan)) {
+		*vals = (const int *)s2mpg10_meter_ext_freqs;
+		*length = 2 * ARRAY_SIZE(s2mpg10_meter_ext_freqs);
+	} else {
+		*vals = (const int *)s2mpg10_meter_int_freqs;
+		*length = 2 * ARRAY_SIZE(s2mpg10_meter_int_freqs);
+	}
+
+	*type = IIO_VAL_INT_PLUS_MICRO;
+	return IIO_AVAIL_LIST;
+}
+
 static int s2mpg10_meter_read_label(struct iio_dev *indio_dev,
 				    struct iio_chan_spec const *chan,
 				    char *label)
@@ -553,6 +704,9 @@ static int s2mpg10_meter_fwnode_xlate(struct iio_dev *indio_dev,
 
 static const struct iio_info s2mpg10_meter_iio_info = {
 	.read_raw = s2mpg10_meter_read_raw,
+	.write_raw = s2mpg10_meter_write_raw,
+	.write_raw_get_fmt = s2mpg10_meter_write_raw_get_fmt,
+	.read_avail = s2mpg10_meter_read_avail,
 	.read_label = s2mpg10_meter_read_label,
 	.fwnode_xlate = s2mpg10_meter_fwnode_xlate,
 };
@@ -697,7 +851,9 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 					struct iio_dev *indio_dev)
 {
-	long lpf_sep = BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE);
+	long lpf_sep = BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE) |
+		       BIT(IIO_CHAN_INFO_SAMP_FREQ);
+	long freq_avail = BIT(IIO_CHAN_INFO_SAMP_FREQ);
 	unsigned int vbase = 2 * st->num_rails;
 	unsigned int cbase = st->num_rails;
 	struct iio_chan_spec *chans;
@@ -710,6 +866,7 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 
 	for (unsigned int i = 0; i < st->num_rails; i++) {
 		const struct s2mpg10_meter_rail *r = &st->rails[i];
+		bool ext = r->muxsel >= S2MPG10_METER_MUXSEL_EXT_FIRST;
 
 		chans[i] = (struct iio_chan_spec) {
 			.type = IIO_POWER,
@@ -717,6 +874,7 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.channel = r->id,
 			.address = i,
 			.info_mask_separate = lpf_sep,
+			.info_mask_separate_available = ext ? 0 : freq_avail,
 		};
 
 		chans[cbase + i] = (struct iio_chan_spec) {
@@ -725,6 +883,7 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.channel = r->id,
 			.address = i,
 			.info_mask_separate = lpf_sep,
+			.info_mask_separate_available = freq_avail,
 		};
 	}
 
@@ -735,6 +894,7 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.channel = st->volts[v].channel,
 			.address = v,
 			.info_mask_separate = lpf_sep,
+			.info_mask_separate_available = freq_avail,
 		};
 	}
 
@@ -764,6 +924,8 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	st = iio_priv(indio_dev);
 	st->dev = dev;
 	st->regmap = regmap;
+	st->int_rate = S2MPG10_METER_INT_RATE_DEFAULT;
+	st->ext_rate = S2MPG10_METER_EXT_RATE_DEFAULT;
 
 	ret = devm_mutex_init(dev, &st->lock);
 	if (ret)

-- 
2.98.0.rc1.299.g237ac43ce3-goog

