Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131190;
	b=0mClnnrwO4Z6UoBRuPRISP9OJqfSfvaHFzpSXgWSA0pdWOozDoTXGhzpCpynMFUPko/5
	 1MdrQu5ZpxDJFyz8rKLZ3pWl2F3J79QHxBPH0cf84H8u9M6Ki9gZ5LicwVUfJ1mzGBPWl
	 QeJ+AJyg74I8vH/ubgR670FuCtf/HSVxNNLjSUVa+kAWrX5dY0Tvnqhhg/5wpAkse/7++
	 JMMSzC2kWtcArIaQeW6hoLOOaPy8yEqSfiz0dORf8ffDPNKBwoCgXuldrM+mxVdLEryxt
	 oURq1h8ZIpR0ve0ktOVCKMQa7lSpqOgMPEh/Yf28GkhNkan5Fvm0YWQt2YCupS5vZZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
	b=gWqApmXrHmqMSy3idPlIFf785n1p65DnUyVnmCTAfwj7PKpfb+Sjmsn3EjwF4Jkr6HNZ
	 tjs6fDTzfmvk+Y3B+UkH0pxr3NSxR+rXFv67ggNk5YfSJdLr107STiv4bvjlTHct/yS//
	 mmI7zT7lSsL/Wh0DoHMEQOsV3qj2Ve2X9Ci8zKw5D8FckK+WVq/hLu+Fir2Kj+XsenA+X
	 LB7VZXwIGgA0zVF0Tt9m/qY1W5yxblz1G89IzXhtu0Dd5176S2IoEt3RyvPHHp1+qCAxX
	 xxGq0qUTclio1HZRS6MQZcF8fV2rxlGcV4YQcQDNx+KFj68uunEtWqrdJr2EeAbDRNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ITy0fqaF;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406F1606A68F
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406F1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ITy0fqaF
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c51d158acc6so675140566b.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131189; x=1796735989; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
        b=ITy0fqaFc5PPqBfcTkVB6JpMBO6J4Qe52RuL9xGbALLM+urZuDkMBeuV19SbuNIWh3
         G3KL20gHfk/Dxj76cR9osQOFQhrkhwx8pLwdE6URViKGls1/1MDHfZ97C8yB+0x9AwrQ
         J98Hyf7Pvmy9YQaRxnb0SO5I/Ik3WCqjWQ16omHp5H7OsRJGLvYvLYspKwsWUJWkQ+2v
         RYar8jXOGTHpkihN+zJxvcP2GTKCUR3euaY23MnWRQnDSq6Gp6yR7+muaYunaKkSekmW
         gzrVeRGx8nIySg0Dk4GL/0SW3k/goDxzO2jZKQSsBG7nZlM23hTamBeOoEsXfsu0vY2S
         19ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131189; x=1796735989;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
        b=zXfQ/9PRuFIWEyE9VnAZh4+U0lfRrJ7qxJHWnUebqsKKC+HfxGvA+cj8zFWvrfQyG7
         EZjLtnkqQIcEj/F37MTWrNL7BpeKzttk5DM1LRKoCcVNlwALYFV6BezO/wem3p7XTDL4
         REksHaTveoC6ScdyJq/kp+1tA9VWgE+oYbJrJisTkQEwM+EdM49eRn6a05tne8Cfat/F
         8GBxh6pvTyGL+RSoaVXBfm1Oz4ocmCRxutjEWNuGXa06N6ih1TrYq64Cln2f0cHzKW8U
         od61BnTE7zedS71q4W6gt1DH0A5TdnIen9eksIDpZJMoKt2R4k5C4X9GzcDJMJdsKMiM
         R1Og==
X-Forwarded-Encrypted: i=1; AL+hErHbbF76Ev5GdOiLPU01utbMftTACbHC4eI757pBJgsD4lu7HfCWDraFzcAx7WtlrL5PG2VcERksBZ0p@vger.kernel.org
X-Gm-Message-State: APuU4Z9jeI4vgDMXe4jKutJ+4mAmul6/53XOw9xPRXU51gXJkN/0xAdI
	8vNHV8rFCGQr7H3JvNGXk0ZzNLIjQsnowyosJSNSuyHJCgLT7NgI9QjhwJIydz9Ku3I=
X-Gm-Gg: AZFdTZeRDQJK2CQMugIreSJW4qGiQogkzbD2ASXt7WEKvJ+aNZmErTioSvtV1JnpQVv
	ioAHUXZMASeFTHYu0fQIGBoK42UcGddgcD/waPj3e99kJV0Ct0qaP1bqIGyAOjEc+eoJUv87k8F
	KWJzeXtAEbcwaI3lPARDlO+F7BkOtUQ/wHg9WzNfybu0FaN/raHqpCYzrO28qfIfsDhHcZVzAYY
	iAIbxvBKMgOcwEPLfHRLHewPdGH9YgSPywwF5IfC9AKkhiBRvQMqMvJqdYmOcXvu/l3TBmZVVJX
	MO6k2g0dWepdXZnvk6lmwa4ghnAJIKK0Ac9tUnZzo5WBClMoXXtnqDSsvtuwpQBaCiUzti4wbcZ
	ZRIDgLa7sxVmt71iklJH7RVCqVe0gDysx8FYKtBOAe7h6gFdsEJ8epS/g8YCX+MP77ETIvzmYUO
	joRNcZUnL4d140OroeLqxbvza/zrCKQgeM/BsQtXSoeaOWplyXAOjkuSwWJ2dMuSFWGdTsnCZ3y
	hU9cXr37gR2IRfMo7lghhWAL+8rYhZaowpgW5mF36JO1+rhTzFZxzsEQFhE9fSHU2Ao3f9Vua/f
	d9BXZ8PsMAmyETmf0uoHk7Ela3ZMOw7Gfpt+PXmYpi6wgPe2hmh5nZoui/9AaxmcMXxvUvvgxHa
	jPY68q5Nb5jV+cyXU1gx4jnVLT4m7uxDi2L3A1zU=
