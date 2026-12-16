Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438413;
	b=ejcJfIqq9nmMSfFQF0mxKMIayZKYS3Qzl4GtBFbIVx+0dl9VufcHwf2d3aodzEa1HxHP
	 Z2Jqwaq/Q+/kAkEKijAJz9NThZAls0H7n1G42TWlvWgC9RgUv+lqkb3F7ObUFtDCcrMfd
	 5p6Au/nCKIVBOH/DW4pHHlAcAjEoWyukmYJqnypKd1KLm+0DS0km05RiFb5uTU8Kcfgtl
	 gfJrY99ZtC24IOPlDjHVUWBZpb/ajNDvJK9c99yW2s9xyIai7beo+9K9Dzc4a0UkeoTrI
	 Djj/JutX+m3MDVPlbkbQzDeW5sGNHyDBlT2vEja+Oy+ThBowbDnUwc767zd6ljY1qMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438413;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=a9fAMQxEBap89wXIClGmXiNO4afUYamgfT7ciLBrUU8=;
	b=b9Y3l95Cc1b373k6r0aCZwBUOPBtcGqRwQLNlYDC3JcDF86Q5Y3/Wpwdi7bs1Nb5SKhp
	 xPT92tNtBt8iqAaGhhoRSyPCCusf+Hf2rak7AYPcMg2K/vHhKDjlXAzubSvNgfyCnHpi3
	 lKK7ggpzbpKLCDEPhVHtaz6GyNnCQOxWnP1nlkjFSIrthY1+PMWm37DVA0HmnHnur+daf
	 4waQ9layPtnD1YAL4iuqbtpGKNZ6y5vfaUo4QNe5OmWo7NJgm04YmCssL8pQBJzzTLOXG
	 f/oq+JJ8kpllPuhPgo8D77iULhbuha5WWOXDq8UU1CfPKY8gcum5jbBdmbmbkKOE5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iwjMNCnl;
	arc=none smtp.remote-ip=91.218.175.30
Received: from mta0.migadu.com (out-30.mta0.migadu.com [91.218.175.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4280A606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4280A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iwjMNCnl
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bTs7ZzBFWxQOYD7WZl32anShzukhit69R64+ZzSbs+U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797438410; v=1; x=1798043210;
 b=iwjMNCnloSnjtEay+BqdsNyXp4VWSlIh3jM58EpAjaIljNB7UDuUQGKRCZK8/CX0p0I2lPpT
 TWP/kaA4Xu73yoTQm2Vl5YhgcOaZh5HM5BWGNxh42mCrHXIc1kyWUGGaKigiQ/45xI1gLHheDK8
 A1SHd/m3JYunb21sY/AwgE0A=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2ed36a82ae5edfc0;
	Wed, 16 Dec 2026 16:26:50 +0000
X-Mizu-Trace-ID: 2ed36a82ae5edfc0
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 00:26:40 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Stefan Wahren <wahrenst@gmx.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261217001506.fa77@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
 <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>

Hi Guenter, Stefan,

On Mon, Dec 14, 2026 at 03:20:50PM -0800, Guenter Roeck wrote:
[...]
> > > > > > > +Description
> > > > > > > +-----------
> > > > > > > +
> > > > > > > +The RP1 I/O controller contains a successive-approximation ADC with 12-bit
> > > > > > > +resolution (ENOB 9.5 bits) at 500 kSPS. It has four external inputs and an
> > > > > > > +internal temperature sensor. Each reading starts a single conversion, scaled
> > > > > > > +by the voltage of the vref supply.
> > > > > > > +
> > > > > > > +Sysfs entries
> > > > > > > +-------------
> > > > > > > +
> > > > > > > +======================= ======================================================
> > > > > > > +in[0-3]_input        Voltage of ADC input ain0 to ain3 in millivolts
> > > > > > > +in[0-3]_label        "ain0" to "ain3"
> > > > > > It would be nice to document somewhere if and to which signal ain0 ... 3 is
> > > > > > connected on a Raspberry Pi 5.
> > > > > Well, i couldn't find this in any public document. On my rpi5, ain0 and
> > > > > ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3 drift
> > > > > as if they were not connected.
> > > > > 
> > > > > Phil, or other rpi folks, do you know what ain0 and ain1 are connected
> > > > > to? If that can be shared, i will add it to doc, thanks.
> > > > please slow down before sending a new series, I don't think the new series has a chance to hit v7.5. We should give them a realistic amount of time to answer.

Sorry for sending v3 so soon. No rush for v7.5, I just had time to work
on it. I'll wait for Phil's answer on ain0-ain3 before sending v4.

> > > > 
> > > > Since ain2 and ain3 are not connected, I think this driver should be an IIO ADC driver and we should map the really wired channels in the board device tree:
> > > > 
> > > >      iio-hwmon {
> > > >          compatible = "iio-hwmon";
> > > >          io-channels = <&rp1_adc 0>, ...
> > > >      };
> > > > 
> > > > AFAIU a hwmon driver should know about the function of its channels. This doesn't seem to be the case here. This also refers to this older discussion [1].
> > > > 
> > > 
> > > Does it ? Why ? Many hwmon drivers are chip drivers, and the driver
> > > has no clue what its sensor pins are connected to. The question is
> > > if a chip is typically used for hardware monitoring, not what
> > > specifically it is connected to.
> > > 
> > > There may be reasons for making this an iio driver if it is known
> > > that the ADC inputs are (or may be) not associated with hardware
> > > monitoring, but your argument, without context, is just bogus, sorry.
> > Okay, I'm sorry for the confusion; I misunderstood. From my understanding the chip is used for hardware monitoring and the 4 analog channels are not general purpose.
> > 
> > But shouldn't the driver avoid exposing unconnected ADC channels?
> > 
> > I'm not aware, how to achieve this without io-channels.
> > 
> 
> I hwmon drivers it is usually done with per-channel sub-nodes which
> would be disabled or not provided in devicetree if a channel is disabled
> (and could provide a label if the use is known for a given hardware).


If some of ain0-ain3 are not connected on the RPi 5, v4 can add channel@0
to channel@3 sub-nodes with reg and label, like ti,tmp421.yaml, and the
rpi-5 dts can disable the unconnected ones. Would that work for both of you?

Thanks.

> 
> Either case, if you prefer drivers to be implemented as iio drivers and
> not as hardware monitoring drivers, I'd suggest to feed the driver/patch
> into a recent AI model and ask it to provide a list of reasons why this
> driver (or any driver, really) should be implemented as IIO driver.
> I played with it, just for fun, and found that it is really powerful. It
> it will (very likely) provide you with a list of strong sounding arguments.

-- 
Cheers,
Cheng-Yang
