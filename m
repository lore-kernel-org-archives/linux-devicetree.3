Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962747;
	b=hVzCMfkJcI4H1PQN32B7r2RMamelRN04yHpr57BvMPNVs+2yVEysa6Q8Dm0iIRoYVEdB
	 B8Utx1OIcGAO+InkzvcEa8GxLBUkDolD08qp3zYG9l4qNg2q/VT8DbkwekNbc/GhUS6D9
	 6qQQNCYQAz4LU9RCr8JWO105CVXJQz1vIb2LehW2B8u6puoslt+Uy0r9fW6u8O8hqRuP8
	 TDjp7Ui9vE1azLhmGDs+UuSlI4zYOAG3n8lO2NxAo0fhgiRzQUsR1zYbjC13UEUmUyrj8
	 V9yYjI2FyoUdAMIjveknFIq5Y73Y1GHnsCJp4cmkEFFmHd0BzCSTH4RhQuff+Ir0xFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IEEfGRY/7NWKtJ7MCHJdd1O5lSGtiJXaJ4e4kR+wWJs=;
	b=X9qwNLOLqAFDiNZG9/05hcsAX+YzeSJFVTVUHSX+kRgA6BKB+xAyWDOQ/H51GMZk42Qn
	 ndCtjuamNOdglUrAL9yELlLfGS6SBa0HLlodwja0HO31KiACiAr1LssuGlZw/b82I2Y/u
	 d34RI7aTYXgSTGspUPtu46Kh2CIgEec2qBBqCqh7wyYbxpptjld23SYWNmDTa8USWg0C9
	 ClVx6JN6HAas7mOy3K8dlgRcMc2J0tTDX47IgAVJmR4miSY+JqFtQPkPdEcB2WyNxX9Rl
	 rGCWDVTUgyhFhpanQ1CPPbqO0Rb47FVHfxhK+CNXr2RaXk+coXZmO4rqJofvkNVS1JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZLwUX2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DDB606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZLwUX2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C7C1F000D9;
	Tue, 22 Dec 2026 18:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962746;
	bh=IEEfGRY/7NWKtJ7MCHJdd1O5lSGtiJXaJ4e4kR+wWJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZLwUX2J8F1FsnOAT2p0ACMzx/p9IESIQZaqe07p1BdUP4J4S41r37DpFatKCV3Tn
	 Bu1byXLxu6VDOHmXBYWKi10VvdeuKmaV+LoGuVr7Vil2Zx3eKlhjDI5nH+xw6uzu0Q
	 BV4HJAz1qjbfcTBpMpJn7yvrgcb/tdpmloopXBs+IgRsxmFUyXOM7OaRogE8eOOk+7
	 fq/OcXyh79ryT9Udwtjjah6kWliB9klhyCyqsiXwvAvR3owhqYJp0ccddvVuTzBJa3
	 ApKyeH8IaID8TPukyQ9T5mRbwC+h2dDkk0XZZtGuhI20ToWj8Zjcb6AQmaFQUwtzGE
	 PdHdFAD6wehRw==
Message-ID: <sashiko-outbox-284767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 18/22] phy: cadence-torrent: only enable internal SSC
 when no external SSC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-18-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-18-5319a401a2e0@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:05:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: cadence-torrent: non-NO_SSC link->ssc_mode breaks DP
  table lookups
--

commit f30055c26ae215a0626ea6a26d835c72502fadd2
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: only enable internal SSC when no external SSC

This commit makes link->ssc_mode the single source of truth for DisplayPort
SSC configuration so internal SSC is not enabled when external SSC is
configured, and restores link->ssc_mode in tp_configure_links() instead of
always initializing without SSC.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index e657fdc0e1cd0..eb60ab99a678d 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> @@ -1296,8 +1296,12 @@ static int tp_dp_configure_rate(struct tp_data *tp=
_data, struct tp_link *link,
>  	}
>  	ndelay(200);
> =20
> +	/* If spread spectrum clock (SSC) is external, do not enable internal S=
SC */
> +	if (link->ssc_mode !=3D EXTERNAL_SSC)
> +		link->ssc_mode =3D dp->ssc ? INTERNAL_SSC : NO_SSC;
> +
>  	/* Reconfigure registers associated with link rate */
> -	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
> +	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, link->ssc_mode =3D=
=3D INTERNAL_SSC);
>  	return 0;
>  }

[Severity: Medium]
Can setting link->ssc_mode to INTERNAL_SSC here break DisplayPort register
table lookups on resume?

When tp_resume_noirq() calls tp_configure_links(),
tp_configure_single_link() and cdns_torrent_phy_configure_multilink() pass
link->ssc_mode directly to cdns_torrent_get_tbl_vals() without clamping
TYPE_DP to NO_SSC.

All TYPE_DP entries in the driver's lookup tables are keyed only with
NO_SSC, so the lookups return NULL and silently skip PMA common, TX lane,
and RX lane register initialization.  The same miss happens at probe time
when cdns,ssc-mode is set to INTERNAL_SSC or EXTERNAL_SSC.

This is resolved later in the series by commit "phy: cadence-torrent:
rewrite Torrent PHY driver", which removes the lookup tables.  Normalizing
ssc to NO_SSC for TYPE_DP in tp_configure_single_link() and
cdns_torrent_phy_configure_multilink() would preserve bisectability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D18
