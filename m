Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804451;
	b=hOE1c1c4P5ox/37X5wb1scinE3UKJvJ7GF2boKqwxG9x5Gwlc5pHJbcNt+lgvW9oshHd
	 s39nu96gP76WW6GJCthPEPwJD/WOLi93QMZDzAEFgihS9L2X1Zhi+Mj1ymQHVageucAsk
	 kCSBK3BEg0QkPAs+J/NTH2XMSC+xCDsu4qUW6V+Xn9v3+IQgfN9gjx0ZBOHqirNFBt7nC
	 a5SHqPJpfFDBwr9wc7cbw7CmHXnPME6VhH7Sy5PDJ/UnX9JqUXJRtDc/LKSxdu7lRN+4S
	 aKu/3aJPIx4F3wiSrib7HT7/kGOk8rZlZa9mjnz6aO4/h9qMUlnQl59u0A8UYWLfI+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
	b=4xUUS8944PwXn7Tk42U0q4GOnkSEvzcf33wRYwCtr1ZTYFg0Za5mSGW+sqBwnpNjX7Im
	 YN2UnjNAogkl9X1BzJf16ST4+pIPL7aLrTPeP4Qm3emx6FRVfglQ+GEBAh8DxuvH8xo0T
	 2aTBYtUpCnEfZ766d0YhDauC0lg8ApEDkSIsQ7FmZjF/m+BmdnFLn0stA0v4AyNwWkk6m
	 4xE1vtzuJwb5CI+BiVhsApEGkvQEQhyvREA78K1zYDSUxIjNURI+0Mr7mVi6/4975tTwK
	 VbUuDBfoq1q2Cp+9JduFSRJ6YWGA4FOFJioFOpRnfSUmOHLFgAamfU2e6a4gm89uQRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1dR5xRC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D239C606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D239C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1dR5xRC
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso513124d50.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:20:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804450; cv=none;
        d=google.com; s=arc-20260327;
        b=bwFk5TW8ga7t5ypFfzOHUeWeLtnv+YOhI5mLeuEZmKC4suckAOIgbGNmAV7/2zqvdJ
         YtIkGzOY8gwRaR1einTEjctR6RhZ72GnyzIdFgLy8NLRuZTJ4VGLV4dMgO7+xVYpmTtQ
         4HhyUDNZos1cZE/xMAK8jdxTHh9PYHrukk4hUall9FhNEKt9U/4sjGLebbouxAQN6BMb
         yTJtda346+LuZfhWvKfV/NIPPYJ+G+LHRl5JuNaUpCc9Cqnn4rbHwRNN5YY1j3SYmZAx
         MWctgDNuGvoQcU7nXT2ApMVHp07cQqr97LZEsRgF5OA9w3JSkckxc6PFPUvoMiOuUA0a
         IqYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        fh=AIMoaq1WZE3NrIgYIx9Hp6yO3CvkFGzGlNoffUhCF+c=;
        b=bCeX2bN62531XtQVuZWjSEW5rTT3dcyAcOe2LmtuTHBYCLmI4iY8wdI5WL6bi0FHy3
         pFIeK2yn3ooX90nhisCztoqJeA6idZWYUEsN7BQmrMLjXDaBXQe/JuFNiOs+rMXXdYHB
         qdxPbGvgkr/DwCGvVfWZo9i4hMjcSwggnRYoDQT7mNzIo3/wAi5H/EXwY3Kb4K41e0UX
         hs+cD3w8xJ4wkT5N+PmJFI5xTLFh3lKhOpGhyZEAQFz0i+LWMacS2kNkc1N6SElTtvno
         kkX1eYFSAuAHSknrJQPvqWp+g5SHhWcovZiB6n0k5EIxjEXORyoH/Ow6W3X6IZoyNjUp
         sraw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804450; x=1797409250; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        b=Z1dR5xRCXnhEBjtf5c957OjBcgMFU7K74v1wtQ7hDNtFuVyYZKRqwcmKTs/a6A5yRk
         LbskXyrl0VkvnSoW/TOFhmdkBLPn4OXnD6Sv+5c9JvQQDKYEw6yGUc312q/UexARlbFX
         TBLa14e93ZMmR2dRoA/bjRkx5FkVsWHqO1V0HymEk5cCihq7PhVEuK0eE0tlR/w/Upqo
         y82ioW0n0/nlx1kbmzc3makc6uhy/w4+Aid8XErDJR+fbhgK6x/HdCEldfHW3kIyWw3k
         i1cH7fhqma1uusvXRKzw82HX+ueR7kBlFBP8uvn9vN9F1vtirAA8eb5nbwAWDUCr0mzC
         f1Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804450; x=1797409250;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        b=qKMCaCuz63W7wV9Dewgq7QdDq4XshXmBSaD7jTYGQIAnYcuXz2LweopQGwob92/Byf
         kFcvqeQC4HZj6x1l10/+fx2gUa+deSG5x9X7wUC728xzuERKX9AfVk37so24lPo/vXgS
         MjabGT79+J/2vvnH5ZdqnHiSDGKx5hj/hTCJ2uELOLMbd5P3Pwvfqq9TZN47HnrFPwuB
         /g+kAMijCasOGO59IIk2E+mg4RoIWHh/Xr3y45L9vhyYwum6ABxWGnoISZQUef5VWliA
         ilirQbXVRCTdHRC4WmbC6orGZR4xo5+5POXGaV34LPBfOvUKmEwcoSbN9lRVA29BHyBZ
         QL3w==
