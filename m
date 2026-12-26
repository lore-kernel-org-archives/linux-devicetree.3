Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287277;
	b=HISzjJdJgyCAQlRineuEwTTrLZaVx7FahomCHgZQ67MpK8fVIIucQuW/J//i1PofhbJo
	 gcFsz/6QN52ikofhbWkhdAaxBjBOerrTWjj8jUBb9hpRBQYkYXk8eZNVOJiewUPQ67itr
	 gZWXUdtTwTj+ujX9TS3V4fBukDJp5oaYctKjuCUoCDIXU9HM7hj8G9H4M6HSszzfXGWFG
	 n/aAAvilosb7bUnUjhBQaquSJxXHF80WC/tRzEQGwSCucrMrDTUGlE6awPGhwGafSYc+I
	 lzYFV5MgCRRGH/uUysxPEbCfI3Q/cO5NtEDnNv/NZrzKHoGfTCyGeJN+jD1PEJan0xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gx4OF+IxcGgSMFLG2/v2UsICWOFeowDKRxTMHQWK5bU=;
	b=4GzxzVKAw137LddIW2Ahbhh4zaLsEeascn/+pJJnxyzUTdeqTIp9Q4TNtErbO8hrktZu
	 GMf4aliqgYNfUXsNUZ8HAHVwBmuqDXYYBAWo9DpJNNPs5JPVh/Z0PTsRv1uLqafdzcK/e
	 5jveUvqLo9Vz/4yCzLh9EsOV17GhNuXJDfsXb72zYD4pSJuO/cC1dEZm5l0cVk5PGfkkK
	 ripUF6yzTiap51H6bgKx3hydVn+cXwWBNEuN8vLgn6MmPqjBqL0ElN5TmsuBYSIpyHYX3
	 MN1LaSrJe2BoRU233lJ73/aFjC9zy8Xbv92jHdqpk0fKk8gYEccT+rDYdJ1gS7k/Nhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=By98FKvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07636606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 12:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=By98FKvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BFF81F000D9;
	Sat, 26 Dec 2026 12:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798287276;
	bh=Gx4OF+IxcGgSMFLG2/v2UsICWOFeowDKRxTMHQWK5bU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=By98FKvCGwEXECnutT2CtYcM+oHUNfzmMNpP4RjesPG09wyMkZ6HHNjhDXRv/F3yb
	 OuJt8ph5KvrwhPjqJtBtq3LdXgMDgjFQeCNaRaTHuqYyFRFH73iRedoqP+e0Gt4J+s
	 ZGTtvzOLqc2SJyi2P4mSPZMCh2bFTpe0Xy/h9m1V+0uEPaMcxycuVGJMStfxdkGd/2
	 d1z8RzSQcCzEAXAYzlW6ttW5m4esQTkP/PEB9mttioET6/z0i6H86FEPjlS5/pnrIf
	 emNOv/Pr5sFCoxh2JBgbA2Iu19xNEZmQNUirhLJdDfecRl33nhq30biNh6lxDqC/VD
	 1aa6aaOdFzcrQ==
Message-ID: <sashiko-outbox-288920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] phy: samsung-usb2: Support additional clocks and
 rate checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-3-e116e4d745e1@gmail.com>
References: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
 <20261226-phy-samsung-usb2-exynos7420-hsic-v5-3-e116e4d745e1@gmail.com>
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
Date: Sat, 26 Dec 2026 12:14:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: samsung-usb2: restoring clock rates in power_off()
  disrupts co-consumers
- [Medium] phy: samsung-usb2: samsung_usb2_phy_restore_clk_rates()
  misses parent changes
--

commit 69e90f5ed2c957c5a55bb0c37991b6d8df1e0b39
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

phy: samsung-usb2: Support additional clocks and rate checks

This commit adds optional extra clock and reference rate configuration
support to the Samsung USB 2.0 PHY driver, including snapshotting, setting,
checking, and restoring extra clock rates across power_on() and power_off().

> diff --git a/drivers/phy/samsung/phy-samsung-usb2.c b/drivers/phy/samsung=
/phy-samsung-usb2.c
> index 1d2d3649c941a..f786d9b9a1916 100644
> --- a/drivers/phy/samsung/phy-samsung-usb2.c
> +++ b/drivers/phy/samsung/phy-samsung-usb2.c
> @@ -15,10 +15,152 @@

