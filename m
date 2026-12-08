Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740758;
	b=hbKRb2N1rzb/w5CweQitjuLw/wXuh2ev/ZWuAoEW5jPcbsXp9azKaf+EglATgscDrMbK
	 bG9NrraSz3uCuJc2yHtQwTx+0lpH/dIJc2JDTW0YFeAm6ySfRd1EQcJz5WAhNkPUOJQ9t
	 WRJOC++fNbujncJghx2owoc+4CMAMeBDDXwVo72ZYKUk1wbDyHJltMvNVveY/ZScaSAIN
	 m0xCpeVp36hctTQPC+sx+Kj2sGl6UpdsBqeI1YwNmJjNUkO7YVQPxwESHssCfDwJrImYX
	 HQEpA0iiJ12eE7JeKkD6dCr5r7zGFRa5pBa3OTAzHMFZ2aVal62dc/pNZ80T9bw32/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MpMDdyKKhLBM4AZgEum6N26kUaNbsvlloTXq/0hTZ8c=;
	b=WY22GeJ48X6bM4t06hywRUogKRMmTYUhg0V8VJhE87PWmnrS06UyBXRwBx6qmQoW/vV7
	 amOTm2BOf4zvBzxCjLRHCgfS4HcP48+9dFlTJZpyibhdgmJiOfAyTJ9BPXS++Uyk5FLRS
	 rk1fgxl5NYNWRStoGKDM7EZruTrMZL7LJWoPeflBYHINmokL2vfOk6pJmXsT/X8uff339
	 Oi9adxrCYyYZKkorO83px7/vtSf7nGhgT6mhs3vsFuJI6qSgStBlHMTUamYPRSsZOBUvt
	 nPx1HB4Dg0nbAvkD8yPBEhDe3funlL6y5OjSf81edIE6X1gdUWfqDGyaURg/fSOgEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oT36bTFH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BCE606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oT36bTFH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8CCA1F0092B;
	Tue,  8 Dec 2026 14:39:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740758;
	bh=MpMDdyKKhLBM4AZgEum6N26kUaNbsvlloTXq/0hTZ8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oT36bTFH3GY/RhAe65KkH3SRExz/kXtSMLUQhzQUPmlicN4AiZUYUkqwdnjr1tWlC
	 uy+8MuRetrl+p1/on8jQyFXlZnaf/6U3Ms2yHz2uZ87GS/iIz1+XvJwJwd2z15qf3h
	 vsoeGEIcvkx5CrkdrOMyvBL2cHKjNI53W2Gt15bYT64OcMsr14J7KoLTsUyCTjUVvl
	 Xqn9jZQDNlPfZsRPgHTbVumj7hfwoZgWCBy/hf3fDZ7eHJJyQBWQ/hszKe1sZ6lA4x
	 OX2jKw/HKU0bGt4E7RfqLxKLja50+IBz28wL48yBLyI0KtLTkHGLmZZS7oujBef6V8
	 oEG/92OnyTkNg==
Message-ID: <sashiko-outbox-256768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/10] ARM: dts: stm32: add TAMP backup register in
 stm32mp131.dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-upstream_nvram_reworked-v7-4-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-4-d525bdd0b66b@foss.st.com>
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
Date: Tue, 08 Dec 2026 14:39:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: stm32mp131: tamp@5c00a000 omits CK_SCMI_RTCAPB
  clock
- [Low] ARM: dts: stm32: non-generic tamp node name in stm32mp131.dtsi
--

commit d7a18b26fb4c2ba9fb5d3d084217cb4014a4142f
Author: Simeon Marijon <simeon.marijon@foss.st.com>

ARM: dts: stm32: add TAMP backup register in stm32mp131.dtsi

This commit adds the TAMP syscon node and its child NVRAM node with
backup register nvmem cells to stm32mp131.dtsi.

> diff --git a/arch/arm/boot/dts/st/stm32mp131.dtsi b/arch/arm/boot/dts/st/=
stm32mp131.dtsi
> index ae45c2023afeb..e1e943e9d5a6f 100644
> --- a/arch/arm/boot/dts/st/stm32mp131.dtsi
> +++ b/arch/arm/boot/dts/st/stm32mp131.dtsi
> @@ -1942,5 +1942,39 @@ gpioi: gpio@5000a000 {
>  				gpio-ranges =3D <&pinctrl 0 128 8>;
>  			};
>  		};
> +
> +		tamp: tamp@5c00a000 {
> +			compatible =3D "st,stm32-tamp", "syscon", "simple-mfd";

[Severity: Low]
Should this node use the generic syscon name (tamp: syscon@5c00a000)
instead of tamp@5c00a000?

The sibling syscon node in stm32mp131.dtsi and the example in
Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml both
use syscon, and stm32_tamp_nvram_probe() looks up its parent through
dev->parent->of_node rather than by node name.

> +			#address-cells =3D <1>;
> +			#size-cells =3D <1>;
> +			reg =3D <0x5c00a000 0x400>;
> +			ranges;

[Severity: Medium]
Does tamp@5c00a000 need clocks =3D <&scmi_clk CK_SCMI_RTCAPB>?

Without a clocks property, of_syscon_register() skips
regmap_mmio_attach_clk() and holds no reference on CK_SCMI_RTCAPB.
Unlike non-SCMI STM32MP15 RTCAPB, SCMI clocks lack CLK_IGNORE_UNUSED and
CLK_IS_CRITICAL, and rtc@5c004000 is its only consumer in stm32mp131.dtsi.

On boards where rtc@5c004000 stays disabled (such as
stm32mp133c-prihmb.dts), clk_disable_unused() disables CK_SCMI_RTCAPB.
If OP-TEE gates off the APB5 bus clock, TAMP MMIO accesses can return
zeros (misconfiguring _TAMP_SECCFGR zones) or trigger a bus fault.

Adding clocks =3D <&scmi_clk CK_SCMI_RTCAPB> here, along with allowing
optional clocks for st,stm32-tamp in
Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml, would
let syscon attach and prepare the clock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_n=
vram_reworked-v7-0-d525bdd0b66b@foss.st.com?part=3D4
