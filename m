Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529569;
	b=TserEvCJcDsAfjAnp1866Gyepa/mupfCI6RK1fmmQnFLthTsgQoc4dc9PDxmfdt6OYGK
	 l/3G3a4WDxxBL2gRxeBWZfP05OkH3SFHV/Ejy6hk4jgUGG2h9hXVtpl5kwKpBJ7YkXeVZ
	 7YDSmdf3Mj+ERToc931NTdP4TL03iuCfh7fUK8ZnLCoF/3kuBQ4lQ9CWVk/93RORQWrPw
	 3no6c46XFCwYMiqMxRYO70C6gFiqtvmYGAdCnUDdVZZwKZaLZxft/UwAVa/n3hKzUbt1u
	 4dMYt+f7a5zA6Ayzx9s3WzHEJ/jyWZ6fIcy9zMR/louefVMIQErNdd4LjQo8BTTUC7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529569;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=ifKJ9Bu1sQ0KvR4pmBgAzinp7/VABoYLUkB6JaB0Yy4=;
	b=0q1IgDYPTsmrl73JzTspS7LNWzm7d27xorTylkJmEP5q/3TfGu0fB/tmml8t3AGGu/5m
	 /EVNzB3DYMVb/cjShvQbjMoesCzcMyyDQ7BB6cHsKCKa4aOa3YabHl5QqDuuZJCse9nu/
	 205X9hwGTB8oxqyUDlFeXoxJfeF849qmjnkCzC6Yh6QnrZj5lEmASJCcvsVkBzieMzSow
	 wi+zyZQRndjR4WNnHWQrOCy33ka5xhOmmAppbJntdhhjEWWUMThvq+AALnkqf5RspKVc7
	 Gsm2IdKlDKMVJnqUJfIhRH7r+mCJYQ97eeZpDFCayjvHxipZtbo2oYnbnZtqSXru4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tzmGVVGQ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A26D606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A26D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tzmGVVGQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A1A1F1A1B12;
	Thu, 17 Dec 2026 17:46:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6946560439;
	Thu, 17 Dec 2026 17:46:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AABA1103C125F;
	Thu, 17 Dec 2026 18:45:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797529561; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ifKJ9Bu1sQ0KvR4pmBgAzinp7/VABoYLUkB6JaB0Yy4=;
	b=tzmGVVGQzn1xmI51+OV9VBNZoDrX/asfSzDtl8x3MRIyTgFyUBCTOwGPnnl2ABxPscFVDn
	kp4kxXQGHd/KrqJosJs+aJEcm/xPE0Ep07eSrhC5qgJGtXfvFo9PtwUrj3QfvrXE9mAUrF
	2j1E0Q+pFIdDNHJ6o88JXjQ6h5PleLddf1GkqeEYiXWwDsXJwhfDehLf5jKEAEElHc9CTq
	zldc4/ZcXw4y6A0+G4IMwCaAvp87atnu523wv480PJHh7NM8hfQHsqnNjbTTH/jndd+A4p
	dVNZZYKadPvpgaz49qLYZ2uHI2cxjme5A7mJQLhluMipBWID75ibTfBwtAbX9A==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 17/21] phy: cadence-torrent: track current DP link bit rate
Date: Thu, 17 Dec 2026 18:45:58 +0100
Message-ID: <59lqX_-nSvyF7WwbGljRlA@bootlin.com>
In-Reply-To: <sashiko-outbox-261855@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-17-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261855@kernel.org>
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

On Thursday, December 10, 2026 at 7:33=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: cadence-torrent: tp_phy_configure() drops DP bit_rate
>   before clk init
> --
>=20
> commit 9c2bddde9c48d78a38a971c80959eeef969da782
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: track current DP link bit rate
>=20
> This commit renames max_bit_rate to bit_rate in struct tp_link, records
> the programmed DisplayPort link rate in tp_dp_configure_rate(), and uses
> that stored rate in tp_configure_links() so suspend/resume restores the
> configured rate rather than always using the maximum.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index f9ca0d1f6699d..6e36a19053dfa 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -1292,6 +1292,8 @@ static int tp_dp_configure_rate(struct tp_data *t=
p_data, struct tp_link *link,
> > =20
> >  	/* Reconfigure registers associated with link rate */
> >  	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
> > +
> > +	link->bit_rate =3D dp->link_rate;
> >  	return 0;
> >  }
>=20
> [Severity: Medium]
> Can link->bit_rate remain stuck at max_bit_rate when the PHY was
> pre-configured by the bootloader?
>=20
> When cdns_torrent_phy_probe() detects an already-configured PHY, it skips
> tp_ref_clks_init() and leaves tp_data->ref_clks_initialized false and
> link->bit_rate at max_bit_rate.
>=20
> If a consumer then calls phy_configure() with opts->dp.set_rate set to a
> lower rate, tp_phy_configure() skips tp_dp_set_rate() and returns 0
> without recording the rate:
>=20
> drivers/phy/cadence/phy-cadence-torrent.c:tp_phy_configure() {
>     ...
> 	if (opts->dp.set_rate && tp_data->ref_clks_initialized) {
> 		ret =3D tp_dp_set_rate(tp_data, link, &opts->dp);
>     ...
> }
>=20
> On the first suspend/resume cycle, tp_resume_noirq() initializes the
> reference clocks and calls tp_configure_links(), reprogramming the DP PLL
> to the stale max_bit_rate.
>=20
> With cdns-mhdp8546, HPD can bring the link up before a CRTC is enabled
> and leave mhdp->link_up true across suspend/resume.  When the display is
> later enabled, cdns_mhdp_atomic_enable() skips retraining and streams at
> the lower rate while the PHY PLL runs at max_bit_rate, breaking output.
>=20
> Recording link->bit_rate in tp_phy_configure() whenever opts->dp.set_rate
> is set (after tp_dp_verify_config() succeeds) would avoid restoring the
> wrong rate on resume.

Indeed  this might be an issue. In v4, I will add an utility function
named tp_dp_save_rate_cfg() that save the rate configuration even if
the rate cannot be applied during the initial configure.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



