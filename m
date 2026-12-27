Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395312;
	b=feu/BAr0YfPBKMbJg4MCNyJgRNoky/+STQPbtH99To4fKfk5D3NC3i2fi3wEHuFgPZtZ
	 A0OJYaqCMH8/B9fwTzSsD22sabLZc9QJ2co5v+82Mxj5+MXaQ+EQz2w9xTdWcBsMdDdXW
	 xIL+Nm6BDREklUej+L4+uVc6u1e6G4ujAgouhcpqiiimiQUoblADbDAo+5FhZBGU6yAvs
	 juSiPbYaEDaHgs3FPc26jZlcTsEv6p1O3LWrDjwd9qfXPJ0QPmQ+cARQyPJzH5OdnV1ur
	 UQsn8O8tA+KUT6xMT6Uipy9znDIR4/AN2sXJaD1A3qC/MtA3lFT8UHQzlDb9B/+ttZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EgZ5JF+m1KCTVDeuleLweQIQm0TrJbTxlk8kvCcP2HQ=;
	b=xh9Z7AJTkGQQxa9+lLoRmy5hIa2dM545f0zTIJYYiy2H65q5Rquv2cJBKWo/eDLhOj4S
	 zCkgI1LH9z+6sIQBeUAOSmq8thkopw+WBur6Fl/9w9G57Ut//kcS2THxrx5aTn5pas278
	 y0vmB1So3BI2p1spv8OK7Edi1vxaNqbE0RARefIkIN7ek74lOh2Lxd19hdnzM1l8nc7Vq
	 yfeu/hp7dkDg/zVV1SUz+Oqc0znx+yrtdcBHus/dfB+BhORW1dX9rDdXvFH1Ly9pvnBPz
	 isPRmNIBE5Mtz7PuP5EW2AqXLVqEnsKSXnGOqB1THNjmiLAI2H9AuHUDSH9s9cMDeNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuAUPMhR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90727606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90727606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuAUPMhR
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso32903345e9.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:15:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395311; cv=none;
        d=google.com; s=arc-20260327;
        b=YgAtzBRXsOHxOoKXQhAno1w3WFiqE+YlY2W35AUh6npZ3KAfBhcERlFfpnyYGsd43l
         f3YChvm/Ts1ACIIx9cARhcjCc7g1ky2UWyIbMAJ4zEZvA2B4ffokghNM1yKfpFuYxIhT
         39H3KvzKsHLtUNt2rr3k1fq5UDxHwh+lumS14cxaB2+3F8QLem9KuLtJa0nm1LmtEHID
         afFTUfGm1MM5oNqHf3UeymZnqDPPdDIu3V6vr165DX0lXMUB5PyoF7d41rsi4CREIXWk
         jgCBjlTvXFII/RG1ofT+SOADjDayho8Y5MjNVH/UY2pcyZsW/jYswQ7n4K0q5JnTGysY
         BG2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EgZ5JF+m1KCTVDeuleLweQIQm0TrJbTxlk8kvCcP2HQ=;
        fh=RU8nSI2EijC2y8B6rypEW77WbkjZMPjN4LQs4UIPXKo=;
        b=k4cFrSbG/s1VDGOYXy6dGtiCYfEmWheeVYk7V/Qm5MeDC5mH7e6wtihfJA80RDXKUV
         F1nUXDK7vZ58RltoQ0ErEkW5mjSrQkOc3S1EywQuQd14ZSV5WIPnGy8nKtqidm41srnj
         xoPs++I6Xr++wMJ32Lh2jqekHJ1gIuAD3wVYWl7A1ksI+p/fgI957wDHOaCkYAyhEiYB
         SYE4zO+YbSJhWwVuCaoYclSzxfiuq6+ebM3OPs8thd4/2ezpWqcFZBBHPxSheaYN1tY9
         0ssfA9vMHWj00NuyynwOSmUwQsUZa0VpwOtKrfiLEaMCnMH7JSOkz38QszuDpRrDJcvv
         emAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395311; x=1799000111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgZ5JF+m1KCTVDeuleLweQIQm0TrJbTxlk8kvCcP2HQ=;
        b=KuAUPMhRSsM1V0CtG9fsvBL/cOr1jDq4nUn+2lrFAT3lHkry4UVAdgH23uAkTblTUl
         8LhzsyUskYB5jQEXgl1JdYKcIaDkoM/wsClNG4k1ifooMfJawwl3b67vclNBvl1WjapS
         9TvVVzwOh/UEqIftKyz4CGUDDwadM7Hv/PofJRC/4r1Q7onpb6NpK0A5ittCNe3i46MA
         gZDZThDoK6B9e3A5wdNhOmkh4C7DGsQeZzkn5l7ubq87BmC2DVbfmi6fKlqE8Kc1434+
         9K8olhOMRkyW1E0eTGJONtkHYggoIbZTmMFqrx86H/yhoarzx/AdKNwye87ELmSFK/dA
         wZ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395311; x=1799000111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgZ5JF+m1KCTVDeuleLweQIQm0TrJbTxlk8kvCcP2HQ=;
        b=yc9AGsL6gFOPDmHHZF4Pe5h+BrWnYDBk9uG0jNetUlsNGuVW7/+d2r+5twXE+jK5NT
         NCLQcarZPKEhFsFKBE4gGilx5G49id1uQ7yc3PEfM4d2I/dDuhGL+/hAx6oD6JAaKqDD
         lCeM1HP7Xug1nDPDkh6Ae/phiGuOcHwUlP9xtJ+7c88ZHG31rwz+R90/K96k4/7ajr+C
         z8eY1F94GlJXltMlnGVLSP5pm7kN6feXnndwjzOY5RWtL6XEsaOeFvMZNv9G1x2PZ/Qe
         8eXHTeN+W54Wi63Wn7RP6W4ERKOf1VV5ktStGeZCp9j0OGQvcVRn09fSiNfSaXnnQIKx
         X1Xg==
