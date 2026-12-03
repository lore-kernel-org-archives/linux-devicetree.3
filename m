Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313549;
	b=YY/kPiywRR6hqH0mW2Kt766D/bdTRo/ALmwut+9McCVU7iRWWOEvnm/MUNwE8gVAL1bI
	 ksxI8nBD3/85MEFIsogTMQAgltFxOZgUJVARUtNDMxGRx2GTbaUxV0W1UCofZYcKmTvom
	 pLtOWpvXNc1YF7A7zkuTB0e1qiLXrTtK6rFNir14d7Z0xqxRcBtbm80UnA6/sT977m3qx
	 9d1ObG2c0ZdQaUGDFTfw3sFDiDhda7iQB/zsmU6E4oJZi2VxNjO9QChhTO6P1Hlhh2kTs
	 zVeZwqMCN0bHbtj/dYtrPXY/DZTtpomoqw3drMFKObxXaCcWHUl25OSlInGAjL95ATg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=y3ay9tk4JAWNlZU2FuVGsKQMD3yLsQn+nQmEb21BimQ=;
	b=PmpSgAZqm2oIcLlxkBa2/GoCCJwK4gDHOcChr/4PqX5ZSl7xe3WNZRNuyM3uqM08hZrR
	 jt/GT0uSZymq5ljMwRJXCaKSc6RkyRqWy0pVlGJAisZjYSX5ukQtR1S3aJ9pjz30bffXx
	 wvoroiFOLkcTWJgR4vOIsfZGLl2yU9nPxGXB4e7Mzhkv4JxV4q7lCUGykL27UJGsUWL3Y
	 8IwYc88LaGvZS0C4YnYn5FhJGmQEfkyuzmCMFV6WTR/2hLcz5nw81MGYd46ftnezKfarZ
	 7lkrNFqRvgW7Q3w8ed2rLMzwI9I4kup+z7OuIDrBXCeP6S8N/Cp/f6cT63a58GHg9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GF58uQaA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46185606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GF58uQaA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733621F00919;
	Thu,  3 Dec 2026 15:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796313548;
	bh=y3ay9tk4JAWNlZU2FuVGsKQMD3yLsQn+nQmEb21BimQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GF58uQaAJnFKfLSYY0v6gwsp5TKlxcIUJ7abz69G+clFByMEYGo9rlqkALrgCQZzW
	 QIqk5JIy+W7kH9nM86kjral5zHrUVy23Yz2LDf8xjA4IJxPlH3X8h+ymbGtjVAxGYs
	 O178qz26QAC2XeB83Bx3NJEqAXSdJUR+bcK2xdUfQ84iaFV0pEHIEhw5TPqNYc61pa
	 eYgpyDvVYC4JDV8T+Ppm7QgnZ+viTXMQCvvX+Yijsc/cO3ajElh+V8zeVqW0pdkAXx
	 x8lUhtRSMCSueKlKIrAnEWu9eTaY8U13PYQBdO7zVOfHAitEt8QC45YMO4dQj8brQd
	 eaxzTztT7cYaw==
Message-ID: <sashiko-outbox-248163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 3/4] arm: dts: novatek: Add NT98560, NT98562 and
 NT98566 SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Evan Zane" <evan.zean@fastmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <8b9fdf355b46f68acc49312fdd84132ed5103cc9.1796311961.git.evan.zean@fastmail.com>
References: <cover.1796311961.git.evan.zean@fastmail.com>
 <8b9fdf355b46f68acc49312fdd84132ed5103cc9.1796311961.git.evan.zean@fastmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:59:08 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm: dts: novatek: undocumented nt98560 and nt98562 compatibles
- [Low] arm: dts: novatek: commit message mismatches nodes added in
  nt9856x.dtsi
--

commit ea7d8171271968790bcbba850ddc55a4ea67eaf0
Author: Evan Zane <evan.zean@fastmail.com>

arm: dts: novatek: Add NT98560, NT98562 and NT98566 SoCs

This commit adds base Devicetree source files for the Novatek NT98560,
NT98562 and NT98566 SoCs and wires the novatek directory into the ARM
DTS Makefile and MAINTAINERS.

> Describe the shared Cortex-A9 CPU, interrupt controller, timers and
> UART0.

[Severity: Low]
Does the commit message match the nodes actually added in nt9856x.dtsi?

nt9856x.dtsi defines only a single timer (timer@ffd00200) rather than
multiple timers, and also adds clock-periph, pmu, and the PL310 L2
cache controller (cache-controller@ffe00000) without mentioning them.

Updating the commit message to list the actual nodes, or adding a second
timer if one was omitted inadvertently, would keep the changelog accurate.

[ ... ]

> diff --git a/arch/arm/boot/dts/novatek/nt98560.dtsi b/arch/arm/boot/dts/n=
ovatek/nt98560.dtsi
> new file mode 100644
> index 0000000000000..ee59c9a964f7a
> --- /dev/null
> +++ b/arch/arm/boot/dts/novatek/nt98560.dtsi
> @@ -0,0 +1,7 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +
> +#include "nt9856x.dtsi"
> +
> +/ {
> +	compatible =3D "novatek,nt98560";
> +};
> diff --git a/arch/arm/boot/dts/novatek/nt98562.dtsi b/arch/arm/boot/dts/n=
ovatek/nt98562.dtsi
> new file mode 100644
> index 0000000000000..7f65ecb975a61
> --- /dev/null
> +++ b/arch/arm/boot/dts/novatek/nt98562.dtsi
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +
> +#include "nt9856x.dtsi"
> +
> +/ {
> +	compatible =3D "novatek,nt98562";
> +
> +	memory@0 {
> +		device_type =3D "memory";
> +		reg =3D <0x0 0x04000000>;
> +	};
> +};

[Severity: Low]
Should "novatek,nt98560" and "novatek,nt98562" be documented in the DT
bindings before being added here?

Documentation/devicetree/bindings/arm/novatek.yaml only lists
novatek,nt98566-evb-2v3 and novatek,nt98566, so checkpatch.pl flags both
compatibles as undocumented and dtbs_check will fail on any board DTS
that includes nt98560.dtsi or nt98562.dtsi.

Also, nt98560.dtsi has no in-tree board user, and nt98566.dtsi overrides
both compatible and memory@0 reg from nt98562.dtsi.  Either document
these compatibles in novatek.yaml with board users, or defer adding the
unused dtsi files until boards using them are added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796311961.gi=
t.evan.zean@fastmail.com?part=3D3
