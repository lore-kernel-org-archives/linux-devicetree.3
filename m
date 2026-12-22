Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962789;
	b=zu0bmGp90wZBphM3e/jmPbx0saouDFVLUmTmQzZxIwFmz8wYjCAVncnNzJeQHv46n3MO
	 HB6L60Vj2wVoZ4BVg2hHuU74Lf64N8NYwfMKda+HjdVClrsHNzrOSFzrD9Y4EQfh2yJuI
	 x/ZdoKtwn49ft7t7FrLLJ7izteLBCANvaMpLgWpdCNPkX+zXVEqOpU2K3t1NF8H0pI6e7
	 QBwYMFURhtzLVngdXoK6slyPh3Hocs5F2XyFHBVtZ5FR1j9aVqfmfQt4MUqSXpJkdCufc
	 Hcr8YMrw1a/Y69nHoyfQEcuvtULjlH0CmqlhN08sU5s3mJ98F0f+iu+QsQ+OBARBzSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SgsYLehFjsnooLx7u+CIk1pzl4RWmgi7QTiDFfkt/ww=;
	b=iupAxEdJmgiH4JHCnMJMgXSvM4h7JD0SRHOXRUglUSn0U+zmmUD6+A6hI/n5zaSM924S
	 ni3SWo6LLnrNRrFvjtM40FI2fWiNRojZsDIkJ++JeKOd50rO7IBocH9+Z3oDU6iFMvDvV
	 nWq6WjN+b2Y8481yz0n8lLSjzXHraIMPJSJZaJ3KpAUlVOOdAhanQ4mAbGVhNO75gzSCf
	 fy3jn/PrpD1YPKXBG+9zhwLaQ1DnKbpGdxmQOG9+gPF8IebaaOr7SSgu8ZHL6Sx7cJV8u
	 JTO+46O/xc/tW/tmAry2td1xQItYSbMYUYSmeoo3lB4rDQikmXTYLZT0GXz5wdi4cgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRDw3NyR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B51606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRDw3NyR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61DA51F000D9;
	Tue, 22 Dec 2026 18:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962788;
	bh=SgsYLehFjsnooLx7u+CIk1pzl4RWmgi7QTiDFfkt/ww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PRDw3NyRtxLN+P3xir6fJ2UxjyTwPtqciK6stLZsLHBG3TOsiCk/I0SOlAa/vFFzs
	 6FkcVc2NwjqjmcXoGMnwn8wmF0V/R0BIHWxQIrwPUctNZt6TeD6l0gBlVVv467aHLf
	 lfpZJeoQRwyShOF1froKoyBHHEQr9xJKJ3cSkYOX2t7MC12xLchmLGbYrnmWkQKZ/i
	 bW7OnaBMTRao5AgQfD+aNrd6wkwXc7KNzLQ35FBR0t91hxf+g/yTyEA6CNf8e+6JoR
	 4F4f3hyKDypSNWZn3UxGT5JsfM9Ya6oRmlrVoUc/4v+2aKdQXQBraYPx2tASb85CfG
	 xd11ZQ0mBmSVQ==
Message-ID: <sashiko-outbox-284770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/22] phy: cadence-torrent: unify link configuration
 in the probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-16-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-16-5319a401a2e0@bootlin.com>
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
Date: Tue, 22 Dec 2026 18:06:27 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] phy: cadence-torrent: tp_phy_on()/off() reset pre-configured
  shared SERDES
- [Medium] phy: cadence-torrent: tp_phy_configure() polls PMA while DP
  PHY is in reset
- [Medium] phy: cadence-torrent: tp_dp_set_rate() runs after unclocked
  tp_dp_set_lanes()
- [Low] phy: cadence-torrent: tp_phy_configure() leaves DP link stopped
  on rate error
- [Low] phy: cadence-torrent: tp_phy_off() leaves lnk_rst asserted on
  phy_rst error
--

commit 6fa2df20a171f2442a96e4838fd8cc1a9ab392bf
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: unify link configuration in the probe

