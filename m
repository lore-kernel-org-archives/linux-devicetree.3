Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907532;
	b=NXH+CgNAc6v33DOVeYoUmUgB8zkX/M+R820PXaHZzFNqEocxVTa5KP8tpM80VUcP2Fom
	 gzF4YbxL7H2K2SVDgMUUYlJjB0Sdt+1UefAwPLqXqGQ/pMdDC3ONZozqZ4rtjjbg8gzii
	 acFPyQGzytJPE7oPSLnPPIwVKHfEqo3QZUm93I9Q2rALyvRsEUQecmLWoUH6G/+t+zpfS
	 2Au+hHqG2YALNJ8m+HXJJ4JPYRj5jeqvMblAD/HIBZY40QNV0B/WTsrZUI5wxv8Wj1mCJ
	 1MSFR7WQSkvyGRnCr+Ax+lrsX4e0hdHUxiIWJkRbthbtnykOeZgkYaTxZMFZaM6sFQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IlCQuvg0eUKi0rk+sgMNVX2UA7clxgWwdbXDTnBwB3M=;
	b=I7QjaZGYjdT0T/w4sp+0otkPgyTJJS17dAKoNSy1RAzuy3PAJ92tk13Lg0DgoyZg6Odz
	 oc5Z6lhgDbCXPVpe64PjhC0hg0fQr7KEpdVoni9S2MbWLninkxy4UqFRXP+PBh7AgvUSW
	 wNqpV6gtb9WL0LjqTFFtkhrJuNKwS5PZNUVdJ8SZimbgXBwLaS5dwMnQdiNKlVc1doBaa
	 ZfrXxGfrgVH0D4/IFYHTTcwjoeMSOIFFaX6WsP1bpWcY/35xqNJ+0jcuSEsBFkVg5yIg6
	 VLPOPkMGaOCFZjU3uo1lLnKTaUAaIsM0XsOIpU0YAFg719yjlBpRdhmH0oSK35l1UXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TM6TQ3KA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DF5606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TM6TQ3KA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A391F00A06;
	Thu, 10 Dec 2026 12:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907532;
	bh=IlCQuvg0eUKi0rk+sgMNVX2UA7clxgWwdbXDTnBwB3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TM6TQ3KAPRpZpBwC5+NzJIEM/Otf/Uja7gn/3VlJ0StsEGEkYXhz57qKAcwuK3G6o
	 CQ0YHCO7sVaNGH8HJ2OL9sEsoMJRTKqvuUc5T8/LuMmUEMiz1xKqgfmnmB+cupj1f8
	 ks+0AjZRMV0OBlOAtmIt5jncD2VkHGba8PoIHqE+5XU1NSA7b87BcGenJUkL1WsasP
	 qBLRAiK2vW2oYQkWw2+IBLPLR8vVs36C3SElpP4NhcPwcoiBvCQZB30PRAKejtaTsU
	 KAHfHgSDSq0NIA9FJBvTBzzvl4pa/9HQ4dw0etPjz+qi6lJKfSeU01OQmAj/z3B4w5
	 mKi1dO3WNxl5A==
Message-ID: <sashiko-outbox-261102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: mstar: add the FFALCON 65S535D Pro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210125000.7-5-emfox@debian.org>
References: <20261210125000.7-1-emfox@debian.org>
 <20261210125000.7-5-emfox@debian.org>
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
Date: Thu, 10 Dec 2026 12:58:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] arm64: dts: mstar: disallowed clocks on arm,armv8-timer fails
  dtbs_check
- [Low] arm64: dts: mstar: undocumented wdt and emmc-pll compatibles
  fail dtbs_check
- [Low] arm64: dts: mstar: non-generic node name emmc-pll@1f247e00 in
  m7642.dtsi
--

commit fb29f8d4d960e7f42d8ab64542aa61742e622695
Author: Emfox Zhou <emfox@debian.org>

arm64: dts: mstar: add the FFALCON 65S535D Pro

This commit adds the device tree for the FFALCON 65S535D Pro television
based on the MStar m7642 SoC and wires it into the arm64 mstar Makefile.

> diff --git a/arch/arm64/boot/dts/mstar/Makefile b/arch/arm64/boot/dts/mst=
ar/Makefile
> index f66554cd5c451..ecf49c66a45c6 100644
> --- a/arch/arm64/boot/dts/mstar/Makefile
> +++ b/arch/arm64/boot/dts/mstar/Makefile
> @@ -1 +1,2 @@
>  # SPDX-License-Identifier: GPL-2.0
> +dtb-$(CONFIG_ARCH_MSTAR) +=3D m7642-ffalcon-65s535d-pro.dtb

[Severity: Low]
Will adding this DTB fail dtbs_check because of the clocks property on
the timer node in m7642.dtsi?

arch/arm64/boot/dts/mstar/m7642.dtsi sets clocks =3D <&xtal> on the
arm,armv8-timer node, which is rejected by additionalProperties: false
in Documentation/devicetree/bindings/timer/arm,arch_timer.yaml.  Since
arm_arch_timer.c ignores clocks, that property can be dropped from
m7642.dtsi.

[Severity: Low]
Do the undocumented mstar,m7642-wdt and mstar,m7642-emmc-pll compatibles
in m7642.dtsi also cause make dtbs_check to fail here?

Commit "arm64: dts: mstar: add the M7642 SoC" added watchdog@1f006000
and emmc-pll@1f247e00 without corresponding YAML bindings under
Documentation/devicetree/bindings/, so default dtbs_check (-m) reports
them as unmatched.  These nodes should either have bindings added first
or be deferred until their bindings are merged.

> diff --git a/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts b/ar=
ch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
> new file mode 100644
> index 0000000000000..866d9db24c332
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
> @@ -0,0 +1,45 @@

[ ... ]

> +#include "m7642.dtsi"

[Severity: Low]
Should emmc-pll@1f247e00 in the included m7642.dtsi use the generic node
name clock-controller@1f247e00 instead?

The node is a clock provider (#clock-cells =3D <0>), and Devicetree node
naming conventions require generic names rather than block-specific ones
like emmc-pll.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210125000.7-1-=
emfox@debian.org?part=3D4
