Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739715;
	b=XWn0fxXlMaK9U5Ithw7ehBu+S9JhPugZodDlWDGZ81WX3J9YWSTP3FxjqZ/KAFCgStOx
	 g22DXFkjV6Acw2+4C/E7IPnJSLyrj2lC3A4eMGFprcQ2PUn+ERTESdM4MDs0vW7GFsb2w
	 3btO4TqtRaXTb7NTsaXApsNkTVkNFNN2UQNkILjIFr5qnXjASvr7iqaRu1EDFYnMGZxEy
	 KdKF9ri+tSZA9bf07EVTJoHzpie41rnCnOrswG6jqPaXrolm775aKmpup/kKdwkl2AM5q
	 N0z0aYQRt8a8SVlm1Y96cu7UChQeeBePq3p9Kkcim5Zyw6Qw6Grj5cuhxMcBGDioC9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j5TAPd34tHhqBfOMllpk++BVhPV0oS04DcrIVVn2Qoo=;
	b=ui/uORVHHLNf3FMZaBW8hA8uMZSV93qoG/q82qmOiuJn4FzYO6/AQuv1RKJ59q0XmpNh
	 BEe9WkskoEE0IiAEtllIjS99KK/wBMDOVc4h06mDETzJN7u+CfjHNdmiIid+3h6YgCp7Y
	 NO54IaSxaqsZDS72olZ6gSk/EOy7QKjnizEKb7KOET4Xb13nY0gqAxx3hCHb5DVAmUOE+
	 RDRpIjdQfL9O6iOJyR12jMbsDPx45aRQNlcWfMvh9B/mfd84fovem/fVWQ7u4IJjZX94W
	 /NJPAwUsdxnhbn4eyPpDXGDn5SZ7+tMjqZKnFt+2gqEA8GxDdD2R00tKjWCKINrfF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFVKEW1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA14606A690
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 17:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFVKEW1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBA1E1F000D1;
	Thu, 31 Dec 2026 17:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739714;
	bh=j5TAPd34tHhqBfOMllpk++BVhPV0oS04DcrIVVn2Qoo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gFVKEW1DWnYoK3jjeJyMKTSZidxB3KrVduIQBqW/xbfj81prb87/bwjayZYrRA6QO
	 kNqeztjMoHr9KgZBmvrXbm3ZkuJtCo7Mu0MPpii+f03Iy9BHKfp1USuXUmO6mtOvNS
	 dv1FWMpPCM6cUbE9UU2dBSb1DL+ASfT5Pi9RP4NRDjpivcT35DA+yawOP7kDle5GQ2
	 +q0kiiw4SApk6sHI3NcqANry9RM/ETvzoAsssWN2bddVfg5M58nhCHhU/vmcNqkgmW
	 vndZPdpn+zWL3pkI4odUW4jjtlUKGlmNI8drWlGyG6zz0W8yg4Ur4YFtXlBd9geNQ4
	 cDhHAMYKLZaJg==
Message-ID: <sashiko-outbox-294145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: microchip: ev23x71a: enable eMMC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robert.marko@sartura.hr>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231174601.1011498-6-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
 <20261231174601.1011498-6-robert.marko@sartura.hr>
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
Date: Thu, 31 Dec 2026 17:55:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: microchip: disable-wp used on eMMC-only sdmmc0 node
--

commit 82ea8c11b6f7b60ed37e65618fefbd87bf9fc59c
Author: Robert Marko <robert.marko@sartura.hr>

arm64: dts: microchip: ev23x71a: enable eMMC

This commit enables the SDMMC0 controller on the Microchip EV23X71A board f=
or
the on-board non-removable eMMC.

> diff --git a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts b/arch/ar=
m64/boot/dts/microchip/lan9696-ev23x71a.dts
> index a7b4be16c9eeb..e55e312db877c 100644
> --- a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
> +++ b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
> @@ -476,6 +476,18 @@ flash@0 {
>  	};
>  };
> =20
> +&sdmmc0 {
> +	pinctrl-0 =3D <&emmc_sd_pins>;
> +	pinctrl-names =3D "default";
> +	bus-width =3D <8>;
> +	mmc-ddr-1_8v;
> +	non-removable;
> +	no-sd;
> +	no-sdio;
> +	disable-wp;

[Severity: Low]
Should disable-wp be dropped from this eMMC-only node?

Documentation/devicetree/bindings/mmc/mmc-controller-common.yaml specifies
that disable-wp is not used in combination with eMMC or SDIO.  In the MMC
core, disable-wp only sets MMC_CAP2_NO_WRITE_PROTECT, which is checked sole=
ly
in mmc_sd_get_ro() for SD cards and has no effect when no-sd is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231174601.1011=
498-1-robert.marko@sartura.hr?part=3D5
