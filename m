Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920069;
	b=4m7KZXv0+UnvpiVl2AQyD9P+K19+pG3AL8KJPO3xPcuAUeTPKK6TDuKj/m/Si47+8kYi
	 5Y4gjEe22vP8HUM6tPrxsJpvhG9jrTCZEv/5WgP/30sGfN1peqle3KU0Pu6pZpsa8RNnz
	 nC7VoWuVO2R0hwmkqFrpTzP4xM/rErsSPCG4i6bQe66/RL4OPZsDM/qh30KcmQ/ohmN96
	 LJLoafvU+yV3MabCLDsE1mTJ6y6XV9Idv7JFebgS0QrrqM+YmV5XYsjQkbI6MI3YZdlxX
	 RcmmiK12Z31dMnuv3b9J69zvWVhnA3LAJtGJG3HLCSuOGFKQOrP2OX7n9JYZSI9KdSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920069;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=s6k8OKonJCrw/RHSTaSJ9v12ymw1y1/DYdEl0TSHnAI=;
	b=i1m6TRcIl9PYtXV/dNodMwNLXSmP0APWezoKjT/Ps+14fOL33goMVXeePoLhZLLcTffD
	 +5mmAmWNVanj8cafng6d5HFSO1syE5X+odpDIo9RRA89qOu2a5au/WvqX5aN0K2gcuik4
	 ZNOpfsg50wFHm0TKHqIM7JkK1qmbtXzqbyVTWudf0GOJ1cWnVWl5/qRTzSxPMeqof/1sB
	 8fWXUSKzkQvWO3Z5xLC5HA3iX15QrOcNKNpTdPyIRod1NDPrtgUjNnOB+YzuuXbJq4ge/
	 ckHIhp2+20R3t5txrGDmUnBQqkXmCSQE7I39fiVaN5Qni1r4KRATDME0p1aosSl7LaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tinpp1Wx;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4CF606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tinpp1Wx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 588311A1A1A;
	Thu, 10 Dec 2026 16:27:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2D95160861;
	Thu, 10 Dec 2026 16:27:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 28D4211ED12CB;
	Thu, 10 Dec 2026 17:27:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796920066; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=s6k8OKonJCrw/RHSTaSJ9v12ymw1y1/DYdEl0TSHnAI=;
	b=tinpp1WxV3b0uPVaJ6pmwp40QwyH97ontPuH2FSFD2uaCOWQTKkK1bJvOApDUgQpWxYijY
	QA0eKDHmraoW13NFfNdDpezYOECCRLnJppOkLponE4e74BD4gC5V1GwdVlnkoZxJfLTU9W
	ywR0RCn7f4ENlZK42PC6x82B7Tx/5RSt/2Pu3+k+Q4jdMBK+cwlmPEvsGgElKt/OJDuzkb
	gZV4oP/NM7E4AuwdXTW13W2DonOfXPs7cnday1RMjx7TmI927t/7/UNOIbrBc2DE3RpuBK
	AIhOgtyDIfBcrOdTRWNaGUxBTTQcyzHSsHAlEf8b0BWlC16cqdXlMwzyQLr2Ww==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 06/21] phy: cadence-torrent: replace regmap with readw/writew
Date: Thu, 10 Dec 2026 17:27:43 +0100
Message-ID: <RuOfNt4sQgCv-otUw43b0Q@bootlin.com>
In-Reply-To: <sashiko-outbox-261565@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-6-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261565@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Thursday, December 10, 2026 at 5:12=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] phy: cadence-torrent: dev_dbg() in tp_reg_read() floods polling
>   loops
> - [Low] phy: cadence-torrent: commit message contradicts polling and
>   dev_dbg diff
> --
>=20
> commit 22cb993df8fa38a0ef873243534a1dcd32d2d435
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: replace regmap with readw/writew
>=20
> This commit replaces the regmap and regmap_field register access layer in
> the Cadence Torrent PHY driver with direct readw/writew and readl/writel
> helpers, adds per-access dev_dbg() tracing, and embeds the refclk structs
> in struct tp_data.
>=20
> > use readl()/writel() for the 32-bit DisplayPort registers. Regmap-based
> > polling (regmap_field_read_poll_timeout) is replaced by
> > readl_poll_timeout().
> >
> > Each access is traced with dev_dbg to aid validation of the driver.
>=20
> [Severity: Low]
> Does this description match the diff?  The regmap_field_read_poll_timeout=
()
> calls on 16-bit CDB registers in tp_dp_configure_rate() and tp_phy_on() a=
re
> replaced by read_poll_timeout(tp_reg_read, ...), while readl_poll_timeout=
()
> only replaces regmap_read_poll_timeout() on 32-bit DPTX registers.

