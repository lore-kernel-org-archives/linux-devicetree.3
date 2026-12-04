Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399957;
	b=rPNYPmD0/l+RcqgbzCLhxEjbVnQo7ibs81DrLC5WJhcnnvTJyJVFnq4Rqb0QqFFmjwNY
	 5bzhn7IVyMaWBSrqP3ZbPUvCT778Bu6VYeqzzndkPo/smkJIpz9V7BQSTQeqZYdPJcXGG
	 FC94I0Bb8XOrqdkqC/ML0Jt1A02LEf/ESCqdhZaRiNOKmzfKYcuTL039PG10H0tpQOslW
	 tZxpW8tmGaT2gyUKV3eKDL3+5EhLjPBkqq9uco2Oao0O9jgJmm5VLhqtho1TvZv1JagsK
	 sLToe4yx6WITJw/cNvolPFcMBEr4gkqTJADzy//1vuB4uyX+X+7rKiQBk6CBbDDTpSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399957;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cibvyAdpZXs01pb0McRaSriKNBitlFSwKoWTfbFyVK0=;
	b=k2yG/3l8PkiiytrePJYuSgeEtuqpXpCIvOsXOU0H98Sd8Pk7I/pV0fAtUs5m9m4Zc2Ua
	 mD1lVsVAYMI8gbWLz5A6ZnmI2s2Cq3pHfD4hzyGr3tmq2yqwoGbSQeVYZdaeVndbvqI7k
	 dF/EoBvg9WNX4Gh763apyb/YhVysAzMTCYu0zhD48jX/Fjk+9Ky84P8T1r9n1RHChAt4j
	 xI7XxWbd/3rSe8yWboGav69MW9ZchfvTZjY5zYv1QJ1vzFcOWGjaFubY1gF2C6qjtKUXw
	 2/q62FJ/Zr3KM+2kSbz4LE5oem+40yzooRpcW9oviE9HVUpJ9rgMxga+k3liCUr84xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EC5Al96H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1DB606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EC5Al96H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10471F000C2;
	Fri,  4 Dec 2026 15:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399956;
	bh=cibvyAdpZXs01pb0McRaSriKNBitlFSwKoWTfbFyVK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EC5Al96HgguuiIZjgpdZIvYzveay8mXvh35pgJntR37XCP/yVLOHtM1ELh6qRgb/T
	 jkqYS/QwyKbC3dls2x5b6aQjvONkKxb3iVTSZp5GpgLqmaNpulFUk08jiQLr+CAcwq
	 b82HhveNAksUfk3vFBnr9g0NiFpsMWSCYE0OKQ8J4FMjxHuM3OtPIoDVmrM2glFIpj
	 SA9j0hJ9z8dCkvd1gj9NpVt+AmRyp7grF53HukDLLg+LbUBFi+RbXQBoC/UUGF98D0
	 t8mR6fsAVgNw2ZFnPyJm/UNzbTS8ERwp6x2TiY+8gEn8EV1my5t0tcuapgRhltxyPj
	 bvITy8HNRH3yw==
Message-ID: <sashiko-outbox-250146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/20] ARM: dts: ux500: Correct memory-mapped
 controller unit addresses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linus Walleij" <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-16-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
 <20261204-ux500-dts-after-powerdomains-v2-16-989e676de581@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:59:16 +0000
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
- [Low] ARM: dts: ux500: Fixes trailer cites wrong commit f2b56a6b2b07
- [Low] ARM: dts: ux500: use generic clock-controller node name instead
  of clocks
--

commit 953d6aaed4b3ced438e13d232474749965e8f10d
Author: Linus Walleij <linusw@kernel.org>

> ARM: dts: ux500: Correct memory-mapped controller unit addresses
>
> Add missing unit addresses to the PL310 and clock controller and use
> lowercase hexadecimal for DMA40. This lets the simple-bus schema
> recognize their register properties. Found with CHECK_DTBS=3D1.
>
> Fixes: f2b56a6b2b07 ("ARM: dts: ste: Align L2 cache-controller nodename w=
ith dtschema")
> Signed-off-by: Linus Walleij <linusw@kernel.org>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit f2b56a6b2b07
("ARM: dts: ste: Align L2 cache-controller nodename with dtschema") only
renamed l2-cache to cache-controller without touching any unit addresses
or the clocks and dma-controller nodes.

The unit-address issues were introduced in f1949ea0d1f6 ("ARM: ux500:
Enable PL310 Level 2 Cache Controller in Device Tree"), 5dc0fe199b35
("clk/ARM: move Ux500 PRCC bases to the device tree"), and 7e0ce270b2ef
("ARM: ux500: db8500: list most devices in the snowball device tree").

Should the Fixes tag reference those commits instead, or be dropped if
this dtschema cleanup is not intended for stable?

> diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/=
ste-dbx5x0.dtsi
> index 7bb09b45698d4..920d07fbf00e7 100644
> --- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
> +++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi

[ ... ]

> @@ -371,7 +371,7 @@ pm_domains: power-controller {
>  						 <DOMAIN_B2R2_MCDE>;
>  		};
> =20
> -		clocks {
> +		clocks@8012f000 {
>  			compatible =3D "stericsson,u8500-clks";
>  			/*
>  			 * Registers for the CLKRST block on peripheral

[Severity: Low]
Should this node be renamed to clock-controller@8012f000 while adding
its unit address?  Devicetree guidelines prefer the generic
clock-controller name for memory-mapped clock controllers, and
u8500_clk_init() matches on compatible rather than the parent node name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-ux500-dts-=
after-powerdomains-v2-0-989e676de581@kernel.org?part=3D16
