Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775379;
	b=SdY9xWnNpfzwah21nC3ARXKFQJ7p8l2rHKuT0go5NUBsjzuMgdSUaWATGO7KKwE1IAPx
	 XTF6hxtZkguXL144iELJgMsLxgqpslvzKJNrJiVOx8v0H+LU/eLN5eBRUHk/mcEzH4Hop
	 1DuMw/v/8qbKXcUc+SeozCANUsZfRqy9HmWa6zHxyufF4+h2CzSY6I0Nrh53s8a6Lsa1q
	 wZUMgqACPGF7gZ2m7P81Lj64DDT354elriAwGTmqeef0zjBnat55Eoits+CJtpCSUw7+6
	 W3VMk5PJItgHXpUk0/Qby2OdA/yWkYm4H1AEo7RpYzAlFOuaPwMmsVfGjSoqQproHbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RysupB5AFoJsPEdB9W1ZtGRizHoLZQCRtF0hUGJnVps=;
	b=KOorCLVQG0ABz1ZlO4WbKK+ZSegsC6iehwHIJbCxu6OP0ybfw3DEELpLT9kghjnjLiNK
	 D5qhOO4AKJ5iDhYJJxePukHRdlNlQvKJGKc7d6ALs6j5xw4qJaKWzEoZTgTK6+rCSv/EV
	 pYzdORqsCeN79EztsS+I7f3xhjiZzSyBoCfS86SkKogGDK5j4VY15XCf4th93NJg+etyb
	 z0/K4qQVybW/TBPJdCBLOVV0nQb3dyPNFJvvoyaINkdV+hnRk/IwZXLdtE3HrtCkBit/u
	 sDacF0mFYDb1+ZKOrSZluRMJ4An2h+iUq1mpwkEyi3NCILBTaSILiz8x5L/tN+nzeYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iX0IoQBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2835E606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 00:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iX0IoQBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857801F00936;
	Wed,  9 Dec 2026 00:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775378;
	bh=RysupB5AFoJsPEdB9W1ZtGRizHoLZQCRtF0hUGJnVps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iX0IoQBgx3wPHotX5GrP9uf8TdkhFK1wi7jHbo1EKxZiW32C1QedHvEOnYXClEu+c
	 G+Wd67bb2FDwDT2/y5nAW5Y7G4AgOhDGWxPUwK3rMToPGMStYEG44u/QhcadoKEd9z
	 KmMi1+9c0T67KAAEsWl3pMyeARG+8xmvCxkPmoO5XNfn/F+QBMVfxCJZw2ZuTiBzlO
	 mtKjhMbDa0SzD5MeLvjumfUofGJHp6ijvgFlJ8qUcKUjdT/Nu2r28I0mfgAakiMK/H
	 z95/3knUD7v8/TDjpzsE5b+52emxW8dkY6sLI7N49mjDn4VVGRPuNCUEWvnEkvR8nC
	 YelTqp+JGKBRQ==
Message-ID: <sashiko-outbox-257706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: renesas: r9a09g057: Add CRU and CSI-2
 channels 0 and 1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linus Walleij" <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261209-b4-mali-c55-renesas-cru-v1-2-af710f42ded2@kernel.org>
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
 <20261209-b4-mali-c55-renesas-cru-v1-2-af710f42ded2@kernel.org>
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
Date: Wed, 09 Dec 2026 00:16:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: renesas: CRU vd_addr_wend and sd_addr_wend IRQ
  trigger type mismatch
- [Low] arm64: dts: renesas: non-generic CRU node names cru0@ and cru1@
--

commit 870a38aa07cfbb93f4b361a4248e25fcd442d103
Author: Linus Walleij <linusw@kernel.org>

arm64: dts: renesas: r9a09g057: Add CRU and CSI-2 channels 0 and 1

This commit adds the first two CRU and CSI-2 receiver nodes to the
r9a09g057 SoC dtsi and connects each CSI-2 receiver to its corresponding
CRU.

> diff --git a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi b/arch/arm64/boot=
/dts/renesas/r9a09g057.dtsi
> index bbaab75681c29..9cf946a1f7ab2 100644
> --- a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
> @@ -1849,6 +1849,136 @@ queue3 {
>  			};
>  		};
> =20
> +		cru0: cru0@16000000 {

[Severity: Low]
Should cru0@16000000 and cru1@16010000 below use the generic video@
node name instead of IP-specific numbered names?

Both r9a09g047.dtsi and
Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml name CRU
nodes video@<addr>, so cru0: video@16000000 and cru1: video@16010000
would match the convention while keeping the labels.

> +			compatible =3D "renesas,r9a09g057-cru", "renesas,r9a09g047-cru";
> +			reg =3D <0 0x16000000 0 0x400>;
> +			clocks =3D <&cpg CPG_MOD 0xd3>,
> +				 <&cpg CPG_MOD 0xd4>,
> +				 <&cpg CPG_MOD 0xd2>;
> +			clock-names =3D "video", "apb", "axi";
> +			interrupts =3D <GIC_SPI 838 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 839 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 840 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 841 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 842 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "image_conv", "axi_mst_err",
> +					  "vd_addr_wend", "sd_addr_wend",
> +					  "vsd_addr_wend";

[Severity: Medium]
Should vd_addr_wend and sd_addr_wend here (GIC_SPI 840 and 841) and in
cru1 (GIC_SPI 846 and 847) use IRQ_TYPE_EDGE_RISING instead of
IRQ_TYPE_LEVEL_HIGH?

In arch/arm64/boot/dts/renesas/r9a09g047.dtsi, the sibling CRU sharing
this fallback compatible and the same GIC_SPI 838..842 mapping declares
vd_addr_wend and sd_addr_wend as IRQ_TYPE_EDGE_RISING while the other
three interrupts are IRQ_TYPE_LEVEL_HIGH.

Because rzg2l-core.c currently only requests index 0 (image_conv), a
trigger-type mismatch would not show up in testing yet, but it would
bake the wrong trigger type into the DT ABI and misconfigure the GIC
once a driver uses those interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-mali-c5=
5-renesas-cru-v1-0-af710f42ded2@kernel.org?part=3D2
