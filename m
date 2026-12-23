Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064186;
	b=yu4QwcfIJ5uWbzL3NQGJLfx9lyEMohjwgP5XJRqowAxt+CMKPCh5DwOEKKD22woSZ0VI
	 mR3KbCnMqE7zK3FyAnThChhF8n60Dtg9G8puHr2P2JpxjtBQiydJj13hPNqMhWTqkR8Gb
	 QqdV3icdD4Ib8ph2Huzq+ATxagfGaKnfX+K71VPce6T18GeDMs8dgCLgxzQ+CBmthcQHm
	 NJ8Y6pIQ5VwOrYsKIlXiIsfZtWicj3c2C9xFtvNZO+qZN+fArdjMtNLLjuQ43MHvf37hu
	 bqDhI+bMsEA8qv44Y5bgpDGSKdh4MZVOgfVYODP7Mybut/iMzcGicAFicyl4xQePG2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hmWohyQbQ1299r7X+09ShCBqNlTFgCIhaCE+5Gta1vU=;
	b=EodIlx7MEGpQHyaBNs5mdLYanMC9c4Nq95zNXKBJesuULa9SgrveKnDvUQoTJeg6AbK6
	 zjLzQfgS1Wow2pBoQE3HreV6OlGKUsd9bFhut1mTYDiuS1mM3PAyTYDEsKNa4UbxGQdBN
	 uq93EseRKquF+8jOu9ICj8C3etAuK1GbGLU2G/1xcSmjNF/DxqZw6mUjOYpe8G9rfCqt9
	 l6o4rHcxfzKJ0C8A7w/M/T1tH9iNNpVAUFdeGp19i/6wG4cdDcYkJ9Y3IcmWag1AHpneS
	 UJzQWXCyrGHSOV7ZzRZK8yrH0pACI06XK7TyGc3oYv1b3XqTeQGlbCisicOJQNOVK7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="okEeQgl/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20069606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okEeQgl/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B93601F000D9;
	Wed, 23 Dec 2026 22:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064186;
	bh=hmWohyQbQ1299r7X+09ShCBqNlTFgCIhaCE+5Gta1vU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=okEeQgl/m9V4Vx9j34HGgCEMH5ph1VMQTCpry4WimKy+aq0vGqrKdxisGDqwbOz/K
	 YD2j/9sOLZnDO3lekJTAYBvNSlXIwufuZ0b98Yjll8x7QiutHi9pSDO9lasqEXLMP/
	 Xxt+Va/Kg3Rj7FTZs9m8V7DT57qHRMiVRvPGNDogbs75fIIRhtY7NS9E+IwbK/NKz6
	 SxJIaWiUOA1++QjLDzb7pYEiJ8tDvx8OCJNd9GRUi/o0xC6zojI7ldgsHjvC0U1j9s
	 d970EZNTK9iyl2SB13sKyNgft+2zJP7A90EACl1OstsjwGqggTJ8Ld3FM5PToahgOZ
	 elnTSo5hDV/xw==
Message-ID: <sashiko-outbox-286618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] arm64: dts: renesas: r9a09g077: Add ETHSW node
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261223220709.169970-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261223220709.169970-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 22:16:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: renesas: undocumented renesas,r9a09g077-ethsw
  compatible
- [Low] arm64: dts: renesas: unused label property on ethsw CPU port
--

commit b9687303d68c19c6c5860b7922fc1779652b23f0
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

arm64: dts: renesas: r9a09g077: Add ETHSW node

This commit adds the ethsw (switch@80120000) device tree node, along with
its interrupts, clocks, reset, and four port subnodes, to the RZ/T2H
(R9A09G077) SoC dtsi.

> diff --git a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi b/arch/arm64/boot=
/dts/renesas/r9a09g077.dtsi
> index 1be6a7ff08aa8..58d87634309a1 100644
> --- a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
> @@ -1027,6 +1027,84 @@ mii_conv3: mii-conv@3 {
>  			};
>  		};
> =20
> +		ethsw: switch@80120000 {
> +			compatible =3D "renesas,r9a09g077-ethsw";

[Severity: Medium]
Is the "renesas,r9a09g077-ethsw" compatible string missing a devicetree
binding?

No schema under Documentation/devicetree/bindings/ documents
"renesas,r9a09g077-ethsw"; the existing binding in
Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml only
covers r9a06g032/rzn1 with different clocks, interrupts, and no resets.

Per Documentation/devicetree/bindings/submitting-patches.rst, compatible
strings used in a dts file must be documented in bindings first, and leaving
it undocumented causes make dtbs_check and checkpatch.pl to fail.

[ ... ]

> +				switch_port3: port@3 {
> +					reg =3D <3>;
> +					ethernet =3D <&gmac0>;
> +					label =3D "cpu";
> +					phy-mode =3D "internal";

[Severity: Low]
Can label =3D "cpu" be dropped from switch_port3?

dsa_port_parse_of() identifies the CPU port from the ethernet phandle and
ignores label for CPU ports; dsa-port.yaml defines label as the netdev name
for user ports.  Commit 9cc115d8d6f7 ("dt-bindings: net: dsa: remove label =
=3D
"cpu" from examples") removed it from the binding examples as unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220709.1699=
70-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D5
