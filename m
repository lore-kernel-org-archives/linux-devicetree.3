Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916841;
	b=hg/vchOgeLcmBn6vATrIFRdHC5HSG9srB4lYvZLuMww1sSb59E7SUOEE8milgZ3D0uB8
	 DWDSWqPQToWMhgO8O2hPxJMaLDDpEJxggKAdDoOAAZDOjkiMJu0hKUeQF8EJgQF+cfLn3
	 aSQjIpR7KZOB7tYfmIIY/hQc8AczOtQLo0ow4G2JH8rA6BWfs6Zdijat5IXSBZdTknbPV
	 hOGkz2UtlV6KLCcEBhq6vVRaU9iPDTBBxJHpZ+0iExihAmvrwTK/V65kZEWp9BDwHRwRM
	 PtRugGV6/RDWhr4gxAuQohEX0NphtJmh3HhOWqlakPO3g5dJJ5H4HU39J9cxuMPR5lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
	b=BbbkxgGwvtSX9sngNmxqx7tlatuvQsTOPXrRFAj/OhlRWG7ISCLNzs32vtyWcu1toVjP
	 +Q//rqn5UpV1lllGi8moaK1rF/e4q3ELLPEjDpyd5A+6Q42jcZoTH8wmt5RBoZ+HwuW/I
	 bfRmq1g0ja4ZiLViVw/Y/CGpn2hJWGuVH+lcOsQ2lb9M3zKTWO2XFo8n4VbFi4rGui9Ue
	 Rr8rCXhPZrSRWFgWik9ANio3ZDbMTRA+47iUMMHka7LYOE6fTmUVIAEozJLRnyMBPiqBE
	 lenMd/jG33ehrsIK7hWVD3bgyaiW3pLL6m0gdM+hxTvMrack83yNRD4Z1cDwkbBqm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zi5UFMD+;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF815606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF815606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zi5UFMD+
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so4792505e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796916839; x=1797521639; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
        b=Zi5UFMD+SbNDMVWbPE4MWiHqko/P87Nc/XvHGEMDRKfKmEDhKLou9amYJKVwbgd7C3
         ZzKqcKQGrwmgMIOjtCCRTYFdn7UbDyuOCvI1R6STbrtI7LYNkxjOQm1gmk9/pXYiGZDn
         EdMZI3GU7SeR0Ul/1jBzvxaqvrFnHQ4iqb3UtxazX0kYd0UpKQH7Rs5+OU0X1x68Wlck
         T01p1/ccQVEVW6UyYCkSZke9niKAXOK3jRGVwhoH6AdLnM6wLGpoHUUCq8MHH5+7qi3X
         +IJia2USfb+Yc+XEeGoLEPqNj8qJdcl6ke4rl6+Tyx77vpi6kzrLpXm8U5bcFzhBJzHf
         ocSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916839; x=1797521639;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
        b=u3AnHzmXS+YivrAlNV/0hNbVu15+Wa1c9VOWpkbakya1A6XuO5GfwsIVO8iV2WRMaR
         OsyDBfFhkaXGy1ZKeKTfJptmhfJRphSypliFOJFsK7yEdXRAOBqUZ76y6LdJZYDb/V4K
         +yjlwlwUvrU0RkBsias5XP0mIesgkzIOme/BhGg8O2erqT6mREW7tFJbYuMepfrGwcR5
         VVhDGPig+msiXPnLACQZIWnNvUvkOWZWmOdGEbtbWp2J7nxdurecGCym4jxuv2Z28bEc
         yXpuVTnRj2xundXlkAqs+47ngYRBlSl+s08vXhpLYJ1TvdS3oEViM+DF2gXNZz7Vsptx
         r+SQ==
