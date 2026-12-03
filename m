Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326145;
	b=WugEM0FFzzxf94QxVsdz8rE5krcX03adEYdbbhPND7Uvws8LTFpE990kpXgpPTA1hkus
	 z9K7I0bUJSfRUMD0E592ob4fwW+OYBHhYjy/BJ7YasB7rfFLqJCTw7RJJ32w9d9YKA4xA
	 tD4BC3kLpI4Mrs8bjVkPXw+hME/PWmnb5b8+wSHy+MpAntXNGsUqV+zUCHI+k80gQcl1I
	 FCu6vQMQ1oX6gxy3S+5Jn5a5YIE7LHApnPvcS06wTSyZIXAIA79qKZdGxlPrRxZ4P4498
	 q9Y/AXD4cQilxVQY25zHuxz17RIbqxYZExNrqDP9A74fmkKpPAd99ua7Af/1mlUDvtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Z3tv2NeFsJITiJAd58Jo+z2iGo4Ch3Lr4ThVDtaeUSo=;
	b=sSbTHVNVUK7FvYBf1pI1kUD4ojmk3l2CgskM+V2EvarZNOB0PyBK7uHyyAZclPmODawl
	 xNRlZbgMYv/4AneiFrzQSScQd2Xnw357gNwFYr8NUt+9PJUdnoBXEVYiDx50xSxsrah95
	 pCaf/CbJ4EV7AViITnYx+EaJQXVCLEfEbrFCPwo2JP/PyH5p/ncoYpVs8ZvP+B67RT9ME
	 FlPvYzNGzSt5zQS0mvig2eFW4ZY4eFY0sr+2FiUgd9H3GhwtNmWZNcwYuBhM+G3nR0Rxp
	 6COE68TKrtFgT9Ag4EPplkGzSkbJ98sGRkNAapwv2eZkpaLNG3Ty4CJIlUDEEb8ihhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efJ4hEFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0F6606A69B
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 19:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efJ4hEFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547D11F00A10;
	Thu,  3 Dec 2026 19:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326145;
	bh=Z3tv2NeFsJITiJAd58Jo+z2iGo4Ch3Lr4ThVDtaeUSo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=efJ4hEFUB7wKEuruSznUjhbueg1gEHxWkEJUETjMSQJAggVvIC1JRV7V2ZHi3zrWC
	 +CO10trO/KIeoAgEzRhRO5rfZV3tg9naqN7kh8XdrzZDuMtsD5Ptg8JIBcy62Xmgu2
	 siFvGdirs9Aozg7a8Z28voCnX8tipd2LNpkEOT6/Uq8KICM3haD5CYeyDI6kXQcmD7
	 dpwJHmAFjSE2b6zwqvaCxsHQfhJRZu23kYUq5Ek+OaYqGesBcKUtwt31cN2Lntr4Gv
	 nhxys0XgQk/dyo9YAdXHU4so3RAOapRUoxY25iwuGBMTUM7nrDDd4gpJLFWRT6334v
	 5s0E/SVETHz7g==
Message-ID: <sashiko-outbox-248508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/7] arm64: dts: st: add D1 domain for STM32MP23
 family
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrick Delaunay" <patrick.delaunay@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203181556.v3.6.I69d937a929c3e745f9d11db74298f0e1d91f0c2b@changeid>
References: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
 <20261203181556.v3.6.I69d937a929c3e745f9d11db74298f0e1d91f0c2b@changeid>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:29:05 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: st: leak of link->domain.np refcount in
  stm32mp_pm_domain_probe()
- [Low] arm64: dts: st: commit message omits hpdma assignment to ret_pd
--

commit 39f9eab845e68b59820b35f05e3932b2b6ece627
Author: Patrick Delaunay <patrick.delaunay@foss.st.com>

> arm64: dts: st: add D1 domain for STM32MP23 family
>
> Assign peripherals that require the Cortex-A35 cluster clocks to D1,
> a child of the PSCI cluster domain. Keep the wakeup path separate from
> D1; the domain models peripheral functionality, not wakeup routing.
>
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

[Severity: Low]
Should the commit message also mention that hpdma, hpdma2, and hpdma3 in
arch/arm64/boot/dts/st/stm32mp231.dtsi are assigned to ret_pd, and why
they belong to the retention domain rather than d1_pd?

> diff --git a/arch/arm64/boot/dts/st/stm32mp231.dtsi b/arch/arm64/boot/dts=
/st/stm32mp231.dtsi
> index deeda0a252ce8..d8295caa83012 100644
> --- a/arch/arm64/boot/dts/st/stm32mp231.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp231.dtsi
> @@ -130,6 +130,12 @@ scmi_vdda18adc: regulator@7 {
>  		};
>  	};
> =20
> +	d1_pd: power-controller {
> +		compatible =3D "st,stm32mp-pm-domain";
> +		#power-domain-cells =3D <0>;
> +		power-domains =3D <&cluster_pd>;
> +	};
> +
>  	psci {
>  		compatible =3D "arm,psci-1.0";
>  		method =3D "smc";

[Severity: Medium]
Does instantiating d1_pd expose a device_node reference count leak on
cluster_pd in stm32mp_pm_domain_probe()?

In drivers/pmdomain/st/stm32mp-pm-domain.c (commit "pmdomain: st: add
STM32MP power domain"), stm32mp_pm_domain_probe() calls
of_parse_phandle_with_args() into link->domain, taking a reference on
link->domain.np.

Neither of_genpd_add_subdomain() nor of_genpd_remove_subdomain() drops
that reference, and the driver never calls of_node_put(link->domain.np) on
probe error or deferral paths, nor in
stm32mp_pm_domain_genpd_remove_subdomain().

Registering a devm action to call of_node_put(link->domain.np) right after
of_parse_phandle_with_args() would cover both probe failures and teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203171721.1525=
015-1-patrick.delaunay@foss.st.com?part=3D6