X-Forwarded-Encrypted: i=1; AL+hErH2rq7AVxCMeDWf+GiNq596FDE7YmwcpG/0xwfM9ZaaqY/si3k7kJfHRk5XZCSVs/6E+aYuSaNrPZJY@vger.kernel.org
X-Gm-Message-State: APuU4Z8PIK665Cq8Qipzmexa40pB5wo5YHHEMGBvPc9ZBvyS6etxDenN
	10YkHR9c9tej6FMgDK6G6P/LB2PjUBOJ4T/Zp4CyHT4sUM1/R0q8AN7ZnkeSqdOE1biinbdwwpL
	U53FJF56TMQfyCdDB9UhL71DvziyxdBQ=
X-Gm-Gg: AZFdTZfd8ApULYBt5ePlwl+EM2HhYguQT1FT2H2kd8S/Ek1wBe5OZg0eB8ksNSG+m4R
	HFJuerAT/kiKyxwSoJ0dAzWEx2xT20dIBIubwL+382YTBc7eZr1bGwmt2N/6oFjV/hl3MKcLT+S
	4yW7N6A+BmGSyG4gSC5bILwauQfCPGjcc3UA3vxPwoDPKgcJu1lO6VRSr35zIjePoR0/uU9G69O
	sHr0EgtqMWkD/Dnr0aabp1EAwqolz+KwQxkVHWhX10k08C/Yfvhd9RAJIwiGlEeGUG46duTgrAv
	u6nKdPDixgIZDiqLMFrkvWg4PhmiXYcl0/b0MHsVS+IkJU03mTXt8iVhjY23S9XtXE/SnV+1UKg
	EVw7ATKYcUDZeoYE5WT3Uq6yPZMSp1/rhaHtA0Y0QLEi2syBOyCR1WpAR16rx+IFaquERI59v1n
	PMnJZO4NvXTxMTooiCnluWRaLw+GHuw7biNoLbG1nITBIy2LvC9GuymvQNTyMEe1gzWbPs7eJ50
	BHakIJtnX7snnLJsA==
X-Received: by 2002:a05:690e:1304:b0:672:99e0:ebf2 with SMTP id
 956f58d0204a3-6802db9b8cdmr674770d50.138.1796804449688; Wed, 09 Dec 2026
 00:20:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 03:20:47 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 23:44:16 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com> <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 03:20:47 -0500
X-Gm-Features: Aa3M54rcTcM9Ylo_T_yjPBeQI5girr2KO-AeO2P2Dh5qsIgpi-O8-eoVHd8Qh5s
Message-ID: <CAKb52UTBguhB8QDtfjTD2DKkGE7V34N0tK=YYDAaMHoWDds4ZQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

> Normally, we would not hard code knowledge like that here.

I've removed the address check from probe. The five per-port analog
settings are still indexed by MDIO address, so config_init checks the
table bounds before touching any registers. An address with no known
setting returns -EINVAL. This leaves discovery to MDIO and avoids
applying another port's calibration to a PHY described incorrectly in DT.

The tuning tables are now at file scope, and the Kconfig entry is sorted
by its prompt in the MediaTek directory.

Thanks,
Gleb


On Wed, 09 Dec 2026 01:19:59 +0100, Andrew Lunn <andrew@lunn.ch> wrote:
> >  MEDIATEK I2C CONTROLLER DRIVER
> > diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
> > index 30e9d22c8d1a..c52a25c98993 100644
> > --- a/drivers/net/phy/Kconfig
> > +++ b/drivers/net/phy/Kconfig
> > @@ -366,6 +366,16 @@ config MOTORCOMM_PHY
> >  	  Currently supports YT85xx Gigabit Ethernet PHYs, YT861x PHYs
> >  	  integrated in YT921x switches, and YT8821 2.5Gbps PHYs.
> >
> > +config MT7620_EPHY
> > +	tristate "MediaTek MT7620 Fast Ethernet PHYs"
>
> When you move this into the mediatek directory, watch out for the
> sorting. It should be based on the tristate string.
>
> > +static int mt7620_ephy_init_shared(struct phy_device *phydev)
> > +{
> > +	static const struct {
> > +		u16 page;
> > +		u8 reg;
> > +		u16 bga;
> > +		u16 qfn;
> > +	} tuning[] = {
>
> Strictly speaking, this break reverse Christmas tree.  You might want
> to move the table out of the function.
>
> > +static int mt7620_ephy_probe(struct phy_device *phydev)
> > +{
> > +	const struct soc_device_attribute *soc;
> > +	struct mt7620_ephy_shared *shared;
> > +	int ret;
> > +
> > +	/* The integrated MDIO bus uses the hardware's base address zero. */
> > +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> > +		return -EINVAL;
>
> Normally, we would not hard code knowledge like that here. If probe
> has been reached then one of two things have happened:
>
> ID registers are address 2 and 3 have been read, and match this device
> driver. That means there really is hardware here which this driver can
> drive.
>
> There is a node in DT, with the compatible set to indicate this
> driver. Now, that node could well be wrong, and all reads which this
> driver does will return 0xffff. Bad things will happen eventually.
>
> We might put checks in the MDIO bus driver. That is a step closer to
> the switch, and it allows the PHY driver to be reused by a number of
> different switches which might have different numbers of PHYs.
>
> 	Andrew
