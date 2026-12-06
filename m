Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590986;
	b=0lDfgEHrgnPqp7r/6U16Kj/85VONIDPE/suuc4FN9b6ujatIUi3o3b0onRXG53YvunII
	 C0PYBvI7QVwbNl66kGnwp8NAifuY9AxfDSHwNqw215t591QPWA4kpiCWQ30mdiA5URGZm
	 hLIQd6S556uyMZEF+A7Nt5wSRqNqlpqC3jhEiCIp/iPIpUN/SilawhnKfjvLjdycDwZgw
	 s+9fQ3/gUW8gGuecwCrsSGDdiV65+aNnKB/1tB9yjtqJcnhmsuwlUCNpNG6wXV7qv8e/p
	 cXIwypK7TOkn0UUXsRo571bcur+5EfAxisXgswcSgLsRmliDe601S9QwqXXwAaPeDnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590986;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QMkd2Btx4ue+A2cNPgAtBxDSxsKrI5IxxfdWSw+fpAM=;
	b=mJOqvhca7mXmgK+EG8Xbj7aOKnnfCnoibw4bo3ogTWNlJY6FWa7QnGtHGP5XtHywz+eV
	 D/sGMbW+02NA/0kwbGCSSDlJikaGGb3SccF/jHqVd8vS67wPCV/k0JorWonetCY5AJb4w
	 sWiQI4OqAy2rmVawgm394EsuoreFzIah89ftJccEGW1zi/YnT3PPeR+yLH756ssPFTrTu
	 VzqmkpzLSnB9ojWR39IOGeyuzg2w2VpOlfUtgmJANZP3UVXZ4HelK+9opRkSLZ0mrlMiy
	 LdlqHza/q0teRv6eiFrgfl1LAox2PsyS70RInVW/JbpcNdiGSvqbObR/hDBBvUAL/ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS2BMr3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58537606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 21:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS2BMr3n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDC511F00A1E
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 21:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796590985;
	bh=QMkd2Btx4ue+A2cNPgAtBxDSxsKrI5IxxfdWSw+fpAM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fS2BMr3n+42Ky/Gr/soUH9AEhBR2Qc7C3LBMsmffcnJ+g0xnRMgpK+SnWLw4yIqLO
	 Ftz6NLgZWPdYh/S+7w/sVjvuresUgMi/IrNMveJKy4OOhA4B7NHc/O4yNlW89sJ7yh
	 bH5S7cAU5O0pDGDD/fEGnK0sQjFNdSvKdg82Uhuf26+7Fqnq/c+Ux6pd+x1SsWeqUN
	 2ir7iGL6XKtytbldS4kxLe+CAdecTFMvnDFunN9o93Z0MwjFVO2FpkRV0paCjb94VK
	 1Q5ocT9htsPm7ETSXIn5XO22/SniHtM9bl0xAwQ/DYEzmCRO2X6DXbiW1w4ARwiL2+
	 BakuHhXekofvg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso2748664e87.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 13:03:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFV8ogHcLWYZQULWmA6X0RGaODjvW1ygD54vnygzN0+53yDQJwOgvAbadY2uOkrckHm+44kOnAft10@vger.kernel.org
X-Gm-Message-State: AB4q+uGvpdkU4CROeelIhBBCASqnMAss584vGfim/CLjwQG17LUpI3Yd
	/Uw10HnmluEf6geDnysuU5zKqjUPP8nb1JyOuNvywmsQ8t21gmZR0JOsJVTlIxWMuH545hKRPa/
	AU6nuzniHVHkiu3CrZJza9Wmi9rLoGcU=
X-Received: by 2002:a05:6512:3e1c:b0:5c3:5bd9:4b70 with SMTP id
 2adb3069b0e04-5c3861a0274mr2008002e87.62.1796590984553; Sun, 06 Dec 2026
 13:03:04 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:02:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLmh_8hYnM+3xvJ4_4ee-Ga8SkuT9S7OYb5tHvEE_R2fkw@mail.gmail.com>
X-Gm-Features: Aa3M54r-PENbrp4vfo-VmUiM4UJbZETRNLviTDwEy4MYcVCi-px_5utThD4MJes
Message-ID: <CAD++jLmh_8hYnM+3xvJ4_4ee-Ga8SkuT9S7OYb5tHvEE_R2fkw@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Looks reasonable to me!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
