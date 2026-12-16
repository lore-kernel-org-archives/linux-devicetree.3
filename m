Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439665;
	b=R9GeeBTizgF3WnwfzzF428vLgRd8Atu3E+yb8jl6VctDDxfT+6dTwTGl39SoVycnAEf+
	 TeVfF4OSE1CfurKwo+DxDyPKFq3rbhQRKLmuImaJ5cd70MEAWRdWKPoc8/arThfKl7yTF
	 7CGJcVlVgOj7B7qDUkpZBhiCCNS+hyIb8CqlWEL34to3+0gCDz/1uvpb9UatGoPfbOrkV
	 kDCr0kO2OFSOCcm1/fm39beQhNl1rYNNjezA7PeC+JFxFIidUI5TQC8+1+kLtPv6PkQs7
	 i+SYCbrUjNn1NV0vlwS3kmBvRB1/OP37C8vwYGxSEGgQOMKWwgjearTDCjKwYdlEklw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439665;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=HcoH5dM2xgB9ePFTMVZo9E93W9NDL4byTl0kKLUFDLI=;
	b=wBp9h08YhDcdNDpjD3KpSlc9S1MqmSgiH0aQ7X1yWVipPai7uzW53G2vBJwY/7UCrjpi
	 3Frz9NzNvl7wdSG9W2FTipqpppUWeg3pGcehanudME39nd5pm0Y8O4TbuQS0OUG19SVOQ
	 /eV0p2WwgopuKKSEFn5VGHq3Op5k3p/1PDAO/x0X0RtjSa2jhRq0dKiOhby8HRIC33Axa
	 t5FrLmLeP/VPqAIapKpDiKJ04yUKMQmX/BWGtB3IrfoJpLjkcNBH0ptmG6jzw3Iw71RYM
	 kdl5sdypHZyfXBMY00CTXsUiL0bjPIw11+hjDF45PTZYN2akId5ebXSNVsA6Siyf2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U9sORPxl;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBB7606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBB7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U9sORPxl
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 346FE1A1AE3;
	Wed, 16 Dec 2026 16:47:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 022FC60887;
	Wed, 16 Dec 2026 16:47:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F20DD103C105B;
	Wed, 16 Dec 2026 17:47:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797439662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HcoH5dM2xgB9ePFTMVZo9E93W9NDL4byTl0kKLUFDLI=;
	b=U9sORPxlOaUga+IiAhp9nYU8q6B+vg2RipBmjo7y3ggERgR2oBg89k1Fm/Q9jpTCbXDHOo
	RwaB8KJsusDWhujJcNaQHNGqrXPldNc2bzd+OHH1B/3XzMV3L0dOEVudqONTIHL95yMw5B
	0ZqluzYfHIfLpAcrxlbbN5t557EeVicZJgkvxcRvJ1d9ahirKO7xNRCer90L9C0MgStVto
	ZuBvO+BGPIW0mryUxkceceKrZABaB9lQGUBK3IlvjBnxjJUrZgkOkQrNbdbmVl8oYedIom
	Ls9TquFAvEVKOZ72+XSzZWptxTdQtLl2nDTtDWEyF6LEF5Lc7BXZMsN0YB4iYg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject:
 Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to prepare for
 rewrite
Date: Wed, 16 Dec 2026 17:47:39 +0100
Message-ID: <RmRrup0ISyGd-U5bPpaLvw@bootlin.com>
In-Reply-To: <sashiko-outbox-261530@kernel.org>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261530@kernel.org>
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

On Thursday, December 10, 2026 at 4:59=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: cadence-torrent: commit message contradicts diff on moved
>   helpers
> --
>=20
> commit 8282713248a559f6715551dab3399b398bcc2861
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: rename symbols to prepare for rewrite
>=20
> This commit renames structs, fields, and functions in the Cadence Torrent
> PHY driver to shorter tp_ names and adds section-header banners in
> preparation for a driver rewrite.
>=20
> > Move clock-provider, reset, power management, port configuration and
> > DisplayPort helpers into functional groups to make subsequent changes
> > easier to follow.
>=20
> [Severity: Low]
> Is this paragraph accurate about what the patch moves?

The commit message is indeed no longer accurate.

> None of the clock-provider, reset (tp_of_get_reset()), power management
> (tp_suspend_noirq(), tp_resume_noirq()), or port configuration
> (tp_phy_init(), cdns_torrent_phy_configure_multilink()) helpers are
> relocated in this commit.
>=20
> The only code moves are relocating the three refclk struct definitions
> and shifting tp_dptx_wait_pma_cmn_ready() above tp_dp_run(), alongside
> inserting four section-header banners.
>=20
> Later patches in the series (commit "phy: cadence-torrent: unify link
> configuration in the probe" and commit "phy: cadence-torrent: rewrite
> Torrent PHY driver") finish reorganizing the file, so this commit message
> should describe only what this patch actually moves.

This will be fixed in v4

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