This commit moves single-link and multi-link PHY register programming
into tp_configure_links() called from probe and resume, moves link and
global PHY reset handling into tp_phy_on() and tp_phy_off() using an
nb_phy_on counter, and defers DisplayPort link bring-up to tp_phy_on().

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 44bed1f0c173c..cbd1de72468f4 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -1377,55 +1402,29 @@ static int tp_dp_set_lanes(struct tp_data *tp_dat=
a, struct tp_link *link, u32 nu
> =20
>  	/* update the number of used lanes */
>  	link->num_lanes =3D num_lanes;
> -
> -	/* Wait, until PHY gets ready after releasing PHY reset signal. */
> -	ret =3D tp_dptx_wait_pma_cmn_ready(tp_data);
> -	if (ret)
> -		return ret;
> -
> -	ndelay(100);
> -
> -	/* release pma_xcvr_pllclk_en_ln_*, only for the master lane */
> -	value =3D tp_reg_dptx_read(tp_data, PHY_PMA_XCVR_PLLCLK_EN);
> -	value |=3D 1 << mlane;
> -	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_PLLCLK_EN, value);
> -
> -	ret =3D tp_dp_run(tp_data, link);
> -
> -	return ret;
>  }
> =20
>  /* Configure link rate as required. */
>  static int tp_dp_set_rate(struct tp_data *tp_data, struct tp_link *link,
> -			  struct phy_configure_opts_dp *dp)
> +			  const struct phy_configure_opts_dp *dp)
>  {
>  	int ret;
> =20
> -	ret =3D tp_dptx_set_power_state(tp_data, link->mlane, link->num_lanes, =
POWERSTATE_A3);
> +	ret =3D tp_dptx_set_power_state(tp_data, link->mlane, link->max_lanes, =
POWERSTATE_A3);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can calling tp_dp_set_rate() right after tp_dp_set_lanes() time out on a
combined lane-count and rate change?

cdns_mhdp_link_training_init() passes set_lanes and set_rate together on an
active link.  tp_dp_set_lanes() pulses only master-lane PHY_RESET (leaving
non-master active lanes at 1), clears PHY_PMA_XCVR_PLLCLK_EN across all
lanes, and returns without waiting for PHY_PMA_CMN_READY.

If PHY_PMA_XCVR_POWER_STATE_ACK still reads non-zero on a non-master lane
when tp_dptx_set_power_state(..., POWERSTATE_A3) runs, polling for an A3 ACK
on unclocked lanes can return -ETIMEDOUT and fail DisplayPort link training.
Running tp_dp_set_rate() before tp_dp_set_lanes(), or skipping the A3
teardown when tp_dp_set_lanes() just reset the link, would avoid this.

[ ... ]

> -	if (opts->dp.set_lanes) {
> -		ret =3D tp_dp_set_lanes(tp_data, link, opts->dp.lanes);
> -		if (ret) {
> -			dev_err(&phy->dev, "tp_dp_set_lanes failed\n");
> -			return ret;
> -		}
> +	if (opts->dp.set_lanes && opts->dp.lanes !=3D link->num_lanes) {
> +		tp_dp_set_lanes(tp_data, link, opts->dp.lanes);
> +		run_needed =3D true;
>  	}
> =20
>  	/*
> @@ -1489,14 +1524,19 @@ static int tp_phy_configure(struct phy *phy, unio=
n phy_configure_opts *opts)
>  	if (opts->dp.set_rate && tp_data->ref_clks_initialized) {
>  		ret =3D tp_dp_set_rate(tp_data, link, &opts->dp);
>  		if (ret) {
> -			dev_err(&phy->dev, "tp_dp_set_rate failed\n");
> +			dev_err(&phy->dev, "Set rate failed\n");
>  			return ret;
>  		}
> +		run_needed =3D true;
>  	}

[Severity: Low]
If tp_dp_set_rate() fails after tp_dp_set_lanes() ran, does this leave a
powered-on DP link stopped?

When set_lanes changes the lane count and set_rate is also set (as in
cdns_mhdp_link_training_init()), tp_dp_set_lanes() has already cleared
PHY_PMA_XCVR_PLLCLK_EN and updated link->num_lanes.  Returning early skips
tp_dp_run(), and a later retry with the same lane count and set_rate unset
will skip tp_dp_set_lanes() because opts->dp.lanes =3D=3D link->num_lanes,
leaving the link stopped.

>  	if (opts->dp.set_voltages)
>  		tp_dp_set_voltages(tp_data, link, &opts->dp);
> =20
> +	/* Restart the link after reconfiguration if it was already running */
> +	if (phy->power_count && run_needed)
> +		ret =3D tp_dp_run(tp_data, link);
> +
>  	return ret;
>  }

[Severity: Medium]
Will phy_configure() with set_rate fail with -ETIMEDOUT when called while
phy->power_count is 0?

Probe and tp_phy_off() leave phy_rst and lnk_rst asserted, so calling
phy_configure() before phy_power_on() runs tp_dp_set_rate() ->
tp_dp_configure_rate() while the PMA common block is in reset.
tp_dp_configure_rate() clears PHY_PMA_PLL_RAW_CTRL and polls
PHY_PMA_CMN_CTRL2 bits 2 and 3 for PLL ready de-assertion, which times out
before tp_dp_update_pll_freq() is reached.

Even after commit "phy: cadence-torrent: rework suspend/resume to restore
link config" skips the A3 and PLL-disable steps when link->rst_asserted is
set, tp_dp_configure_rate() still polls PHY_PMA_CMN_CTRL2 unconditionally.
When the PHY is in reset, updating the PLL frequency registers directly as
tp_configure_links() does would avoid the timeout.

> @@ -1507,46 +1547,67 @@ static int tp_phy_on(struct phy *phy)
>  	u16 val;
>  	int ret;
> =20
> -	if (tp_data->already_configured) {
> -		/* Give 5ms to 10ms delay for the PIPE clock to be stable */
> -		usleep_range(5000, 10000);
> -		return 0;
> -	}
> -
> -	if (tp_data->nb_links =3D=3D 1) {
> -		/* Take the PHY lane group out of reset */
> -		reset_control_deassert(link->lnk_rst);
> +	mutex_lock(&tp_data->lock);
> =20
> +	if (tp_data->nb_phy_on =3D=3D 0) {
>  		/* Take the PHY out of reset */
>  		ret =3D reset_control_deassert(tp_data->phy_rst);
>  		if (ret)
> -			return ret;
> +			goto done;
>  	}
> =20
> +	/* Take the PHY lane group out of reset */
> +	ret =3D reset_control_deassert(link->lnk_rst);
> +	if (ret)
> +		goto phy_reset;

[ ... ]

> +started:
> +	tp_data->nb_phy_on++;
> +	goto done;
> +
> +reset_link:
> +	reset_control_assert(link->lnk_rst);
> +phy_reset:
> +	if (tp_data->nb_phy_on =3D=3D 0)
> +		reset_control_assert(tp_data->phy_rst);
> +done:
> +	mutex_unlock(&tp_data->lock);
> +	return ret;
>  }

[Severity: High]
Do tp_phy_on() and tp_phy_off() break pre-configured shared SERDES links by
toggling phy_rst and lnk_rst?

On a pre-configured SERDES shared with a remote core (such as TI R5F EthFW),
tp_phy_off() asserts tp_data->phy_rst when nb_phy_on reaches 1, driving the
global phy_reset_n low in wiz_phy_reset_assert()
(drivers/phy/ti/phy-j721e-wiz.c) and tearing down active sibling links.  In
this patch, tp_phy_off() also leaves tp_data->already_configured set, so a
subsequent tp_phy_on() skips tp_dp_run() and PHY_PCS_ISO_LINK_CTRL polling
while ref clocks remain uninitialized.

Even after commit "phy: cadence-torrent: allow config on an
already-configured DP link" tracks already_configured per link and guards
tp_phy_off() with !has_already_configured_link(), remote-core lanes omitted
or disabled in the Linux DT are not in tp_data->links[], so powering off the
last Linux link still asserts global phy_rst.

In addition, the phy_reset error path in tp_phy_on() still asserts
tp_data->phy_rst whenever nb_phy_on =3D=3D 0 without checking for
already-configured sibling links.  tp_phy_on() also unconditionally calls
reset_control_deassert() on phy_rst and lnk_rst when already_configured is
true, triggering wiz_phy_reset_deassert() register writes (lane swap,
fullrt_div, and p_enable) on live lanes.

>  static int tp_phy_off(struct phy *phy)
> @@ -1555,112 +1616,46 @@ static int tp_phy_off(struct phy *phy)
>  	struct tp_data *tp_data =3D dev_get_drvdata(phy->dev.parent);
>  	int ret;
> =20
> -	if (tp_data->nb_links !=3D 1)
> -		return 0;
> +	guard(mutex)(&tp_data->lock);
> =20
> -	ret =3D reset_control_assert(tp_data->phy_rst);
> +	ret =3D reset_control_assert(link->lnk_rst);
>  	if (ret)
>  		return ret;

[ ... ]

> +	if (tp_data->nb_phy_on =3D=3D 1) {
> +		ret =3D reset_control_assert(tp_data->phy_rst);
> +		if (ret)
> +			return ret;
> +	}
> =20
> -	return ret;
> +	tp_data->nb_phy_on--;
> +	return 0;
>  }

[Severity: Low]
If asserting tp_data->phy_rst fails here, does link->lnk_rst remain asserted
while phy->power_count and tp_data->nb_phy_on stay at 1?

When ops->power_off() returns an error, phy_power_off() in
drivers/phy/phy-core.c skips decrementing phy->power_count.  Because callers
such as cdns_pcie_disable_phy() ignore phy_power_off() errors, a subsequent
phy_power_on() sees phy->power_count =3D=3D 1 and returns without calling
tp_phy_on(), leaving the link stuck in reset.  Logging the phy_rst failure
and still decrementing nb_phy_on (returning 0) would keep the power counts
aligned with the asserted link reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D16
