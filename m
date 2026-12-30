Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628341;
	b=x6NnCEhSlPWe4rZCL/6wYzOPXdV3wPIp83yxjHJaKRi8ZIwzPfrwyawgxD5fB2iLOvPR
	 8k/VbMNa6KIC6au63D71XAPbxVIZIjENu3V3veDP/6OUOe9qqQq4cY/ywcE9oxB3VwGD0
	 z7EfVJbJWxyOjLichAX2seHj0Jh6STW1FKzMAW8p75t2jLrFgBGn0A13fov+v43KYTixx
	 m/DqaI2r5XlbhyEkSgVPjA05Ehco1i+gylOtKrIMBUVT5puNTjEVF6ZQ58iugnCsrp/Ws
	 +AjkNS0s6RKXOsaqwYU1WPiP1ZoDy+th4WGR2D3jyotqvYZrsTbTBVOJodBTvmNG31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q88UioTurH/X30Ra5piDDiKAlq9oNRx4vwZWD7j/Xpc=;
	b=5OFc44IihIAjsKAQzeaTl5cl3dizgo7xKFHH5U2+YyTseNr7VAz2KBccyyQR7P5ujVPt
	 2iVnsW7s5JeEhGLtiTft36rpqGfu01YYK1x0A3dCmDGKwO/iGATCAqS8hLKFDUCGlUyU0
	 hRlLqM3ZS7othaIpKsPnVGEmU6mhOlgsg4YWtcWZWnUrvA01nL1awRuVVmDoTJRNmUGm6
	 hApnumrDJAi+tzffGQjs+Vx7xacg54eaRd6I7Pj6z9JKbUn1/bVoD3O7LseJW3ZhcOYPu
	 5etN+l+n0T8C6YH7KSVpQo31L6ggWuy9KEYhN7M43/q3vU8T1jJ6JYhDyiZdOmNCGcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGKgWDTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597DD606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGKgWDTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7841F000D9;
	Wed, 30 Dec 2026 10:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628341;
	bh=q88UioTurH/X30Ra5piDDiKAlq9oNRx4vwZWD7j/Xpc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FGKgWDTVVkiIZea0bCrWek0kzwcAu1+QXAruWnG3kbZOrsJo0qjuB/ic7TAQfiEgU
	 ry1Ta5AnqQ64qzaBtTi5MJYMNFvfS6/JBa50cb641Y6vR+9E4JeCdRz3US8lmNRxca
	 7nZU43m/VZjLO9swiWxDhE5XHZ+vX7WVbrU6F9KB4KTPTKqgWR0BOGfit5kDU0Dp0P
	 51g0JoV3uE+mANw7GxxLBSrISrtgZurtPyD3UKEARCFcMv/9pczFxjwsnjByU/ao3F
	 iTjK/3BCzyFrtebMDJHUXj/WCmL2UXZSr2qSbN+EfSlQ+O3Hc/1EBkXcvtjuAHZdIG
	 JbRnmX6pKLF+w==
Message-ID: <sashiko-outbox-292734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 8/9] pmdomain: samsung: implement domain-supply
 regulator
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-gs101-pd-v10-8-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
 <20261230-gs101-pd-v10-8-634993bf6c3e@linaro.org>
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
Date: Wed, 30 Dec 2026 10:59:00 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] pmdomain: samsung: exynos_pd_power_off() leaks domain-supply
  enable_count
- [Medium] pmdomain: samsung: exynos_pd_power_on() rollback cuts rail
  under live block
- [Medium] pmdomain: samsung: exynos_pd_remove() can put an enabled
  domain-supply
- [Medium] pmdomain: samsung: exynos_pd_probe() error path cuts supply
  under live PD
- [Medium] pmdomain: samsung: exynos_pd_remove() powers off child after
  parent unlink
- [Medium] pmdomain: samsung: UAF of pd and pd->supply if
  pm_genpd_remove() fails
--

commit b368495a7fb32c6252cd53d54ada6a5f7eaf7f4f
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

pmdomain: samsung: implement domain-supply regulator

This patch adds optional domain-supply regulator management to the
Exynos power domain driver, enabling the supply before powering a domain
on and disabling it after powering off, on error paths, and on removal.

> diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdom=
ain/samsung/exynos-pm-domains.c
> index 2aa3ad6cb3fed..8fcabced32438 100644
> --- a/drivers/pmdomain/samsung/exynos-pm-domains.c
> +++ b/drivers/pmdomain/samsung/exynos-pm-domains.c

