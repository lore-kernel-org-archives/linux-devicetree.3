Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327676;
	b=QfqJSjt3UnR/n0pE+M8FFQMuR4REZtR9k+0n3AVZX7xdRSVmjLtVUf0hsDowsxwh9FDa
	 PSsEl8WkAZAG44yyOh+Iuazpm07keD8InLWttf1BVJCiHH0em3x9uWELUdK4i6rs8KE9I
	 pYIOMEJajZUD/iZqrfqHt0MD18H7x32sS5/ArRR2h4fuq0kFQxCft6bOuHtUglouHyyN8
	 PHMPo9O4O2jPPBCuH9p1JD4I/5mNUHEbvJWOHQbPibAIhQz9l2PEZJ4wI8qZf7vsl7vTo
	 14oC/2wKev+Jc2nUMQf3YQWzVvCOWOpPHYbv95L+EgGVvU/odUaJFSHdcI3WakESg3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lTqcWCXHCXtw6PaHY7ckWEXT3XBdS5V7fFn/GAJW4hw=;
	b=eUl3yYJ5XXLi5rdZQXfwKhCPCUegDg7dNyxzN8Ov2dLUPMRQZT8Vs3zJnEDjHAmQ8ynR
	 IXG8/MYonjqmG8Gy0itFfc3g46CebzJ97MEAryrtY9Ja442Fuwb9p4mKx7aDaqVJjXp2o
	 izV5lR9EoaUrQLdEY0Ix7hDumDzY4skHcvtOqJEkcaccKKRh8H0ZZW6hLZrGGzweyNak5
	 oISff3H+kq6oq0XcYERvyVsk55QSBV64Rv6k+HBeOJ3xo2WB7pn6n69Ik25bo/bNdVO+v
	 Dnvv34FtA8wtq3aBvJ9ZDLknQCJV4NqzksJ363EiB1phachhZDnbkbDXv6atPj1Jwcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGSePRdI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B58E606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 19:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGSePRdI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B581C1F0092B;
	Thu,  3 Dec 2026 19:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327675;
	bh=lTqcWCXHCXtw6PaHY7ckWEXT3XBdS5V7fFn/GAJW4hw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IGSePRdIC93rsnZszv9y1E2BWNhXy7tJNrWTDoRFCQijkRRZHUtjiY4e5LfkNZwHG
	 aFqgdsRVWGQDitXwIvf+2tnauZX6Z6E5b/CkaqBPT3Xf3X7LPtPRg+P3MGAh7umW9f
	 xI+dkk/S5vgrQQ7vz9hjcecEmJx8C/xRzhWrQCsWfzT6khuH6PhoyMyQROBbLm5CTR
	 zOK5Y/SZOyXgHNzhPjhmHQFTgjCGB0El9lN4UhbMq0yCGV580mIg+gXkgM3UFmwUn5
	 2DTLrm20XLnyubIA8lMhBAdgDmT/DiW2SyGi5k3P6f45tsBQXer5lC93ioFOx2mLXB
	 ncznyjII3qxXg==
Message-ID: <sashiko-outbox-248572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] arm64: dts: st: add power domains for STM32MP21
 family
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrick Delaunay" <patrick.delaunay@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203181556.v3.7.Ibc243544a13186cabedd574e63a3a1f881f9fcad@changeid>
References: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
 <20261203181556.v3.7.Ibc243544a13186cabedd574e63a3a1f881f9fcad@changeid>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:54:35 +0000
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
- [High] arm64: dts: st: unguarded usart2 dependency on d1_pd and PSCI
  cluster_pd
- [Medium] pmdomain: st: leak OF node ref in stm32mp_pm_domain_probe()
--

commit 63312350be1210656670a702d73004820c600569
Author: Patrick Delaunay <patrick.delaunay@foss.st.com>

arm64: dts: st: add power domains for STM32MP21 family

This commit adds PSCI CPU, cluster, and retention power domains along with
the CPU idle state and D1 power domain for STM32MP21, and assigns usart2
to the D1 domain.

> diff --git a/arch/arm64/boot/dts/st/stm32mp211.dtsi b/arch/arm64/boot/dts=
/st/stm32mp211.dtsi
> index 4bfd58b26b51b..4da0ac7771b56 100644
> --- a/arch/arm64/boot/dts/st/stm32mp211.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp211.dtsi

[ ... ]

> @@ -70,9 +85,30 @@ scmi_reset: protocol@16 {
>  		};
>  	};
> =20
> +	d1_pd: power-controller {
> +		compatible =3D "st,stm32mp-pm-domain";
> +		#power-domain-cells =3D <0>;
> +		power-domains =3D <&cluster_pd>;
> +	};

[Severity: Medium]
Does binding d1_pd to st,stm32mp-pm-domain leak a device_node reference on
cluster_pd?

In commit "pmdomain: st: add STM32MP power domain", stm32mp_pm_domain_probe=
()
acquires a reference on link->domain.np via of_parse_phandle_with_args(),
and neither of_genpd_add_subdomain() nor of_genpd_remove_subdomain() drops
it.

Every error return after that call (including -EPROBE_DEFER from
of_genpd_add_subdomain()) and stm32mp_pm_domain_genpd_remove_subdomain() on
removal leave the reference leaked.

Registering a devm action to call of_node_put(link->domain.np) right after
of_parse_phandle_with_args() would cover both paths.

[ ... ]

> @@ -108,6 +144,7 @@ usart2: serial@400e0000 {
>  				interrupts =3D <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
>  				clocks =3D <&ck_flexgen_08>;
>  				access-controllers =3D <&rifsc 32>;
> +				power-domains =3D <&d1_pd>;
>  				status =3D "disabled";
>  			};
>  		};

[Severity: High]
Can assigning usart2 to d1_pd break the serial console on valid kernel
configurations or older kernels?

d1_pd depends on cluster_pd, whose provider (cpuidle-psci-domain.c) is only
built when CONFIG_ARM_PSCI_CPUIDLE_DOMAIN is enabled, while
CONFIG_STM32MP_PM_DOMAIN defaults to y on ARCH_STM32 and selects
PM_GENERIC_DOMAINS_OF without requiring CPU_IDLE or ARM_PSCI_CPUIDLE.

With CONFIG_PM=3Dy and CONFIG_CPU_IDLE=3Dn or CONFIG_ARM_PSCI_CPUIDLE=3Dn,
platform_probe() -> dev_pm_domain_attach() cannot resolve cluster_pd, so
d1_pd never registers.  usart2 (stdout-path in stm32mp215f-dk.dts) then
fails to probe with -ENODEV or -ETIMEDOUT once deferred probing ends.

The same permanent usart2 probe failure happens when
CONFIG_STM32MP_PM_DOMAIN=3Dn with PM_GENERIC_DOMAINS_OF=3Dy, or when booting
this DTB on an older kernel without the st,stm32mp-pm-domain driver.

Setting CONFIG_STM32MP_PM_DOMAIN=3Dm with built-in CONFIG_SERIAL_STM32_CONS=
OLE=3Dy
also defers console probing until userspace loads the module, or fails
permanently after driver_deferred_probe_timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203171721.1525=
015-1-patrick.delaunay@foss.st.com?part=3D7
