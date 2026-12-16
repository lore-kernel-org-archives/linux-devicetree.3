Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438660;
	b=M6AfO8ibwJeIPAx8LeG/qIuuImpvGpk4Hi7W8oQaTBprifrv5xlJA8PefXbsjTUdses+
	 9TUbyT7Eq1KN0aHLePodIl6O8vuznRnBC6YpyV9h+Jn8S8gI09CerSwlL/1Cm/OF/UyX9
	 pEJJWcLxc0CkEf7vYji5f3NNBSxiICp4Z6ow70nvvJp+jmwoJwpSWKUAvdqvjDit6uYfL
	 2odpXCpskjvKi9pzv70MNrIB5XSvhK/duIK2s2rv9XeWi22TB2P3Rlw8AZhzCYdVxnAm4
	 63gzEgU04PzPjegfBvoCXpkf74dXB+5fZyp/IKShYik3TJJwuDPMU1Bq9PMdTYtlzlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cGf1eD1lODSpbSgJEEY6nx/13Rql3tG3fQl4lvgy3kA=;
	b=S7sUHD+e+b8LhXP3e4fCJDd9BVhERitAlW/V3UsNl66SzDv995bxMuWj9mqir6fd0B/F
	 T0Dr+a+JhEbzxv+0iZDNl6zv3tRZ9yzt6FbdhW1lmv2QPiu4+pMj/YKXIL73kR+6eiwq7
	 mRm5n1v4qj5xV4tVB0FjGvHyjix4jeiE+AJM1h4FUHLlvA+qfWoFwkCGZ/APXjjXG3q5a
	 Y1HleqbuhoWOxxzMVSaV8PK5QyvaIfktZ39QKPqBX45SIwyMYwLNl2GnvWoigu5WTg8ij
	 B7lZeYo0VSA5d9xj55iWUfePkepevN0SlBGdqh/oS1MJvIHLLGcQCXj/kcJrtNAmnjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VBqUs76H;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7C8606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB7C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VBqUs76H
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1165805f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797438658; x=1798043458; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cGf1eD1lODSpbSgJEEY6nx/13Rql3tG3fQl4lvgy3kA=;
        b=VBqUs76HpIKQ4Engpe0q0YKqu8sPTCUsnUeZ0BM7U9l/VuMKkFhyQK9HqE4jyE6Mbw
         z4XDFhPZnO3Z+tqsB/TLuOLOjP3alVJeblAm5+U4e8hj5/uBkzVlHUV5XdwEtm7Ps7ch
         p9f4Ld8nCa3CwYGiL6d6bjHHIlyn4ax4mEHuScfmS0U/LFDMTlp1rnVa2ZBdZlnk0Hxz
         /1i7X8ylP0LcQ3gxVaSkNQ5hAl1SukRsLuwvW8rTCwo1b5PsmonuU5wYVhjLdMSXEyJf
         SsmK7drYbxvTHz+0IUe4uRO8jX4JT9gD3s/3VDYKrlG9AKM7HxqnsOMTDgMMu59wNcDe
         MCbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438658; x=1798043458;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGf1eD1lODSpbSgJEEY6nx/13Rql3tG3fQl4lvgy3kA=;
        b=2zRJm0YE4bcwaKkUiYHuivKQpRYnDbpB0OnOQQ2wAyvrcjkkpgV51Fh1KdhyveKQWb
         qfrYo7E1b2EXwBBbMk9SlB68FRuqYqhxT3jE03bs7MUD9PstfOxwiIjBbE4oNEQTwtHf
         T21kDlSLN/MyYVoNKkxFk2RoXL4O6JDLfaiPNnFW9VybO+d4bUDV+xEPaPanBpYOvlAz
         XXIOf8+ti6E5PvobK6I15inFSyUJxJMdg/ZZRMnMKdVmqT+K+sd0hawwSN3nb7limK5Y
         QvJMoTWX8grluqPVXn+H2SfOFrYmzB7/7DUDs8gC3d31NP0dWh9rZuxEQ2bfOlx3RVEy
         HHEg==
X-Forwarded-Encrypted: i=1; AL+hErFTtPc+RYK8/odZAjD0wriqh6zGozFnt6tXiAFlkO3K03tDpAfmnAyk4LVpgYCUWa+bcIlyIq8DvBiw@vger.kernel.org
X-Gm-Message-State: AB4q+uFVzvAll2bf0Itz7x4j8yeKVgealpT/wu405KFu7ZIMMtn5okA1
	wLo0yR1R56s1gOdqDEqjH0s7i3gzVv4Kjog77Vf0/KPPlViEzWit2i5hrJOntDn0Z6A=