[ ... ]

> @@ -154,7 +186,12 @@ static int exynos_pd_power_on(struct generic_pm_doma=
in *domain)
>  	return 0;
> =20
>  err_power_off:
> -	exynos_pd_set_power(pd, false);
> +	if (exynos_pd_set_power(pd, false) && pd->supply)
> +		dev_warn(pd->dev,
> +			 "disabling supply for power domain %s after failed rollback\n",
> +			 domain->name);
> +	exynos_pd_regulator_disable(pd);
> +
>  	return err;
>  }

[Severity: Medium]
Can this rollback cut domain-supply underneath a live hardware block?

If exynos_pd_set_power(pd, false) fails here (for instance after
exynos_pd_access_controller_power(pd, true) fails), the hardware domain
remains powered on with local_pwr_cfg still set in status_reg, yet
exynos_pd_regulator_disable(pd) turns off the external rail anyway.

When this happens during noirq resume, genpd_sync_power_on() ignores the
error and marks the domain GENPD_STATE_ON, so the next
exynos_pd_power_off() sees local_pwr_cfg set and invokes the EL3 DTZPC
save SMC against an unpowered block, risking an SError or bus hang.

> @@ -173,9 +210,10 @@ static int exynos_pd_power_off(struct generic_pm_dom=
ain *domain)
>  	}
> =20
>  	/*
> -	 * Skip the EL3 save SMC and power-off write if the domain is already
> -	 * physically off (for example after a failed noirq resume or failed
> -	 * rollback), as EL3 must not access an unpowered block.
> +	 * Skip the EL3 save SMC, power-off write, and supply disable if the
> +	 * domain is already physically off (for example after a failed noirq
> +	 * resume or failed rollback). EL3 must not access an unpowered block,
> +	 * and a failed power-on no longer holds domain-supply.
>  	 */
>  	if (!(val & pd->cfg->local_pwr_cfg))
>  		return 0;

[ ... ]

> @@ -202,6 +240,14 @@ static int exynos_pd_power_off(struct generic_pm_dom=
ain *domain)
>  		return err;
>  	}
> =20
> +	/*
> +	 * The domain is powered off at this point, so log and ignore
> +	 * regulator_disable() errors. Returning an error here would leave
> +	 * genpd marking the domain on and cause it to skip ->power_on() on the
> +	 * next resume.
> +	 */
> +	exynos_pd_regulator_disable(pd);
> +
>  	return 0;
>  }

[Severity: Medium]
Does inferring supply ownership from status_reg leak the domain-supply
enable_count on power-off failures?

If exynos_pd_set_power(pd, false) fails (for example, timing out while
hardware finishes powering down) and the exynos_pd_set_power(pd, true)
rollback also fails leaving hardware off, exynos_pd_power_off() returns
an error while still holding pd->supply.  On the next power-off attempt,
status_reg reads off and the early return skips
exynos_pd_regulator_disable(pd), permanently leaking enable_count at 1
and pinning the rail on.

Ignoring a failure from regulator_disable() in
exynos_pd_regulator_disable() causes the same leak: _regulator_disable()
returns early without decrementing enable_count when
_regulator_do_disable() fails, so the next power-on increments
enable_count to 2 and subsequent cycles never disable the rail.

Conversely, after a failed exynos_pd_power_on() during system resume
that drops pd->supply while status_reg stays on, genpd_sync_power_on()
marks the domain on and the next exynos_pd_power_off() calls
regulator_disable() with enable_count =3D=3D 0, triggering a WARN.  Tracking
supply ownership explicitly with a boolean in struct exynos_pm_domain
would avoid these mismatches.

[ ... ]

> @@ -409,17 +464,23 @@ static int exynos_pd_probe(struct platform_device *=
pdev)
>  		return dev_err_probe(dev, ret, "failed to read status\n");
> =20
>  	on =3D val & pd->cfg->local_pwr_cfg;
> -	if (on)
> +	if (on) {
> +		ret =3D exynos_pd_regulator_enable(pd);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to enable domain supply\n");
> +
>  		exynos_pd_probe_access_controller(pd);
> +	}
> =20
>  	ret =3D pm_genpd_init(&pd->pd, NULL, !on);
>  	if (ret)
> -		return ret;
> +		goto disable_supply;
> =20
>  	ret =3D of_genpd_add_provider_simple(np, &pd->pd);
>  	if (ret) {
>  		pm_genpd_remove(&pd->pd);
> -		return ret;
> +		goto disable_supply;
>  	}

