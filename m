Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337794;
	b=d5/ikhdJWqGqQWFpSf+m5TZXg8bSG+QGsQGAr4+F7n3hVLOniVeT1JGBs/14+jHVXbKE
	 BV45hT2LHW45bYB+19Ws4nPzm4Am9YLN/BLEUQQcUrXEsnzPql3ULmFGP5zRbYCopOpYZ
	 7wZS/UqTh7AXAfyTDmx3lUPxK3JKTm0t/0aY5GhU4X5gswLtkGkMNgL622odpB5NTDl9D
	 lNV5iv9h/HpvCX/iqyBV/Ha3vl5Tp2RiQLk0Tce/yfhq3lE+Y1RKG4oMfsDnG1slThzSQ
	 dNYvXVsxkqfvSf3rWeOId3Q+idDnD4blnLolU3Ux7NXeuE7ZVHk7FjAOpxe8tBrvhKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZWBhnAkVO2MDlIwX0vYagb03AafKfD882paFLBPw1Bs=;
	b=WGrOOqwCut+3bikUwuuQzxhPtECGZSKPYJQhGLAOLkvRXKkOzfihEQj2+cCwt4hctWVy
	 2TfvaMiZNs6oW0Kj55u6hyppnKYbEd/V79/eL8HB0xm8BQVhMCeaJQTgYFLVhem6BGB9d
	 E2817opCaQLQgA11UcelelSLCg0BHVl/4V45baw08gR76qwV6Kgv3JYYhSzkgZGC8HSfS
	 6Cgt6lvsFXvkdzq7JF+LrjfNOyeVZlvMUVgPf6hwh+1I99A76FGtnUCmYDevclxhxuH6K
	 cgzPqx3vqbY+xwhQZcoayAgZ+R7e8B2YMjvooUeOgYiA1MbgGeciaoGaO9Xal52ZJlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="F9r2CXX/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4C9606A33F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4C9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F9r2CXX/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492f0a1b685so613683f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797337792; x=1797942592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWBhnAkVO2MDlIwX0vYagb03AafKfD882paFLBPw1Bs=;
        b=F9r2CXX/VAeV5whcScMJItiuVgvJ0vTVIGU9Eb8yj18p3jp4qYRh1yZ1nHE3EU1XpZ
         dC0jnEcuzNrm0Hcdxi1AWgPnjXRyhYxmIVYSaIxnXdmjF0gRAWqv7QsLyzXrjCvmt913
         bETJEsjl5/kudX0mvKFmQfLXl+zx0I8yzrUun4yH2ZC1adl+VUmrxRekEAshSabLECOf
         TaX8EiZrbh5WSsdqcNGgC89kTkJX7iGxmhRkLx0JVc+VU/Y43qYX/uc/E2bzdx2YOspF
         oJmpdqwrTtIk32vnq0i3P5YkB2ZBv5vrsEHpW5FPoKUbd0efLACyAUPqCsLRK23z58Mc
         CxCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337792; x=1797942592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZWBhnAkVO2MDlIwX0vYagb03AafKfD882paFLBPw1Bs=;
        b=i6aHGQrz1NBwh21qQ/LEB/55VJPKq9NtqBAM/rqXCQuVONIjf/G2XzesWpTe0ytiRK
         SCA9F2dcnEDHXfvcuRyuXZkCxfR29SmuKqodaJds2UouOpLWLWDqs23hRo3BPY7ASEl6
         hWJsuu8oBuLH7/FiUedFUttRo2D3FXQWBBmjvk+VfvxP5EHQGH0PBuqZoqWV7lAQVSWc
         fQZLGUxCH7f4GPp7CYLeXq2S4B4jV8GHKipT7vXfzhfHvboU+m3hUTdCVxCqOlFsHI+v
         lfIQCz/qk8yXPtczyTWRLxuQSNjK3b6xfLe6m/NygpBZKFKOp4C2yNxSk23Kb6hS3Wtd
         24OA==
X-Forwarded-Encrypted: i=1; AL+hErFCWtLhxBQJEUYWxTkeqD5bkxNWXiL4Xv7dbWXLRL3331bquz7c2uJnLPnprmzNwpZPqLuWlAnltJPX@vger.kernel.org
X-Gm-Message-State: AB4q+uHcpF7nZnls3Ji5swLHT3jOCobBT8uOxctKWLfuII7MEeib2Byd
	iMzL4T22rjkcYa6iBgb+SO5uAkyUe4eq2eowzBiLPy8p37sEq6yqp/BrVNE52M64lEw=
