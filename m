Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546855;
	b=YB7/Ev2uxFs2duoWWlGxSEafBggHz62HVCvtUiGuYvdRLoyb2Q2/+9648X7SBP4Cb034
	 M5qGIVBelWaH6WUHNwll1eMJLdiNt64vV2BMKQQJq+LMZCZPO0UjkNc49KG+WAuUp80Jc
	 f6YW2iGccR7XchiUbWVBsCk+UAFEBOCv4i6sI83N3Qdip/Auou0ZAOyGemwps6IYCQf9i
	 QezDHD68aXgsMg5+4ZBErt6OarKw6HJnXdsANT8oAUR9U1xjfxs5m6PMuPlcIeSs87SB1
	 FO1HsWbtz1A9k92RusiCgC8FUukjybddcnQIZz8t3t0QjoDYf7W1A/c55g9vJdVwVig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
	b=uWH28kOFHCs1um3q59vQEtqg650CwddY9gywdXYqxdbfpWv+mdCw7SfjJWhPg2SDHCbi
	 QKV0Jl3YCRJcfDyZJPrEb8AKbFve+hxZkuuKBdVidkQzhvP8ll8I56FklvaI6YQ0N3a0M
	 l8GsKembPrPgp03iglj7bqnN0p93BOxfrsqdZiG/XFwQwDjdLVx9DwF3KjxJH6pB1BwBP
	 ibdv5uH7+P0lxQsOZh2UWEVwJd51dpL7Bxg8UvGdWXx39tFA0snpTeWVJ4m5fOQtn9N2r
	 lWQ1mWdIKePN72AXgsLdDJMY4yn3gFgGQ0T6Rg965iRRr1BsTz2+9Sutx/WVH52JBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TS4+IZpX;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83456606A6A6
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83456606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TS4+IZpX
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c553eed3da8so179760666b.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546854; x=1798151654; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=TS4+IZpXLHnOmawQvxj4PB4/RVcExdpCHuVdFIaNElhFR2JMJ7lSXzaGnC8nUwuyBN
         SX2gsNOLp+1Uli63Tcj1ZRq1kuWeUfF8kgFJuMSCF98Zvm1Hgo2N4Bce5UkLwRF/6DzE
         7OZ/slOuwAn7pI1G4uQ8Qw4I8eS/uOJvQ4JUgRGLNRfR+wTmn1eul81thY8P/f5RvOmA
         gczh+YrsPrQpgnrYGg3M8wy7kARkc5jaheu32I7BBBC3NWZbjYqCTGKXH1heB1I2RUF3
         Gl7cT0aULPvknQWc/TXQl52CItaEQmsfzFeWUXB93EWKjeHnIc7s5uLKq/tMgkNptO62
         NY3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546854; x=1798151654;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=PqzXuLAsMqqlNHK/FONRUHauwvmdvb2cK2hDxO7hrwY4pDIW91Ld8zmHR73l93zDGq
         St53udzRLG14y9G/qVO7Ewvkh/5wovu5FxvOgALVv67JCcutWkOfyh70qshkin+WdSNw
         mM3skTt7gFWtjuV7ZeyAM7laVdUHwuyb/B3je/OU/4aY/yLn5cvLogZXl98MFoI2+LgL
         Zbq5gbieqNpswuHiKVgqtC1rBCf1eqRZX0562J5FmHctTqYzZ8zhz1gS4NhAoVFUvd51
         Hw4mghTZHhp8gU0W2cKQsQzlEMiZdrwBaUJgeyNh39u0AWxjJvadkbvBQiSMU23M+LK+
         lpAA==
X-Forwarded-Encrypted: i=1; AL+hErGeDFKSyzYv37mSE4oF7LBuHJEb7wpsi5KyBQU3WTgjwGuzN5D1v7YSs/N76JT+l/HnX9NKyFhBmTNV@vger.kernel.org
X-Gm-Message-State: AB4q+uFqwDsi0B6naEHpRkP/lu+KW35ob5WSBA1+wpMZcjcqctkgp0HM
	XE3S43HZjJS1cM3DNL330m1a3jvGJECbMOKRxa9c1YzIdHsuxTj0G13/v/pqfGI4Ewo=
X-Gm-Gg: AZFdTZe3jvr9AGaBHwimJAo0X4iDudnuSxCvEIM/PTfKlb6Nq0go5FDi19uuvVk5/x8
	gHVBByVASG1nH7zVZPmkOXTSXwONpbD5HUfMnulYVdFvrnq9q+Ix4woZMaJWK/Mie8XeE5Q9126
	xp85nVX6OdV/EVzHp108TU44NxVb5G8gLc/Qa8Qr4nAMY8/IhiRY3dROe6WomeCP0vJpnNRzBZM
	F+BH9eG5cAUYNmhnQmRNBAuEvtgWLCTFZ90zNWAZ9UBkto6YONVuVp+VieagMBKHKph93lJfcDL
	BpmGe+MTnihVPADaGkap5apzVP1s+X/bk2L0Qd1apjCanX//2QfzcK//ksGMTWqiha9cVYnjm6r
	+sEJXhgquJi/A/GSQHDlkMB0rveot75J5vBKkn4umUe4nB4O+h8/IpSkqmtz9vopiK0gHcHTnXU
	VRoEXRfoRdO+0OOZ0HQYLxIj7+0PyaAm6ZwvJaeirn7ugraoBP+WKUr9HQSKcpOukv0wkMiW/zB
	zicX60si9b0ftVIPSD9mmfRisJD6+DkyxuDRzBGuenZde+XA+80y8RvIUuga7lxOaOg/37ezM+o
	nmdRbps5wqfskN+l3CF/ustdS/A1AfxbJepdnb4Tl4vIoOBpdrlIBH5KplcCGRCbJ0FktbwY3ei
	HK9NZ4WJ1m4juML2A/i8J2p/fNjrK31Kx017q3d8=
