Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439105;
	b=QqvDAkBXYGHQS2s9DJakpDTRh1DlmjMVMWyLUR5UztHSFRCQRzRyfGp8NQUrRKkq8vOy
	 8CT8Z2XGY2kd6fZQWGcnUqF8Hu5uZ/FaPBwkzghvbZ9bR391rKsnceYP1IyEZnBlnsKZD
	 NSK2qqXUl3qBzc3VTGZwvZW5w2RwBbXIBnKeZtpc/xiRKoaRRa6HEyWgJs0u3Q31DVYEt
	 Lw14kX4YLG6n5VEPSaqZLHDxLUUqCgr31288S6Mld6R+bIj3oxx6wM8vj/YD3Vgd55rHK
	 8WPLw6F1ahJX7Vje5VtHLv8BjNR4bbz1AHZTysEXkCTQu4vXch/7AlVoTmMG5On5+JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WopnT5UUEsxIQV3zyBcgWUVJ3eOuofQ1YLKINyOLtzs=;
	b=JARL57VfexO9lzPpCqR5SPlUm/n2/st22WGoyjUdmKxH7yJgLjXYoH1z+eb0jJ8sBVLT
	 5Kx9ejgZV4+j6xsgsQ+NmZGlaOspsWirJuU+P649d1J45sBdfXKITL/fngfPtAGS1qS90
	 quGHYlAC0Gi2BtsuJZkZ47JeXY6OZ/p58PqrhXLfnHvdUCQTQyZE00kMf1GWpcKj2X3BJ
	 MWwFDHGLFrHO/amnqf0LFif2dRfvDdVjysAsCW3zd/i5ivBjk30Y+G2WfsQrA/OKVONOb
	 pPiwWPtXG68tfOlOQXUxI1nWvQSLBHPDBIXx66o/+eiDP/GJj1+w83LgoDHRrL5gvZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TJhLMll1;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6906606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6906606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TJhLMll1
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd999df950so565945e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797439103; x=1798043903; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WopnT5UUEsxIQV3zyBcgWUVJ3eOuofQ1YLKINyOLtzs=;
        b=TJhLMll1t8HiyD9TMNPtBErGnmUyBXAFETtDuJ3Qj80iTrM9/rXpZIQ7P9+5Qi1bg7
         GKCzh5SKGk3VLRcYW0z04g6ojC+594autBS0s444VVuZ+wLa259O8esL5dLpdXo4ABiD
         88RObyicVv1eHDdW1AYi7P3GAsw2VwcN/cB1yUtCiTwhbmoBC6rMPQRwJ8ZwPqIAiRPA
         SZoavlE8N3S9dkDWzoLHr3EUUF+5CZWi1qqSvFn7rodteAKU756p929zDsvtdk9SiT98
         p3Te+2Xt7L/wlIIzdT8KxYN9TKOLvQoxz32kWbVpaReZX6BRVZZYf6oKFJajtiLcb9xK
         ORHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439103; x=1798043903;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WopnT5UUEsxIQV3zyBcgWUVJ3eOuofQ1YLKINyOLtzs=;
        b=FddO4JFx53a1nZ3notyp9Qg4t2isJEVmthS3RkRLqhltprIlAdOepyoL2qTdLcto8N
         fTrhtUJkmFrpW+HOrc46cbd6+HPzM+nO37A6D1tYlRVUAnae8OhlAURRtOderSQwWtyu
         bxK9RRA45JBw/1bBcV/rsDn/h9RoQHffpPV9PySMo6aknNbu4+x1WL2PKMn9odlzQBU+
         Y/SYer3oI/ahMjBK17M0Gn1OAvmYcQe2W8zYIkj8NqyrhQe7TwG88RfDoK+9lV4LvH8X
         nqtYQNAQAMD8B3h/REQcZp449faD8g7pq9UMYZQZSvdP8SxDqcq/vIH9pfhU9hriSlkF
         0tHw==
