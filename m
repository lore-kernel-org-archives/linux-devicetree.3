Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274443;
	b=QtJwEf3XeMGgNUdnVIcaEne4HVW0yAw4jF4N5YfQWPpRs6WKCeR8Bk9j+RBaYbaRZG9Q
	 1rqSfGXUtiHEN/kI1dCKpAGg80s5nK1yN4SqjjjgZWMbH1xvZ6JjuaUEscW3gQS1YxG4y
	 fJU+hAQS7kpFLQIbA1sjpD7VaCT4dJHtrQGfO9q5NK7Lbg/hn5WfskeOLzsiMmE+fF8bk
	 MM/Ah4hN7PO1hiUa8WmnrjjHCIcNGgu5C5GKDdOSi1J+GLcEodVNbiJlkiHUVW5CBG7Om
	 2MskyBVX3AkRbyjwYpq7QFVBI/Up0MLJvyB6tpQ6MwrS4EFfAF3JDZ3mtL+/HoNS8NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8uxxk+QWjjVGWK3YFAqMRi2L6SqWdA5Ywn1qEOwXsUU=;
	b=wcR6VXb2+5O7a0gevM7MyQ2pLEItpgSRMjSV1UFr2A6NxyurKPZaoCfgmZxYR1UC9C8e
	 0g8xaYt3JUegW+FQVM86Ac9NNVCXliixkuKqtkh6AVdvDUdliogFFEcHE/pnIAqT9vBdx
	 RPpIPR5/WT9JrNul0/IzWgAu+LUOpxpFivuRrdM3kUoUU96Ie0nbYt7fklfoivNDElc8T
	 aLLBVsZ9It5MWYXpqqO8PlTM18Z5VGPsFGTEp4SHSSmOWZDSmGafVkglHieGOqhjz+ZO0
	 F08y217EPXXHvOv5Osll+U932k0rVYJzJmxSOL0+lD9nJB+LhNWjWtcjSs2tR6oN/Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQEFwmao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BE8606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQEFwmao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAA321F000DA;
	Sat, 26 Dec 2026 08:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274443;
	bh=8uxxk+QWjjVGWK3YFAqMRi2L6SqWdA5Ywn1qEOwXsUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LQEFwmaoquJ1fJhLVl0iL13Jn+rCDjSB9e01pNSdHk8fGlyYHTs+twZWxn5J1fWi1
	 DKer/p5mFRR/Dw7KBfCT2wDNJpgF7COtO5ny5CWZEgeqrUezqEYFEUy5I62nR8mmLk
	 T0ieLWJVqowcSlnCM2Tz+/in2ItQKtD9D9g3i8Qo0/jVg7bXejbwnM/zecq3Ylw9nW
	 9ysXSjVyjE7Ox+rWsgdPzg65WuFZ0xKE3r6Tl79Ntc34tWJOKCHusJAjjALIup6Gq7
	 JbvQq3971ws7CuZyNl1XE2NWngg68APg3BRRvDPp4VoLFYg/IXZV3QdPtxq2eRSBfr
	 QxdBFzy1YydfA==
Message-ID: <sashiko-outbox-288765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 7/9] pmdomain: samsung: implement SMC to save /
 restore TZ config
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-gs101-pd-v9-7-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-7-82aed26e3e52@linaro.org>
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
Date: Sat, 26 Dec 2026 08:40:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pmdomain: samsung: exynos_pd_probe_access_controller() leaves
  SMC unpaired
--

commit cfabd9c3741109caa7527cffaa8c5c481a636246
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

pmdomain: samsung: implement SMC to save / restore TZ config

This commit adds EL3 SMC calls to save and restore DTZPC TrustZone
configuration around Exynos power domain transitions, and probes SMC
support during driver initialization.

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
Does exynos_pd_probe_access_controller() leave EL3 in the
EXYNOS_GET_IN_PD_DOWN state when the probe SMC succeeds?

When exynos_pd_probe() runs on a boot-on domain, the domain stays powered on
and is registered as active without a matching EXYNOS_WAKEUP_PD_DOWN call.
Depending on the EL3 firmware, this can cause DTZPC access faults while the
domain is active, or fail the next save SMC in exynos_pd_power_off().

Calling exynos_pd_access_controller_power(pd, true) when ret =3D=3D 0 keeps=
 the
save/restore transitions paired, matching the rollback in
exynos_pd_power_off() when a domain remains powered on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-gs101-pd-v=
9-0-82aed26e3e52@linaro.org?part=3D7
