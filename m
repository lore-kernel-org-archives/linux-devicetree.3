Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640118;
	b=aroNViso/5re5wvMxfjuQqXLjNX2gk3/Bsw8wgSvpFhwYSK3Towab637wKhROaTdHkbz
	 7HHzzx+G9MywYSDMIl3BasDC1tvnZenGTXe0cOJP2A7hSqaygz6MBAPEWRO89Diz7MYGN
	 1tSEVf0XDLkwGMGKU5SoYAKBnjGM1npv4yT/Dh0INKYfI3pTJ45CsKZOSm6c4wd6bmhqo
	 PNUoCbUYMVIuimnJQEKSkpTGOs4gCKxyTts/yIJGpNMe2hIjXy/nLct9vmjgJmpL9S9YN
	 GpXcsGnh7zVxRiwBIwK+kMSXCDjYCuqpAJHAh31huhFwVtL2r5QJi0+CtpcVA8XTZtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
	b=sI1PEIYkvm64WH+BIo787x/PM/nn6RI16GBXZ+LrmZ3FtuSefIGGAoz97CPn1bsMLPby
	 Jwy27psiNkqBmL4OfgsQbpS+cr1tUA1Sa6epR8XLxa6k34wx6H70BVVRpHeD7Ith+4U7s
	 Izm8rTmbHp9NeML3M05tQOd4FUKklj8YgadtrMqJ4bttoMVYXa/0voBo+zD/SNzCHVBGj
	 cR4hjwBAlMaMei93/9v0NS1evtGoiAiEXtpDN9PalIVmyqWK4Ta/7yU7w20Z7U3RBWyVN
	 +ml33kz3dwN7X5D7+WCJ/NUZs/calEXNblcDr1PMun64yXDVpusBtBykXDfE6sQhgkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7Tepke6;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25835606A684
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25835606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7Tepke6
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a456f1491so2901116eec.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640117; x=1799244917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=m7Tepke6baHs1sLfN+CNs2aJ8F9DYlaNziV5SI2WVDsf0b+DOpS9XYmcHJtmOC3ZgQ
         PWGkf6wgDR1fUMdmeY7HjeBloBDPngtQfcW+NgQwRG5lPy4u0aKyvpv9wJo173X3XKAP
         EJbq8HfXDnfwsUeQHo+xAtWHoffJ8RIx6g6kxoyA6cqxJ7CH4oBVsZF7EHvx1hHu7sA7
         tDvImvZe8fcn4JkNGj6HXpycsB4C06oXhRpWvSOiCn/c047hD08+USmpEHQPgNw5LcXN
         TPCkzav8RRRixIiCDXH5GA0qAnjgdcOBVMnOUYXvpdG0bLuipYL+kaWmBH2/zeIFpw24
         hWpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640117; x=1799244917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=BV078PUkkqJUw22u0DpWP/sb5bUfZJ8/ChPFzUsAetpEBox/i4TVUO0ivQnL/ONBJY
         YMs/mSksNWfjxNxXryJsL3PI6Cjx4Kr88m0GUVMkhfMbUrhf/H6eEgSaw8e/EOI9FvRF
         YX/uCTapWviy9CJ3L6A5nRPViwGWSFC94dJUCHjso36qhNvyLvBMf2NnRGmjj+xgWis7
         91OuFPd4ghz10zZWKd9i2NfHCHqp2QvrZ2cD2vkxW3FbfNQCMz/QucD+ObDqDNyWSaKN
         vuGN2HtXsM0ghmz7J+ybe/7+BogKSVEN3OOKDt0vwb8wqyaQa+jdkhLQNsnOzo7z7xRW
         7gDA==
X-Forwarded-Encrypted: i=1; AL+hErEnp+uM7DNtzlZeTX3FejW2Pobk4/tRX+dZu8j3hq6MyXhLn5jcXa/Z4d+jBiUxGLlEKH7NvR84pNlU@vger.kernel.org
X-Gm-Message-State: AB4q+uFupm413RT5fT4tVOXUPs86fZmgZYjjPOvgIo0XuvM8keSMRcE5
	qs4wcTq5QTRbWX76HPMWESFJBthinkzrZx6mX8mszvYNvY/G85rxNSbg
X-Gm-Gg: AZFdTZdYD1lY8u4u2bvVlFUWBBam4UDVTvQul30LXsGu3lNIhcE41/YfSP3JDXoBAj2
	Tz1kIKNM1IDJT0kHgM+8liIKd92EtyZC7vVHeUH63mfRe+qsVgDmAUNdhyohin8ReI6JDZosjs7
	WZAkNodrRNLztu8Avp9ur0mnbW4cr/oYU0EHqCRudbHH2JM2x8xFhXKJGONZtNZB2AyDkNaho5I
	lmmMnGT0F5RoH2LwGfuTFw/NL3rORNAyklfsVoFWJiy8HqiUh+/tdiabT+ubil5Nl8K+nD56B1I
	Omt7nRefFmKuuQZw4WLtZLPkZYtIQawQrrFaDHKLKwz+uW0NfaRxtQAP375sZgnw3SI445ld1Oq
	K6n7W8BXINngnfVe6xAKJfCi+UZVDxMrHx+KLon7zaxVmO/fcpsQ/v3uw1El+rtlI1xPFjoE6Vd
	UUI7NmjPAUGi2p8kwjtHUVR7CFJEfEM3Ian2vXdHxGr1WbAztk0B3Dyh/lN7KjNsra2yFLM3iyO
	McFNVeCuFNA27g/XQyxcRAtzz0yE3+PcpWr6xVyTxzFfnTXg+ys1Pr2TMRQeDpCWdV+i2U3J4KQ
	ltL3aTp1RrDKQPRzyMRu2LEMoyC0opwOsHYclU/TAPi5s+Zc+rA50mHW0Eo=
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr42577473eec.7.1798640117204;
        Wed, 30 Dec 2026 06:15:17 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:16 -0800 (PST)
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
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 3/5] media: i2c: dw9719: Add support for DW9800W
Date: Wed, 30 Dec 2026 19:44:01 +0530
Message-ID: <20261230141404.155589-4-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