X-Forwarded-Encrypted: i=1; AL+hErEzBWR1MnneMlZgtuPAfhUmzOkXcVt7DHaFeLjh8TQnK8XBsjjP9RngV2EyUU60vi0esIYIRPaRQ9OP@vger.kernel.org
X-Gm-Message-State: AB4q+uGpRsAsKpeJdOQJeozILk/whPxxaUecjqdWZ/u22ekxDJW/vVcn
	QiZOzSb++3quxw99KSUKDCYNOzQ8bPzUZXzSvU9ZJSDWTNPH/kI4FENahVXJYxRRi6o=
X-Gm-Gg: AZFdTZfVhkjrn+FR+tyRIYto/6NgmnwUT3NRHy9wTkFtbkmgAj3rBSgIPBLCmrDgSQ+
	ezM3ZdPcxNnWyOPV+MToiJik2olxkwSm4BE7POJV/hY8SWuJkaQFTiralCqLRXxzGOtdoET5vZU
	kkUAFdkHteLTRCk9mOnyuxtGPWMbdP8zbpuhZn+EeRtyeHdSsdosoVGxceCIsfokCkZXx4J2YVA
	gKdAkqd7t/e0B01ZjoRErij/Gf2nza0Xld+1kqldkMukl1JlRTS0Cc0C6E3nAm3gvCZq4PEEtLB
	XCk3bAPNzlS6yNPQe3hTdAU3zxhDqPxC8m9oUmuNp+5L9cLpvd41AJYEwquGbLVIBMZxPqkf92m
	stH5/7FU6hxjW0Ha4zkSpHkJPmZVKmPmEMSNxcqUIas4VuqkNhXWYE1WZhgAQYXzIiKjovssvgI
	hndHkfHHJiMY2Q3L2HE7P22aUvUAqsAGE1VIQvfga94DcYM7JalSA9Xfs3gJ7LZv39cbCOO8VxY
	WVQxUx3zN/y0rSEpscdWw2v8z13HNJ1IHNkkEwlFEYazNfTkz9ecZ7EB7MtalNhWDytXgntYmrr
	YwIHnlF/ZqNctzovxW9L1lHyV1ldQ59o4vXqjgPb8QMHt4+w8Q==
X-Received: by 2002:a05:600c:a10d:b0:4bd:9759:e2d with SMTP id 5b1f17b1804b1-4bd9759104emr26525295e9.2.1797439103035;
        Wed, 16 Dec 2026 08:38:23 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928130efsm53522955e9.0.2026.12.16.08.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:38:22 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 17:42:28 +0100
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
Subject: Re: [PATCH v4 05/28] dmaengine: bcm2835: Support dma flags for
 multi-beat burst
Message-ID: <ayK_dMIvqaPo8fMX@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-6-andrea.porta@suse.com>
 <axCioYSJjW4EAXd8@SMW015318>
 <axqVdCya06yQCp6s@apocalypse>
 <axxwzJPaGfaXOhBM@SMW015318>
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
In-Reply-To: <axxwzJPaGfaXOhBM@SMW015318>

Hi Frank,