X-Gm-Gg: AZFdTZcbUUiUs3VnHpL88fRLHPZX32trHOJej3PxaQeo8JSJuviVLqfgdxiRkiB76Lx
	lmwwi+U/ZwhUBQYl+2kNNdgOq0+bHdGXPYoXrq+FeZFEpRkaslw1jrkJqstL5zXD8bp5Dpnx42v
	DQ/ktMtVgQyu6sQCdpFUPkXmJxI73we5ygJ2XzJnhj5beRJuQ3C9nii8hNGYznXg68v2qZckiZA
	MlGhdQ9LbWhtwDK/6/R2s0OKnbUuBd6v5XCejKdninAQJYeimX0aOqVhFMpi1Mw5649JeCZD9pq
	HQ9IfhepdpwewzmMA2QGbtUdbDNAhhO/OeTumqbrIeseqfRBs2cz8OgyiXYGZ7wAbojLXto+GLH
	PX1ZWv5fxqfDPVi/V1Dij+FRSoPYeVvVG9Z8H+SBXJiBeUwFfiaiwTyVM8KLlAyJ5fJye+Ti9sr
	9Hp7bPf/vsAxs+QbUSkaoB5gksxAiRYx++PrH3cPh8oEGDxfhojZCLQiVAFUiulXkYR4DgZ2bNo
	UXDpJS1ih9MOs/+xO+n5m3r9ryw7gwEOqK+ahNrmQXWcO8DDqetbGOwNqZHA+eCEPiFTBtkofrE
	lXPuTgCEcTnOOPblgPJ2jZ/hIeXqaPfK2psf2j7HsM02ubIB4w==
X-Received: by 2002:a05:6000:4211:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4ea5de0967dmr6275122f8f.47.1797438658208;
        Wed, 16 Dec 2026 08:30:58 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm8009802f8f.29.2026.12.16.08.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:30:57 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 17:35:03 +0100
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 04/28] dmaengine: bcm2835: Add NO_WAIT_RESP,
 DMA_WIDE_SOURCE and DMA_WIDE_DEST flag
Message-ID: <ayK9t9H5s7O3nAnu@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
 <axChhqXuweWTVyNN@SMW015318>
 <axliy_W_3n4D_MB-@apocalypse>
 <axlqLPbuTvcK6c_t@apocalypse>
 <axxxP6H1wmOuK6mN@SMW015318>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axxxP6H1wmOuK6mN@SMW015318>

Hi Frank,

On 15:55 Fri 11 Dec     , Frank Li wrote:
> On Wed, Dec 09, 2026 at 03:48:12PM +0100, Andrea della Porta wrote:
> > Hi again,
> >
> > On 15:16 Wed 09 Dec     , Andrea della Porta wrote:
> > > Hi Frank,
> > >
> > > On 16:53 Wed 02 Dec     , Frank Li wrote:
> > > > On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> > > > > From: Phil Elwell <phil@raspberrypi.com>
> > > > >
> > > > > Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> > > > > request that the WAIT_RESP bit is not set.
> > > > >
> > > > > Use bits 24 and 25 of the dreq value to request that wide source reads
> > > > > or wide dest writes are required.
> > > > >
> > > > > These bits are only interpreted by the driver, which translates them
> > > > > into the corresponding bits of the TI register (or of the info field of
> > > > > the control blocks): they are never written to the hardware as they
> > > > > are.
> > > > >
> > > > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > > > Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> > > > > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > > > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > > > ---
> > > > >  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
> > > > >  1 file changed, 18 insertions(+), 4 deletions(-)
> > > > >
> > > > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > > > index 5a9854a3c08e..7bd1fbb2c36d 100644
> > > > > --- a/drivers/dma/bcm2835-dma.c
> > > > > +++ b/drivers/dma/bcm2835-dma.c
> > > > > @@ -154,6 +154,18 @@ struct bcm2835_desc {
> > > > >  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> > > > >  				      BCM2835_DMA_FLAG_DIS_DEBUG))
> > > > >
> > > > > +/*
> > > > > + * Flags of the DMA specifier to be translated into TI register bits. They
> > > > > + * are never written to the TI register as they are, as they occupy bits
> > > > > + * which are either reserved or have a different meaning there.
> > > > > + */
> > > > > +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> > > > > +		      0 : BCM2835_DMA_WAIT_RESP)
> > > > > +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> > > > > +			BCM2835_DMA_S_WIDTH : 0)
> > > > > +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > > > > +		      BCM2835_DMA_D_WIDTH : 0)
> > > > > +
> > > > >  /* debug register bits */
> > > > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > > > >  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> > > > > @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > > > >  {
> > > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > > >  	struct bcm2835_desc *d;
> > > > > -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> > > > > -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> > > > > +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > > +	u32 extra = BCM2835_DMA_INT_EN;
> > > >
> > > > why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?
> > >
> > > You're right, there's no point in moving WAIT_RESP in info. Even though
> > > it should only result in a performance issue (waiting for the response
> > > on all frames instead of only on the last one), there's no point in doing
> > > that.
> >
> > ... or so I thought. Checking downstream though, I've found that
> > there is one specific commit that fixes exactly this (moving the WAIT_RESP
> > flag from extra to info), for no spcified reason.
> > I guess that not waiting for the response from every frame on a multi
> > frames mem2mem transaction could led to instability (or maybe saturation)
> > on the bus. After all, waiting for the response is already done in slave_sg
> > and cyclica as well.
> >
> > This fix is needed though, maybe it's better to split this patch into a
> > separate one dealing with only this bug.
> 
> Yes, don't mix change, otherwise we don't know the reason why need such
> change.

Ack, I'll split into two patches in the next release, thanks!

Andrea

> 
> Frank
