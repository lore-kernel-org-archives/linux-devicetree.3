Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554356;
	b=IIo+m5I3WjIZGtpYhXdjJk22mEI+Dz7pM6S3R2KPeg05h0hKCAi6Rlt/8/dzq+UyHYG3
	 Dw3O3487HQQI3Hx1QMB3HGBDZJ8EapTq7lLa6wnUT4/ys2OANMr4dUfHjCq7IhmBDmV5f
	 XhB4aAcn835PmcktyyxLplX+1dIwjCdwmoWY92nALh4e5NaPiZFvJ5BgQOWzxhoSkwnfZ
	 wDw9Y9BwYIifuUa7isamkgt/ii/7SD08p4ydfZZS+Bnk4ls3YxUpHhHfLmaGuHDyL5RQ4
	 e9wvuQQ2YLuNtTrUKtgXL6Tv+Gjveqgz8c2+IraF4vnIkABe8O/p2U0j45nB+EqWROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
	b=xxqsMfjAzDhcjwf9CkGpadDWMT9YyFgQ7BIW+hbgwvTYS1iN+AydQva41vQJjN3ihNXc
	 /DuLWYsO7VrhEcnCUat57DZfNfWfmSVpEqZoW/nYRgdjrrzwZVOARf2w5NzoE+TW91HH+
	 eB4QCwIL6SgUV3gJicx4Y51OOznO29mQI8op87gGSx/FuXIj5ZgD88urnbys7FNWiUVJT
	 EJOlr19zb1/ZmvphMD1g6BHdzEi7VR4BfMCSwY+mfZYXoG8+jF+VzB6a45WEpTsJ8cDQf
	 37LBIHmJL0B2DX+Xi121sc8i4FJGJps5cSHZH6RGO+RFkwEdBqmPJ9PbNgkIMtSDXLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE4T4GkW;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFEF606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 14:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFEF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE4T4GkW
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso10570127eec.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 06:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554355; x=1799159155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=SE4T4GkWJT7fuHc7yFjUv6nxi33N2b0IYU2XDmwj9mR8YUeFSfl2uvoC3LKsfrc1kY
         UgJ0tBf1WIW5zL93vXIo9nKznJgimvhl72+3KKfRYGUuTI4aMe2TYZFyHrabxr/dJ4jK
         ceGnq5R02bLCWAfV8z6eKWwhC0iTsW3jOndCeVog088sRQqgUB/Pz2TSgy8Q7BQdpUM8
         5SaDJzyKyQUnGadExy4Lwvt3jiuANSrckV/VLrhpBpWmddJ8d3NmXmlwYHTSrw7uAk1d
         dPyJ95qIF4ZgqURwDP8uhQviEVj6Y6IfzDPIXaz68dBVGCrKGbqsCuA5KryJUD9btD96
         tzgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554355; x=1799159155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=W0S/3eSoDHNFHUvWob9VT5YWBoGY4DkgybHDDRoqogvu+YcxshrBCKvJddOrOlzRcJ
         ooulE1ewVFNeGkfyoPPECzcCTiuvvtiQGCH2mzw1LsIHPHQYz5iHsPX5B24lbusEST/B
         k+wfF3OQ9Purl5ovkLq9hYkQ4RgSdbKXf66gqhzk7ruSsfVOKyGJm60l6rJ/xyX6w9Ld
         nGccbXCD7GVPR9ati9WF9qIqOgtp40uf1yLfYii6Dt54e1PIBqGFfIkNmPGwHeLRD5IY
         0psHXIoVVzFuGSycrB3bLsbK+jLQ/9dbolAQjSWoQ06yr9U0pNdpdd52qd542/1zKciv
         9HHg==
X-Forwarded-Encrypted: i=1; AL+hErGdtY5NugQqkTgTqGcfnw3q0s4Np8xAnAtzvOzVC5VNtQVMuYKfuLGo0NuUklEXlzZwdPOD/BGQ76n+@vger.kernel.org
X-Gm-Message-State: AB4q+uGBXDpuGhmI+++sgfLHwYLWGnGcjNE+ZpLmBnTcFz4Mx9+OBSAl
	MMyObnl2KG4qYmGtXb9rdXDy0+ioKCAhG0KIpC5lhY2xQMlAoeJwiid5