X-Received: by 2002:a17:907:3f04:b0:c55:4633:c206 with SMTP id a640c23a62f3a-c56a36fbaddmr236906766b.31.1797546853946;
        Thu, 17 Dec 2026 14:34:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:09 +0000
Subject: [PATCH v2 08/18] iio: adc: s2mpg10-meter: apply DSM offset trim
 workaround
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
Message-Id: <20261217-s2mpg1x-odpm-v2-8-662d53412758@linaro.org>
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

On S2MPG10, the downstream driver adds 28 (saturated at 127) to an
undocumented 8-bit signed delta-sigma modulator (DSM) offset trim split
across S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and
S2MPG10_METER_BUCK_METER_TRIM3[7:6]. On oriole and raven, the boot
values read -26 and -23 respectively (with idle modem and RFFE shunt
readings clipped to zero), and each trim step shifts non-zero S2MPG10
external shunt current by about 1 LSB while leaving voltages and
internal rails unchanged.

Apply the same +28 offset on probe and restore the original value on
unbind and shutdown so rebinding or kexec does not apply the shift
twice.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 79 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 3bdb4bc1ee60..2929c02472f3 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -17,6 +17,7 @@
 #include <linux/device.h>
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
+#include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math.h>
 #include <linux/math64.h>
@@ -105,6 +106,18 @@
  */
 #define S2MPG10_METER_VOLTAGE_FS_MV		(S2MPG10_METER_VBUS_FS_UV / MILLI)
 
+/*
+ * S2MPG10 DSM offset trim: an 8-bit signed value split across
+ * S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and S2MPG10_METER_BUCK_METER_TRIM3[7:6].
+ * The downstream driver adds 28 (saturated at 127) as an S2MPG10 power-meter
+ * offset workaround; on oriole and raven each step shifts non-zero S2MPG10
+ * external shunt current by about 1 LSB without affecting voltages or internal
+ * rails.
+ */
+#define S2MPG10_METER_DSM_TRIM_LOW		GENMASK(5, 0)
+#define S2MPG10_METER_DSM_TRIM_HIGH		GENMASK(7, 6)
+#define S2MPG10_METER_DSM_TRIM_OFFSET_WA	28
+
 struct s2mpg10_meter_input {
 	u8 id;
 	u8 muxsel;
@@ -139,9 +152,11 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
-	/* Protects hardware register sequences and @shutdown */
+	/* Protects hardware register sequences and state below */
 	struct mutex lock;
 	bool shutdown;
+	bool dsm_trim_applied;
+	u8 dsm_trim_orig;
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -333,6 +348,60 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	return ret;
 }
 
+static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
+{
+	unsigned int lo, hi;
+	u8 orig, adjusted;
+	s8 trim;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3, &hi);
+	if (ret)
+		return ret;
+
+	orig = (hi & S2MPG10_METER_DSM_TRIM_HIGH) |
+	       (lo & S2MPG10_METER_DSM_TRIM_LOW);
+	trim = orig;
+	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				 S2MPG10_METER_DSM_TRIM_LOW, adjusted);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+				 S2MPG10_METER_DSM_TRIM_HIGH, adjusted);
+	if (ret) {
+		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				   S2MPG10_METER_DSM_TRIM_LOW, orig);
+		return ret;
+	}
+
+	st->dsm_trim_orig = orig;
+	st->dsm_trim_applied = true;
+	return 0;
+}
+
+static void s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
+{
+	lockdep_assert_held(&st->lock);
+
+	if (!st->dsm_trim_applied)
+		return;
+
+	regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+			   S2MPG10_METER_DSM_TRIM_LOW, st->dsm_trim_orig);
+	regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+			   S2MPG10_METER_DSM_TRIM_HIGH, st->dsm_trim_orig);
+	st->dsm_trim_applied = false;
+}
+
 static void s2mpg10_meter_stop_action(void *data)
 {
 	struct s2mpg10_meter *st = data;
@@ -340,6 +409,7 @@ static void s2mpg10_meter_stop_action(void *data)
 	guard(mutex)(&st->lock);
 
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
@@ -360,7 +430,11 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 		return ret;
 
 	/* Accumulate power on all slots */
-	return regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	if (ret)
+		return ret;
+
+	return s2mpg10_meter_dsm_trim_init(st);
 }
 
 static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
@@ -731,6 +805,7 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 
 	st->shutdown = true;
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {

-- 
2.98.0.rc1.299.g237ac43ce3-goog

