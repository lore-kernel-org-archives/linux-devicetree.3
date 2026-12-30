Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628249;
	b=LIctBKWAnGde2PdzmNFFJ/6TseDqZoPvWKYRo0Z2nJrTLVK/Ju7t4l4xJmDgMgIbhYfu
	 WGjjCuT4W4Z0J370IjHA8LMiY45E/ZfMDkEaDbsHCGcitksdN5KrdyeMdJU2JUcf6i2gs
	 A4Q4p6qmxC/Xb1uyuqzm9RmQX5ls6c62on91IWrjOSgNpS4nv1te+m/bJGcg+WzwTXvxw
	 k/EJUB0sogqE7pyuQyKzphgdrfF9S7E0avJmvupN01aX8XsoK7FaNSsZHXZPpgBf/4anJ
	 LZrhyGB/5ubXQAun6KjfszS/QH7Y5v4gtsuRD6U67w2E3Qos6BicmYLI5ZGIfw9Jw+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L5CBp5U5tcBWiwclzjyCK5VOl0H2jYIhheeFwFoJB6s=;
	b=Mdc4spyiNOHFsgbb51yk3pkkjesTba+fzFhArjZfKwoUowsY1DdVBwtsXN2qPZ9dXxlO
	 6aBK61mcoZ2vIwpAEYj9ikvCu6MH3r0gSYaQGYd+jbtqCP7Wf2aYA33RsMzDoezolwXkK
	 Mt29CkJSV6IS/DV1LNA3gAZWtHTmi79u7IajvMhE+UvIxzdbK4PGVg6xO+9zsssu7cghE
	 IyIpa4UzvpkiHH32Bsrw/L/mXAZSpGkQLAYvSfmazd5kmtvJdj+4m0M7Jvs3iChtYOs/X
	 G/qPCqvoUso8dPcdLduoALc/h/qIDhVywlqJbwC+nXYp+w22+yCSeXYZrWky1rvjUZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvf9EqqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7E3606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvf9EqqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F441F000D9;
	Wed, 30 Dec 2026 10:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628249;
	bh=L5CBp5U5tcBWiwclzjyCK5VOl0H2jYIhheeFwFoJB6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dvf9EqqWFxfpUSLhl+h5c1RG5zT1dfaph3mH9VNPsspRecICm3o7onno+A4gMp1OP
	 /7GS9jeUu6cuRq81KkED3r08C/+mG1PjjdNcRxKeOAGS9KJclKAVrW+gFyVBbiDsnQ
	 FG03IBNfC9Rc1lm3yW2Zt9QWgNg8/DYxg3wKcwkl6bwg5nVimK16xDhioXCB6AufAr
	 lb1hY21pTRu12E8W9hZ1cEME1BTF9YiKqu94hEj0D39sYOVskpq/R4WpTwlkPh1apS
	 jc1lXiGhPib/ljT2W+06z+9mlF9ydKtGP1zv48vuTLy2m49WHPi4G59wfIg615tChF
	 NufflNdmvn0AA==
Message-ID: <sashiko-outbox-292727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 7/9] pmdomain: samsung: implement SMC to save /
 restore TZ config
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-gs101-pd-v10-7-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
 <20261230-gs101-pd-v10-7-634993bf6c3e@linaro.org>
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
Date: Wed, 30 Dec 2026 10:57:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pmdomain: samsung: exynos_pd_probe_access_controller() leaves
  SMC unpaired
--

commit fce03a6c4b4b5d1706d5603669c715d2ed2dd04c
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

pmdomain: samsung: implement SMC to save / restore TZ config

This commit adds SMC calls to save and restore Distributed TrustZone
Protection Control (DTZPC) configuration around power domain transitions on
newer Exynos platforms, probing support during initialization and marking
unsupported domains always-on.  It also splits the power-on and power-off
paths to handle error rollback.

Link: https://lore.kernel.org/all/20230308233822.31180-4-semen.protsenko@li=
naro.org/ [1]

> diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdom=
ain/samsung/exynos-pm-domains.c
> index a0e42943624c7..2aa3ad6cb3fed 100644
> --- a/drivers/pmdomain/samsung/exynos-pm-domains.c
> +++ b/drivers/pmdomain/samsung/exynos-pm-domains.c

[ ... ]

> +static void exynos_pd_probe_access_controller(struct exynos_pm_domain *p=
d)
> +{
> +	int ret;
> +
> +	if (!pd->ac_pa)
> +		return;
> +
> +	/*
> +	 * For some domains, TZ save/restore might not be implemented. Only
> +	 * probe while the domain is physically powered on to avoid EL3
> +	 * accessing an unpowered block (SError) and because ALWAYS_ON domains
> +	 * must be powered on when registered with pm_genpd_init(). If the SMC
> +	 * is unsupported, mark the domain always-on so a power cycle cannot
> +	 * lose the bootloader's TZ configuration.
> +	 */
> +	ret =3D exynos_pd_access_controller_power(pd, false);
> +	if (ret =3D=3D -ENOENT || ret =3D=3D -EOPNOTSUPP) {
> +		pd->ac_pa =3D 0;
> +		pd->pd.flags |=3D GENPD_FLAG_ALWAYS_ON;
> +	} else if (ret) {
> +		dev_warn(pd->dev,
> +			 "unexpected SMC error probing access controller: %d\n",
> +			 ret);
> +	}
> +}

[Severity: Medium]
Does exynos_pd_probe_access_controller() leave the EXYNOS_GET_IN_PD_DOWN SMC
unpaired when the probe succeeds?

When exynos_pd_probe() runs on a boot-on domain with samsung,dtzpc and EL3
returns 0, the domain stays physically powered on and is registered as acti=
ve
via pm_genpd_init(), without issuing a matching EXYNOS_WAKEUP_PD_DOWN SMC.

This leaves EL3 in the prepared-for-power-down state while the domain remai=
ns
active, so the first exynos_pd_power_off() sends a second consecutive
EXYNOS_GET_IN_PD_DOWN with no intervening wakeup.  Depending on the EL3
firmware, that can disrupt DTZPC access or cause the power-off SMC to fail.

exynos_pd_power_off() already pairs its power-off rollback with
exynos_pd_access_controller_power(pd, true).  Calling
exynos_pd_access_controller_power(pd, true) here when ret =3D=3D 0 would ke=
ep EL3
state balanced while the domain stays on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-gs101-pd-v=
10-0-634993bf6c3e@linaro.org?part=3D7
