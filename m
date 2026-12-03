Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317022;
	b=yNBTFTuOiE+nlgh8eZufZNiflbHE3ZwWPuaieoclQqA6YrA87UoBqzsPUBetLc3VW5yp
	 i3ap1NK4cNKkw6C3nbFmGCW1PUt2tGPz9Vuqw5Yf6C3YW+rhOttD+fYdqOe/nyJ9AOQ1y
	 w6AG6WpS5nB8af0cBZStqVW/2tPfttB+y5xYhtJU+s4yrObtucLP6QTSFf9/QF2f4otOJ
	 AELNfP3SoCMOX9jv9mD99DCRLuWwfwalvRbdIyDvmUK4VPCzOhuxTD3J3BCFWn3vQyN14
	 syERoQhFxNUGn5O34f8RJGwiQ4kruAqxh1QmuPPk2/4uE/7CMQPaAJQ0fHHhb+G1HAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rixv3Y5x6DEIItJ2NkL8kKJrTv4zraD+ZduXZ4/lWho=;
	b=EyQfJip4ZZa27/KXsUjIb9wE0Wxjx/rMCeOgkcthok7sIZjAxQ7ovZ/xr9xTv4FsEk6L
	 xcPTabbr8fvaUVmPgjh8SZkjJFJ2Ey6yvV331dF1++1a9PLBIVt9nIAmz3hXO1JxgFrtf
	 29C12LFpRgnPISP9PMcC04Uj6C63adfHxDBM5MLSNmNIAdzFfkYS26b6Djbn/SRewqpSp
	 Z8HsNWte55snFk7BvLPmSDAt2iCU64W3KIU2oMdS6xK0wjwFjbwkCBL5kaF91k7yZrZZE
	 k2isFDd8zIMSFHSg6FmcCavJXkI3rh6mbWDGoW4aNpQN0p56dMqRtjdgCGnjzvP1u6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qjYoqBaz;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06659606A683
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06659606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qjYoqBaz
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso45504f8f.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317020; x=1796921820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rixv3Y5x6DEIItJ2NkL8kKJrTv4zraD+ZduXZ4/lWho=;
        b=qjYoqBazVr/2rpJw6+GeBsV7Ytd2Ir/QSam0trRhWX7Lmqw4TjUX1adCaZuFBkbhkY
         jTJm1Lx4OhzviZifLknOL3pHtxm26OoAEjyTHmQSpMFm3mGRjbxAHK+jJYjkvUuLIsOP
         FWSagUwms6mDdri8iEcUShY5k0PwCt6Myv2f1aF/x6xq6Uj5AdZOlDDRTDVMQ2E2HsyF
         Ewi8BLeTqj3zitad0dcnCWJN4vo8N3BnjFpRIqOGgysP0xp2IxVHxfh75f5ZDqhpWQBr
         K0bhSRfZpVMq2Z9bSyKYI/CydKrzVLdqKcRlbOB5ITbtm4fRmzQGkRYnCZ2Y0N5MP5o8
         EDyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317020; x=1796921820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rixv3Y5x6DEIItJ2NkL8kKJrTv4zraD+ZduXZ4/lWho=;
        b=Q9qU9WTb7KeGcYmbpDDv6gqTk2iAWMMXVS8kWCoICL30JC3rw5Xoiq/YuanMS3Azlt
         Mrk8DELcGoKuexm3Bzej3E/lpDBNixUjxECXNwTysWH5w6x2ayQdOm6RCp+mYunNwCPm
         UT7DgnSBjkCI4FJL8IRU9XYI4Kqy3yD9FijwWmbOkhKYaBOZZw7T2APosjCjbu7ihbXn
         l/CEus+6hs8b+ZCoFP3WG7OOm0WTFfQibywugnc7LjQeoH8Tut0UQAl/9XnwqFURpElp
         t+eVFumwki7WVl175VsxSq2EKCwzvsVaL2MpcQdylieO5ga5sIciFS4GC/d3KhE0z+o4
         3SDQ==