On 15:53 Fri 11 Dec     , Frank Li wrote:
> On Thu, Dec 10, 2026 at 01:05:08PM +0100, Andrea della Porta wrote:
> > Hi Frank,
> >
> > On 16:58 Wed 02 Dec     , Frank Li wrote:
> > > On Fri, Nov 27, 2026 at 01:21:55PM +0100, Andrea della Porta wrote:
> > > > From: Dom Cobley <popcornmix@gmail.com>
> > > >
> > > > Use bit 30 of the dreq value to enable multi-beat bursts on a channel.
> > > > This improves DMA performance and is required for HDMI audio.
> > > >
> > > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > > ---
> > > >  drivers/dma/bcm2835-dma.c | 12 ++++++++----
> > > >  1 file changed, 8 insertions(+), 4 deletions(-)
> > > >
> > > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > > index 7bd1fbb2c36d..d65a93be5fa1 100644
> > > > --- a/drivers/dma/bcm2835-dma.c
> > > > +++ b/drivers/dma/bcm2835-dma.c
> > > > @@ -165,6 +165,8 @@ struct bcm2835_desc {
> > > >  			BCM2835_DMA_S_WIDTH : 0)
> > > >  #define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > > >  		      BCM2835_DMA_D_WIDTH : 0)
> > > > +#define BURST_LENGTH(x) (((x) & BCM2835_DMA_FLAG_BURST) ? \
> > > > +			 BCM2835_DMA_BURST_LENGTH(3) : 0)
> > >
> > > look like burst length is 2bit, why only use at bit30 to controller it?
> >
> > Actually, the burst length is 4 bits. I agree this is a little ackish (just
> > like all the other flags added to the DREQ cell of the DMA node, as already
> > pointed out by Stefan), and we should change thisi to allow for all the possible
> > burst values.
> > Moreover, this is the right moment to do the changes, before freezing the DT
> > bindings which are ABI: those flags are documented there. Regarding this, it
> > would be great to have a feedback from a maintainer to this:
> > https://lore.kernel.org/all/axa_JW8F6yQPeZHX@apocalypse/ - should we move the
> > flags out of DREQ cell adding a new dma cell? And in case we want to add the
> > new cell, should we maintain the downstream encoding as a (undocumented) fallback?
> 
> New cell look better.

Ack.

> 
> >
> > We should also ponder about the cons, and I'm not only referring to
> > compatibility with downstream, which is a desirable 'feature' from the
> > user perspective. Please see below.
> >
> > >
> > > why not use dma_slave_config to set burst length?
> >
> > We can easily implement the maxburst field passed via dma_slave_config, maybe
> > falling back to the proposed ackish beahaviour (if we decide compatibility
> > is important) in case maxburst is not set by the consumer.
> 
> I perfer use standard dma_slave_config()

Fine. I'll fix all the affected drivers then. For all changes, I'll assume
the kernel can't be used with downstream DT.

Regards,
Andrea

> 
> Frank
> 
> >
> > In that case though, we'll have to fix all the consumer drivers:
> >
> > - bcm2835-i2s.c: it sets maxburst=2 but DREQ threshold to 1, which is a bug
> >   to be fixed.
> > - spi-bcm2835.c: dma_slave_config is allocated on stack and maxburst field
> >   are not initialized, so the DMA controller will set arbitrary value for
> >   the burst, causing all sorts of havoc.
> > - vc4_hdmi.c: it also currently sets maxburst=2, we should adjust that value
> >   based on the SoC: 1 beat on BCM28* and 4 beats on BCM27*, presumably
> >   discriminating based on compatible.
> >
> >
> > I think all the aforementioned issue are quite easy to be fixed, please let
> > me know what your preferences are.
> >
> > Many thanks,
> > Andrea
> >
> > >
> > > Frank
> > >
> > > >
> > > >  /* debug register bits */
> > > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > > > @@ -630,7 +632,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > >  	struct bcm2835_desc *d;
> > > >  	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > > -		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > > > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> > > >  	u32 extra = BCM2835_DMA_INT_EN;
> > > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > > >  	size_t frames;
> > > > @@ -661,8 +664,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > >  	struct bcm2835_desc *d;
> > > >  	dma_addr_t src = 0, dst = 0;
> > > > -	u32 info = WAIT_RESP(c->dreq) |
> > > > -		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > > > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> > > >  	u32 extra = BCM2835_DMA_INT_EN;
> > > >  	size_t frames;
> > > >
> > > > @@ -714,7 +717,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > >  	struct bcm2835_desc *d;
> > > >  	dma_addr_t src, dst;
> > > > -	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > > > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> > > >  	u32 extra = 0;
> > > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > > >  	size_t frames;
> > > > --
> > > > 2.51.0
> > > >
