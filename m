Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405877;
	b=WCVZ8q+JvS6Q6zeHcm5YAQF5sDtmeZWle9cYYO8L8FnfFBeU3P1qF0dwRbX/nDAj2o9N
	 vFW3t4QqX7r5QyHGalQ/aLIDxc4xP72rAwWF8b3fAEtt7fCWqWKGD+wIyS3DIrD/v9wgI
	 4iELwPGEzskwna+EFvpZUR4WA8fjxVnRTkcnCnKIXnpJ78A6QFiJlOQKRUL0EeBlVfRRu
	 w0NqIoIKTKsTDctUKUirQSP5CuubGfwUlMnCR0r+efEbohPjvJiA1tOm2FGCd+mpzhP2Y
	 3Fd2X8q3gUiBqh/bDxn2YLmnYZWj+ubqNXLuNyMPsT2J6X8Khrfsv66Kt4W7Vt+o4Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5oqANaOs4hjEzA7OcCmk8nvZNPJHGZgMXFJIz/Gbcrs=;
	b=sa8M1muiAETnPmaoBZnXn0ZzpJRT0hzKmYUGgPxh9pPfk+bytoRxaAIb3VNP9h2e+DGR
	 DoiV3ERiB2pCfGvtUJIDTLy82fZoEGs4xHllxknTbOquyNPLr+LLXlnpDuBxvsLY3OPoJ
	 5GoyrC9eVWo1TgjKOA+ryZg4KAPOxWmGObsPh7r0gVE8FMC613bBSkWcOz4UbN898GQR8
	 Aomob0rW/tbKLxGOeyJA8VK6DdCzck0mwvIKjyecjNTEucVD5+R/4kM1uDhDGZdb2ViXX
	 0EtTIdOByZP8fKuUzre4DHC6CZz0NIS8YjtIEqPUcIgcuy6FFWdKM5AbqNZysSdm3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxoIXMY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F25F606A32F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 17:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxoIXMY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8DA1F00936;
	Fri,  4 Dec 2026 17:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405876;
	bh=5oqANaOs4hjEzA7OcCmk8nvZNPJHGZgMXFJIz/Gbcrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RxoIXMY7HUqglEk2/BWMgmV7NpGC+x6EBLzoiadUnHw7gcl2ojRtQW3xOqFN8tMx1
	 8y0LTtnXOVpU/fB9CjVntox1b7g/rGOnY6kmTWMV4JZvoq5irTPd/LzJ3b6iCexr0A
	 hH+JIMhZc6Gwh3kq2Z9YCGFwaDiFTOy9YHJGqA6i8er+nMGCQroTNqyFxeNlMcUy4U
	 vq4cUA9di8yz68oIJv/H7r1gPjLWhBV0VB6x4ehL41oIV5WIu7aI9NVDAcLyL2yViZ
	 VmwHgQjl78k13JL6kM6xIsuPuhZnAt9If9W2mcOCyyjCJa2qsAjvs07u2yecyJDD3R
	 DGUsUft3f/ZXQ==
Message-ID: <sashiko-outbox-250328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/5] arm64: dts: st: add bootph properties for
 STM32MP21 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-upstream_uboot_properties-v8-3-d6d1e68661cc@foss.st.com>
References: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
 <20261204-upstream_uboot_properties-v8-3-d6d1e68661cc@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:37:56 +0000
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
- [Medium] arm64: dts: st: stm32mp215f-dk omits bootph-all on usart2
  dependencies
--

commit 18be501ef9a6419821c24580c8488a81f7e36228
Author: Patrice Chotard <patrice.chotard@foss.st.com>

arm64: dts: st: add bootph properties for STM32MP21 boards

This commit adds bootph-all properties to the syscfg and usart2 nodes in
arch/arm64/boot/dts/st/stm32mp215f-dk.dts so early boot stages can use
the upstream device tree without U-Boot overlays.

> diff --git a/arch/arm64/boot/dts/st/stm32mp215f-dk.dts b/arch/arm64/boot/=
dts/st/stm32mp215f-dk.dts
> index a1285abc80ca5..8bcd68cecebbb 100644
> --- a/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
> +++ b/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
> @@ -48,6 +48,11 @@ &bsec {
>  	bootph-all;
>  };
>
> +&syscfg {
> +	bootph-all;
> +};
> +
>  &usart2 {
> +	bootph-all;
>  	status =3D "okay";
>  };

[Severity: Medium]
Should the parent bus, access-controller, clock, and firmware nodes that
usart2 depends on also carry bootph-all?

In arch/arm64/boot/dts/st/stm32mp211.dtsi, usart2 sits under soc@0 and
rifsc and references &rcc and &rifsc, while rcc depends on &scmi_clk
under firmware/scmi (backed by firmware/optee) and &rifsc.  None of
those nodes, nor psci, have bootph-all in the stm32mp21 dtsi/dts files.

Because bootph-* properties do not propagate across phandle references,
early boot stages filtering on bootph-* will not be able to bind usart2
and its clock providers from the upstream device tree alone, unlike the
sibling stm32mp23 and stm32mp25 boards updated in this series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-upstream_u=
boot_properties-v8-0-d6d1e68661cc@foss.st.com?part=3D3
