Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999349;
	b=WAAB+haUqp528e+u02VEIUPfC5tfZzKZ7i5m8R1xBr8t+PBaU46BzQk+4DjUnbVpqg91
	 V8h2njQT+n4wazT5pGwa7J5vT+Ia/aXq8nmHnrXeO+dqxdMwy2e//D+/3zGE0G9flNYmZ
	 qo/GZt5gn7oNLBpCiU6KT468DiNCJdChz6q7RbZQ5AMVZO7VQxj1UvKcNkNYaQOeohY3Z
	 K6IjB+YV51lV9GJRf4EG0nflxxHVJ8tcCoBve14tHF4Wt6gSbR09FGKhC7enTicoB1QcE
	 9hXJC18nmoauRsu7IhcBwNddNC/Z5RhZYQDQrhuT8MSxaxgjFoTAEdhSmEVMp5J7a9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999349;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=2BqfHnvDN9x+GgU+8o9Rw6LpfxYuhqTDPak8rWoqchI=;
	b=ynZPP+lhbbcb63dK1OJD3K3DGLPbyk4Lyg1KqXRjv4tBm5ZXc8FeXRWYad7afb1hHF6k
	 WpJ0mUeH/UMO4Tbcc+wqdMj7moQhuRruleIr8rwFCqq1CMOA2sIUoQrngOENMArByQ2+m
	 cWFNDTXyC1GlLci+Kh4csGiHEgfBTu6d54IXt6/15SqS5VhXbRvIme5Xk1K1nDn708aFM
	 VX/RXoFFjvDlv1TAxrKW937/RXS8B0eTLd2v31WJNkEXpOrdViyEyVSN/vHgSP+CwGBjH
	 jI1zVozl0Ay/Sob+0ZtNr9gsKCOoVvVDjVSau1Lvw9PnfstNbIE8GUZo0xTOWTnvgVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TpGk4MZv;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B23A606A689
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B23A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TpGk4MZv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D02B44E4196E;
	Fri, 11 Dec 2026 14:29:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9BE2260223;
	Fri, 11 Dec 2026 14:29:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C335111ED084C;
	Fri, 11 Dec 2026 15:29:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796999346; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2BqfHnvDN9x+GgU+8o9Rw6LpfxYuhqTDPak8rWoqchI=;
	b=TpGk4MZvPt+SLRpiXwRE28GbYEhoEbUQJJJ/O2EbaHtf/iFBybwSb9oMm6azr/fF7+qRGh
	UFvykeS3ANAd+KEzuHias7Ga7lmKP5yYYv8dF6+LiwSTKxAbVTqbTbfxgnVYxNdwS7UD8w
	CiCjKYn4fe3qbzJJqAVUrmYc34wKhFvAVzMA6vCPpUBerkTgFS7NmYCavpv8MuO5scX5bI
	j8Ls0dcHazOSBsf7/y8XpM3vpBPeQuGxjJFPUJnikSXjfVtewztrxyQhB4iIxEur4Fq+7d
	KnkJpH8aDEJfgNkKauiTM3KbfyM4ALse5Tr+GDvtTVwF3hi6b/86+D/5IRafiw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 13/21] phy: cadence-torrent: rework ref clock init and probe
 cleanup
Date: Fri, 11 Dec 2026 15:29:03 +0100
Message-ID: <vfWwh1swTBWjC5lzT0ZyDQ@bootlin.com>
In-Reply-To: <sashiko-outbox-261756@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-13-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261756@kernel.org>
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

On Thursday, December 10, 2026 at 6:34=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> > +static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *=
clk, const char *name,
> > +			   enum cdns_torrent_ref_clk *p_ref_clk_rate)
> >  {
> > -	unsigned long ref_clk1_rate;
> > -	unsigned long ref_clk_rate;
> > +	struct device *dev =3D tp_data->dev;
> > +	u32 ref_clk_rate;
> >  	int ret;
> > =20
> > -	ret =3D clk_prepare_enable(tp_data->clk);
> > +	ret =3D clk_prepare_enable(clk);
> >  	if (ret) {
> > -		dev_err(tp_data->dev, "Failed to prepare ref clock: %d\n", ret);
> > +		dev_err(dev, "Failed to prepare %s ref clock: %d\n", name, ret);
> >  		return ret;
> >  	}
> > =20
> > -	ref_clk_rate =3D clk_get_rate(tp_data->clk);
> > +	ref_clk_rate =3D clk_get_rate(clk);
> >  	if (!ref_clk_rate) {
> > -		dev_err(tp_data->dev, "Failed to get ref clock rate\n");
> > +		dev_err(dev, "Failed to get %s ref clock rate\n", name);
> >  		ret =3D -EINVAL;
> >  		goto disable_clk;
> >  	}
> > =20
> >  	switch (ref_clk_rate) {
> >  	case REF_CLK_19_2MHZ:
> > -		tp_data->ref_clk_rate =3D CLK_19_2_MHZ;
> > +		*p_ref_clk_rate =3D CLK_19_2_MHZ;
> >  		break;
> >  	case REF_CLK_25MHZ:
> > -		tp_data->ref_clk_rate =3D CLK_25_MHZ;
> > +		*p_ref_clk_rate =3D CLK_25_MHZ;
> >  		break;
> >  	case REF_CLK_100MHZ:
> > -		tp_data->ref_clk_rate =3D CLK_100_MHZ;
> > +		*p_ref_clk_rate =3D CLK_100_MHZ;
> >  		break;
> >  	case REF_CLK_156_25MHZ:
> > -		tp_data->ref_clk_rate =3D CLK_156_25_MHZ;
> > +		*p_ref_clk_rate =3D CLK_156_25_MHZ;
> >  		break;
> >  	default:
> > -		dev_err(tp_data->dev, "Invalid ref clock rate\n");
> > +		dev_err(dev, "Invalid ref clock rate: %u Hz\n", ref_clk_rate);
> >  		ret =3D -EINVAL;
> >  		goto disable_clk;
> >  	}
>=20
> [Severity: Low]
> Should ref_clk_rate remain unsigned long to match clk_get_rate()?  On 64-=
bit
> platforms, narrowing it to u32 truncates any misconfigured rate >=3D 2^32=
 Hz,
> which could silently match a valid REF_CLK_* case or log a wrong frequenc=
y.

In v4 ref_clk_rate type will be changed to "unsigned long" to prevent that.
=20
> Also, the default branch omits name from the error message, losing the
> distinction between the main and PLL1 reference clocks.  Using unsigned l=
ong
> for ref_clk_rate and printing name with %lu Hz would address both.

In v4 the clock name will be printed for the "Invalid ref clock rate"
error message.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



