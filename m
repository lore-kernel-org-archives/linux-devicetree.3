Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923311;
	b=nyQnjIyNHlRU1PPq/LT22NlbgDvCZg8Iu/aVI4BT8EQznwSylSd9De5F+g/gL3oBglrC
	 T0r/vHZ2dLUSNZZdArxkx7YNva8/0YJmJ1fEXJrC+MgvW5CqnFjSVM/l9BOaKQk4nQb48
	 QeRCjTuRpPVL2iGFtCZysgoH2vpJCd5z9Rs82dirv2b3V4Gxjz1280ZW0ggF2gmOLlULV
	 8J46bOnVLniqRFd5/Gg4aAMdmBk4LSXgNThLdjOmB5kGCsnSZgSv3ZJjD/9ljwVKP/Hq1
	 JHW2t5SDxwxMEpiik78FaLx0t8TFVlsPmXQ6QzgcjXuyJbq1Y//1sDUKTGIur25Shag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
	b=kZ94Joog+4wC5FiTC43IwkLwg+vg7SUNc2E7rktixIonfu/ZzYM2h7EgrY5Nz0cbDD7o
	 75V9OA/6FUqOgeRiFM7xOOkH6bdb965lOBr26ZsAElDJMqtwJSmZajmkDRq/oQfwTOLyM
	 5lAZvkohbgFd1WGwBf1Xb53iQGa28Wbbvqu9Z/9V+NmJRRFLW3kS2b7jhaNFgunGPapeU
	 6lscqtLcYh+TxwffLMUWdwOe4UIYenT/M/qalIAhQRn/krOKf0CvoOt8pxQkjxc0TOsxE
	 hQla4zUcwnwR7t4W678Vq6F/yDCvZz1AF56hyGg4UuzoWLOoUpygkF/Uts8RDaa12Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQM1DsTi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9BA606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9BA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQM1DsTi
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68048ac7992so587d50.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:21:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923310; cv=none;
        d=google.com; s=arc-20260327;
        b=FTVaqw/pH3pfG9+sSXBN0uOGwVz0tdDYPkgjdVFDdQdY8MmwWoMZGawb1JGQ8axM6E
         ms+6tK5zDXzscYhXOgrhwrB8A4y1WCk7LG8s43BvKljw72Wv1ROzs97/t5Ek7o9PUCdO
         hp2ukU4k3wzSaSldmx3nMEsIJU7XNHPIjk6yYoVPcCJnlCZxsvBnOBNIp/tYTqIWIJja
         W/LDqFL3WS7SvZ9984cPbzsJR5/Kbeqy8ZvHU5CjndlDthflkSjls3MkKKt61udb3kv9
         Gbu1GiEvK/m960ls44FRcW9MJqS0vgRZyFZfMEizIy4jSQ93a+rjZcd9eZoOUrRCqKRT
         gtPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        fh=a8Vm8HUYkiFKyTUkYOrOx972g6PWr0T1bwuos6y7KnU=;
        b=cl1BY1S1/+Dos3i1CyGqrzDUcJZ+4xmIoYp4FEmEoj/Fm8SErkiQco57w5I5xJbn69
         bpXNat5FapBTO+YT80T9vJuYlsnjCnPRlovUU9fo7cKrlWKDHRqhd8csdjM6BCPtH7BU
         Zw6BnPtyJURnGNIosWALuYfJgiUTkfkASJp82ITpD6kULuAprdm60PUi/QHZdsWPvtbP
         4kyvFc0N5q7xRWkIlhODIq9tYf6b9psW84yvIm6wD7TbUJHjn0FUqBb4T03oiwn7Uhc7
         gMrFd19anzld7g637u3tZMDvavcGRkGHawYsY9UXxJ62uhUSVBgC1ekb+YyWE/N48XFg
         noBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923310; x=1797528110; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        b=pQM1DsTi83Z04ZsCZD1qh/+N1QxO8d6iQSEne6nZiI3WnWFBzCfR/ucDZCT5TkLCuh
         KJMPngTTh9xtAk1UH3eZCUGS4QAiQICOqyZSxqDJp1OdX3Mxeal7nYjIzeB9Zt1Nfles
         i/l/pMr91aooUFGsT4Y17dsAoSIP96c2495hU1tvfVMcr4w0DsVKaokVe7R0H/ZrLhOO
         7H7Hx+KfBzo7ubNr4OkfwuxQZ3NOEHrXK1AHakLA4yXJInxYGsKM1UW9WA/q2wLboSVK
         +WHkcT2XCZm28ZxtkaD4eQe5TQK7pZL4ZoxzcIUnTMWalg84ngQgsOaAiNnCbSyB8dFg
         rv2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923310; x=1797528110;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        b=r3087QvEZWAe6+r/Tok9VOidmGO2ggRatwn8dqFXfqWDLXH7j15NtfJnkg6IsLG622
         507+RZWG/IXsNrF2/aWb/L8EfBZYiKRGvcoUQ9u8yyvQ75A9eZxyni/IGsdk3yYzbPk0
         /8z+LQT4OmElW5Pj9VWI9mI+e6iv+dBTCuwTopiRTT6CjLjpKKW++vQ8ug/9ODtMolsu
         nqRltdYS7tVSMRNxhwNLsh9OdE0kAItdRl3JOuu+Nfm3kF7eBu+ssXtvmS5jNpH37bY6
         qwAI/7us0bSnIHOhaKhtddRp9Un3gbPksgYh2r3lSXCZ19+uPvJ9shJKxhLB0zMSX96f
         tQSQ==