X-Forwarded-Encrypted: i=1; AL+hErEbILt3k+t/pnYYpJXFuAZC/PvkJqpFf00BUv7vAE0ewxhWvk4Bha8qgmRXoN4ye86s1T+9fwE4vX7c@vger.kernel.org
X-Gm-Message-State: APuU4Z/8c3eR1hBe7+qekn5yxws2ehdmiYyv2ltevrYT1XkKkZqo54+7
	PlqkX8DQEqTAqOfwOUqjxuacBq5KviBP+Zj4wvIC5JyFCMseEajPZ8kla8Ftv/DInWQ=
X-Gm-Gg: AZFdTZcLI+vMShj2tt5JC0kjj5L2Asd1423mT/9VJgLTiNCvIod0x5DxzrvE6vUlIuH
	BVmH2yp545PXly/wwagFxaJXf32CgJU56EkTH99LNe4l9pjKQb5wneKfsfuCiO09xofZC9QT2n0
	QPMRVWVcLovg/gwI61SBCKH/mE6YZY39E2yjD5ir7zFG1/SrBthnlMvmuVtjBQKxP9aC/5xy9Hu
	NR1t6Rz2Zmt69uI8aZ+tjzYaFoXEn9DOqQBUfHW78ruVejrW9YXx7/mejEg0DhG3wNMr8XHdZTM
	RyhPaik5tN+VsRzuIhkdQ/JFz2bv5al5Yf6WIaGuv0H8a0UESXNZ9LiFi0dznj4H1t7oVqfS4Nh
	GLJb5zj18VjH1I55TwlqW4H0Dk8dE3Ac/CUNMDPOmqx0oW93WiC+1bShY1yj/KHVrbn24IPIaDZ
	/VBEcb/9qsZ8QSx0nN2O9biwyM37ZqRXs38tsLeELFYGNEVWMktWB0PdIpdxMNp1BXaa50n+sPN
	FHcp3VofUth/plD03331XxFbFJHXKNiCRnEAqZ+aNgkdl8pB8h8FgIPSKGE4pBIbulEGAcymwnS
	6oGLRmkTDo0Luk/Yv2Jy3A7EjF4d
X-Received: by 2002:a05:600c:4e46:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bc0ed27e33mr120338775e9.7.1796916839365;
        Thu, 10 Dec 2026 07:33:59 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm64727915e9.10.2026.12.10.07.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:33:58 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 16:38:02 +0100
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
Subject: Re: [PATCH v4 12/28] dmaengine: bcm2835: pass dma_chan to generic
 functions
Message-ID: <axrHWrhlrcw-raA-@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-13-andrea.porta@suse.com>
 <axDfCxbRwZRHB3OJ@SMW015318>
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
In-Reply-To: <axDfCxbRwZRHB3OJ@SMW015318>

Hi Frank,

On 21:16 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:22:02PM +0100, Andrea della Porta wrote:
> > In preparation to support more platforms pass the dma_chan to the
> > generic functions. This provides access to the DMA device and possible
> > platform specific data.
> >
> > Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  drivers/dma/bcm2835-dma.c | 26 +++++++++++++++-----------
> >  1 file changed, 15 insertions(+), 11 deletions(-)
> >
> > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > index 416d9882aeb2..42a7e6eaff9f 100644
> > --- a/drivers/dma/bcm2835-dma.c
> > +++ b/drivers/dma/bcm2835-dma.c
> > @@ -305,13 +305,14 @@ static void bcm2835_dma_desc_free(struct virt_dma_desc *vd)
> >  	bcm2835_dma_free_cb_chain(container_of(vd, struct bcm2835_desc, vd));
> >  }
> >
> > -static bool bcm2835_dma_create_cb_set_length(struct bcm2835_chan *chan,
> > +static bool bcm2835_dma_create_cb_set_length(struct dma_chan *chan,
> 
> No sure why need this change, dma_chan is embeded field in bcm2835_chan.

I think yu are right, abstracting through the use of dma_chan does not
buy anything, even in subsequent patches that adds specific platform support.
I'll drop this patch and adjust accordingly in v5.

Many thanks,
Andrea 

> 
> Frank