[ ... ]

> @@ -441,6 +502,11 @@ static int exynos_pd_probe(struct platform_device *p=
dev)
>  	platform_set_drvdata(pdev, pd);
>  	pm_runtime_enable(dev);
>  	return 0;
> +
> +disable_supply:
> +	if (on)
> +		exynos_pd_regulator_disable(pd);
> +	return ret;
>  }

[Severity: Medium]
Will this error path cut power underneath an already-on power domain?

When a domain is physically on at probe time and pm_genpd_init() or
of_genpd_add_provider_simple() fails, disable_supply calls
exynos_pd_regulator_disable(pd) without powering off the PMU domain
first or checking GENPD_FLAG_ALWAYS_ON (which
exynos_pd_probe_access_controller() may have just set).

On a switchable regulator without regulator-always-on, dropping
use_count from 1 to 0 physically shuts off the rail while the block is
still live, risking bus hangs or SErrors.

[ ... ]

> @@ -468,9 +534,20 @@ static void exynos_pd_remove(struct platform_device =
*pdev)
>  	of_genpd_del_provider(np);
> =20
>  	ret =3D pm_genpd_remove(&pd->pd);
> -	if (ret)
> +	if (ret) {
>  		dev_err(dev, "failed to remove power domain %s: %d\n",
>  			pd->pd.name, ret);
> +		return;
> +	}

[Severity: Medium]
Can returning early here lead to a use-after-free of pd and pd->supply?

If pm_genpd_remove() returns -EBUSY (for example because consumers or
child subdomains are still attached when the parent exynos-pmu device is
unbound, or a consumer attaches before of_genpd_del_provider()), &pd->pd
stays on gpd_list while the void remove callback lets
devres_release_all() immediately free pd (including pd->pd.mlock) and
put pd->supply.

Any subsequent gpd_list traversal, power_off_work execution, or runtime
PM transition then accesses freed pd->pd.mlock, pd, and pd->supply, and
putting pd->supply while enabled also triggers
WARN_ON(regulator->enable_count) in _regulator_put().

> +
> +	/*
> +	 * pm_genpd_remove() cancels power_off_work without powering the domain
> +	 * off. Power off a non-always-on domain before dropping its supply so
> +	 * the rail is not cut under a live block.
> +	 */
> +	if (pd->supply && pd->pd.status =3D=3D GENPD_STATE_ON &&
> +	    !(pd->pd.flags & GENPD_FLAG_ALWAYS_ON))
> +		exynos_pd_power_off(&pd->pd);
>  }

[Severity: Medium]
Does skipping exynos_pd_power_off() for GENPD_FLAG_ALWAYS_ON domains
leave pd->supply enabled when devres calls regulator_put()?

Because pd->supply is acquired with devm_regulator_get_optional(),
devres_release_all() immediately calls devm_regulator_release() ->
_regulator_put() after exynos_pd_remove() returns.  For an always-on
domain (or if exynos_pd_power_off() fails), enable_count is still
non-zero, which hits WARN_ON(regulator->enable_count) and frees struct
regulator without decrementing rdev->use_count, permanently leaking a
reference on the regulator.

[Severity: Medium]
Should exynos_pd_power_off() run before of_genpd_remove_subdomain() so
the parent domain cannot power off while this child is still active?

exynos_pd_remove() unlinks the subdomain earlier in the function while
the child is still GENPD_STATE_ON, causing pm_genpd_remove_subdomain()
to decrement the parent's sd_count immediately:

CPU0                              CPU1
exynos_pd_remove() (child)
  of_genpd_remove_subdomain()
    genpd_sd_counter_dec(parent)
                                  genpd_power_off_work_fn() (parent)
                                    parent ->power_off()
  of_genpd_del_provider()
  pm_genpd_remove()
  exynos_pd_power_off(child)      <-- child powers off after parent is off

Once the parent powers off, the child's EL3 DTZPC save SMC and PMU
power-off handshake run without parent power, risking timeouts, SMC
failures, or SErrors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-gs101-pd-v=
10-0-634993bf6c3e@linaro.org?part=3D8