[ ... ]

> +/* Caller must hold drv->lock. Restore parents before child dividers. */
> +static void samsung_usb2_phy_restore_clk_rates(struct samsung_usb2_phy_d=
river *drv)
> +{
> +	const struct samsung_usb2_phy_config *cfg =3D drv->cfg;
> +	bool all_restored =3D true;
> +	unsigned int i;
> +
> +	if (!drv->rates_changed)
> +		return;
> +
> +	/*
> +	 * .rate =3D=3D 0 entries are gate-only clocks whose rates are not mana=
ged
> +	 * by this driver. Skip 0 Hz pre-change snapshots rather than passing
> +	 * 0 to clk_set_rate().
> +	 */
> +	for (i =3D 0; i < cfg->num_extra_clks; i++) {
> +		unsigned long saved =3D drv->saved_rates[i];
> +		unsigned long actual;
> +		struct clk *clk;
> +		int ret;
> +
> +		if (!cfg->extra_clks[i].rate || !saved)
> +			continue;
> +
> +		clk =3D drv->extra_clks[i].clk;
> +		if (clk_get_rate(clk) =3D=3D saved)
> +			continue;
> +
> +		ret =3D clk_set_rate(clk, saved);
> +		actual =3D clk_get_rate(clk);
> +		if (ret || actual !=3D saved) {
> +			dev_warn(drv->dev,
> +				 "Failed to restore clock %s rate to %lu Hz (actual %lu Hz): %d\n",
> +				 cfg->extra_clks[i].name, saved, actual, ret);
> +			all_restored =3D false;
> +		}
> +	}
> +
> +	if (all_restored)
> +		drv->rates_changed =3D false;
> +}

[Severity: Medium]
Can restoring a later extra clock silently shift an earlier clock away from
its saved rate?

If a later clock in extra_clks[] has CLK_SET_RATE_PARENT set, clk_set_rate()
can propagate to a shared parent and alter an earlier sibling.  Unlike
samsung_usb2_phy_set_clk_rates(), which checks all clocks after the loop,
this function only verifies each clock right after its own clk_set_rate().

No warning is logged for the perturbed clock, drv->rates_changed is cleared,
and the next power_on() overwrites drv->saved_rates[] with the perturbed
rate.  Verifying all rate-configured clocks against drv->saved_rates[] in a
second pass before clearing drv->rates_changed would catch this.

[ ... ]

> @@ -65,15 +225,20 @@ static int samsung_usb2_phy_power_off(struct phy *ph=
y)
> =20
>  	dev_dbg(drv->dev, "Request to power_off \"%s\" usb phy\n",
>  		inst->cfg->label);
> +	mutex_lock(&drv->lock);
>  	if (inst->cfg->power_off) {
> -		mutex_lock(&drv->lock);
>  		ret =3D inst->cfg->power_off(inst);
> -		mutex_unlock(&drv->lock);
> -		if (ret)
> +		if (ret) {
> +			mutex_unlock(&drv->lock);
>  			return ret;
> +		}
>  	}
> +	clk_bulk_disable_unprepare(drv->cfg->num_extra_clks, drv->extra_clks);
>  	clk_disable_unprepare(drv->ref_clk);
>  	clk_disable_unprepare(drv->clk);
> +	if (drv->power_count && --drv->power_count =3D=3D 0)
> +		samsung_usb2_phy_restore_clk_rates(drv);
> +	mutex_unlock(&drv->lock);

[Severity: Medium]
Does unconditionally restoring extra_clks rates here disrupt other consumers
sharing those clocks or a common parent?

In-tree callers such as exynos_ehci_suspend() and exynos_ohci_suspend()
invoke phy_power_off() while still holding their shared usbhost clock
enabled.  Reverting usbhost or a shared parent back to a pre-power-on
snapshot can glitch active co-consumers or fail under CLK_SET_RATE_GATE.

When restoration fails, drv->rates_changed stays latched true with the stale
snapshot, causing warnings and repeated restore attempts on every later
power-off.  Fixed SoC clock rates are normally configured via DT
assigned-clock-rates or set on power-on without reverting shared clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-phy-samsun=
g-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com?part=3D3
