Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582288;
	b=3D/pja2rRv4G6yJ3/AqRtdTtsnqKcm86Ya9lgQPVBH/RyEusY34a8X8CTirpV5FUgRWr
	 H+YW9Iza+vYVA1Vmnq4Nf7pxx/Kz24lkp7mZuEkILykx8dSPKqeBXbJxuuK20G/gy88P3
	 asAsJhHaA1fnxx5UNkd0WmhzvknNMBcvIunRJm51cCUR6kH836UV9Nlb0nbpEzvYG5M2w
	 og7UN+AtTx9thDHY+QXKA/XwjWOsjFRDf608MBg/D/UYdWPxAfjvfUxGxoexZKGBdfPYj
	 Z1YxtljAbrs+fphFm5Qa+pAIGuAh/9JsaRRfU1CCzjumnW6hC2lOT+aLP+fTRJIN4zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=b+jrh9pRe9SZO1gSQG0dg5vNGaO2RA9BfczbDht6Xgc=;
	b=QbjXtDg2E746gXbzCyEEbAY14fqnRtPdkQMqr1q/M/Cm4Lftz397a9jOLauU0A49zWqd
	 Ubaxgv7pBG1MqgRW+cKDn1MnsnL2HYH20RqojjTgqe26+4BGLoABZwfTgY5vbXUXsP+XG
	 VmDuzxazeSzqo9Dsks1Lq6sCLDtulE3csm1GjcZgRwsYc2z0EoGGgVDh10x54IEn1w4gJ
	 ooqo9DiqAMYRcc49ZiSuM+XxrUZe4sX9XbrkaqBNguceOE3nfaMuceiFWN9QSGa685BHE
	 W0RCizpvcx7ImRsPnuN8yGzyzoKEFWUKfM/ssv53fxPYAvt/NqPcjiiuiYUE4ZIreCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsBkMlxB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA56F606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsBkMlxB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4902E1F0092B;
	Sun,  6 Dec 2026 18:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582288;
	bh=b+jrh9pRe9SZO1gSQG0dg5vNGaO2RA9BfczbDht6Xgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lsBkMlxB5lMWoj0L4tLTGljn3PatfOIZr/WeWG2CgA0HB/FttoxAKJbyfhXpFzSKn
	 Qv2qVjYIc0SsLU8EdJddFU4d1UFUBqCDh/bWOh9NSG0adzVfMRSv1Xi+LdlSdT12Uf
	 o9IxqSjYTskhgdR7rY4+LNRPkPHl1qGN225g0k1Yo4zTfQaoPslN2NmUOIUshuIit3
	 k6++IX2wCQ2XXqGv/bru2ObKrRd8PIOnQz6w+x6jFm62Mcf1JD+N7MqXFkORtN1hkJ
	 PWFzTPvzHht8VHa/UCTV2lAwyWGncSDWujK1S5K7yVyQbfrY9c7AFly8sv2SGleQnM
	 p41rqJ8tibKXg==
Message-ID: <sashiko-outbox-252713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 6/6] ARM: dts: aspeed: Add opt-in B650D4U SSP lab
 DTB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206182304.105150-7-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-7-prasanth.padarthi10@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:38:07 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ARM: dts: aspeed: duplicate lab-only board DTS with misplaced
  SoC SSP node
- [Low] ARM: dts: aspeed: non-generic secondary-service-processor DT
  node name
- [Low] ARM: dts: aspeed: omit b650d4u-ssp-lab.dtb from Makefile dtb-
  targets
--

commit f5e9ac24b188cc70293f00de282a7253e4acd13b
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB

This commit adds an opt-in lab Devicetree for the ASRock Rack B650D4U
BMC with a 32 MiB no-map reserved-memory region and an AST2600 secondary
service processor node.

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.d=
ts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
> new file mode 100644
> index 0000000000000..c4f96953fa3fd
> --- /dev/null
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts

[Severity: Low]
Should aspeed-bmc-asrock-b650d4u-ssp-lab.dtb be listed under dtb- +=3D in
arch/arm/boot/dts/aspeed/Makefile?

Without a Makefile entry, make dtbs, CONFIG_OF_ALL_DTBS=3Dy, and make
dtbs_check skip it, so future DTS or binding changes can silently break
it.  Adding it to dtb- +=3D preserves the opt-in default build behavior
while keeping compile and schema coverage.

> @@ -0,0 +1,26 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include "aspeed-bmc-asrock-b650d4u.dts"
> +
> +/ {
> +	model =3D "ASRock Rack B650D4U BMC (SSP lab)";
> +
> +	reserved-memory {
> +		ssp_memory: ssp-memory {
> +			/*
> +			 * SDK window size and alignment. Keep the allocation
> +			 * below the live board's video and graphics CMA pools.
> +			 */
> +			size =3D <0x02000000>;
> +			alignment =3D <0x01000000>;
> +			alloc-ranges =3D <0x80000000 0x1c000000>;
> +			no-map;
> +		};
> +	};

[Severity: Medium]
Does upstream need a parallel lab-only full board DTS with the same root
compatible strings as aspeed-bmc-asrock-b650d4u.dts?

The AST2600 SSP is an SoC-level peripheral, so its node belongs in
arch/arm/boot/dts/aspeed/aspeed-g6.dtsi (disabled by default) rather
than directly in a single board file.

This file also permanently removes 32 MiB of DDR via no-map for
drivers/remoteproc/aspeed_ast2600_ssp.c, whose prepare, load, and start
callbacks all return -EOPNOTSUPP.  The ssp_memory comment also refers to
a video CMA pool absent from upstream aspeed-bmc-asrock-b650d4u.dts.

Opt-in per-board enablement or memory reservation would fit better as a
Devicetree overlay (.dtso) or standard board enablement once the driver
is functional.

> +
> +	secondary-service-processor {
> +		compatible =3D "aspeed,ast2600-ssp";
> +		aspeed,scu =3D <&syscon>;
> +		memory-region =3D <&ssp_memory>;
> +	};
> +};

[Severity: Low]
Could this node use the generic name remoteproc (for example,
ssp: remoteproc) instead of secondary-service-processor?

secondary-service-processor is an ASPEED-specific name rather than a
generic device class, and neither the binding nor the driver depends on
the node name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182304.1051=
50-1-prasanth.padarthi10@gmail.com?part=3D6
