Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830871;
	b=NNH5pN2Bv7SddSkE8gB6Otw8jp3zA0n0KLs6Iz+wThUPG4b/8L0ICptERt8HWu+0khDB
	 y4MjL00PwJ9anE1eloq6lL6+scIIwXzlUTLgkQc9w0n2J3nvzftlw43f/wuPrVHe15CTH
	 oZH9uLckVFLQWYqtrLfT9QAzWkiVm3Jlc7VKNX2LuHKRp8qfe8/1b0U5hX39C8Ti9pIiK
	 RIXpUSkcfHdbfX1xpHEB4uPhgDmnVFHFHcNsuFFn8X0zSOo8xJNF4MaSPTuohz7T9WN/x
	 azfCwmCgoNGszowNvQJ2EuJYqe9JDZ9qpqqL2p9AIkdkMQt7VeQlAel/aq9oaHqXMdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P845gxVe5fMHHGEeqO/QQt0SiEq0yzSW+GZjxP+bJy4=;
	b=gy3iS9PExpM2Xi4E/U1MhWaCurZcqlCm915o1Wf+bRsRNKEWPRfL+mnUGTrpBD64uVE6
	 DfRg6Na8RMMmUgtrJnSzzLryv7a2nRQnCEK/z/XDeUOovkTU4J0loQm7xtrQaJ4J4PAys
	 VfMIOAPPdeY4vWiLvQLYPgcFGU3AgoPHtXpCxdAnR1PMKOYQiuLqLdkIlC6EGIw+X/RKB
	 BMM2YBO8soeHOLA9D3SlmcZ6vrJCRQMU40VWdMYMjQqrPFlCcnLLCziu0R3/fbyQyvlyw
	 J/jEwjBt25OASDtCfso7cUB87Ems+fDB0YsobGdDRNU/msxoEynOiZHDtpvW3qO+UvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmweOLdP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36690606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmweOLdP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC0D71F000D9;
	Mon, 21 Dec 2026 05:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797830870;
	bh=P845gxVe5fMHHGEeqO/QQt0SiEq0yzSW+GZjxP+bJy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fmweOLdPaP7oz+xaYB4VDg16SBvOsC6exXYDLcsLeqbc4yWYORvT0OCGUQu4AdLCH
	 j10HKx0ABsvQXKsT37jkQFRGqZ2MuzcpIGFHIFuDwDLTSAToJOe+AAtXXJZYaDAb2e
	 5eQF+TyS/4sJIDvZAYjK0MFC8u/SlIM3yHfsM6M+fS0sUW4o6iWG0eoscq6bIe9CSc
	 pnIf60z9+YDUmqPU36WWJNBThT+ljbDNSHm3ntpDyWnaDZ7MtqmU39tMcfChSmW388
	 bbwlZqNcUXPlMBTiguiJkfIRkco9+3/KGM32cAvuKaGp1yg5t5h2ghDXhRVtvvTi8Q
	 UP3NSowBgcjyw==
Message-ID: <sashiko-outbox-280950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ARM: dts: aspeed: ast2400: Drop redundant
 faraday,ftgmac100 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Chou" <jacky_chou@aspeedtech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-fix-ftgmac100-compat-v1-1-a29287f9f764@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
 <20261221-b4-fix-ftgmac100-compat-v1-1-a29287f9f764@aspeedtech.com>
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
Date: Mon, 21 Dec 2026 05:27:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ARM: dts: aspeed: dropping faraday,ftgmac100 fallback breaks DT
  ABI
- [Medium] ARM: dts: aspeed: standalone ast2400-mac violates DT binding
  schema
--

commit 0cb232757d92b1d288acb540107290ec7fd0929c
Author: Jacky Chou <jacky_chou@aspeedtech.com>

ARM: dts: aspeed: ast2400: Drop redundant faraday,ftgmac100 fallback

This commit removes the "faraday,ftgmac100" fallback compatible string
from the mac0 and mac1 nodes in the AST2400 devicetree.

Link: https://lore.kernel.org/r/20261208135455.GA3751271-robh@kernel.org

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi b/arch/arm/boot/dts/=
aspeed/aspeed-g4.dtsi
> index c3d4d916c69b4..2019820551135 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
> @@ -129,7 +129,7 @@ cvic: interrupt-controller@1e6c2000 {
>  		};
> =20
>  		mac0: ethernet@1e660000 {
> -			compatible =3D "aspeed,ast2400-mac", "faraday,ftgmac100";
> +			compatible =3D "aspeed,ast2400-mac";
>  			reg =3D <0x1e660000 0x180>;
>  			interrupts =3D <2>;
>  			clocks =3D <&syscon ASPEED_CLK_GATE_MAC1CLK>;
> @@ -137,7 +137,7 @@ mac0: ethernet@1e660000 {
>  		};
> =20
>  		mac1: ethernet@1e680000 {
> -			compatible =3D "aspeed,ast2400-mac", "faraday,ftgmac100";
> +			compatible =3D "aspeed,ast2400-mac";
>  			reg =3D <0x1e680000 0x180>;
>  			interrupts =3D <3>;
>  			clocks =3D <&syscon ASPEED_CLK_GATE_MAC2CLK>;

[Severity: High]
Does dropping "faraday,ftgmac100" from mac0 and mac1 break DT ABI
backwards compatibility?

Commit 03a2aba50b2c ("net: ftgmac100: List all compatibles") only added
the standalone "aspeed,ast2400-mac" match in February 2026.  Older
kernels (including LTS branches) and other consumers matching
"faraday,ftgmac100" will lose Ethernet when booted with an updated DTB.

Per-compatible clocks/clock-names constraints can be expressed without
dropping the fallback by using a "compatible: contains:" check in allOf,
as Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml already
does for resets on "aspeed,ast2600-mac".

[Severity: Medium]
Does standalone "aspeed,ast2400-mac" break dtbs_check against the
current binding?

Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml still
requires "aspeed,ast2400-mac" to be paired with "faraday,ftgmac100",
and this series does not update the schema.  make dtbs_check will fail
on all AST2400 boards until a binding update lands first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-fix-ftg=
mac100-compat-v1-0-a29287f9f764@aspeedtech.com?part=3D1
