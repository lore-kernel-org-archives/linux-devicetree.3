Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274715;
	b=0FduMgYkeaDzFeRJWqmRX+mJoMIK6U7/OVIQzBPt+fjNT+G50LedGrznk8xUBlg6RkHH
	 1cJE/Znqcd3HEAaY+f9YhHfbJFfMIgfgox9lB766LySh1MFLaN1FR8kX+RfbW3/XyDGrA
	 T0rSr4r7e93/fd/aI5bpxRrc38T5b9De3sC2uPs3ko8tbiL1fHA2JOx/shCWapR7oHZJp
	 09zSHckVDDbeNrK8BEg4vffWBBi3ZphqL4dN819UG8li7EaMvXoAQelEdANYTHXYoFcg9
	 91XCTjPx9k+rmenKMZ1UR5MnLbfERekWX7K1B0XIynztdKD+UoykrJy9LxrqB1eWokA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CNkH1r3p3bHpdtbSyAQOPBB1sXeEmOgV2mtS67oRZqQ=;
	b=ZtNCOdRdH9qqd51o9UEXl9uoG51776O+fsJztOKJbKH9EmaOdpm4CPkSxfELuei4MZ+Y
	 ulmndm/QNNxmRscWnngGjayY3zY40HVOZKYQKXMueg/ao6VX7c9AbeatfXXRGdAqLRDkl
	 iXefwufFq9q4W7Mw+NHJ4rQm2YtiSxbPJlG2RmhjTofZ1oPxNrTjUOskhQKx6QFSJQsYE
	 u8eM2KTWj5WGT9k9Q7BcLLpj+SN1LWmvo/1nfoLi+ZBeu82l7yXXlQsV3ewwW+T+nHwpQ
	 9xGzqpYnCeOhUBhpT5LDCooGlTe2lCk3oR7dbIAO7I+919WfQGa6l+0CQZoNdcxKa/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBVe1Z9T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE70606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBVe1Z9T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 452F01F000D9;
	Sat, 26 Dec 2026 08:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274715;
	bh=CNkH1r3p3bHpdtbSyAQOPBB1sXeEmOgV2mtS67oRZqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BBVe1Z9TNtN6//9h2yc+gM8RGngXbXKJ4ACByy1qWI1I8+pr+T2FYJfc9r1PKP8AK
	 4uOh3PWL03SQND2V15TEx2EsvXet5O1b+r29mw38dC0inPhZIdJIYrA9jR/90GowDp
	 66LGeiTkqkxD/53v8B4HpSPrvVqa7PG+QnskCs1zvPhZft2gzJwWesxNTOmzhPc0N3
	 lIqPVKlvC5XIHfOcfwx3Froa7mRRgPne5/YPFU7RmDk+JxCvmK5z0R6Tsp2WfMCHhK
	 4aQbBjTuyUA241ZJi48Ho9ZKo3ToFgQEAVO8hQ+XzDsTcs9gX1wq2dqSROxu1PjPjp
	 vdgN9RWZPFQpg==
Message-ID: <sashiko-outbox-288769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 8/9] pmdomain: samsung: implement domain-supply
 regulator
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-gs101-pd-v9-8-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-8-82aed26e3e52@linaro.org>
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
Date: Sat, 26 Dec 2026 08:45:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pmdomain: samsung: exynos_pd_remove() can put an enabled
  supply regulator
- [Medium] pmdomain: samsung: stale supply_enabled flag on
  regulator_disable() error
- [Medium] pmdomain: samsung: exynos_pd_probe() error path cuts supply
  under live PD
- [Medium] pmdomain: samsung: UAF of pd and pd->supply if
  pm_genpd_remove() fails
--

commit 814fc563d59b1a7a6fad0bacab685b7dfed0377f
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

pmdomain: samsung: implement domain-supply regulator

This commit adds optional domain-supply regulator handling to the Exynos
power domain driver, enabling the supply before powering on a domain (or
during probe if already on) and disabling it after powering off or on
removal.

> diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdom=
ain/samsung/exynos-pm-domains.c
> index 2aa3ad6cb3fed..6e42ca8f5a4dd 100644
> --- a/drivers/pmdomain/samsung/exynos-pm-domains.c
> +++ b/drivers/pmdomain/samsung/exynos-pm-domains.c

[ ... ]

