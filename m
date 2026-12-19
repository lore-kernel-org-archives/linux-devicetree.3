Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721198;
	b=ECEaNglJhJLiJP4evVPPigB2DLh2dZelTlr0OvbLVxkk0K7K2TowpYcIcuFymOd/joTB
	 9VStZaquOixcNv3CQxlEXKRme33M4Gr6zcJtacuPuREzhFSBAaASmw3L19RQF0Ma6s8C/
	 4Yt5pz4wWeC4DV9qP2Jck7M7uSfn7QbAGzfnU1u8QtkHlKGx2Qkx/3WnpQWSPk8yeyROo
	 yOm4RZs5u11rVzJ59MBlgpvsQd8ioGGsTDDYYEfxl58INzAcCFb19Ze+4cxA/4pALeh+o
	 Y4sM2r35PwsfJTU1Vmx7jP2ogKK//UavJTvI67o0gsUrENYDytE0ixZvjZaY67T2tsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MsAfXZg61F6tKf0eZFO7aiQFCqNArf9yi5zNRYVpsgw=;
	b=RePTFM2pECIcm2gXtQfwdxnZ5Aa2jtsRMpZL80Kf7VarzSM7P9X1dlSZ08VvHr7BoxLy
	 Qnm9+FMebGGXzjoBVs1ErTx6eRbGtvCR1L6EREb8Bm0N7vgY12wLmpa4tysW6waGwq6x8
	 5lEccExvoLuO7nyf2wKT/TVQCpKR60P9+mtZlAPod8B7Rs9LrgeeKugA0zCMh+zVDBPvT
	 UthP08gjFzX0X3J+Gt51VezFFpQNdVqh+OJXt3/IbFvHL2hpTfpgm7B00gTD0I/CiYO8H
	 uO6/JOqKBHD4c2Z2WFXQHrgFLVTzhhOB7tplxrrdOWqK1YScvhOIXSTTTcSd6Ohs2ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8GWX1RV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C2B606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8GWX1RV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049721F000D9;
	Sat, 19 Dec 2026 22:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721198;
	bh=MsAfXZg61F6tKf0eZFO7aiQFCqNArf9yi5zNRYVpsgw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8GWX1RVUkkDDwim6msiJgT099hqa6LGMUCYGaIUQ50+F8zZoROb+DR1fttXwCnbB
	 nS63T+u13qvMEIZG/BgE5+urrgmDHhoqn5C77aaWzWe0QWE10UCCd7peLKpFJBUTVc
	 iug3RiYh7lSRFAOz3iXFzyjUo4eC+MDkRk0q4nrjfmDanTslXqEcgLp1fRt/voesin
	 JZBgzaz/tcfY6ZIYkYZ/Vhd27AS1xyIUiq/dreIPaeB8U8Lt8xDHzDyI9TvmxPkrvK
	 veW5kQvQPqmYBvNsTP1JxkNaIV2Y7rJB5vuVY20/BSrxsskY+YNPLzoLcyVEORYEZ1
	 /vYMzn9zFGOkA==
Message-ID: <sashiko-outbox-279904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 08/13] dpll: sit9531x: add support to get
 and set priority on input pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-9-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-9-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 22:59:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dpll: sit9531x: sit9531x_input_prio_set() mishandles re-seed on
  commit error
--

commit 63506664f3174b09103f0a13b70f5aebccd09d62
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: add support to get and set priority on input pins

This commit adds priority get and set support for SiT9531x DPLL input
pins, rebuilding the hardware priority table for listed sources and
updating periodic poll notifications for priority changes.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index bbe27afffd62d..92617543098da 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> +int sit9531x_input_prio_set(struct sit9531x_dev *sitdev, u8 pll_idx,
> +			    u8 input_idx, u8 prio)
> +{
> +	struct sit9531x_chan *chan;
> +	u16 old_known;
> +	u8 old_prio;
> +	int rc;
> +
> +	lockdep_assert_held(&sitdev->multiop_lock);
> +
> +	if (pll_idx >=3D SIT9531X_NUM_PLLS)
> +		return -EINVAL;
> +	input_idx =3D sit9531x_prio_src_canon(sitdev, input_idx);
> +	if (input_idx >=3D SIT9531X_PRIO_NUM_SRC)
> +		return -EINVAL;
> +
> +	chan =3D &sitdev->chan[pll_idx];
> +	old_prio =3D chan->cfg_prio[input_idx];
> +	old_known =3D chan->cfg_known;
> +	chan->cfg_prio[input_idx] =3D prio;
> +	chan->cfg_known |=3D BIT(input_idx);
> +
> +	if (!(chan->prio_mask & BIT(input_idx)))
> +		return 0;
> +
> +	rc =3D sit9531x_prio_table_apply(sitdev, pll_idx, chan->prio_mask);
> +	/* Keep it only if the source is still listed and the table holds it */
> +	if (rc && (!(chan->prio_mask & BIT(input_idx)) ||
> +		   !sit9531x_prio_table_held(sitdev, pll_idx,
> +					     chan->prio_mask))) {
> +		chan->cfg_prio[input_idx] =3D old_prio;
> +		chan->cfg_known =3D old_known;
> +	} else if (rc) {
> +		/* The table took; the poll retries a failed holdover release */
> +		rc =3D 0;
> +	}
> +
> +	return rc;
> +}

[Severity: Low]
Can this error path swallow a failed table commit or clobber a freshly
re-seeded chan->cfg_prio[] when the hardware table changed outside the
driver?

If sit9531x_prio_table_commit() fails before writing the table, such as
on the SIT9531X_PLL_REG_HO_CTRL write, its out: label still calls
sit9531x_chan_state_fetch().  When an external profile reload or I2C
tool modified the hardware table since the last poll,
sit9531x_chan_state_fetch() calls sit9531x_prio_cfg_seed(), overwriting
chan->cfg_prio[] with the hardware slot indices and updating
chan->seen_srcs.

If that external table is compacted and duplicate-free,
sit9531x_prio_table_held() rebuilds from the re-seeded chan->cfg_prio[],
matches chan->prio_srcs, and clears rc to 0.  Userspace then gets
success despite the failed write and unapplied priority, and
sit9531x_dpll_input_pin_prio_set() baselines the pin to the re-seeded
priority.

Conversely, if the external table has gaps or duplicate slots,
sit9531x_prio_table_held() returns false and chan->cfg_prio[input_idx]
is restored to stale old_prio while chan->seen_srcs already matches
hardware, so later polls never re-seed it.

Checking whether chan->cfg_prio[input_idx] was re-seeded (or having
sit9531x_prio_table_commit() report whether the table write itself took)
before clearing rc or restoring old_prio would avoid both outcomes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D8
