Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413075;
	b=NKgZFdccHf48RKQQyZ3qFMqlU4Z4NsMOCZuPheUa+oknxGQOcB+OKlnmjDgg5KYhSIjW
	 yFQsmyJ3qtO0AK3ZaMRFQuHJLJ1W02MGex3MoTl8LPZpg+XxaQTZ+m7P9XMC1K0MCz0BP
	 3FFRGhqoMhPrH4Yz0tQrYafevJI+qCP7X0rPojX4irHCT6yMejXxed1ln/TUsV17Fa7CY
	 gqS88bxR25bm35LUSxV9lS9JR7mjZzHgofq26w389WcmKZgaFQdgEZ4CR8DVtS4go9G07
	 Avu3YXQ0HhvsfKZRJEKozc/Ui2qlNdLtMtuW1KQO0qQ8qgQjVgpGXKGN1/qbICZKu7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413075;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wwugglCbCVvvmfVfwYkE4TDY0uhZPClXSgf144f8Xu0=;
	b=xVlC2MuazV0mRgoVVXBibHvAiCImazdLg5u6jFaHaGXb7o7PGMTxSneAI0z3AHh6hcVh
	 HP85t2njRRPuE12zm65XDFPf2xcmRdbatuDTT87PHimdRKfsPEFJnwSiKS9j/lthR0PPY
	 ZpZBdOmcjKrsps2FKzQsdUtYC9R8qZv7jipzqWvuZ0reYtpZ0GAf6mfSCc2qp9UnYezqo
	 iDn+TkFwshW6Rwm0xAKhcicEY5XZHExxOjyGr+2/ChWT8okUZ2+fajOZkcBNEV9QeY6ef
	 S0cPbeJbPkIy0vlNFdo8lUJllvEuydbBFij42dVwHI4DOvNmQQdVBwNnJh534zPGJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRhX3FFL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AE1606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRhX3FFL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7541F01570
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413074;
	bh=wwugglCbCVvvmfVfwYkE4TDY0uhZPClXSgf144f8Xu0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YRhX3FFLJqkmEPKpIwgqZjqejrIKLrmrbcuLDK8RZC73GD5hQSz9bb6SB9U7LVCDE
	 UimFxROjRn7QaL0hxut2LB96vRj4tia/jxhLi+3QTADIYxjGa8RmaVXNbwnP50EUeY
	 cPJ5D/Yyz0XjOMar/k5Gl8ulTvxnRzAVzVsVTZMwKwkLFAInWiHVZNa8Y6sPrkqCMt
	 rTHAdjrZvFXHF+ApKC3K3GUq/jqH2JEJJH2WtVI9SgrV0PSseEoPQTx5EjTkzHI3d+
	 OU+oX4rwbraji6JSxNaGxjZBwmmNmOH/HisIMbNXmIEGdJGAszZrsp6aSuwzj43fCc
	 BgRECO5BB119g==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso17078391fa.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:24:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhfB5f09f3w+3M3VNmKQkAE3/PhpqguTEXTvGLuJJkJ7UHsPZdgefKT9AxbPvJDfFHcFUmLSaqMgbb@vger.kernel.org
X-Gm-Message-State: AB4q+uHO+HOpt5yLlSn+wC1C0pqya94iVSMTJlCWAxHljPbeHx3URL2a
	0y+jEPJ9De93vymCjyAfqaaQmT2W1HFkpLVYPO/CL/b+JeHmiK+pkUH7A/S6lbzlDLmPiB0RXwT
	WHpqdqcr0xocFb+41pHv8oeQ0COmNTsE=
X-Received: by 2002:a05:651c:893:b0:3ac:e24f:aa11 with SMTP id
 38308e7fff4ca-3ba076ead15mr5180021fa.7.1797413073292; Wed, 16 Dec 2026
 01:24:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com>
In-Reply-To: <20261215224738.191955-4-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:24:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
X-Gm-Features: Aa3M54pdXjQX-BY6Ld89q98B31njCcgv651-70HuYosqd-0OSeuXPrSHiuJ7VoY
Message-ID: <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:47=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> =
wrote:

> BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.
>
> Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only, stock
> layout). The base MAC address in the CFE NVRAM is described as an NVMEM
> cell for the Ethernet controller, which will be added together with its
> binding.
>
> CFE loads and starts the PMC firmware at 0x4000000, so this memory is
> reserved.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Looks good!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Have you looked into extending my patches for the MFD PMC/PMB
controller to also cover the BCM6755? No hurries but it might be the
next natural step.

Yours,
Linus Walleij
