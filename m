Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656848;
	b=vEpxFWc88V4cbkziw/RNr2tlEuToLTOkxnNi0lYhL4/XLB5YTZL64aBOxREwox7iByZb
	 VFu6aduFIw96WDbFkvYzYcO65yZHNj/wizmZ9try+sncQgZ/jUvjFGEbxSIgJSz/peOlg
	 f1u/Ee+l8nwKQHjW8qGnZ1wgM0RFZtXqACwMmm2z81nI50L7t5/p16vzXxxtiyIrrjewE
	 LOlIpyU4zZaWYHsnqETYqAvTUGB00jKFhWaaBM9zfJTvcjTrX3XNsIIzzotuS0NjLM+fP
	 EU1f/oOTiO9yzWfFZqdsmgqgHj8Zk4NUZ0rmis8VviYzep9HSicTIPzKCGJB0krp6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tZVdhf3VnychVmV3YotLIuHOcSEp8K0HbhPkkfkCT0A=;
	b=3Uj79ICMPgAPP1JxKZaGfCjVeIK+YTNkzO7kCm5RteYqnGvttVdJ8Nxhk5dYcjxQIzW+
	 UN3SbXupTIR8rqZ/V9LuwVOiPJhaiLl7xCuQCwxmqlHDVC777Op+lIxa0GOKy7KpYxdAv
	 YsbWZAe9TZMzAURxdzQXV/y8svG0QId8RfKuk6Q1WlNl+eAZEvt+7oi1ca1CbSsBvYp+Y
	 xziz3GJLi7aMOv9V2mqso1Y/g3ltQU3gOgqesjMbb4SahMCWcfEYqYam8CJVXj9MNmXLS
	 sQEYNVVGXUnJcSd9tGjFQ2f879klHHql6JEOBtyHedCmXtNeq5xSaZ8+VqEGTK5dmQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L11hOJct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F45606A689
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L11hOJct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FACF1F00936;
	Mon,  7 Dec 2026 15:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656848;
	bh=tZVdhf3VnychVmV3YotLIuHOcSEp8K0HbhPkkfkCT0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L11hOJctlUtAR8Xy58o4PySk7mlO6UJ7BCaheiU9KBOY6HH1ZkkKlHBGaEgUnBcKC
	 XMhl4HqsSxJq5LdGTJTDsVGRXDZfRUo487J60GgiKx6vqIqqxi2soNkuCUKnic6dne
	 IftSDuv/d2IOM9wOR7ziwvsYkuLt6EE4u1DXahPuImcnKvcqRBKJz/m2QRgOFKWqmI
	 s9yocoYfc6Nfb3lDBKiFg71p/PzFKbOxH67VzS9Iy8qk4rsL6xguNRLahBxZqoP2EW
	 u6V1vLiwto5xlc4TZjhksdME7ZvLeDdIpimBhqLwiK6uzdFsn5Relx0+UMQHhWgar4
	 tjXzyR6tlhJfw==
Message-ID: <sashiko-outbox-254342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/5] arm64: dts: st: add bootph properties for
 STM32MP25 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-upstream_uboot_properties-v9-5-f5fc541a9629@foss.st.com>
References: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
 <20261207-upstream_uboot_properties-v9-5-f5fc541a9629@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:20:48 +0000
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
- [Low] arm64: dts: st: bootph-all added to absent disabled gpioj/gpiok
  on DK
- [Low] arm64: dts: st: duplicate SoC-level bootph-all in board DTS
  files
- [Low] arm64: dts: st: commit message lists timer though no timer node
  is tagged
--

commit 3fcd8a5295c22a1abfcb2840c1278648137473a4
Author: Patrice Chotard <patrice.chotard@foss.st.com>

arm64: dts: st: add bootph properties for STM32MP25 boards

This commit adds bootph-all properties to early-boot device tree nodes
in stm32mp257f-dk.dts and stm32mp257f-ev1.dts, mirroring U-Boot's
*-u-boot.dtsi overlays.

> This describes
> the nodes needed by early boot stages (timer, gpio, syscfg, clock,
> uart, ...) in the upstream device tree, so U-Boot no longer needs to
> add them in its overlays.

[Severity: Low]
Is "timer" accurate in the commit message?  No timer node (neither the
arm,armv8-timer node in stm32mp251.dtsi nor any board timer node) is
tagged with bootph-all in either board DTS.

> diff --git a/arch/arm64/boot/dts/st/stm32mp257f-dk.dts b/arch/arm64/boot/=
dts/st/stm32mp257f-dk.dts
> index 00210a2052af8..e183e0397cbdb 100644
> --- a/arch/arm64/boot/dts/st/stm32mp257f-dk.dts
> +++ b/arch/arm64/boot/dts/st/stm32mp257f-dk.dts
> @@ -150,6 +150,24 @@ fw@80000000 {
>  			no-map;
>  		};
>  	};
> +
> +	firmware {
> +		optee {
> +			bootph-all;
> +		};
> +
> +		scmi {
> +			bootph-all;
> +		};
> +	};
> +
> +	psci {
> +		bootph-all;
> +	};
> +
> +	soc@0 {
> +		bootph-all;
> +	};
>  };

[Severity: Low]
Should these common SoC bootph-all properties (firmware, psci, soc@0,
bsec, pinctrl, pinctrl_z, rcc, rifsc, scmi_clk, syscfg) live in
stm32mp251.dtsi, with the package-specific GPIO banks in
stm32mp25xxak-pinctrl.dtsi and stm32mp25xxai-pinctrl.dtsi?

Both stm32mp257f-dk.dts and stm32mp257f-ev1.dts duplicate the same SoC
overrides verbatim, while other boards sharing stm32mp251.dtsi (such as
stm32mp257d-engicam-microgea-rmm.dts) do not inherit them.  Keeping only
board-specific nodes in the board DTS avoids this duplication.

[ ... ]

> +&gpioj {
> +	bootph-all;
> +};
> +
> +&gpiok {
> +	bootph-all;
> +};

[Severity: Low]
Should &gpioj and &gpiok be omitted from stm32mp257f-dk.dts?

stm32mp257f-dk.dts includes stm32mp25xxak-pinctrl.dtsi (AK package),
which only enables gpioa through gpioi and gpioz; PJ and PK pins exist
only on the AI package used by stm32mp257f-ev1.dts.

Because gpioj and gpiok remain disabled in stm32mp251.dtsi, tagging them
with bootph-all misrepresents the hardware and causes early-boot DTB
filters like U-Boot fdtgrep to retain two dead disabled nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream_u=
boot_properties-v9-0-f5fc541a9629@foss.st.com?part=3D5
