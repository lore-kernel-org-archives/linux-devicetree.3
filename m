Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478259;
	b=us1fFLxCNgR86CqRMM1gjLc2/+O8YnArC7MkUahCV720NWcxR27Qusk9Tv7dG08YVnA6
	 cX75KS2Gi7RxKJ34nqLnTP69KEf+qGmYX9rUOU9cqc5NWYkLj5Rx0CXvvHYOmRBIOgKJ0
	 ouxFYA5x4/ej28oVNre5zwAHpeG4i031kcrWLPQu6wHjDESE9naDYC5rUrnAXoipIuEJ5
	 96ZjbYlVVdLp9hyUuuedzQatQaJOa8AzCHWGUhaBkcPtLB5yTH4f969Pznk97c54DSRiy
	 h9B4PcEzK97bzCMSl8z9eUUv+EkZXiAn9LXLIJyT5oOwrnl8h2Ng9ktSoD2Zp+nmXEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zvqEgzFu6yRzfbczxB5fvVUzfoTGJb+sb47tU1ehVWs=;
	b=ovVXzp+05blqdEUP5YXGu5EmBkvQ/cuEK8TqqnRv5bXCH7QeQ5k2zA190pT6llvtpge0
	 DBKswpInjNl7EqHCV9egVaZDRI6MRbmuJL3ZFd6r1HPvaVlMuHHmnai7GJaIk40bq/eu5
	 HnUiuh7+IGhc0VQ+EwxIUGURgUQ+vykO0rh1zab2jJZof35jCzjBNFFq+AMyn5COQQC+l
	 fvOvbq01+aZ/bEm2vTtQwnhjTVZyazAsrN6po5tnBVQc6IUcOkbLc5QfCsWyX5/sh9j6L
	 bkhUdNpfQvzxkZAcontcNjgFeEq1p5Lx/YMFe7lVZ1kPCQrUwlNUiICneUpJfYxrrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qupq2ulE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB45606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qupq2ulE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23D2E1F01564;
	Thu, 17 Dec 2026 03:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478259;
	bh=zvqEgzFu6yRzfbczxB5fvVUzfoTGJb+sb47tU1ehVWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qupq2ulEdrOTK6y/sWfxEIJvszo099nZPNFebdQc1y0QGACV1XC+/k6YmGUqN7auJ
	 XZZu0XZLkLhfGdGq97iMNSFWGm4ycDU5XMpCsYPJOn2ECEMHfzsGewgGIxXe7Bo1T3
	 nTqPHZLWM4qogXGvb0c5ci+u3m9fUzQerJj4zl8sdGQXnQXlAlP4yJmDHRb3Fsm6g6
	 haC7GMPzyWF/zlq6D7Uy/ie4m6DFngFAt79+uXSfRqtE6Y/BlfB8D0W/U3jN0zFsrz
	 rRk+3/DBnG332rzim23VtFZNDMhNcPsTGTE9JgRDvcaZ93B9RGEHEDfDWUjw+n46R9
	 RK+wjtdGcCsuA==
Message-ID: <sashiko-outbox-274410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH wireless-next v6 1/3] dt-bindings: net: wireless: Add
 AIC8800D80 SDIO Wi-Fi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yanli Yang" <yanli.yang@bedmex.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <6aa3bcf088f409c6d9f35dade3205d0bd62419df.1797474519.git.yanli.yang@bedmex.com>
References: <cover.1797474519.git.yanli.yang@bedmex.com>
 <6aa3bcf088f409c6d9f35dade3205d0bd62419df.1797474519.git.yanli.yang@bedmex.com>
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
Date: Thu, 17 Dec 2026 03:30:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: aic8800d80-fmac compatible has no in-tree driver
  or DTS user
- [Low] dt-bindings: closed SDIO schema omits wake interrupts and wakeup
  GPIOs
- [Low] dt-bindings: single -fmac compatible conflates AIC8800D80 and
  AIC8800D80N
--

commit c96a6d33b104224b0424f147ca506d42cd5e8338
Author: Zhirun Liu <zhirunliu@aicsemi.com>

dt-bindings: net: wireless: Add AIC8800D80 SDIO Wi-Fi

This commit adds the aicsemi vendor prefix and a Devicetree binding schema
for SDIO function 1 of the AIC8800D80 and AIC8800D80N Wi-Fi controllers.

> diff --git a/Documentation/devicetree/bindings/net/wireless/aicsemi,aic88=
00d80-fmac.yaml b/Documentation/devicetree/bindings/net/wireless/aicsemi,ai=
c8800d80-fmac.yaml
> new file mode 100644
> index 0000000000000..e6c4039ac29d4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-f=
mac.yaml
> @@ -0,0 +1,50 @@

[ ... ]

> +description:
> +  The AIC8800D80 and AIC8800D80N are Wi-Fi and Bluetooth combo chips.
> +  Wi-Fi is attached over SDIO and the chip variant is identified through
> +  the SDIO vendor and device IDs. Both chips use the aicsemi,aic8800d80-=
fmac
> +  compatible and the same device tree properties defined here.

[Severity: Low]
Should AIC8800D80 and AIC8800D80N have separate, chip-specific compatible
strings instead of sharing a single const aicsemi,aic8800d80-fmac?

The MMC core matches SDIO child node compatibles during card initialization
via mmc_fixup_of_compatible_match() before SDIO VID/PID matching is usable.
Conflating two distinct silicon variants prevents existing DTBs from
distinguishing them if variant-specific quirks or properties are needed.

Documentation/devicetree/bindings/writing-bindings.rst also expects
variant-specific compatibles with a fallback when sharing an interface, and
the -fmac suffix describes a firmware architecture rather than hardware.

[ ... ]

> +properties:
> +  compatible:
> +    const: aicsemi,aic8800d80-fmac

[Severity: Medium]
As reported by Krzysztof Kozlowski on v5 [1], is anything in the kernel
actually binding to or consuming aicsemi,aic8800d80-fmac?

In drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.c, aicwf_sdio_driver
binds strictly via aicwf_sdmmc_ids with no .of_match_table, and nothing in
the driver reads dev->of_node or DT properties.  No DTS under arch/ uses
this compatible either.

Per Documentation/devicetree/bindings/submitting-patches.rst, a documented
compatible string should have a matching driver user.

> +
> +  reg:
> +    description: SDIO function number of the Wi-Fi function
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    mmc {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        wifi@1 {
> +            compatible =3D "aicsemi,aic8800d80-fmac";
> +            reg =3D <1>;
> +        };
> +    };

[Severity: Low]
Does closing this schema with unevaluatedProperties: false while omitting
out-of-band wake interrupts and device-wakeup GPIOs leave board DTS files
unable to pass dtbs_check when those pins are wired?

Documentation/devicetree/bindings/writing-bindings.rst expects bindings to
describe known hardware lines such as interrupts even if the initial driver
does not use them yet.  Without any non-discoverable hardware properties on
the child node, wifi@1 also carries only SDIO-discoverable identity.

[1] https://lore.kernel.org/r/20261116-groundhog-of-magic-flowers-baeecf@qu=
oll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797474519.gi=
t.yanli.yang@bedmex.com?part=3D1