X-Forwarded-Encrypted: i=1; AL+hErHGwb2X6MvyTwh0B9Uy5pgj3OFj5c70iQjLIsRG+Y8tJDr1NxYMPryr92DD2hWITs44eokkkXFO35Zr@vger.kernel.org
X-Gm-Message-State: APuU4Z+sIctUAC3OS7BePwxq2gx5spGcsuaXQR8By4ygV4Nk2FtT9Pf+
	g9wu7bjQ9ADRVxY1YlHdyBI87MYuYM7vdUBb3tw2d5gMo/2qZs2IKIRMVK2jZcHyrEt8XJdhOCT
	VTC8rlVd49Tdw3OjDSkVgHrOBFLbjDco=
X-Gm-Gg: AZFdTZf9DOsXaR0tXT6d0iOk9MXan7KkpMqyjpKl15/nsdFZmRT5Xi4+MUo9emzAnPv
	h/p2VDLxkuxdVFdoF0HU067tUDIchCsO0FwR4AO+0OqYVcILRWgQKVuI6Gkz5iJ/KnE9NA4fyMu
	yc4d9M/h51vSlO14C0o7/+LtaOnrmjFmzyISylF7qI8bvkovGZM91Q2PsTj2xGWhOwCTmEjCLn5
	jc4CwUWT9YIMXt4v27jEkHmh0kVQ2pWVzZZP5i8LblH1JN8jbgaQFJKzc1qgc3G4ZAEQ5k8fgoM
	HZFr76437A1PV+o5Z1WFmnYF98OxirOkZFbWpeGmYjjlmVnwran3dvittoMuXlWDeACBDIS6jpb
	WazI/MmXe6B3wT7cSRp7KgetSK1zbFXmLathS5AzbVof4Q01zaNOumJIvtTUImJVnF3MsKyUm8w
	Ix3kObUrMFerUpY04GclBXAdg1WW1QyL/l2SIm3+RRomc4z980Blf3xPUAmTKRbonm11GN6R/up
	JN2WLgrp9wfK+UMMx/A
X-Received: by 2002:a05:690e:408e:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-680500bd5ecmr8544d50.61.1796923309986; Thu, 10 Dec 2026
 09:21:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 12:21:49 -0500
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <7f59002383e686509974449e2f64e4f6703d9182.camel@pengutronix.de>
References: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
	 <20261210-mt7620-dsa-rfc-draft-20261208-v2-8-18fc0c79bd05@gmail.com> <7f59002383e686509974449e2f64e4f6703d9182.camel@pengutronix.de>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Thu, 10 Dec 2026 12:21:49 -0500
X-Gm-Features: Aa3M54p564DCKLrZH_Eo_63lA_-r97BToYsATmpvup8hYW_U9kOWqzDFL75CAm8
Message-ID: <CAKb52URkmeAMx8+rxR8xoN+EM08Y53ZKAhoN_8p4hPDKQqJPXw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Philipp,

> Is this a self-clearing reset? If not, calling assert + deassert would
> be more appropriate.

I checked EPHY_RST on a ZBT WE826-T2 (MT7620A rev 2 ECO 6) using
uncached reads of SYSC RSTCTRL (offset 0x34, bit 24). It read 0 before
assertion, 1 immediately afterwards and still 1 after 11.019 ms. It read
0 after reset_control_deassert(). The delay was for the measurement
only. The mtmips reset callback also clears the bit in software.

I've switched mt7620_setup() to reset_control_assert() followed by
reset_control_deassert(), checking both return values. The EPHY reset
handle is now local to mt7620_setup(), and the MMIO probe uses
devm_reset_control_get_exclusive().

With those changes and no added delay, all five PHYs bound. WAN and
LAN1 negotiated 100 Mb/s full duplex and passed traffic both ways.

Thanks,
Gleb

