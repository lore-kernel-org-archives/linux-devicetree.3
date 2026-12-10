Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922569;
	b=VeqbvtE4mHkAD8jQNFfd2cWwlkIa997fagwQomUxuCv6xxAxVfCU6j/0gFqDy5UnBu7q
	 60Ju34U6cRZfIUbq2XjqSzz2usmC9qJbcWYd0LGgcJV1k+Z2ae2FthAk2Fd18WKuQFTci
	 PNJoUV9ud9h5MPwIBfYz/1S+VeiDrkBLOX5rZYbltx/1fxAOkjtHdP4a5mprEKYjvpvIJ
	 MOqHjRHjuYj3EYWwZbsRWPBf4PNFhEV9P5OYEJGiRWroyZeZue8XJn02i5DMqDNrMK/tB
	 DnamiKjiUTd2MCbdEkMyDytYA0IHuFUMe5tgIPbWlzFpfCEDze2le0mtb+IjD4XjbBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HKO5fArd3KDf9p28kKBl+THaSpDK1psZzw4Df5kb0ec=;
	b=UXxwK8VUVuquaJVLqTg7detV+wSxOVi0Tt0UaCKsTrjliuw83taql4nGRFxyZJYcqWEH
	 qXTA7sfqFlTgEQbjhlduQCbimPa75pTYsFPKGbbjO8VPb2h5+w/39cUp4MI2ILAboHNYx
	 b9B5teIVYTVLkJBmDwWnhF0H0mpd0dcyWcuzqOhS3YMDcNURTslYgI03UH2h8C8zeJ9pm
	 BIa1AVlsHa1l1zBIb+vnOfm0EO6i78+xRPE9drk54umNMk6AiD9pCD7PP0EWlFunZearc
	 0oc0F8gylXL++We+yAANtO34MiJLYWzFQoyTwVCK+MjidCo/bQszVvyVKTCGT3nkSyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MCQJcx+A;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B22606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MCQJcx+A
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc20334795so378625e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922567; x=1797527367; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HKO5fArd3KDf9p28kKBl+THaSpDK1psZzw4Df5kb0ec=;
        b=MCQJcx+A3Rm+FRQtuDCofplpJTcxvWy2PI6Nd/yN/K8B5gOUwFNicqmg61IqkMTedx
         S15f+EBFAOsjfc6nPNP1qJr4qc+/jJMHwPYKdZtFv90vVJ+HJsnj3dpr4g8Evt1ReMoH
         R86C8wX1E3ex2fIuH3295hgk7q5V4fP69nuOkckpT7SsXCbTfcz1ASYm/Lpczw/+k63M
         O2rRtuQRpPLYgRXCvWiH8vXyjh0dB121O2wPsbXTO682GL+JUg5KKzyWWxyRoxrimAqG
         zHXe7gtAr2MZGz/v9PPi/52W1lGd547qUOnKwwFCwoGxBKrMFoxlWgq0Hxow/R3H8RyW
         7mXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922567; x=1797527367;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKO5fArd3KDf9p28kKBl+THaSpDK1psZzw4Df5kb0ec=;
        b=Ty/eFJUQCNIcUUyolTG7M02ORUYctCm6EBlpNLXgXeHtPjfGrcKi2nWmSaKeqE5tpL
         +fe82p2AO05+U0vFD72+elHckGdZkkCqagTGWOyk0GPFH91Q4VKd/OQszMdtKMxggw1C
         rnVtLFtBNkJJVOVTDWz9GEL+lpyAhMXJfH5uG1I21UP6tOZw169Z0EM7hSkjD6tjXPWb
         c7qwJ30h9U3DsYavGo1qFwzfyj7tY8eu00+T73Prw0SjdE/G3AFMvOOE19lT6QXc9M/k
         2+/WkOu8tCJycw0UUoO/mKIolyXefG/ROw6s8Yp15IscVP/y7nWJKdlFCDeEJMIA+w6X
         IAsw==
