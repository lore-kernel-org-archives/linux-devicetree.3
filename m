Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894700;
	b=IMxINB5ir3B0Nqe6QJDjBnbp7Y8BZ5ZxOvDqWxtl11QOoQmw385qDru4QpFC1AiahC6R
	 RXTvWsAvQzfh9YCTuQRo8p/M9Bfamf1swXaH2KoxYdla+y7UtVJQd92WhyEzb/3HbvZWq
	 HSaBDkp0ixG15U0oFqzauzAbPZnYcslR3delu+NCpLgBlHTEyOneEhWzq7Ul5PQbMG5US
	 E64f8NXkC3SGzuAIZmn5N44HQbZC5++1Vqpz7jRZKG86U+ScM12CtG4qYbrHgMue2Oviu
	 Lx/hppoDUWzyuDB6ZEDV1kkcFnb2fzNmlQmWr/dwDe5xX94aN/BBH71BkxQSuoQmgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CDMPJDsjCt5fz9kI4KQjCt84as5C1IGy5JmHvNRJJac=;
	b=1aq1ERXcbsy1zozZGrAS3577EN17nxGMlMuIqW2gjlEQDM0//2aNTTBj21Cj5Be0T0XF
	 z623JPhOjPjlCXfl92+oV2cSLoJSZu1syyhpbu1E9G5cNA5i1RfIRU8ixp3ah4uzjvFFy
	 oygV3nqEw4pcGoz05AgV7UigBQArKhNW9TFfG95OqL5uTiT9dZAicQjZ6/lVGUh7HazCs
	 C07KAtIx6JJKsNmIUQeyiG06BpaGCFJIXh1qivSQTtUpbirL0PTDK/RCey88ufaCIUjHx
	 Yntt3i757lMWlhaHsqw19I0XjPuxn1/E5NazDK9YwY+8Fj1IYW1/5KWma4WafOYP1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L86OCjZu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E788606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L86OCjZu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1311F0092B;
	Thu, 10 Dec 2026 09:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894699;
	bh=CDMPJDsjCt5fz9kI4KQjCt84as5C1IGy5JmHvNRJJac=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L86OCjZuk+PmGH9BeZSTXjgi41g2N3ploI+tEWn+XtvDT1m+QOgD7k8AFeLcKH/H3
	 96+7VE+xWwJEuYb5Lmr0FBtMvNyynYncpC74O5/KGBcaOVnf10VLlHpO0r9zDfT4hL
	 w/4WbcHv3a5BxB/wuswBfPlp1SSARX5RukoAfPgw5hX4zG8t/DJqmwCPxRT3kAGT8u
	 sT+2FbBvY+1Qbtb7+MHO6UMCQABiwlgnyX66kmB0eoH/DgWw0TrYmDcELJMPY4dOVd
	 1qTHokINhpWHs9UxR95y22bXXepe8QwuitZykKsXhDWCj9B0YsSI77HI9BTfnBjqmL
	 UE4dHHG5YHAAw==
Date: Thu, 10 Dec 2026 10:24:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Christoph Stoidner <c.stoidner@phytec.de>
Cc: linux-arm-kernel@lists.infradead.org, Kr.Struzyna@phytec.de, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: freescale: Add PHYTEC phyFLEX-i.MX 93
 support
Message-ID: <20261210-arrogant-wine-skylark-0b1dea@quoll>
References: <20261203083529.22273-1-c.stoidner@phytec.de>
 <20261203083529.22273-2-c.stoidner@phytec.de>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203083529.22273-2-c.stoidner@phytec.de>

On Thu, Dec 03, 2026 at 09:35:29AM +0100, Christoph Stoidner wrote:
>  imx93-lino-verdin-dev-nau8822-btl-dtbs += imx93-lino-verdin-dev.dtb imx-tdx-nau8822-btl.dtbo
>  imx93-phyboard-nash-jtag-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-jtag.dtbo
> diff --git a/arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi b/arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi
> new file mode 100644
> index 000000000000..61e675aaebdd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi
> @@ -0,0 +1,722 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Copyright (C) 2026 PHYTEC Messtechnik GmbH
> + * Christoph Stoidner <c.stoidner@phytec.de>
> + *
> + * Product homepage:
> + * https://www.phytec.eu/en/produkte/system-on-modules/phyflex-imx-91/93-fpsc/
> + */
> +
> +#include <dt-bindings/leds/common.h>
> +
> +#include "imx93.dtsi"
> +
> +/{
> +	model = "PHYTEC phyFLEX-i.MX93";
> +	compatible = "phytec,imx93-phyflex-fpsc-g", "fsl,imx93";
> +
> +	aliases {
> +		/* FPSC alias definitions */
> +		/delete-property/ ethernet0;

Why is there invalid alias in the first place?

> +		ethernet1 = &fec;
> +		ethernet2 = &eqos;
> +		/delete-property/ i2c0;

All these IMX boards are simply wrong if they add fake aliases which
they need to remove later.


Best regards,
Krzysztof