X-Received: by 2002:a17:906:640d:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c513aade1d2mr2430377966b.45.1796131188747;
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:47 +0000
Subject: [PATCH 3/4] firmware: samsung: acpm: add TMU set_hysteresis op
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
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-3-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/firmware/samsung/exynos-acpm-tmu.c         | 29 +++++++++++++++++-----
 drivers/firmware/samsung/exynos-acpm-tmu.h         |  3 +++
 drivers/firmware/samsung/exynos-acpm.c             |  1 +
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |  3 +++
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.c b/drivers/firmware/samsung/exynos-acpm-tmu.c
index c68d60b4c0b3..c92ab9a00e2a 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.c
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.c
@@ -26,6 +26,7 @@
 #define ACPM_TMU_INTEN		0x12
 #define ACPM_TMU_CONTROL	0x13
 #define ACPM_TMU_IRQ_CLEAR	0x14
+#define ACPM_TMU_HYSTERESIS	0x16
 
 #define ACPM_TMU_TX_DATA_LEN	8
 #define ACPM_TMU_RX_DATA_LEN	7
@@ -115,20 +116,20 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 	return 0;
 }
 
-int acpm_tmu_set_threshold(struct acpm_handle *handle,
-			   unsigned int acpm_chan_id, u8 tz,
-			   const u8 temperature[8], size_t tlen)
+static int acpm_tmu_set_data(struct acpm_handle *handle,
+			     unsigned int acpm_chan_id, u8 type, u8 tz,
+			     const u8 *data, size_t len)
 {
 	union acpm_tmu_msg msg = {0};
 	struct acpm_xfer xfer;
 	int ret;
 
-	if (tlen > ACPM_TMU_TX_DATA_LEN)
+	if (len > ACPM_TMU_TX_DATA_LEN)
 		return -EINVAL;
 
-	msg.tx.type = ACPM_TMU_THRESHOLD;
+	msg.tx.type = type;
 	msg.tx.tzid = tz;
-	memcpy(msg.tx.data, temperature, tlen);
+	memcpy(msg.tx.data, data, len);
 
 	acpm_set_xfer(&xfer, msg.data, ARRAY_SIZE(msg.data), acpm_chan_id,
 		      true);
@@ -140,6 +141,22 @@ int acpm_tmu_set_threshold(struct acpm_handle *handle,
 	return acpm_tmu_to_linux_err(msg.rx.ret);
 }
 
+int acpm_tmu_set_threshold(struct acpm_handle *handle,
+			   unsigned int acpm_chan_id, u8 tz,
+			   const u8 temperature[8], size_t tlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_THRESHOLD,
+				 tz, temperature, tlen);
+}
+
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_HYSTERESIS,
+				 tz, hysteresis, hlen);
+}
+
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten)
 {
diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.h b/drivers/firmware/samsung/exynos-acpm-tmu.h
index 8b89f29fda67..960bbc86afc8 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.h
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.h
@@ -17,6 +17,9 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 int acpm_tmu_set_threshold(struct acpm_handle *handle,
 			   unsigned int acpm_chan_id, u8 tz,
 			   const u8 temperature[8], size_t tlen);
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen);
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten);
 int acpm_tmu_tz_control(struct acpm_handle *handle, unsigned int acpm_chan_id,
diff --git a/drivers/firmware/samsung/exynos-acpm.c b/drivers/firmware/samsung/exynos-acpm.c
index a575caf871b9..2080f0267061 100644
--- a/drivers/firmware/samsung/exynos-acpm.c
+++ b/drivers/firmware/samsung/exynos-acpm.c
@@ -689,6 +689,7 @@ static const struct acpm_ops exynos_acpm_driver_ops = {
 		.init = acpm_tmu_init,
 		.read_temp = acpm_tmu_read_temp,
 		.set_threshold = acpm_tmu_set_threshold,
+		.set_hysteresis = acpm_tmu_set_hysteresis,
 		.set_interrupt_enable = acpm_tmu_set_interrupt_enable,
 		.tz_control = acpm_tmu_tz_control,
 		.clear_tz_irq = acpm_tmu_clear_tz_irq,
diff --git a/include/linux/firmware/samsung/exynos-acpm-protocol.h b/include/linux/firmware/samsung/exynos-acpm-protocol.h
index c6b35c0ff300..8d4d3f5a33a8 100644
--- a/include/linux/firmware/samsung/exynos-acpm-protocol.h
+++ b/include/linux/firmware/samsung/exynos-acpm-protocol.h
@@ -41,6 +41,9 @@ struct acpm_tmu_ops {
 	int (*set_threshold)(struct acpm_handle *handle,
 			     unsigned int acpm_chan_id, u8 tz,
 			     const u8 temperature[8], size_t tlen);
+	int (*set_hysteresis)(struct acpm_handle *handle,
+			      unsigned int acpm_chan_id, u8 tz,
+			      const u8 hysteresis[8], size_t hlen);
 	int (*set_interrupt_enable)(struct acpm_handle *handle,
 				    unsigned int acpm_chan_id, u8 tz, u8 inten);
 	int (*tz_control)(struct acpm_handle *handle, unsigned int acpm_chan_id,

-- 
2.56.1.839.g22a8290db9-goog