X-Forwarded-Encrypted: i=1; AL+hErGqVJGlOB/E1Ydu9vPNxKqpyJEKlb9ZJBNZ2T8ue9UB5AZ26HcB6UKhH49iN4E8a+usL2ZMbVYUe3rF@vger.kernel.org
X-Gm-Message-State: APuU4Z+1wY2Ndx+QbKd4Hn+xFWul7zai8mWGtupaboHlKYEBlUHXA23t
	mep/IuygHV4yvDBWT9ZSmGw9cayVOLiihjmFngSE9y5QGkam4lWistHjd2AABUt+J9o=
X-Gm-Gg: AZFdTZfd41twnjmaGSr1BYu6Re6H5NpyST0nfFxE4++DkFsqLotajeXXoSRwS/zVPlh
	BHtsbHguz/OoJmSaQfLQmEfyk5nDoajN5T4KZp418Y7AY+3CODpPJXd69nwIpxmi503pW/Sgqdq
	5z6zmyMIorgvvNHfngZjLp8/rHH4PlUfXIvpvHCltJNYTxAbO58HUDudxOIyOHF9h4aRdX8aVIa
	bz9bCpld95OTw4P2DhN1yeXJJpZByykCdulyqNddk51eQWMPDSj4SPAnh4EfvGraORmm5bNIbaA
	n3F6Y+7fLqJW1RUuoqYwilUn5cN/3TEP0UC7W5imJCOf087X6zCRT1Ms65FhjHnFTHyqYLMRvh6
	HWly39FIrkkAEPn33GDLmMN+gpHECc//X5Oum6Xfb+nEZTg1mrEqH/yc2dfl7G2mfSIhFeL0GhW
	jbmEqdBhr94NP/NaIQgUID9muYr3cn4dxWaDX8qoQ3KLr5q0BGtCKkWPEjxvgiLeP4VxkFj6BmC
	NVA4jIFf1/RtYvnxxHakRLXZ5AQVl0P76Hik+WYJC2jcg3DYVt0+01rlNSw6/tYK2wtoTeuZ2NB
	KeFyk6nMo9/ScIiZXhCfKhhJI5eZ
X-Received: by 2002:a05:600c:698c:b0:4bb:ef0d:80ea with SMTP id 5b1f17b1804b1-4bc0ed14adcmr118078085e9.8.1796922567348;
        Thu, 10 Dec 2026 09:09:27 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2704c668sm4281445e9.4.2026.12.10.09.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:09:26 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:13:29 +0100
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
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Subject: Re: [PATCH v4 15/28] spi: bcm2835: Pass the CPU physical address of
 the FIFO to the DMA engine
Message-ID: <axrduQnUtOfH5HYd@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-16-andrea.porta@suse.com>
 <axDnQnO-R2jQOxB6@SMW015318>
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
In-Reply-To: <axDnQnO-R2jQOxB6@SMW015318>

Hi Frank,

On 21:51 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:22:05PM +0100, Andrea della Porta wrote:
> > The addresses in struct dma_slave_config are CPU physical addresses, and
> > the DMA controller driver is responsible for translating them into its
> > own view of the bus. The driver instead reads the untranslated address
> > out of its reg property, which only happens to be what the BCM2835 DMA
> > controller expects because the DMA engine driver used the address
> > verbatim.
> >
> > Now that the DMA engine driver translates slave addresses itself, use the
> > CPU physical address of the register resource, which also gets rid of
> > the open coded parsing of the DT node.
> >
> > Also zero-initialize the slave configuration: the TX channel only sets
> > the destination address, while the DMA engine driver now maps every
> > address that is provided.
> >
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> 
> This is correct direction. Does it break bisect? SPI function before this
> commit?

Bisectability is preserved, patch 14 implements bcm2835_dma_legacy_bus_addr()
which will pass the bus address described in the DT as it is, making the old
SPI driver work.

Regards,
Andrea

