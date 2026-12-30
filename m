Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628183;
	b=YXzywF4BFK0viKCMpUcVkvCZfvmHw/mU+EcdDwFot40UZw0cNzRWQ1I5CtEusSzGftpD
	 VmAh9KvDKUzKyRI26P5k2Ez5J9d4x/hex70Hu6jNWM7elsa5R8TY45/ZAaWgHzB2NDzkI
	 PqbaZf3EiUc1NPwEU/al1HsjVYsKTd2UWEN+olytTXD/ywHV+yXBmmkBvHWBwR3DEuP8e
	 VdKymSZPkuQ2DaaIqxPREQENPN1a+LCmAzDzmd9yIPA+CotcMzv7Z/7ZBRvBpDqK0KAYl
	 tfxlthG9wJQP/qcm6aOIppJ5N4MCEBVrD8guZfh1gPKaA4aNCNCqKi0G1yUOW9UaKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5yB64VQVv1h+8ZADcBe+ZLbqAqdkUi1Dp2mCqtxFCOw=;
	b=wEBgP/l6C5sJ8G6hzUfLG16vQO4VFsXj0Ar95kYcwYb8Z2INnqlqWkxZ74xFruji+PYp
	 LRm8O3Dv4b5NzunUM0tT9eMpJzOa8hKWkAecpB5k41Eaq4OzUbO/YBfGB85S3U5yCjeaH
	 FwCSvV05WbI3IQJkXCps01+pQELie4S5+6BCYzMK7zp3Tvkee92jBpEhOAK5/01TEuSjT
	 TUdB80RAVhvyFJObVgymGpSNSlvXHotEzBtDDG8McWTLjsphv02Pj93SSkCJACJo5GTLj
	 L9olC4+6rWHIfN+xkW2m0wt+DVC86yAgOidVq3hMcLTF//rjWJlyt/CZHZ9FDI1oyrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM021pIy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEE3606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM021pIy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C7E1F000DA;
	Wed, 30 Dec 2026 10:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628183;
	bh=5yB64VQVv1h+8ZADcBe+ZLbqAqdkUi1Dp2mCqtxFCOw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SM021pIyVPul+XPBbgcoNX6uHLedWPd5rH6ayOb6N+4zychQ6YCaBFUY6MSzG48LL
	 1Fw56QhF22oLUdiopCxAarNjb3lu81RQhV++ttAffdUq/HiSWb2wW+b41HmbB9gTB7
	 zTaFPlx9NbSuJztzVF2vb1h9TqSSn5M65xE6XbWySRhCzx/LBvlXDmIcWrb6ELVAjZ
	 M5JpbBFsWrY98/ojKPJvLJuuLsZYBbo+63Pecq2HaxkiN3l04rA3TYoKfb4PvJB8vx
	 UC4a8KaxOwY8g1iuGi25Qlft98Eq7Vu865LmjPiYfm5VqaF25MTvEkCcnJkMy0pXmr
	 01PvPgs+hfQAQ==
Message-ID: <sashiko-outbox-292726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 9/9] pmdomain: samsung: add support for
 google,gs101-pd
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-gs101-pd-v10-9-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
 <20261230-gs101-pd-v10-9-634993bf6c3e@linaro.org>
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
Date: Wed, 30 Dec 2026 10:56:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: samsung: unbalanced domain-supply enable count in
  exynos_pd_remove()
- [Medium] pmdomain: samsung: UAF of exynos_pm_domain when
  pm_genpd_remove() fails
--

commit 0a140eed96e8cb5df97c7d0967626ccde5e44138
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

pmdomain: samsung: add support for google,gs101-pd

This commit adds gs101_cfg and the google,gs101-pd OF match entry to wire
up Google GS101 power domains using BIT(0) for local power configuration,
the parent PMU regmap, and DTZPC SMC offset 0x0204.

> diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdom=
ain/samsung/exynos-pm-domains.c
> index 8fcabced32438..0724f14a91690 100644
> --- a/drivers/pmdomain/samsung/exynos-pm-domains.c
> +++ b/drivers/pmdomain/samsung/exynos-pm-domains.c

[ ... ]

> @@ -259,8 +260,17 @@ static const struct exynos_pm_domain_config exynos54=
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
> +	}, {
>  		.compatible =3D "samsung,exynos4210-pd",
>  		.data =3D &exynos4210_cfg,
>  	}, {

[Severity: Medium]
Can unbinding exynos-pmu leave pd->supply enabled when devres calls
regulator_put()?

gs101_cfg enables DTZPC SMC probing and child instantiation under
exynos-pmu, which lacks suppress_bind_attrs.  When a domain is on at
probe, exynos_pd_probe() enables pd->supply before
exynos_pd_probe_access_controller() sets GENPD_FLAG_ALWAYS_ON.

On parent unbind, exynos_pd_remove() skips exynos_pd_power_off() for
always-on domains without disabling pd->supply.  devres_release_all() then
calls regulator_put(pd->supply) with a non-zero enable_count, hitting
WARN_ON(regulator->enable_count) and leaking a regulator_dev use_count.

[Severity: Medium]
Does a failed pm_genpd_remove() during parent unbind leave struct
exynos_pm_domain exposed to a use-after-free?

Although exynos_pd_driver sets suppress_bind_attrs, exynos_pmu_driver does
not, so unbinding the parent PMU invokes exynos_pd_remove() on child
google,gs101-pd devices.  If a consumer or child subdomain is still
attached, pm_genpd_remove() returns -EBUSY.

exynos_pd_remove() logs the error and returns, leaving &pd->pd on gpd_list
with power_off_work uncanceled.  devres_release_all() then frees pd,
pd->pd.name, and the parent PMU regmap, so later gpd_list traversals or
power_off_work execution dereference freed memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-gs101-pd-v=
10-0-634993bf6c3e@linaro.org?part=3D9
