Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335517;
	b=Q86M08wN6wx3x7wM4yiPoaQO0HHfuJAn1CJav2JWFp/x8b1457MIc9ZmKTB3/LVIfVvN
	 /QEaEj1B8uA5WdSML/xDYIvvBZ14F+HBZbMgMTLt2F6CmVzN4POBaptmQfwImAfMi5EFm
	 hTRyppB8T9GzTkJ+B0VVkN48nTMSbW6WP0Vy8hP9zH3LY+6OVxnRLhwlH7/irwwrZ+cU5
	 dEanplKCC64/2yiWZ8t5PAYVNLmzmwKj0CsbtEKt3oqQ0AM4o22Vyn+oiIJFHJ2ZC6mh3
	 daY8FrJUK48qyDps1UMM8u8HIZIYSI3If3Y1MZdvwk4vXgA9cNCcTND2C5dYZzWMrrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335517;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fG84wS4rrNAhI6dltlBaFVdsQx7HALiqq7oTKYMZgfA=;
	b=5Y7jNShf5HNjYe7tj/9f3lFzDrvopy1GPX/M36dBZVGiqwbMjPtG4ry2aP5qxpdCJ0Qa
	 RyVeAupxd8qnJkzh8sROeB/KSoHgx/HqxBOPbEqCVKj/uFomVid3JKvDtogFpvxaqa5Qu
	 R5qtJn+TMJxLrAw+J4cShT9iPjoRW8hVGaU1pokKgaFOhz44UiweMshzj3ogAuDQ9HF8c
	 vW7ZaSDXdBWLGBx/Ih9LCXsBDTCEk/ITvbCBWZOTU+uKy1ebl1sj6Ej4aTzsLHHP4amjx
	 /8oAPUl92sHMQM+zHaZPx9Q7MdZXxQa3RFlvyBnqMyEu8cTTKD3+irExSE4kkmKgX5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+3lNdZp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE04D606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+3lNdZp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99371F01564
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335516;
	bh=fG84wS4rrNAhI6dltlBaFVdsQx7HALiqq7oTKYMZgfA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=b+3lNdZpgs8wR09N5EOnpATpf0EK4dfdVXsOUhQIa0vRo3mF7N0F4wEhFLb2paDDg
	 4oZGWXz878c/JGjH3qzQoIjmc6faBF+6KfH06TOt2RWBYncpwfepSLkL7DpGQSD4Oe
	 47zSNW+/IBstFwpYK8I+vPclNOzozzqCYQ+7eVw+rBZksRonxIn0Ktgfc+hlF3NYL0
	 vTGEV9ehcUkz5gd1T2u0F3ekzgbyLBDEcad5mN4IEVdvVHl08H6v3zAO9QJHV9Nsn7
	 9bw+TSq58TP9Rj8Ik+ISk0TL/MvpzN4IMRJiTXrYLaNBl34AgeXIAQjBixrpDE2+MZ
	 wsb9Kz9jwKafw==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so401691e87.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:51:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF696t9CUNYOUWrFdy4YSIZXEPddycyn3i9o+Y1eP9Cu7/wxm/tdyXoLFzmo16YPMcdIJGbvfCjq/oH@vger.kernel.org
X-Gm-Message-State: AB4q+uEkcLVxVBy0nlbhNNU2T6y81qiI6Ccty+W3/kk2hOTtQmhz40Dw
	znisUCOQiY84w6iZkDi44wjEdCCgaNeAJyoTSxrMDF2uGfBua2HtJRQZrd2YEU4ihL8OQu0QyB9
	lyXdkiiJVc6pPVk/kJ2NlU3vV+ojbey4=
X-Received: by 2002:a05:6512:3d94:b0:5be:5222:5611 with SMTP id
 2adb3069b0e04-5c5189659bfmr2510018e87.39.1797335515273; Tue, 15 Dec 2026
 03:51:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com> <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 15 Dec 2026 19:51:43 +0800
X-Gmail-Original-Message-ID: <CAGb2v67tA2BOD6JaUXXHLFq9ENYKuVGbsSaa45ox5RKEhCsp8w@mail.gmail.com>
X-Gm-Features: Aa3M54psUsmJWBVsI66DLz0Ddcxhaz3iLPui1IXIlQ0z_uIyjDpC6F7sqs7zNjc
Message-ID: <CAGb2v67tA2BOD6JaUXXHLFq9ENYKuVGbsSaa45ox5RKEhCsp8w@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Freimut Diener <f.diener@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 7:47=E2=80=AFPM Heiko St=C3=BCbner <heiko@sntech.de=
> wrote:
>
> Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chen-Yu Tsai:
> > On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengut=
ronix.de> wrote:
> > >
> > > Remove the DMA properties inherited from the SoC device tree
> > > to avoid unnecessary DMA setup for the designated serial console.
> > >
> > > UART2 is routed to the debug UART pins on the GPIO header of
> > > these boards and selected as the serial console via the
> > > stdout-path property in the chosen node.
> > >
> > > The 8250 driver deliberately disables DMA for kernel console
> > > ports, resulting in the following warning during boot on the
> > > ROCK 5T:
> > >
> > >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
> >
> > You are pushing the operating system's decision into the device tree.
> > Doesn't seem right.
>
> Yeah, the description is about a kernel-issue that is not hardware
> related.
>
> Also it seems nobody has reported that UART/DMA/flow-control issue  [0]
> for the RK3588, so it seems they also fixed that nowadays?

There's also a crazy ton of 8250 patches on the list. I'm sure if it
hasn't been fixed yet, it will be.

> Heiko
>
> [0] https://lore.kernel.org/linux-arm-kernel/CAMdYzYpXtMocCtCpZLU_xuWmOp2=
Ja_v0Aj0e6YFNRA-yV7u14g@mail.gmail.com/
>
>
