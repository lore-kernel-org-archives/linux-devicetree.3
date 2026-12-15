Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349467;
	b=n33IZqNJ8PbXvvHE6mXcCsLoW90BIBDqepdDiym13vPkTLeF/cAJLz7UzsEZvYX9Kp1q
	 IcP/FfDWqH/D3aymuw0f6pBeAMVS9NM+48JfIsfdPgGWQUor5cqXod1wYocgRqDCrpy2s
	 U1URd7KAXq87E29ODFQEoxG0+rfriw5+o9WAv0vmrgdeZq6YVwsUTe3SZ2xcHagcqxyYI
	 5slAAMv9kCVjnMVD7XJ/w0yNPNKlUAixI05FlyxKSJeT52Ao8+U/Bz9nShu7uQ+4COy6q
	 /PyRlTXrCbHZ7UhXChCD2ugrsRENepW5PRIiHV4xgCY9H5atdrY1Kd/uXVxFhfJCvrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
	b=NHyrZOwwOdWjkMS6hlos4j5HPf1bbPY5zcg5Ep/5eI3UsSB1sxWPrHUTLzpFQYFsSwxn
	 73MU5flff8A8g/U8rTNzlphKQmRzJlzmB831WG23Pfon35R4kp7At4z3VsbGE2mSsieY3
	 eVN6XffNl7Hqw5Sb5qSTrCLMZRpBPLhuiUb8t05hE4OpB+IIPwnpvolA3zoGQYj4T3VM6
	 OZChrbTEKUi1gphHgzVWAW3UROTC6M4M60hFtTI0cx4cQsMZvVvmOaebQbYp+1c/oSNRE
	 9+v57q5a9U/F8t/QLGxL/nDibXindmaxMSwKu7YJRQ+Or1pp6yx5XLAo+Y1iT6vExVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F543606A332
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F543606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c530a7692bcso133676366b.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349466; x=1797954266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=PIVQOUT8RAfd5cenY8aR8/WM2nb4Ze0aHYmxPwHW/ERsNjRvWa0/ntWvBQ7jyXC2oo
         5jAB4RWHiJx3vcuFbd4am92XRbuE6stlF1Cgl54SSRnKOoAtXBJ4PWfcG07WQJssc+HL
         +ds0ZmEmpQ6vMu7H/rWbP55P1moV0OKjbC88UWiUH7hcPe9BBkTcCkYVS2ozwZugO06L
         QqMy3ghYnStPTkShITzvNEQopaEmjsRsEbifG8KNvlqlgPQ0xrj6OyywjMPjiJtAfSHE
         XuTQ6ZX3xDwdWBRG8pjgDCX1Lka3mnFpDfttG2EWyxPuUnetkqmegBZxJpXy2TTu2uUo
         5I7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349466; x=1797954266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=KWKMnJTZKqU5rfQity4fN08R9VYnMyFLAT2shW6wq+4cFfTgIdVOUV6MmX0pWY2T5O
         M3s/0T7/2fIHh03MTRkiPo9pRoE9l8MaihYpON3xOrvTY5/ibHsj57DSA7P7k0bYwu3B
         01o3PROaF0EJkty2KZxIMd3XxzI80TtFOjBlkOb7x6OVAmAMjN8jmk5m0uGEKXYn+8Qy
         MhEzXniM9+QviloiMYeqG9bzyjNMII+VEMrETvu+4jPdu4zPnf5U7AubIjjkD8syv+TO
         c13QkqaD3QuJkggz1cVPfuC96VJ9Cx+1NXdEpgvxqwxIcO14NvfpH5P2ub5v4fTDybZR
         F24w==
X-Forwarded-Encrypted: i=1; AL+hErHH2mfTSz4Te3PNpN8MUraBFYLJPo5u6GrZ/KG8vEcu3VsqFsBFiE0K4LYOuRYBbANrPL1QD8iEqjhN@vger.kernel.org
X-Gm-Message-State: APuU4Z9i4sQLx95CEKt+3PRCVqsizg1FMHZ/QgGZ0WGkXpAPyyNeDtMs
	NhuIj+l3Kon3sAmuO/c+2AyslU0iPfGtJim+orGLdcw+EDBiqyTPB0i4q9lJKeX12vw=
X-Gm-Gg: AZFdTZcGfU1qO2foS125vzJFzfrzIVrMchZIBJL7owCFSFCY4ZXp07Auv9p/iJqUBq8
	XNRMXqG/NF37UcTuBO/9wMfJ10OJyXXi28WuqFWDvhfYSHzSUwlVvZg6MntDuD1G2e6hgVomu4c
	5nB92qRuahgEoJwcajT+zZ061Izn+g7GEC7bzfSYYyEDP38X0iBkdhaTvjUcK35Z+ezt0pKBOa8
	AMg1rSe41SMWNFt5upJFLll53U7Efsk3G7TUqYc+Pzge7tHhxEYc1ayjyboUgnCdWYsyLAVvF63
	CuB9fgfuGBSPDMy+c7TfX3DaQ5xOK8E/QNQvXgfFZslgKtTKILfAhy1c8NGXsS6IRanF2xHzxQS
	c/mbLL4xQ9CDYReh2PcoQNdtRral1Yq77NDetghWSquGdbH2c3Jfe1L0tHm6BZ7w4TAwmiyz2aL
	VbXFSJlPgR86nOQQyBiE6Chitih5LlQQRzEuU8gp34nuVhBIaeXUHN9A7vfI6umRhSwO6wtnncm
	rSpzvC17ibcz+w5D6EEfS3G5HXynQZ2gbPHcuen07g+eqxrRyuXPJDS3CFK35ZaRh97u5QWE0fg
	MusgsKxR1g/HjfW0qrftJ+OuGqcHUph1kGj27N295MsTwJ0Y1c8QpQXA1aNc62Z2eldMd7FthLQ
	0UFvG3t2AiC3qneyj+URg2hteNzdb1mcbonu812k=
X-Received: by 2002:a17:907:d40e:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c55f3c07568mr647341366b.45.1797349465653;
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:11 +0000
Subject: [PATCH 01/11] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Message-Id: <20261215-s2mpg1x-odpm-v1-1-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.56.1.987.g2ec0ab4260-goog