Maybe the commit could be improved slightly to indicate that for polling
DPTX registers, we are not using the helper functions and we are directly
using readl_poll_timeout().
=20
> Because the four DPTX polling loops call readl_poll_timeout() directly
> instead of tp_reg_dptx_read(), those reads are also not traced with
> dev_dbg().

We are not really interested of logging the polling of the DPTX registers.
So this is fine.

>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 6f4a3579b0567..3aaf028e85389 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -693,6 +519,109 @@ static const struct coefficients vltg_coeff[4][4]=
 =3D {
>=20
> [ ... ]
>=20
> > +static void tp_reg_write(const struct tp_reg_base *ctx, u32 reg, u16 v=
al)
> > +{
> > +	u32 offset =3D reg << ctx->reg_offset_shift;
> > +
> > +	writew(val, ctx->base + offset);
> > +	dev_dbg(ctx->dev, "write: 0x%08X =3D 0x%04X", ctx->block_off + offset=
, val);
> > +}
> > +
> > +static u16 tp_reg_read(const struct tp_reg_base *ctx, u32 reg)
> > +{
> > +	u32 offset =3D reg << ctx->reg_offset_shift;
> > +	u16 val =3D readw(ctx->base + offset);
> > +
> > +	dev_dbg(ctx->dev, "read: 0x%08X =3D 0x%04X", ctx->block_off + offset,=
 val);
> > +	return val;
> > +}
>=20
> [ ... ]
>=20
> > +static void tp_reg_dptx_write(const struct tp_data *tp_data, u32 reg, =
u32 val)
> > +{
> > +	writel(val, tp_data->base + reg);
> > +	dev_dbg(tp_data->dev, "write (dptx): 0x%08X =3D 0x%04X", reg, val);
> > +}
> > +
> > +static u32 tp_reg_dptx_read(const struct tp_data *tp_data, u32 reg)
> > +{
> > +	u32 val =3D readl(tp_data->base + reg);
> > +
> > +	dev_dbg(tp_data->dev, "read (dptx): 0x%08X =3D 0x%04X", reg, val);
> > +	return val;
> > +}
>=20
> [Severity: Low]
> Can the dev_dbg() call in tp_reg_read() flood the log during polling?
> tp_dp_configure_rate() passes tp_reg_read to four zero-sleep
> read_poll_timeout() loops (up to 5 ms each), and tp_phy_on() passes it to
> two more.
>=20
> With dynamic debug or DEBUG enabled, those tight loops emit an unthrottled
> burst of messages that can evict earlier traced writes and distort timing
> into spurious -ETIMEDOUT failures during DisplayPort rate changes.

If the user enable debug for that driver, he know what he is doing. Yes
it might generate a few debug messages in that case, but it did not generate
any practical issue during testing.
=20
> All six dev_dbg() format strings also omit a trailing newline, and
> tp_reg_dptx_write()/tp_reg_dptx_read() format 32-bit u32 values with
> 0x%04X instead of 0x%08X.

This will be fixed in v4
=20
> Since readw()/writew()/readl()/writel() already provide rwmmio_read and
> rwmmio_write tracepoints, dropping these dev_dbg() calls would also allow
> removing the dev and block_off/reg_off fields from struct tp_reg_base and
> struct tp_reg_field.

We really care of logging the true register offset, not the hardware address
which is not convenient for analysing purpose.
The block_off/reg_off fields do not take any space in the structure (since
there are holes in it), and the field is not accessed if DEBUG is disabled.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



