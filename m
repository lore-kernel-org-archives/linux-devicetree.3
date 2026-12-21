Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831157;
	b=zrYL6ka01tOtvZe0AGOf7RTbkqPzbfMpzZoqmgHNLIAlwGDhwm+adrr6yLMwvkCpNssI
	 jzxYG3v/BrcIRwf9ONZz9ZARjFKNp6+15j9XwcfjcUuy/3/5P2+Cjsh2xKIbaJ0ERkAIM
	 1JnMVhj2U9p8/hvs/q9DhrrZ81Nyh7i3FK1E2tbV93agFM10p98iEh1Z66AV8cKFK1DbU
	 NepFNbp6E/AlNKG3dJei6n3Yre4uwoBPO/LqZvuVKPyMqcxq9rJyALlo83uAQOvnLJ0ri
	 vjd9nJUr1yb4XwNq8erZ9c4Tu1WMIC5Mo7eKzFs720jokDZsG1Z87QHXNFGHxxeNpAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831157;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xeu/8AjFc4T+tVNA+rxsO4j3NAVncLoep1rJdB3JZyI=;
	b=T4/SqNtgkk3Cx+n7s/Y4jlsp+c8Dz7wQCkA8COHK0dXJcNRHmYGMxeUfNuRoA5qCzt94
	 rLaU+AGXavJFC8ERjzMRsv38KmSc5pyeEQMerD1br7RxRm9K8XFiFuSQovHoKzqDq7kNQ
	 RKrCG+Q1eidVg4HvRJjPeCZG4Tz+WhyFUq7CJeJ/ka1PxjyA/KBMn5XHbPYFaCdfah42L
	 5LPM+Tn7ocSc0DmGz6I26fkYBKZ1eLcTJanw3ASScuGiJxMMAMmHfn8NaFNJ4csXiPOYv
	 eT6ZZl+KyPFi2qwmm53QuhXXsd7c0hz4SKedalZe12k0lRyfO7Vagmjqun2H8Nsxn4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUjCxPDk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E134E606A339
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUjCxPDk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939521F000DC;
	Mon, 21 Dec 2026 05:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831156;
	bh=xeu/8AjFc4T+tVNA+rxsO4j3NAVncLoep1rJdB3JZyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eUjCxPDk5ohk53XcK/Stmw0l+aM+HZi4AWbZmIREIYr4R7cQKHQykHf3sKwcP7nyJ
	 9+w8ax4PM7mSZpIBQ4ctiAMlzfyUi6goybGBte7d6jUnRjGPUTFlomllwxaYBdoGap
	 2P6ck2aH0cdbJs4gBYQNzLgwy01s28w9bGIIREpkLi1nR7plfAJohJuH28SOeZ/wdJ
	 N4x2MBgpff2Vk/fI3ZO1RQ3naJ/GopqYYRZL3YzEqbw/6J+ycnK3ZPQwoaxrQdj1vO
	 gz0s/lslaz32GpKgjgfrAs4DonJ/4Y6goLRODLgw/b/qMg9afoeJoHHsgSY71p2zhD
	 gfj5gaiGognTg==
Message-ID: <sashiko-outbox-280966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ARM: dts: aspeed: ast2500: Drop redundant
 faraday,ftgmac100 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Chou" <jacky_chou@aspeedtech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-fix-ftgmac100-compat-v1-2-a29287f9f764@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
 <20261221-b4-fix-ftgmac100-compat-v1-2-a29287f9f764@aspeedtech.com>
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
Date: Mon, 21 Dec 2026 05:32:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ARM: dts: aspeed: dropping faraday,ftgmac100 breaks AST2500 DT
  ABI
- [Medium] ARM: dts: aspeed: standalone ast2500-mac fails in-tree
  dtbs_check
--

commit 814095459cc135a7fa86c6cab77f201dd53884ba
Author: Jacky Chou <jacky_chou@aspeedtech.com>

ARM: dts: aspeed: ast2500: Drop redundant faraday,ftgmac100 fallback

This commit drops the "faraday,ftgmac100" fallback compatible string from
the mac0 and mac1 nodes in arch/arm/boot/dts/aspeed/aspeed-g5.dtsi, leaving
only "aspeed,ast2500-mac".

Link: https://lore.kernel.org/r/20261208135455.GA3751271-robh@kernel.org

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-g5.dtsi b/arch/arm/boot/dts/=
aspeed/aspeed-g5.dtsi
> index 39500bdb4747a..bc301fdb5b59b 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-g5.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-g5.dtsi
> @@ -147,7 +147,7 @@ cvic: interrupt-controller@1e6c2000 {
>  		};
> =20
>  		mac0: ethernet@1e660000 {
> -			compatible =3D "aspeed,ast2500-mac", "faraday,ftgmac100";
> +			compatible =3D "aspeed,ast2500-mac";
>  			reg =3D <0x1e660000 0x180>;
>  			interrupts =3D <2>;
>  			clocks =3D <&syscon ASPEED_CLK_GATE_MAC1CLK>;
> @@ -155,7 +155,7 @@ mac0: ethernet@1e660000 {
>  		};
> =20
>  		mac1: ethernet@1e680000 {
> -			compatible =3D "aspeed,ast2500-mac", "faraday,ftgmac100";
> +			compatible =3D "aspeed,ast2500-mac";
>  			reg =3D <0x1e680000 0x180>;
>  			interrupts =3D <3>;
>  			clocks =3D <&syscon ASPEED_CLK_GATE_MAC2CLK>;

[Severity: High]
Does dropping "faraday,ftgmac100" break Devicetree ABI compatibility for
AST2500 boards?

ftgmac100_of_match[] only gained "aspeed,ast2500-mac" in commit 03a2aba50b2c
("net: ftgmac100: List all compatibles") in February 2026.  Older kernels
(including all 6.x LTS branches) and bootloaders matching "faraday,ftgmac10=
0"
will fail to bind mac0 and mac1, leaving AST2500 boards without networking.

Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml already enforc=
es
per-compatible property constraints (resets) on the two-string form using
compatible: contains.  Keeping "faraday,ftgmac100" preserves backwards
compatibility while newer kernels still match "aspeed,ast2500-mac".

[Severity: Medium]
Won't standalone "aspeed,ast2500-mac" fail make dtbs_check against the
current in-tree binding?

Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml currently
requires "faraday,ftgmac100" as the second string with "aspeed,ast2500-mac".
Landing this DTS change ahead of the pending binding update breaks make
dtbs_check for AST2500 boards and breaks bisection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-fix-ftg=
mac100-compat-v1-0-a29287f9f764@aspeedtech.com?part=3D2
