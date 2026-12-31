Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686939;
	b=igexHJYq4zhd9snJAzo+jBnB3yXDazsmBQr5Nt7nerID/lhEt6UQMBItCGml1gZDz639
	 mOW9F6f0MKbvOb2o7r2THV2JvdVIrd81HgZaPeN8v4yJt5GQ85uqTEkEiKQCD328pvaq9
	 CkqCkSWTagWvkkNbbHFgvgtz3CR8DemYzjJgU7b8UmhqOFRk5HVlfR+al+qd6jj7IBzTr
	 FFhjIkDjK2JfXwHcUq8yqcQuQjB8FENC+uiqLxN4FqKcBFkJGy8y5B9KdLKNzluwHVba7
	 KfR9DFKEXsnPdzA8r5mBuX0vARFN0r+a5gDBeODgTayTvtyR/x1lnzfZFhwDrvH5f8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mNXD9pK7C7o4AGeFh7zoWT9GdgXsHzRPwd4nscir374=;
	b=5KGqatBIlhJi2ourGz96t0Idic+EECUZKo3bBOu9QDiTGPAjwk94rVPlZ3QIquUmFwjP
	 YxH1XZDXbrBtss/9TFKY15x1Va8Y5RwAjBFIKZsrZvCarknbePVn4nYAScGo/x1kd6pIy
	 Ii/0yGZVZOFByJU1ppKDic9/xH0HsA9W9pn2vwYWCVUD8mKolK9GtEI4xdyzDK4ZvoReq
	 AR6UR9S7RpYdlSjPgxOr9ZOJOEu+V/3151DN3HsfCuUJIA7R7xYWOO3RF6t7ESULDe3EF
	 6ydW5Ui+zEnLu9viCONV7E1OIaP3KsgGHOhKI9pcxbbmPqbCXsPxnqDoKLm3n5SWh1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oalqQrUl;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEED5606A693
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEED5606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oalqQrUl
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f720af013eso50521675ad.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686938; x=1799291738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNXD9pK7C7o4AGeFh7zoWT9GdgXsHzRPwd4nscir374=;
        b=oalqQrUlV1we17KFYHANzrv5gLnwWWxskPY+D5NMxhI9/qVrigfKFXHFemhcwhBuuu
         2L4FNFgJ9Xk9h5bVRbkUneHljhlwaG81z3+igbZCuRwjcXpCwiy+FEtPTysf+OQNG9i9
         KMlBxq/+/Apt8wkyfkjhILANSV2JDM4m34TkGJwjniYt5tXTCQVTAT88gYBv8CH4WFrv
         lj2Iy54K48L7J8jePiYOV+hLh1KNMJC534vO0kK51nKSbbndgxmWsJyHZRoQbvVG9ZQV
         CrROXM/BtshIoPZF8jnE21yvBvheuy2IpXMx/ord9psW+d9pU6ISDkzYkuyPKgLPpZ4v
         YVwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686938; x=1799291738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNXD9pK7C7o4AGeFh7zoWT9GdgXsHzRPwd4nscir374=;
        b=Ldv54kn3kwHR/R5YnSGUCIfBlKAzvWX/f8ow1fni3y8+Xfb/Iul/6BcG9Yl+OhPznX
         swt9mFTFikYH46V3Q8gFF4BrhlzqMaXWfR48+MSi4lrdBxdyJ0nJDELfddfQWAC5MAOf
         uxfFwzo67avU7MpssX0G6dhL6DJnBQXXptUvK6LM/hBTC0/7CbAtuI8PuB+tkytOE3MF
         CBxhzbfK8LB1MfrQRgtJVAzBxaMalkuZ88pYHe+EKHWUMt9uWycQs0jZaKnJsRu5/ppg
         eZBkvCzNfCe7oplAzYEzK1Ud4D8iVp+UsvwPrs54rnxWZaqg1gKyiBNEJeC+5WnX1pxV
         lA3g==
X-Forwarded-Encrypted: i=1; AL+hErH5GyQ0tfG62EUg26CJTiAuETxL58/dRhoHbPQVpZ20Nw4GfzH80kfxM2Jg15jABc/4gVm1IChXrjSR@vger.kernel.org
X-Gm-Message-State: AB4q+uG/mGHgYGTEjunfLlh9oKYsU21MQyxpgFgtDoPTI3a5LOouTnMh
	r4TqlaQtqNd+kqCwhqdw6vnEfn+jUrr/kErcVnRG1Ex5vw7QynTBE8HJ