X-Gm-Message-State: AB4q+uHf82gEbrJwcYuMxcbgVzlujfbn0iA4HyQCLZtpWKqBIzivr7Hu
	slL6X9WSMteitPMzMEn7tlUYhN8xeARmqyv2kgQf1T8yiLqM16nXi+/PbZUy6ZbEw4DpD9/st/e
	HizN/rSQsLg6Yzg6f//E9IrJPDCRwBdSit//X
X-Gm-Gg: AZFdTZcU21QR0O5/hgxlVTtUYtHPol49rrsNNCiNVG72WXWj50y4fkf527fDUVDEqiA
	yxu9O3qoIv1ieJX9kLrzaYenN8lOGWI459c48mrw+G6pfXxBi3Ziy+D6rtJtrbsURT/NfU6GKI1
	xS22eWkNbAqYcGPWuup1nYegGvhkIyLSgxZJNPGKc/FdhYRQm3H1fhZq2pDBvTl7UE/SYupTuVn
	Xig2kmWISxASF13zd7qaYDZI+ZmJb54OLDMAUo0QoNE0nCEEC5+298r6uYiGprZpi1vWmUNl3vN
	Dp4TK98yjRAmwot3MdKtwqo3EvcfYom4spp7kcv726BhEhUatpasXNCyZwIoJjeycCQAaMtMckY
	ygkKwAp97SWfhMaovwIs80ZTH2Gp4S4Mc6SjSR1jdeKaua5swqxWSA2GzsViIZnH4KiiAQfGEOK
	ZEIH+SjaAiaIN/6HpLx00dtC//E8JiN2agi03YVl/gxp7lvaocP4wQtybr8+wCSjWSOdG7i6JE3
	MkjVJV241U8wiNRipDXT4XHb7XU0dXBGz2EAWiuWg==
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id
 5b1f17b1804b1-4bf341a0169mr33177765e9.28.1798395310723; Sun, 27 Dec 2026
 10:15:10 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261223220709.169970-3-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-286612@kernel.org>
In-Reply-To: <sashiko-outbox-286612@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Sun, 27 Dec 2026 18:14:44 +0000
X-Gm-Features: Aa3M54oXNvbNbJWxbN1aJjvFOLTQUY7a4NfMR1WmI09FL3SAEaepqf-Cra9lRak
Message-ID: <CA+V-a8t4TVxcUMfuA=m6yOGxVcym0GzU8ttczkHm9Sj_1BOUSQ@mail.gmail.com>
Subject: Re: [PATCH 2/7] arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS
 mode 6 setup
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 23, 2026 at 10:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dts: renesas: unused pinctrl header in
>   rzt2h-n2h-evk-ethss-mode6.dtsi
> --
>
> commit c008276176fe0ecf6f077156df37bb61688d5610
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
>
> This patch moves the shared ETHSS mode 6 Ethernet configuration out of
> rzt2h-n2h-evk-common.dtsi into a new rzt2h-n2h-evk-ethss-mode6.dtsi and
> includes it from both the RZ/T2H and RZ/N2H EVK board DTS files.
>
> > diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi=
 b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
> > new file mode 100644
> > index 0000000000000..3a66b7d95de20
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
> > @@ -0,0 +1,85 @@
> > +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +/*
> > + * Ethernet configuration of the RZ/T2H and RZ/N2H EVK boards with ETH=
SS in
> > + * mode 6 (default): GMAC0 is the CPU port of the Ethernet switch, whi=
ch
> > + * controls ETH0 and ETH1, GMAC2 controls ETH2 and GMAC1 controls ETH3=
.
> > + *
> > + * Copyright (C) 2026 Renesas Electronics Corp.
> > + */
> > +
> > +#include <dt-bindings/net/mscc-phy-vsc8531.h>
> > +#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
> > +#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
>
> [Severity: Low]
> Is the dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h include needed her=
e?
>
> This file only references pinctrl nodes by phandle and does not use any o=
f
> the RZT2H_* pinctrl macros.  The GMAC pinctrl definitions stay in
> rzt2h-n2h-evk-common.dtsi, which already includes this header.
>
Agreed I will drop it.

Cheers,
Prabhakar

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220709.16=
9970-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D2
