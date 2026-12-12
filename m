Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115755;
	b=ROF19yCN9ve26istyLho7HoyHwo1kp4s9pWN8oChau+ERECbgfPq9AIlwzayQEkLxjN5
	 E/ENzGImYmsdjgxHqiuVNAW1l6ZxXP6dWhIh877haR09nMF80soQAILJRiwCXRWzC+MLh
	 pA2iszz8wYpMePg8fhZ6VjonqX8L35xFHLN7UQlr3VYLpoVTXPTzFDsBr2XbqPpWokZOv
	 rfSP//TtFHi9I799yeI6RRwvn1EVvgE5B1MdcXG+6ej4y+p+SwTly4QNn06Avo+f25AHl
	 C0XKBjZ2qBL17khg04F8cYwH1JdPKCXCvFatLg9vF3yFL378sQKqZ5tcn6/7jWpbCsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A5fvTmc4TXlL3fvjaQhFhGB26AiiGW6KvQcIyd9rMos=;
	b=m4Zb7BzEvmZ9YshlOZ4pb5gPaixx08i73U3T+C9Cre9sHdFN14f+HZZVIbNz59qR4in4
	 mrJA1HQKFL+mjJ3QjJcwjusSkxjulteu1nMYXu4TQjj+uXLrV/O/JFacObLaJWjBktnYS
	 RZpnOyG+DPIvX82fEG1ds1VK/ZwueL0gJe/pAtYgs5Ki9AtPFgiJX+vGXEilQwFhsig8b
	 jiALybvF4CBo/rcp3B+j2gVS5yTnem1aL3WwHiXpTbNL4BFu01R70t6fdz3z+hjD0XA8E
	 +VM3VnsAf6GimvEwxYN2qKC1gpMnXY0OE7Pzp+DUPKWOrH2TQhh0K/QIjLCGQlTZ16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eY1RZcvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58EF606A331
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eY1RZcvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54EEA1F01564;
	Sat, 12 Dec 2026 22:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115755;
	bh=A5fvTmc4TXlL3fvjaQhFhGB26AiiGW6KvQcIyd9rMos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eY1RZcvgD2nkBbMStgYjNBE32hGBGP9XlqLh6kDgwd3Euas1Q5WTYkSx1Qba8/ofu
	 m0VZPpsHXh+esQJrvPHQ0l7cFvBqIeRJzk6ehTXsDiyNbw9dMt3rKp+G77ChoSo5Ec
	 24D+j/o0g1izKdSAJ3dgRqYPBoocimv0HYKRq4Nv9i724IjQ7bJo8pHEaQfGb3NzBX
	 VSQCZDka/MZYKO0RFvQR4rFY/waz7ncbi5H6dxtJYCJvTPRSZIJZTYNYStAbsl4EP5
	 vjAb/opT4NjL7zpRjXvZD+6AL+TIOrv8recOU5CDtz0fuEXXoRS0CBAvem292YwERs
	 uKm4aOlMbsbaA==
Message-ID: <sashiko-outbox-266101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v18 08/13] dpll: sit9531x: add support to get
 and set priority on input pins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211224841.8862-9-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-9-arouhi@sitime.com>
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
Date: Sat, 12 Dec 2026 22:49:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dpll: sit9531x: partial channel state not marked stale on
  HO_CTRL read error
- [Low] dpll: sit9531x: commit message contradicts manual-select pin
  prio_get omission
- [Low] dpll: sit9531x: sit9531x_input_prio_set() skips rollback if pin
  dropped
- [Low] dpll: sit9531x: spurious priority notifications after
  manual-to-auto resume
--

commit d51ef32494f97a33e3c17d1b828f35e1f807eafd
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: add support to get and set priority on input pins

This commit adds priority get and set callbacks for SiT9531x input pins,
updates the priority table commit path to sample lock state and routed
source before forcing holdover, and extends periodic polling to detect and
notify priority changes.

> 0 to 255 over eleven slots; equal priorities keep their table order. A
> PLL on manual input select reports the kept priority.

[Severity: Low]
Is this statement accurate for PLLs that are already on manual input select
at probe?

