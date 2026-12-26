Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274546;
	b=tAjE2byvG09zgOb6DKBEI0xxl4vsxYYYv2/HnoxKDLXooVbHc9iWXcrQ+qHAQSPoFFb8
	 nPhEXwvvFmCOJeUSWMFZbz0pd5sAk1ZNbPLTEuqQszg6vr2W7u5pCekC9rTlB6dEu7Szp
	 3ozo2+dgdrezrMF+5N7pGaK4s9XZI5J9jMGYBAKQ0PIxnHn5VynJ5wA6tXNNUcB7yrrBj
	 JjzSmNuWHuaSQBvkjCEJ9u2y7Ub0o2s4ZYK/mlTimRi3HYqQUp6WlyLaeRGJi0ktKqNB4
	 NG0kctHex6V7mfKOeRpRHG5lS+GiZUuZiRVpSOhrHuLOuuMgFBigxtOiefy9OqIgVeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XgtDzTJStbg6PqU/aqT+vHSCaEWXMxtDZjy7NRtUErM=;
	b=FNrlcy2vKrJiaoZFg3bO2BP7rQj0RG73Zg1SgzzTMNsfAQKl+wMYOi8/x3GPyHciW8HV
	 m8CaTTukUKvwYwctTFnbqPdaIjyDgu1LFEyiya+FfS9mLfZ/dXbWzFIQ1g2lkGb9UgU/N
	 g233xgqphyDiJt/HthXD1iPUXch4WnL8jKkv8MtRfdArEiSp/SJGWrjwi71YBqzUFJTN3
	 X2FTNUF+ixbpPZvf0MrqRNKc5CL0OmOZ0bERAbxzcO4RkiUZHFpO6VCufihldE2jstBpM
	 Q0HxmZdogeJmT57z3R2973+gH+HWiTSI8x5azfnv1T3a6RaN444I41TY5PhVhh1PHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNlbYZbm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20848606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNlbYZbm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C92811F000D9;
	Sat, 26 Dec 2026 08:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274546;
	bh=XgtDzTJStbg6PqU/aqT+vHSCaEWXMxtDZjy7NRtUErM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PNlbYZbmHuCgCvKNLggykJEEMatwX0FvR3Qz8ZHuLnA5iRP9J/pPTHo56Fdw7enQL
	 QpPsZ3TYy9uM+t1bYQ3Ylz4a3B8o0m3aWf1kviM/oIQGedImXn+z43Lj279YIRmuPm
	 emM89CxdcSsnjkFnb3JHpYcrmcqJRgJyAe2cLFGCp5iakXYMpZ2853hrwEgFMuty9e
	 y0UJxdTAKJAbTOImZfBha7fcX/F9nNO71Sj4mkF1CwHRVtMehBuMMi5gFd4vPx6HmK
	 TPcOpB30TJ4JpRPFK7nBO0NgXW2K7J6d8PJr8vV2bl3jpUuZdKoAV7CszcH7jxZr+F
	 B8L2gZqOLwPSw==
Message-ID: <sashiko-outbox-288767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 9/9] pmdomain: samsung: add support for
 google,gs101-pd
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>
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
Date: Sat, 26 Dec 2026 08:42:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: samsung: unbalanced domain-supply enable count in
  exynos_pd_remove()
- [Medium] pmdomain: samsung: UAF of exynos_pm_domain when
  pm_genpd_remove() fails
--

commit 68fea88d6b9de3b6ebc9396cfa75cd8eeb5d723d
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

pmdomain: samsung: add support for google,gs101-pd

This commit adds gs101_cfg and a google,gs101-pd match table entry to
exynos-pm-domains, wiring up parent-PMU regmap access and DTZPC SMC
save/restore for Google GS101 power domains.

> diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdom=
ain/samsung/exynos-pm-domains.c
> index 6e42ca8f5a4dd..ff9976aee88b9 100644
> --- a/drivers/pmdomain/samsung/exynos-pm-domains.c
> +++ b/drivers/pmdomain/samsung/exynos-pm-domains.c

[ ... ]

> @@ -265,8 +266,17 @@ static const struct exynos_pm_domain_config exynos54=
33_cfg =3D {
>  	.local_pwr_cfg		=3D 0xf,
>  };
> =20
> +static const struct exynos_pm_domain_config gs101_cfg =3D {
> +	.local_pwr_cfg		=3D BIT(0),
> +	.smc_offset		=3D 0x0204,
> +	.use_parent_regmap	=3D true,
> +};
> +
>  static const struct of_device_id exynos_pm_domain_of_match[] =3D {
>  	{
> +		.compatible =3D "google,gs101-pd",
> +		.data =3D &gs101_cfg,

[Severity: Medium]
Does enabling google,gs101-pd leave the domain-supply regulator enable
count unbalanced in exynos_pd_remove()?

When EL3 returns -ENOENT or -EOPNOTSUPP, exynos_pd_probe_access_controller()
sets GENPD_FLAG_ALWAYS_ON after exynos_pd_probe() has enabled pd->supply.
Because exynos_pmu_driver lacks suppress_bind_attrs, unbinding exynos-pmu
via sysfs invokes exynos_pd_remove() on child google,gs101-pd devices:

drivers/pmdomain/samsung/exynos-pm-domains.c:exynos_pd_remove() {
    ...
	if (pd->supply_enabled && !(pd->pd.flags & GENPD_FLAG_ALWAYS_ON))
		exynos_pd_power_off(&pd->pd);
}

exynos_pd_remove() returns with pd->supply still enabled, and devres
teardown then calls regulator_put() on it.  _regulator_put() hits
WARN_ON(regulator->enable_count) and frees the handle without decrementing
rdev->use_count, leaking an enable reference on the rail.

[Severity: Medium]
Can unbinding exynos-pmu cause a use-after-free of struct exynos_pm_domain
when pm_genpd_remove() fails?

Even though exynos_pd_driver sets suppress_bind_attrs, unbinding exynos-pmu
via sysfs calls exynos_pd_remove() on child devices.  If a consumer or
subdomain is still attached, pm_genpd_remove() returns -EBUSY while leaving
&pd->pd on gpd_list and power_off_work uncanceled.

exynos_pd_remove() logs the error and returns, so devres frees pd,
pd->pd.name, and then the parent PMU regmap.  Any later gpd_list traversal
or power_off_work execution then hits a use-after-free.

Setting suppress_bind_attrs on exynos_pmu_driver would prevent
parent-driven unbind from tearing down active power domains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-gs101-pd-v=
9-0-82aed26e3e52@linaro.org?part=3D9