X-Gm-Gg: AZFdTZclMHO1mjCSha7PEOPLo2+c9Yr9MtGfNcLtMw8nTkdYplzvkcSRM4VVxcQ0zwr
	8M79FSQA0JxPypYXyvzDO0W4OucnnXxghJ2be5DWKSjvCTwaygpp+1FQBBKMyWuso3DjpO8wqVe
	9+iIyw8TK3iPIhJEZH2JilgsNTEj4Ve0BD/+DWk8vrdgTBp0pA7Ph1lOdSUUs8Yhqq6yAeV76it
	mi4+d1aZCCJ8ETjDu94xHjpdb5UPGSvM1Q8HYnvEnTgxBLcJAERMo1lWfA2jvWNfR9wUnBlJYwO
	vepOiSxgYwxV8ID/YDVTnNqM7yNZtFMbjsbBFRkRgyjeHg6TbvkUN4LN/JgR9LK0Xbd5fXygbos
	tLWO/fMgUQo9txvDZPmWeToWIAv3CeyTpAfNwIPCorO07nDs71KlZ7zFbOL4DlqCXfJwJuvyMhb
	5yeaUJ1i9K87ePwUWw5TblZ3EbOaMd19hc5S7wSJb0x1ZwFPjYWEyjIFaV07mUjpEP3ppiDJOIv
	G0fCVj+GPWiJ/XpgrkRpYKHcPFqjrfNGNfnbhBkWdhiRpo8E721j8M7Fx1RvWM6WIi4YuFZOE45
	6M14zC9CM5id1PdPqFYXJWAxP8t3H6aM9+xUC6l/ADjGX6LtikjgIvMagnQ=
X-Received: by 2002:a05:7300:434b:b0:387:717a:9086 with SMTP id 5a478bee46e88-38b277ec23emr32952163eec.21.1798554354864;
        Tue, 29 Dec 2026 06:25:54 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74172698eec.0.2026.12.29.06.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:25:54 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v2 2/4] media: i2c: dw9719: Add support for DW9800W
Date: Tue, 29 Dec 2026 19:55:26 +0530
Message-ID: <20261229142530.553993-2-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229142530.553993-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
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

Add support for the Dongwoon DW9800W VCM driver to dw9719. It is
register-compatible with the DW9800K (same CONTROL, VCM_CURRENT, MODE
and VCM_FREQ layout; no INFO register) and uses a default VCM switching
frequency of 0x60.

Mask dongwoon,sac-mode to the 2-bit field width for DW9800K and DW9800W
so out-of-range devicetree values cannot overflow the MODE register.

Tested on the 10or G (Qualcomm MSM8953).

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 drivers/media/i2c/dw9719.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 5d5da0439dba..740802720ddb 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -70,8 +70,16 @@
 
 #define DW9800K_DEFAULT_SAC		1
 #define DW9800K_MODE_SAC_SHIFT		6
+#define DW9800K_MODE_SAC_MASK		0x3
 #define DW9800K_DEFAULT_VCM_FREQ		0x10
 
+/*
+ * The DW9800W is register-compatible with the DW9800K (same CONTROL,
+ * VCM_CURRENT, MODE and VCM_FREQ layout; no INFO register) and differs
+ * in its default VCM switching frequency.
+ */
+#define DW9800W_DEFAULT_VCM_FREQ		0x60
+
 #define to_dw9719_device(x) container_of(x, struct dw9719_device, sd)
 
 enum dw9719_model {
@@ -79,6 +87,7 @@ enum dw9719_model {
 	DW9719,
 	DW9761,
 	DW9800K,
+	DW9800W,
 };
 
 struct dw9719_device {
@@ -144,6 +153,10 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
 			dw9719->vcm_freq = DW9800K_DEFAULT_VCM_FREQ;
 			goto props;
+		case DW9800W:
+			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
+			dw9719->vcm_freq = DW9800W_DEFAULT_VCM_FREQ;
+			goto props;
 		default:
 			break;
 		}
@@ -189,6 +202,8 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 
 	switch (dw9719->model) {
 	case DW9800K:
+	case DW9800W:
+		dw9719->sac_mode &= DW9800K_MODE_SAC_MASK;
 		cci_write(dw9719->regmap, DW9719_CONTROL, DW9719_ENABLE_RINGING, &ret);
 		cci_write(dw9719->regmap, DW9719_MODE,
 			  dw9719->sac_mode << DW9800K_MODE_SAC_SHIFT, &ret);
@@ -444,6 +459,7 @@ static const struct i2c_device_id dw9719_id_table[] = {
 	{ .name = "dw9719", .driver_data = (kernel_ulong_t)DW9719 },
 	{ .name = "dw9761", .driver_data = (kernel_ulong_t)DW9761 },
 	{ .name = "dw9800k", .driver_data = (kernel_ulong_t)DW9800K },
+	{ .name = "dw9800w", .driver_data = (kernel_ulong_t)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, dw9719_id_table);
@@ -453,6 +469,7 @@ static const struct of_device_id dw9719_of_table[] = {
 	{ .compatible = "dongwoon,dw9719", .data = (const void *)DW9719 },
 	{ .compatible = "dongwoon,dw9761", .data = (const void *)DW9761 },
 	{ .compatible = "dongwoon,dw9800k", .data = (const void *)DW9800K },
+	{ .compatible = "dongwoon,dw9800w", .data = (const void *)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dw9719_of_table);
-- 
2.56.1