sit9531x_dpll_pin_ops_get() assigns sit9531x_dpll_input_pin_manual_ops and
sit9531x_dpll_xo_pin_manual_ops to those pins, and neither provides a
prio_get callback, so probe-time manual PLLs omit DPLL_A_PIN_PRIO entirely.
The manual_input branch in sit9531x_dpll_input_pin_prio_get() returning
dpin->prio is only reached when a PLL was registered in automatic mode at
probe and switched to manual select across suspend/resume.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 64308e7ded350..2e7134bd749fc 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -847,6 +882,16 @@ static int sit9531x_prio_table_commit(struct sit9531=
x_dev *sitdev, u8 pll_idx,
>  	memcpy(back, chan->table_pending ? chan->table_back : chan->prio_srcs,
>  	       sizeof(back));
> =20
> +	/*
> +	 * Sample the lock state and the routed source for the pick before the
> +	 * forced holdover changes them.
> +	 */
> +	if (!empty) {
> +		rc =3D sit9531x_chan_lock_fetch(sitdev, pll_idx);
> +		if (rc)
> +			return rc;
> +	}
> +
>  	/*
>  	 * Treat a forced holdover as set by this driver only when the table is
>  	 * empty, when the driver kept it for an empty table, or when a release

[Severity: Medium]
Can an I2C error on the SIT9531X_PLL_REG_HO_CTRL read immediately below
leave chan with a partial sample that is not marked stale?

sit9531x_chan_lock_fetch() overwrites chan->active, chan->locked,
chan->mode, chan->routed_ref, chan->inner_lol, and chan->ho_freeze in place
without refreshing chan->ho_valid.  If reading SIT9531X_PLL_REG_HO_CTRL then
fails, sit9531x_prio_table_commit() returns directly without setting
chan->stale =3D true, allowing sit9531x_dpll_lock_status_get() to report an
inconsistent lock status until the next poll succeeds.

[ ... ]

> @@ -1072,6 +1125,59 @@ static int sit9531x_prio_table_apply(struct sit953=
1x_dev *sitdev, u8 pll_idx,
[ ... ]
> +int sit9531x_input_prio_set(struct sit9531x_dev *sitdev, u8 pll_idx,
> +			    u8 input_idx, u8 prio)
> +{
[ ... ]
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
> +	if (rc && !sit9531x_prio_table_held(sitdev, pll_idx, chan->prio_mask)) {
> +		chan->cfg_prio[input_idx] =3D old_prio;
> +		chan->cfg_known =3D old_known;
> +	}
> +
> +	return rc;
> +}

[Severity: Low]
Can rollback be skipped here if input_idx was dropped from the hardware
table before the write failed?

If an external rewrite removed input_idx from the table and
sit9531x_prio_table_commit() fails on SIT9531X_PLL_REG_HO_CTRL, the out:
path runs sit9531x_chan_state_fetch(), which clears BIT(input_idx) from
chan->prio_mask while sit9531x_prio_cfg_seed() preserves the new
chan->cfg_prio[input_idx] because BIT(input_idx) is already in cfg_known.
sit9531x_prio_table_held() then checks only the remaining members of
chan->prio_mask and returns true, so sit9531x_input_prio_set() returns an
error to userspace while keeping the uncommitted priority.

Checking !(chan->prio_mask & BIT(input_idx)) alongside
!sit9531x_prio_table_held() would restore old_prio and old_known in that
case.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 299aab217405d..abc263914de87 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -484,19 +585,82 @@ const struct dpll_pin_ops *
[ ... ]
> +/* Caller must hold sitdev->multiop_lock. */
> +static void sit9531x_dpll_pin_snapshot(struct sit9531x_dpll *sitdpll,
> +				       const struct sit9531x_dpll_pin *pin,
> +				       enum dpll_pin_state *state,
> +				       enum dpll_pin_operstate *operstate,
> +				       u8 *prio)
> +{
> +	struct sit9531x_dev *sitdev =3D sitdpll->dev;
> +	u8 id =3D pin->id;
> +
> +	sit9531x_dpll_selection_state_get(sitdev, sitdpll, id, state);
> +	sit9531x_dpll_selection_operstate_get(sitdev, sitdpll, id, operstate);
> +	/* A PLL on manual input select reports no priority */
> +	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input ||
> +	    sit9531x_input_prio_get(sitdev, sitdpll->id,
> +				    sit9531x_input_hw_src(id), prio))
> +		*prio =3D pin->prio;
> +}
> +
> +/*
> + * Record the priority the XO pin reports; return true if it changed. Ca=
ller
> + * must hold sitdev->multiop_lock.
> + */
> +static bool sit9531x_dpll_xo_prio_update(struct sit9531x_dpll *sitdpll,
> +					 struct sit9531x_dpll_pin *pin)
> +{
> +	struct sit9531x_dev *sitdev =3D sitdpll->dev;
> +	u8 prio;
> +
> +	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input ||
> +	    sit9531x_input_prio_get(sitdev, sitdpll->id,
> +				    sit9531x_input_hw_src(pin->id), &prio) ||
> +	    prio =3D=3D pin->prio)
> +		return false;
> +
> +	pin->prio =3D prio;
> +
> +	return true;
> +}

[Severity: Low]
Can sit9531x_dpll_pin_snapshot() and sit9531x_dpll_xo_prio_update() trigger
spurious pin change notifications after a manual-to-automatic resume?

If a PLL is on manual input select at probe, its selection and XO pins are
registered with manual ops (prio_get =3D=3D NULL) and pin->prio stays 0.  I=
f a
profile reload over suspend flips chan->manual_input to false,
sit9531x_resume() keeps the probe-time pin->ops so DPLL_A_PIN_PRIO is still
omitted, but sit9531x_dpll_changes_check() now sees priority changes and
sends dpll_pin_change_ntf() for pins that do not report priority on that
PLL.

Skipping priority tracking when pin->ops && !pin->ops->prio_get would
prevent these notifications.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224841.8862=
-1-arouhi@sitime.com?part=3D8