X-Gm-Gg: AZFdTZcfc25lkGGd6vgNUZqYxo+IcvwDDeO0Fj2tg9Em9CDgQJ1Cr7qRssyazJ+heLH
	AOKu05r8bXYhNWKjNQ7/nRk8mq9fenmfc4OjD2wyY+WRwbGHsgCsq3ei/N8JuJoEA5a5KICH8QZ
	rH+4VhildG9SPttytfx0p7nBg0tFSvvm7TyAuPBZUyMfk9RH9TwwTRdkG7x2/t0a+pZkejZOTXV
	NUGhHyDxYBvIIfjRD43OhRAZimcp1yt/d6e7mWPmwrSYENOXWIaLUKnE71byGLtF52YlRkbkMTD
	rhLFKQNzCSIYLc0ZsnpZhjBEkrBF6sFkSZsk76ccRw2SdnduXvufhcFBpjLC9uu0kUPljpyIq2Y
	fhT/y6M5kd6vMHJU3WzwsWkJARHqzA67M1UFN1sCPP97aINs10Coe+nGzYzwlUwpqaLRmY3Hkwl
	bbyPnRRrez8CYzDGgyYqf1B1oFoAsTeRZaMq7l4De0Z7P1MzgLy5+nk+rmD4Xm9ME4xbKcTuZl5
	rDMSTgeDYpsejDQWSO5molvySFClg4vn13xFqDMvBad0i9wDxl3S3ayMsft63khopnMFV9oKAG4
	aPXGDNMDHWZwHw0G4cQ+qJz9ocn9OtA/H3Xn31egxdH82wir9U8P9xWFciNOkv0Fsr+5IE/yz0U
	FV2mBg8KQGhD1BH1Kh87+LTzT1+3/ptX7QWwfvFSbRcA6iyNMSnKeuX+43jHNgfxZB2RAdSTIqu
	k=
X-Received: by 2002:a17:902:e545:b0:2f7:4a19:f48e with SMTP id d9443c01a7336-2f77215fcd0mr218896835ad.56.1798686938125;
        Wed, 30 Dec 2026 19:15:38 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:37 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 2/3] iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
Date: Thu, 31 Dec 2026 12:14:55 +0900
Message-ID: <20261231031457.56-3-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231031457.56-1-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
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

Input 4 on the TWL6032 is calibrated for voltage measurements but
is exposed only as a raw temperature channel. A current-sense
shunt cannot derive a current from that raw code alone.

Append a processed voltage channel for the same physical input.
Use the existing conversion and calibration path and leave all
earlier IIO channel indices intact.

Count logical IIO channels separately from physical calibration
entries. The voltage channel reuses the calibration for input 4.

Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 drivers/iio/adc/twl6030-gpadc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index 59f064c4b..86aa83c16 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -104,7 +104,8 @@ struct twl6030_gpadc_data;
 
 /**
  * struct twl6030_gpadc_platform_data - platform specific data
- * @nchannels:		number of GPADC channels
+ * @nchannels:		number of physical channels in the calibration table
+ * @num_iio_channels:	number of channels exposed to IIO consumers
  * @iio_channels:	iio channels
  * @ideal:		pointer to calibration parameters
  * @start_conversion:	pointer to ADC start conversion function
@@ -114,6 +115,7 @@ struct twl6030_gpadc_data;
  */
 struct twl6030_gpadc_platform_data {
 	const int nchannels;
+	unsigned int num_iio_channels;
 	const struct iio_chan_spec *iio_channels;
 	const struct twl6030_ideal_code *ideal;
 	int (*start_conversion)(int channel);
@@ -841,6 +843,7 @@ static const struct iio_chan_spec twl6032_gpadc_iio_channels[] = {
 	TWL6030_GPADC_CHAN(14, IIO_VOLTAGE, IIO_CHAN_INFO_PROCESSED),
 	TWL6030_GPADC_CHAN(17, IIO_VOLTAGE, IIO_CHAN_INFO_RAW),
 	TWL6030_GPADC_CHAN(18, IIO_VOLTAGE, IIO_CHAN_INFO_PROCESSED),
+	[15] = TWL6030_GPADC_CHAN(4, IIO_VOLTAGE, IIO_CHAN_INFO_PROCESSED),
 };
 
 static const struct iio_info twl6030_gpadc_iio_info = {
@@ -849,6 +852,7 @@ static const struct iio_info twl6030_gpadc_iio_info = {
 
 static const struct twl6030_gpadc_platform_data twl6030_pdata = {
 	.iio_channels = twl6030_gpadc_iio_channels,
+	.num_iio_channels = ARRAY_SIZE(twl6030_gpadc_iio_channels),
 	.nchannels = TWL6030_GPADC_USED_CHANNELS,
 	.ideal = twl6030_ideal,
 	.start_conversion = twl6030_start_conversion,
@@ -858,6 +862,7 @@ static const struct twl6030_gpadc_platform_data twl6030_pdata = {
 
 static const struct twl6030_gpadc_platform_data twl6032_pdata = {
 	.iio_channels = twl6032_gpadc_iio_channels,
+	.num_iio_channels = ARRAY_SIZE(twl6032_gpadc_iio_channels),
 	.nchannels = TWL6032_GPADC_USED_CHANNELS,
 	.ideal = twl6032_ideal,
 	.start_conversion = twl6032_start_conversion,
@@ -961,7 +966,7 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 	indio_dev->info = &twl6030_gpadc_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = pdata->iio_channels;
-	indio_dev->num_channels = pdata->nchannels;
+	indio_dev->num_channels = pdata->num_iio_channels;
 
 	return devm_iio_device_register(dev, indio_dev);
 }
