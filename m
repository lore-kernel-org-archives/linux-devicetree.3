Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063949;
	b=XMLK8yuryEn535oYwf8+uGhL83F2kk/vTq3QHuxACa8Ma5Mx9y/aRfwgvfpvvVxTmPwU
	 110CjJvLVeGhMdpywz5v401v2TocxfSxddTYt2LR+gThsirlYIPF4+gv8fkMf3ZO2oQQf
	 DxX12EXmBuDxVA5nkw/0v4dicpJSFzEBQW8LtFHqri2DFD2bHEWewd3qZP0ZK2zAWgibg
	 uvcqEK3NL8FiQK2PaMEWMveMNv0tJ7ggikVHab/eHNrQ/gHTTkIbn5gJxJwsd3wT77SFd
	 Lv9idHYJsIBIFM1+NSWe7pvDgwFJbhxOOV8lCcnwE1bhXxSdgK1VM3Cl3u1qSHc4NDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c4FPy4rdBRyIzZBGRZQm67K65D7BsI0vwDEa0Wr45EA=;
	b=5qZo3D/BGL/ZOLI1MQY3QsUFbeXzWEYKdAWG4KVaJpbYKvb3TrQLXOrEFSAF6v59iauc
	 vDeRrqs2juwGQ4/frVfE8irfqBazur69oYE/qNuwXcmZSh2F+wqAa6q7KGMJ5WuzUd+Av
	 pyoQfIcq+n8u6olVo8dkMkXqwG6V6Ju5Dg2WVdV+bynxqSrNqMkFTA4lSo+ghG3lOqEo8
	 jP5+4XhAEhqh0GBj3M/9fKx4wt4ZsMmN0XhSOskn1I+xWDPNhv6/txiQ3jHtMUJ2Wzom7
	 bbTamhzQ2Kauk8ChgDHFAE9kIUvLAhZGI3oWXPEW9NfxPiVaep2BRljU+cbnFzoTg9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLCXafww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8771606A31F
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLCXafww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 383651F000D9;
	Wed, 23 Dec 2026 22:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063949;
	bh=c4FPy4rdBRyIzZBGRZQm67K65D7BsI0vwDEa0Wr45EA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aLCXafwwyXWEF/mubSsy+EQ3nhucryR7IjTLqIU3c5QPN6VQHPYruyHvHOfeeIODO
	 eFLXX6ayvRuxihTOUQLi39RQcPJZVWPSzrDmDeytkJL4NARH5I3MapbzzwbXVucFFT
	 1WstviTpKltPuzd/HbGJ+7CLs5KBkS7avrRokpyt40HbhuFC7ZxYlK5mHB8Arl0Jzl
	 MDtVS5pVcjsv2qXZtHscwfPIuirPLxYj4B27WTX5uiZRUPS1zuPtkuURMxU+QDh1Vc
	 r4IuBUmRtmgEw5eSoPkjq5UTDdK9oAH0s9aqJxnaajSf4tyH19xovw0/z0JwYAPEL6
	 JwCmb55Wx1Ubg==
Message-ID: <sashiko-outbox-286612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS
 mode 6 setup
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261223220709.169970-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261223220709.169970-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 22:12:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dts: renesas: unused pinctrl header in
  rzt2h-n2h-evk-ethss-mode6.dtsi
--

commit c008276176fe0ecf6f077156df37bb61688d5610
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup

This patch moves the shared ETHSS mode 6 Ethernet configuration out of
rzt2h-n2h-evk-common.dtsi into a new rzt2h-n2h-evk-ethss-mode6.dtsi and
includes it from both the RZ/T2H and RZ/N2H EVK board DTS files.

> diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi b=
/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
> new file mode 100644
> index 0000000000000..3a66b7d95de20
> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
> @@ -0,0 +1,85 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * Ethernet configuration of the RZ/T2H and RZ/N2H EVK boards with ETHSS=
 in
> + * mode 6 (default): GMAC0 is the CPU port of the Ethernet switch, which
> + * controls ETH0 and ETH1, GMAC2 controls ETH2 and GMAC1 controls ETH3.
> + *
> + * Copyright (C) 2026 Renesas Electronics Corp.
> + */
> +
> +#include <dt-bindings/net/mscc-phy-vsc8531.h>
> +#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
> +#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>

[Severity: Low]
Is the dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h include needed here?

This file only references pinctrl nodes by phandle and does not use any of
the RZT2H_* pinctrl macros.  The GMAC pinctrl definitions stay in
rzt2h-n2h-evk-common.dtsi, which already includes this header.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220709.1699=
70-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D2