> 
> Frank
> 
> >  drivers/spi/spi-bcm2835.c | 27 ++++++++-------------------
> >  1 file changed, 8 insertions(+), 19 deletions(-)
> >
> > diff --git a/drivers/spi/spi-bcm2835.c b/drivers/spi/spi-bcm2835.c
> > index cc5748973281..c40157e4516a 100644
> > --- a/drivers/spi/spi-bcm2835.c
> > +++ b/drivers/spi/spi-bcm2835.c
> > @@ -24,7 +24,6 @@
> >  #include <linux/kernel.h>
> >  #include <linux/module.h>
> >  #include <linux/of.h>
> > -#include <linux/of_address.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/gpio/consumer.h>
> >  #include <linux/gpio/machine.h> /* FIXME: using GPIO lookup tables */
> > @@ -888,23 +887,12 @@ static void bcm2835_dma_release(struct spi_controller *ctlr,
> >  }
> >
> >  static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> > -			    struct bcm2835_spi *bs)
> > +			    struct bcm2835_spi *bs, phys_addr_t phys_base)
> >  {
> > -	struct dma_slave_config slave_config;
> > +	struct dma_slave_config slave_config = {};
> >  	struct device *tx_dma_dev;
> > -	const __be32 *addr;
> > -	dma_addr_t dma_reg_base;
> >  	int ret;
> >
> > -	/* base address in dma-space */
> > -	addr = of_get_address(ctlr->dev.of_node, 0, NULL, NULL);
> > -	if (!addr) {
> > -		dev_err(dev, "could not get DMA-register address - not using dma mode\n");
> > -		/* Fall back to interrupt mode */
> > -		return 0;
> > -	}
> > -	dma_reg_base = be32_to_cpup(addr);
> > -
> >  	/* get tx/rx dma */
> >  	ctlr->dma_tx = dma_request_chan(dev, "tx");
> >  	if (IS_ERR(ctlr->dma_tx)) {
> > @@ -926,7 +914,7 @@ static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> >  	 * or, in case of an RX-only transfer, cyclically copies from the zero
> >  	 * page to the FIFO using a preallocated, reusable descriptor.
> >  	 */
> > -	slave_config.dst_addr = (u32)(dma_reg_base + BCM2835_SPI_FIFO);
> > +	slave_config.dst_addr = phys_base + BCM2835_SPI_FIFO;
> >  	slave_config.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> >
> >  	ret = dmaengine_slave_config(ctlr->dma_tx, &slave_config);
> > @@ -967,9 +955,9 @@ static int bcm2835_dma_init(struct spi_controller *ctlr, struct device *dev,
> >  	 * RX FIFO or, in case of a TX-only transfer, cyclically writes a
> >  	 * precalculated value to the CS register to clear the RX FIFO.
> >  	 */
> > -	slave_config.src_addr = (u32)(dma_reg_base + BCM2835_SPI_FIFO);
> > +	slave_config.src_addr = phys_base + BCM2835_SPI_FIFO;
> >  	slave_config.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> > -	slave_config.dst_addr = (u32)(dma_reg_base + BCM2835_SPI_CS);
> > +	slave_config.dst_addr = phys_base + BCM2835_SPI_CS;
> >  	slave_config.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
> >
> >  	ret = dmaengine_slave_config(ctlr->dma_rx, &slave_config);
> > @@ -1355,6 +1343,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
> >  {
> >  	struct spi_controller *ctlr;
> >  	struct bcm2835_spi *bs;
> > +	struct resource *res;
> >  	int err;
> >
> >  	ctlr = devm_spi_alloc_host(&pdev->dev, sizeof(*bs));
> > @@ -1377,7 +1366,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
> >  	bs = spi_controller_get_devdata(ctlr);
> >  	bs->ctlr = ctlr;
> >
> > -	bs->regs = devm_platform_ioremap_resource(pdev, 0);
> > +	bs->regs = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
> >  	if (IS_ERR(bs->regs))
> >  		return PTR_ERR(bs->regs);
> >
> > @@ -1394,7 +1383,7 @@ static int bcm2835_spi_probe(struct platform_device *pdev)
> >
> >  	bs->clk_hz = clk_get_rate(bs->clk);
> >
> > -	err = bcm2835_dma_init(ctlr, &pdev->dev, bs);
> > +	err = bcm2835_dma_init(ctlr, &pdev->dev, bs, res->start);
> >  	if (err)
> >  		return err;
> >
> > --
> > 2.51.0
> >
