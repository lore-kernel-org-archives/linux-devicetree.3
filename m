Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396570;
	b=WdaFmHWwQ0q3D4eXdwKHzX/9Q4fFWao3cC9o30Bz9Lkc+7RO6oxp8fSgcmrI2Vx/0Fnr
	 VLGJviJfO8K2UdbtajoBBLBnShplxKNkNpIoX6FD/I++g3CKnnRzLbvu7d98F5qAs26tI
	 dd0JA9Rxt36jxJKfkbsOFnCF3lnI61cxuDI45p6eo5CK1/O+VlXXNBsVfq5Ud1f/uqYn3
	 wOqZFWH9Vsoctf4THtYIGP4r1V6OnsgvUmf6pbCNUKGseL/bVZj4c2iw+fq8BDdjh2GXj
	 0zRSqL02WCUdSOelUKjGuzm3DRvRVaonFeZ/f0r3CZ4jgYGx+lxHeZWK6tvv+iThiVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7lOTuvG0kIjgdhI7mXAITJsxPxb4x/bgEwZXG1piHxM=;
	b=2kIIgXNzXppV8UbOxcbD1aMHopDetcxAM0NOQPTC5XlfGprcA7C48j+gL56kLBWMpjJR
	 gzVLY1H5cVpP4SdFRKDY1KULUgdOy9bHcSz7EwrnJDGGwfUHdD8Xsrive29x6SxHtxc/5
	 Ta9KIik4wtj5Ok6ZQMZTv5MuJsABeyU4PkKVs3TjBRnB3c6vLs/Ni0r2foc08EwdsIa5N
	 TKX2294KSivybZpZJvFoD5t2UGbCFu/hyNiu+PuurdwIqTxq9X3ecpzETwtRr2tlTrVAe
	 iIVVGHQ61ShKaShWpxhRwXEfKyx7usxGUyN/r4I68R4y2lY8qRKEhuHYi0+fX6tjfcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZVxNj9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B56606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZVxNj9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302851F000DA;
	Sun, 27 Dec 2026 18:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798396570;
	bh=7lOTuvG0kIjgdhI7mXAITJsxPxb4x/bgEwZXG1piHxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QZVxNj9fdb7RL3T6ono6IRPj4783yXpz4r4mUGM22B2vIPUIFb1fCf1AtEbGl594E
	 hgHJOjfLSU4Po7OSlaFPL/bpSev9BH+f8H1zEYz6rRgBb8yPe3usdDNdvAY4HFU3yA
	 T6iIwwf1r9IwwNtfjGxo9HWCoZ2izoXaw8mmnhyFGge6HBFC6BizTvxTtuoA6s5Hip
	 ZQGmACorgMWWnL8ISdYNW/TKDaqafXjGYV66v/aGheGsbODppnoYMAeJLPWDiLTHtq
	 44BGriniJQScPUJb/mAUaAB3JmyZ+dbtUWfOcTizsbLLgaD9nTkJ6RqmyOfwEzhd2X
	 5ZFfaGGfrjtGQ==
Message-ID: <sashiko-outbox-289749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] arm64: dts: renesas: r9a09g087: Add ETHSW node
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261227182644.3573308-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227182644.3573308-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Sun, 27 Dec 2026 18:36:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: renesas: r9a09g087: ethsw uses undocumented
  compatible strings
--

commit 6c3b17133bf04f405996a739e69380f653cb18b9
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

arm64: dts: renesas: r9a09g087: Add ETHSW node

This commit adds the Ethernet switch (ETHSW) device tree node, along with
its interrupts, clocks, reset, and four ethernet-ports subnodes, to the
RZ/N2H (R9A09G087) SoC dtsi.

> diff --git a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi b/arch/arm64/boot=
/dts/renesas/r9a09g087.dtsi
> index 0e8ad031e14d7..fde3bf8f83141 100644
> --- a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
> @@ -1030,6 +1030,84 @@ mii_conv3: mii-conv@3 {
>  			};
>  		};
> =20
> +		ethsw: switch@80120000 {
> +			compatible =3D "renesas,r9a09g087-ethsw", "renesas,r9a09g077-ethsw";
> +			reg =3D <0 0x80120000 0 0x10000>;

[Severity: Low]
Are the "renesas,r9a09g087-ethsw" and "renesas,r9a09g077-ethsw" compatible
strings missing a DT binding schema under Documentation/devicetree/bindings=
/?

Neither string is documented in tree (the only Renesas DSA switch binding,
Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml, covers
only rzn1-a5psw).  Without a binding schema, checkpatch.pl warns on
undocumented compatibles and make dtbs_check fails validation on this node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227182644.3573=
308-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D6