> @@ -134,11 +137,49 @@ static int exynos_pd_set_power(struct exynos_pm_dom=
ain *pd, bool power_on)
>  	return err;
>  }
> =20
> +static int exynos_pd_regulator_enable(struct exynos_pm_domain *pd)
> +{
> +	int ret;
> +
> +	if (!pd->supply || pd->supply_enabled)
> +		return 0;
> +
> +	ret =3D regulator_enable(pd->supply);
> +	if (!ret)
> +		pd->supply_enabled =3D true;
> +
> +	return ret;
> +}
> +
> +static void exynos_pd_regulator_disable(struct exynos_pm_domain *pd)
> +{
> +	int ret;
> +
> +	if (!pd->supply || !pd->supply_enabled)
> +		return;
> +
> +	ret =3D regulator_disable(pd->supply);
> +	if (ret)
> +		dev_warn(pd->dev,
> +			 "failed to disable supply for power domain %s: %d\n",
> +			 pd->pd.name, ret);
> +	else
> +		pd->supply_enabled =3D false;
> +}

[Severity: Medium]
Can pd->supply_enabled get stuck as true if regulator_disable() fails
after turning the rail off?

In drivers/regulator/core.c, _regulator_disable() runs
_regulator_do_disable() and decrements regulator->enable_count to 0 via
_regulator_handle_consumer_disable() before calling
regulator_balance_voltage() or _regulator_disable(rdev->supply), either of
which can still return an error.

Leaving pd->supply_enabled set on error causes every subsequent
exynos_pd_power_on() to skip regulator_enable() while the supply is off,
and every later exynos_pd_power_off() to hit WARN("unbalanced disables")
and return -EIO, keeping supply_enabled permanently out of sync.

[ ... ]

> @@ -409,17 +471,23 @@ static int exynos_pd_probe(struct platform_device *=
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

> @@ -441,6 +509,10 @@ static int exynos_pd_probe(struct platform_device *p=
dev)
>  	platform_set_drvdata(pdev, pd);
>  	pm_runtime_enable(dev);
>  	return 0;
> +
> +disable_supply:
> +	exynos_pd_regulator_disable(pd);
> +	return ret;
>  }

[Severity: Medium]
Does the disable_supply error path cut the voltage rail underneath a
powered-on domain?

When a domain is already on at probe time and pm_genpd_init() or
of_genpd_add_provider_simple() fails, this jumps straight to
exynos_pd_regulator_disable() without powering off the PMU domain first
and without checking GENPD_FLAG_ALWAYS_ON (which
exynos_pd_probe_access_controller() may have just set).

For a switchable non-always-on regulator, dropping use_count from 1 back
to 0 turns off the external rail while the hardware block is still active.

[ ... ]

> @@ -468,9 +540,19 @@ static void exynos_pd_remove(struct platform_device =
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
If pm_genpd_remove() returns -EBUSY here, does returning early leave a
use-after-free on pd and pd->supply?

When a consumer device or child subdomain is still attached,
pm_genpd_remove() returns -EBUSY without removing &pd->pd from gpd_list or
cancelling power_off_work.  Because platform_driver.remove is void, the
driver core immediately runs devres_release_all(), freeing both pd (from
devm_kzalloc_obj()) and pd->supply (via devm_regulator_release()) while
&pd->pd remains live and reachable from runtime PM or power_off_work.

> +
> +	/*
> +	 * pm_genpd_remove() cancels power_off_work without powering the domain
> +	 * off. Power off a non-always-on domain before dropping its supply so
> +	 * the rail is not cut under a live block.
> +	 */
> +	if (pd->supply_enabled && !(pd->pd.flags & GENPD_FLAG_ALWAYS_ON))
> +		exynos_pd_power_off(&pd->pd);
>  }

[Severity: Medium]
Will devm_regulator_release() trigger WARN_ON(regulator->enable_count)
when pd->supply is left enabled on remove?

If a boot-on domain has GENPD_FLAG_ALWAYS_ON set, or if
exynos_pd_power_off() or pm_genpd_remove() fails, exynos_pd_remove()
returns with regulator->enable_count still at 1.  devres_release_all()
then calls devm_regulator_release() -> regulator_put() -> _regulator_put(),
which warns on non-zero enable_count and destroys the consumer handle
without decrementing rdev->use_count, leaking a reference on the regulator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-gs101-pd-v=
9-0-82aed26e3e52@linaro.org?part=3D8
