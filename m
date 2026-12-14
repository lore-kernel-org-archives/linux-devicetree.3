Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270752;
	b=Da0nusA9izUsuNq/ESbChdfnn59VAvirEsuCBpZUGB1os8CiaxR3gjwgIGRc/eBzGySY
	 +/gmUaHjS4YhO/fHPGUfLEE/o+ulDcAotkTC+r1bo/v90DFIsM5F3cdWaa8im/6R12Ngg
	 dhOum9cZO1ZGWn/NGh535ZaeqXvItb6w2cJsF0ladN4DJ4Zo5hWPqCYNuIEBUe7IMySzY
	 kPdiAZGZ5yM8GwjXT17X3L9fSbAUA3PPQFVheCN0pMTUpRHNRewTbuzEDN60et+jazPhg
	 19RhQl2hGNe1pNO7lugHiGugX3UWDWE3rTacfZd73v5wPYWQhri2nNH+ftY/T6xJLQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270752;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=I1HfUAK7SfpZ3HNFJm5a/3Prr59AiKjOUapO4xox6QM=;
	b=N70jbyzWLXD/MxzYXHtBYz481mJLMHN7zE3nYlpdatQIEClMNLXDSGL44aPp5Y0RYZ02
	 dITKsNY7aOEwTMGvqIdTwkg3/yGqXUsFt33+ATQ1lgtfigOWCc4ZGaFrgWDqFNZqxlgVi
	 ps4lymxGBvbUtM9GgEXIRowtZ1ITGHps3AnRYT6c9+HIB5aD0S44sjaQnAgZsyra1TEFb
	 R0tMhOjNcP/r7opRFiQXzy51G9i55TyuBmuPBnVDbpv+Zfc9QpyLFUwjhqeZc/3FzREmH
	 Zap+gxidIeRSKKTn5irUadx2ObZH0rz1s38/Iwf3cplT/me0W8442QiwoXxaWBLBmWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gw+TLmMm;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB9E606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gw+TLmMm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6F9EE1A1AA7;
	Mon, 14 Dec 2026 17:52:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3855460223;
	Mon, 14 Dec 2026 17:52:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3FCCA103C1ACA;
	Mon, 14 Dec 2026 18:52:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797270743; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=I1HfUAK7SfpZ3HNFJm5a/3Prr59AiKjOUapO4xox6QM=;
	b=gw+TLmMm9A6+CIl7tsZSBCOml2r7/L6U3PVQDQTnQLfF7O3h5yWYxbmX45kjFeI/lQ1+UC
	AhmYa0MBcOQJVEQbIiblT81cFFVgM95ETJWrcMX5a9ayMRUdwyhVW8qHsfpEfvDin2BO97
	xmsBGNJFCN2M6HS+1pCGFRHsg7IODPGjrQGxZ4EDMAMAfGQ5dM1UThHAlYh6F2ZL0cKF/e
	7RwhW59EjwPkoP/K2boJjlw7hS5BIwACiBcpleo7ECgLygHiC3ZH58k4zFaXOBPqREFnGt
	iTumiFVtSd0X2mSqYZ0Px/VmWWrvQQ6EwAkeXiVpi3U1svLLkU6XZLC5knLiJA==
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
Subject: Re: [PATCH v18 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI
 DSI to HDMI driver
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sunyun Yang <syyang@lontium.com>
In-Reply-To: <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
Date: Mon, 14 Dec 2026 18:52:12 +0100
Message-Id: <179727073298.265576.18304638759878635869.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > Hello,
> >
> > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > >
> > > The driver supports:
> > > - EDID read and mode filtering via custom MCU command protocol
> > > - HPD detection and interrupt handling
> > > - HDMI audio output via I2S
> > > - Firmware upgrade via sysfs
> > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > >
> > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >
> > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > new file mode 100644
> > > index 000000000000..8700933ba0f0
> > > --- /dev/null
> > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > @@ -0,0 +1,10 @@
> > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > > +Date:		July 2026
> > > +KernelVersion:	7.3
> >
> > This should be 7.5 now.
> Will be fixed in v19
> >
> > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > +Description:
> > > +		Read: Returns the current firmware version loaded on the
> > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > > +
> > > +		Write: Triggers a firmware upgrade of the chip using the
> > > +		firmware file loaded via the firmware loader.
> >
> > Other then debugging, what is the use case for triggering a firmware
> > upgrade? It seems to creates lots of complications in the code and exposes
> > and race conditions (see sashiko-reported issues). Maybe starting with a
> > simpler driver which loads only at probe time would help reviewing.
> >
> > In case that was discussed previously: sorry, I didn't find the discussion
> > after a quick look at the (many!) previous iterations, can you point me to
> > the exact thread?
> The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> firmware post-deployment (e.g. via a distro package shipping a new .bin file).

Sorry about the delay, but I'm still not sure about the use case.

Can't the probe function just get the firmware from /lib/firmware as usual
and send it to the device, at probe time, before the device starts being
used?

The distros do take care of upgrading the linux-firmware packages.

What am I missing here?

Luca