X-Gm-Gg: AZFdTZd686BIEuaPuu+sScKnWm76KsVtG+HGu2M3PexViWRA9QKSiWpJ6TvSyrkCJhL
	Sq11XkCGbSWH5yw4NXoGeL5Jh8nefW4v3L1PXC2OF1vMx3PbmEh8wmebhESIXX2sahp9ZjXMhHw
	k+ss9E6y8AF/ygAHm20Q/zHGHoQ7MoaKly7tmuVnCzg3cvpPFwq0tuhNijSYuc/JBUB8+j0ZAZZ
	cjM+r6Ix/MtQaChQz9gcXZnEjm8qKli00Is8Vx3E7ws0+dIJ8HUPX7eTRk5yboaJYqHlIIsMteu
	6tfvR3gQHNKnYAjtjUOWJfX+Paur6VnqKSWDq2c6EFyouOjkVcMcoAl+TA6rULgoe4aPGngwI1J
	Sc03wELHhqKViL681PvgaI2wHyiY2scVmLRw+oN/ZAJNC8WBbGY40EhVdB1t3eD9OU21eDKs5V6
	Lso8qQULfGP6zZGr7xL4ETBk1gJKpYvB6I3b2Kjae6k6ujRDf+mZAVB0vKlBsMecx0OHtDO3tNs
	AjbtqlBPAvIDu24Pa8DofcosyMqP5gtx9RfDznx5Xcywr8jd1uIg2wwqnJp0C5Z/549AyutMPAo
	xZ+y2xS2gQGTtvxxsMfTMa+rO9DYmdcCASCXoRa2/LqiaeWuUqw9M/stntT6DniPoAobsuIFi/C
	IwkdZRIpyXnFigfr46hwxUID8NyhXdes=
X-Received: by 2002:a05:6000:2406:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4e92502a7a4mr3149874f8f.49.1797337792542;
        Tue, 15 Dec 2026 04:29:52 -0800 (PST)
Received: from localhost.localdomain ([139.47.122.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e97176e7b5sm2344923f8f.20.2026.12.15.04.29.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:29:52 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 2/2] iio: magnetometer: mag3110: Add mount matrix support
Date: Tue, 15 Dec 2026 13:29:48 +0100
Message-ID: <20261215122948.81882-3-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215122948.81882-1-gerard@teslabs.com>
References: <20261215122948.81882-1-gerard@teslabs.com>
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

Read the mount matrix from the firmware and expose it, so that user
space can account for how the sensor is oriented on the board.

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mag3110.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/iio/magnetometer/mag3110.c b/drivers/iio/magnetometer/mag3110.c
index 479a12ece8f6..9f36db8d31a7 100644
--- a/drivers/iio/magnetometer/mag3110.c
+++ b/drivers/iio/magnetometer/mag3110.c
@@ -57,6 +57,7 @@ struct mag3110_data {
 	int sleep_val;
 	struct regulator *vdd_reg;
 	struct regulator *vddio_reg;
+	struct iio_mount_matrix orientation;
 	/* Ensure natural alignment of timestamp */
 	struct {
 		__be16 channels[3];
@@ -412,6 +413,20 @@ static irqreturn_t mag3110_trigger_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
+static const struct iio_mount_matrix *
+mag3110_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct mag3110_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info mag3110_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, mag3110_get_mount_matrix),
+	{ }
+};
+
 #define MAG3110_CHANNEL(axis, idx) { \
 	.type = IIO_MAGN, \
 	.modified = 1, \
@@ -420,6 +435,7 @@ static irqreturn_t mag3110_trigger_handler(int irq, void *p)
 		BIT(IIO_CHAN_INFO_CALIBBIAS), \
 	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
 		BIT(IIO_CHAN_INFO_SCALE), \
+	.ext_info = mag3110_ext_info, \
 	.scan_index = idx, \
 	.scan_type = { \
 		.sign = 's', \
@@ -477,6 +493,11 @@ static int mag3110_probe(struct i2c_client *client)
 
 	data = iio_priv(indio_dev);
 
+	ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+	if (ret)
+		return dev_err_probe(&client->dev, ret,
+				     "failed to read mount matrix\n");
+
 	data->vdd_reg = devm_regulator_get(&client->dev, "vdd");
 	if (IS_ERR(data->vdd_reg))
 		return dev_err_probe(&client->dev, PTR_ERR(data->vdd_reg),
-- 
2.45.2