X-Forwarded-Encrypted: i=1; AL+hErFz8yCvu219s2AyHjPYHCBdM4BDEziBWhJX8tN5MGsiM7/YjqpSvfSW/iiljuxLST1c/d1IJXXG5F4V@vger.kernel.org
X-Gm-Message-State: APuU4Z/dPnNtRVxV/UUv2M8QfL05J2iN1QQi0kjtLbeQnfphWW303q3k
	GmBDT18GgcVMZe+uiYDi3d4xYCiCUPnjfE73iQVa3+kN8OiXoikob9u+uDVMfWvEw7w=
X-Gm-Gg: AZFdTZfzjE47pSiy1SUF5QsIeFcKHqtVHCds2GbVEr8rdKp3EXt+qf89YpdM47eRdfL
	fFFcjuqhVdOgLZjeTe2AtDYMtETUxv7DMKTn6GYXxNomQQxNoP0QtkvqrhuS4k3KgiYF4SeZbi3
	BZwfsB+urHsfjZgx6qbd/4g4AG89DPLaDhgqbb7FtO2/6kMUXHIv32AqurT4lDzO0yBO3FdkfOV
	fnC9AIRmW0Epe2yDEbAop50l5pP9WsQ45UKN85yi6Vueh9cv6FAhF3UqkwzyLwt3iGTCVI4cvHA
	Vh0Otrb+hcat+wyIjHXm5vcq+ND89OUtkIIm19pHgE9vbMfsDKHQ6zYTW5+ktvtgKJShqQu+RgO
	ysPmES3f3SwxZjBxxkHhIZtd51yVTNfIs9lHrJQCHqCh5Xsvv12BuO1vQj8jaZWJq7HDc4EqP12
	MOd2hBNu/KBIizdflkJwphJ2cEJE9zTysAklhSmPsuGSP2pp3D8EVkwMDNHNIwCPVOGvFCNAjey
	3HSISIb9lV/Ag2D4zxEt2XH+wSrJXsSQDnPaUscaxk3wGCpnf4IJ4GGObUuMNG43pPjWGA9QlRi
	GvCZFjkmiBWDhPxi5FdH2RY99GKwikwVs3+PkdtNbIUyl3Z8RjEejYUI7qcBxdjtBSgMbB3PUNy
	84jtp8VIs1Rg=
X-Received: by 2002:a05:600c:1993:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bb88941bcemr833612665e9.33.1796317020559;
        Thu, 03 Dec 2026 08:57:00 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:57:00 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 4/4] iio: magnetometer: mmc5633: Add mount matrix support
Date: Thu,  3 Dec 2026 17:56:54 +0100
Message-ID: <20261203165654.54866-5-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mmc5633.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 08bebc8eb5f6..26c99db1a13a 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -95,6 +95,7 @@ struct mmc5633_data {
 	struct regmap *regmap;
 	struct i3c_device *i3cdev;
 	struct mutex mutex; /* protect to finish one whole measurement */
+	struct iio_mount_matrix orientation;
 };
 
 static int mmc5633_samp_freq[][2] = {
@@ -104,6 +105,20 @@ static int mmc5633_samp_freq[][2] = {
 	{ 6, 600000 },
 };
 
+static const struct iio_mount_matrix *
+mmc5633_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct mmc5633_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info mmc5633_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, mmc5633_get_mount_matrix),
+	{ }
+};
+
 #define MMC5633_CHANNEL(_axis) { \
 	.type = IIO_MAGN, \
 	.modified = 1, \
@@ -112,6 +127,7 @@ static int mmc5633_samp_freq[][2] = {
 	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW), \
 	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
 				    BIT(IIO_CHAN_INFO_SCALE), \
+	.ext_info = mmc5633_ext_info, \
 }
 
 static const struct iio_chan_spec mmc5633_channels[] = {
@@ -482,6 +498,10 @@ static int mmc5633_common_probe(struct regmap *regmap, char *name,
 	if (ret)
 		return ret;
 
+	ret = iio_read_mount_matrix(dev, &data->orientation);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read mount matrix\n");
+
 	ret = devm_regulator_get_enable(dev, "vdd");
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable VDD regulator\n");
-- 
2.45.2

