Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679138;
	b=ud2POLUbahxjzmr8oAjlJ3oqkjvTXGSZuKfnrejij954MxPbM03gNtVjk3/NQ8eGgK+J
	 5yoL8pP80Ht086ELWwSQ/FKdTodsfkWnc8UonccH4T4TafpXt4B70byY5p2HPueZ6FOFP
	 zD5iPQvhxRrJomGX187wV5SAHHUqKpf0COJ1CikM2OlRlNrJHckYEZDNOPoZxlMZzPO8X
	 Mi8kqHnvDZkg6iwG8MfS4vaz4MQYVBy0i4Kj5VEcp5jFKqSwwrg3INk26+h7QUNEHdAWW
	 KuFWMEW07Y7/itPhbNoAHMnAUxAYf0OWd/FNsOXlM0lNjTNm0OJN9S2ObjzRVVz567A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=H2dwat+ytUuCRbe2eaXRERii5vOr0ZYX0api8vpZigc=;
	b=S35qwodVcAS7jAamQWEuny1k2i7yPyokh7efZ/63zRKw9sHqykiBxh04OLtiP8/m+BIo
	 otLoDZ1E6fnPs+/8PcZQgmVaLcpnflNCAPrxthWWSuRQnZtFlgClr9TDrEMJ2Vy1kBEhS
	 ZcFshjggK6xdJq1o/Q3upinaHcfSQ7bnoc1A75HmUbt6zk3BXsGjPyVUZVly7+XRidhRj
	 m+BG7oTAe1hjf4w6/oQxTI84GRdmb8MIL6b9TdDA+ZkSBZCSYJB0Vuqh3bxFX1qKl5cX1
	 Ih/uRrLp+MSI9ET+JNTiCkHEVNpMWKpI8ErEjQ5Ip4dNUyltdFIzBgCTpNdU9jxFqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCL7Q8U8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E3C606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCL7Q8U8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC171F00936;
	Mon,  7 Dec 2026 21:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679138;
	bh=H2dwat+ytUuCRbe2eaXRERii5vOr0ZYX0api8vpZigc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZCL7Q8U8I/kglEO844PE8Gq0+PJpIPTxZEOL8yKSGKA7rj6qfFPij5umzorQQiN8N
	 uVzO4GnQ9csSsGhG75cj0ylnekcH0Tiq/FnANA5znWRiousHhXe4Agk0f1cjlU0Sc7
	 DyBCiC3F0IP9OCusIOIrN+mHDpXNM874WC+b0mLqYr2Y9L89MjwskFPXcIQ0Zs6cp9
	 uN4mkd0qR9KlAYcwEWzP766S4/lCTSCGmNOW84pRAMWWw9XK7QCaanDNzeMV8lJcFt
	 afVo8PS33RKMZ78xb6VrlBN+TDgBaO5Wt+bBMzIpXm9o/ARAO7cKZVsIIBVg/epUn5
	 DsTy871d4CwSw==
Message-ID: <sashiko-outbox-255170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/3] ARM: dts: BCM5301X: Archer C9 v1: enable gmac2
 alongside gmac0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207210426.70691-3-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com>
 <20261207210426.70691-3-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:32:17 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: bcm4709-tplink-archer-c9-v1 leaves gmac0 and gmac2
  disabled
--

commit 5163cec4865c19209e490bd47970cf9571018178
Author: Rosen Penev <rosenp@gmail.com>

ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0

This commit adds an nvram node for the Archer C9 v1, assigns MAC address
nvmem cells to the wan port, gmac0, and gmac2, and enables switch port 8
while dropping status =3D "okay" from gmac0.

> diff --git a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts b=
/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
> index bedd0b2219d8b..71522b1c5e3de 100644
> --- a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts

[ ... ]

> @@ -148,13 +160,15 @@ port@4 {
>  		port@7 {
>  			status =3D "disabled";
>  		};
> -
> -		port@8 {
> -			status =3D "disabled";
> -		};
>  	};
>  };
> =20
>  &gmac0 {
> -	status =3D "okay";
> +	nvmem-cells =3D <&et0macaddr 0>;
> +	nvmem-cell-names =3D "mac-address";
> +};
> +
> +&gmac2 {
> +	nvmem-cells =3D <&et0macaddr 1>;
> +	nvmem-cell-names =3D "mac-address";
>  };

[Severity: Medium]
Does removing status =3D "okay" from gmac0 and omitting it on gmac2 leave
both Ethernet controllers disabled at this commit?

At this point in the series, arch/arm/boot/dts/broadcom/bcm-ns.dtsi still
sets status =3D "disabled" on gmac0 and gmac2.  Because bcma_register_devic=
es()
skips disabled nodes, neither interface probes and dsa_port_parse_of()
returns -EPROBE_DEFER indefinitely, breaking networking during bisection.

Commit "ARM: dts: BCM5301X: enable gmac0 alongside gmac2" later in the
series drops status =3D "disabled" from bcm-ns.dtsi.  Ordering that patch
before this one, or keeping status =3D "okay" on gmac0 and gmac2 until then,
would keep the series bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207210426.7069=
1-1-rosenp@gmail.com?part=3D2