On Thu, 10 Dec 2026 17:53:07 +0100, Philipp Zabel
<p.zabel@pengutronix.de> wrote:
> On Do, 2026-12-10 at 16:27 +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > MT7620 contains a memory mapped member of the MT7530 family with five
> > 10/100 PHYs. It reuses the existing bridge, FDB, STP, flooding and
> > mirroring operations and differs in the following points:
> >
> > - indirect PHY access and receive length registers at other offsets,
> > - no in-band CPU tag: the mtk-oob tag protocol is used and the CPU
> >   port carries plain 802.1Q tags,
> > - a 16-entry VLAN table addressed through a VID mapping, with entry
> >   zero reserved for VLAN-unaware bridging,
> > - packed 16/32-bit MIB counters that are extended in software; the
> >   gigabit CPU port is sampled every 20 ms and the user ports every
> >   tenth tick,
> > - a link interrupt handled by the switch and delivered to the PHYs as
> >   a MAC interrupt; it is requested after the MDIO bus is registered
> >   and masked before unwinding,
> > - a shortest receive length mode of 1518 bytes whose VLAN allowance
> >   does not cover S-tags, so room for two VLAN headers is reserved when
> >   the mode is selected, without going beyond the 2 KB frame limit,
> > - fixed MAC configuration that follows the embedded PHY status,
> > - no EEE, no traffic control offload, no external port 5.
> >
> > The hooks that only MT7620 needs are added here: VID mapping, per-port
> > link interrupt control, interrupt teardown, software counter storage,
> > the VLAN receive allowance and a named reset. Errors from VLAN table
> > commands are reported for tables with a VID mapping only; the existing
> > switches behave as before.
> >
> > The register differences were checked against the MT7620 Programming
> > Guide, section 2.20.
> >
> > Link: https://github.com/openwrt/openwrt/pull/24493
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  drivers/net/dsa/Kconfig       |   3 +-
> >  drivers/net/dsa/mt7530-mmio.c |   5 +-
> >  drivers/net/dsa/mt7530.c      | 557 ++++++++++++++++++++++++++++++++++++++++--
> >  drivers/net/dsa/mt7530.h      |  41 ++++
> >  4 files changed, 590 insertions(+), 16 deletions(-)
> >
> [...]
> > diff --git a/drivers/net/dsa/mt7530-mmio.c b/drivers/net/dsa/mt7530-mmio.c
> > index 5d467be2a32c..773867448dc1 100644
> > --- a/drivers/net/dsa/mt7530-mmio.c
> > +++ b/drivers/net/dsa/mt7530-mmio.c
> > @@ -13,6 +13,8 @@ static const struct of_device_id mt7988_of_match[] = {
> >  	{ .compatible = "airoha,an7583-switch", .data = &mt753x_table[ID_AN7583], },
> >  	{ .compatible = "airoha,en7581-switch", .data = &mt753x_table[ID_EN7581], },
> >  	{ .compatible = "econet,en7528-switch", .data = &mt753x_table[ID_EN7528], },
> > +	{ .compatible = "mediatek,mt7620-switch",
> > +	  .data = &mt753x_table[ID_MT7620] },
> >  	{ .compatible = "mediatek,mt7988-switch", .data = &mt753x_table[ID_MT7988], },
> >  	{ /* sentinel */ }
> >  };
> > @@ -44,7 +46,8 @@ mt7988_probe(struct platform_device *pdev)
> >  	if (ret)
> >  		return ret;
> >
> > -	priv->rstc = devm_reset_control_get(&pdev->dev, NULL);
> > +	priv->rstc = devm_reset_control_get(&pdev->dev,
> > +					    priv->info->reset_name);
>
> Please switch to devm_reset_control_get_exclusive() while you're at it.
>
> >  	if (IS_ERR(priv->rstc)) {
> >  		dev_err(&pdev->dev, "Couldn't get our reset line\n");
> >  		return PTR_ERR(priv->rstc);
> > diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> > index 4fab10e89f0f..39830a9e0a47 100644
> > --- a/drivers/net/dsa/mt7530.c
> > +++ b/drivers/net/dsa/mt7530.c
> [...]
> > @@ -3296,6 +3652,118 @@ static const struct phylink_pcs_ops mt7530_pcs_ops = {
> >  	.pcs_an_restart = mt7530_pcs_an_restart,
> >  };
> >
> > +static int mt7620_setup(struct dsa_switch *ds)
> > +{
> > +	struct mt7530_priv *priv = ds->priv;
> > +	int ret, port;
> > +
> > +	if (!dsa_is_cpu_port(ds, 6) || dsa_is_user_port(ds, 5))
> > +		return -EINVAL;
> > +
> > +	priv->sysc = syscon_regmap_lookup_by_phandle(priv->dev->of_node,
> > +						     "mediatek,sysc");
> > +	if (IS_ERR(priv->sysc))
> > +		return PTR_ERR(priv->sysc);
> > +	priv->rst_ephy = devm_reset_control_get_exclusive(priv->dev, "ephy");
>
> It looks like rst_ephy is not used anywhere outside mt7620_setup(), so
> this could be a local variable.
>
> > +	if (IS_ERR(priv->rst_ephy))
> > +		return PTR_ERR(priv->rst_ephy);
> > +	priv->irq = of_irq_get(priv->dev->of_node, 0);
> > +	if (priv->irq <= 0)
> > +		return priv->irq ?: -EINVAL;
> > +
> [...]
> > +
> > +	ret = reset_control_reset(priv->rst_ephy);
> > +	if (ret)
> > +		return ret;
>
> Is this a self-clearing reset? If not, calling assert + deassert would
> be more appropriate.
>
> regards
> Philipp
