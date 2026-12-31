Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719701;
	b=t0/coOLO4aEE0HBQ9aEsWssoRJA9Lvda2iMNekoUKhbEZjdseqt+vLY5GsbriFEXh48k
	 pDvlTViVKdNiux16c5BcMWd6U0HROCTXKpsLBAFsQjwSBs2x2J8ANJemiSJQQXizaUS8s
	 X5RnTZ9v3Gwm4SGU4lzTM7mVCguwcPn+bt51Us2dzfzt40AZt6foQ+mYmP8LmR9dQgp/5
	 Q8yNaoqfZfegL4+IXfx9TgiMxK23P/o5KwgXE3tcFsqkDlS9cGIFiTnyU8ivK1lJ78Kd+
	 sdd87Iq9x4qWP3yVJGFbooH0ynDwmA5aOW9m+ps4z8V1cDcTEwaf08++shBWnz8iqSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uFNu6S/xLnqpKftDHAP72uqVgK00cORRx2NHkQ8GbbI=;
	b=SKMGleYCf+zsDI/j/KwGLQA/qHZRc6Ar/WgFwJg8F2xPnLzh8Y5xihJ1JW7Fgm51JLBz
	 O2fsC1bXqtM0T8fod/3FSzPsxSzALgUp1TEIYFZAYsQ4JWmrftm/rjSnubzSHHSLPKFMW
	 xPLi3w/1vyw/ZdgehVqmnOqOTQssV5Im0En1inB/s6hi5IB0dcbZgx6Wi1l6GJEwtRrM6
	 fFmJyRuytP+CTs+fPyJjL6zouXqnuBN58gmgQWdxYaznYnz/Lj8GL8JdkmfjFL/u37Gac
	 X5R41J1zeGSIh+E+a1O4yiJC/2Iya0sUIppxC77LfUJy8xIC8CLaAtenJEm0N/2BjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCVzSEEi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB42606A31F;
	Thu, 31 Dec 2026 12:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCVzSEEi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C671F000DB;
	Thu, 31 Dec 2026 12:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798719701;
	bh=uFNu6S/xLnqpKftDHAP72uqVgK00cORRx2NHkQ8GbbI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UCVzSEEiomHWTocAHU3q5c1+gJ1DUQsTY6iNCtqGsMxUVJO0Q/Y4MjXYLfEeCHlh/
	 Ydf4Q9KIwqoX6GeavlSjFmj9oaP+/pusp8ejg6B+VGtEbhDCt22ilSO3864Rl77yac
	 E0sn+kQVygXeuB6gjCxXRyy63xmZi9WtraDgveKHE39aNrQlgYBwhIrU+sh6pz0xzL
	 ttZ7pxNHQrymciESBI6kvGL8589J9LWb+qdqLSnj2vAFeFKAXeDSaGBwMYnUHIp+PD
	 I1gSIAJlMps0A9oXvLU7ojB8A2VV7rOlVpggL6wPw89taOfpuxumXh+MDDPqEV2MEf
	 qVcsJcQ9g/w2A==
Message-ID: <sashiko-outbox-293918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] spmi: Add a GPIO bus controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luka Gejak" <luka.gejak@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231120937.36072-4-luka.gejak@linux.dev>
References: <20261231120937.36072-1-luka.gejak@linux.dev>
 <20261231120937.36072-4-luka.gejak@linux.dev>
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
Date: Thu, 31 Dec 2026 12:21:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] spmi: reversed 16-bit address byte order in spmi_gpio_start()
- [Medium] spmi: SDATA released before SCLK falling edge in
  spmi_gpio_bus_park()
--

commit ee5ceecd1b0d3abdb6e008b0cb85781cc8392f02
Author: Trijal Saha <trijalsaha2012@gmail.com>

spmi: Add a GPIO bus controller

This commit adds a GPIO-based bitbanging SPMI bus controller supporting
short, extended, and extended long register reads and writes.

> diff --git a/drivers/spmi/spmi-gpio.c b/drivers/spmi/spmi-gpio.c
> new file mode 100644
> index 0000000000000..44ce79a662d50
> --- /dev/null
> +++ b/drivers/spmi/spmi-gpio.c
> @@ -0,0 +1,364 @@

[ ... ]

> +static void spmi_gpio_bus_park(struct spmi_gpio *bus)
> +{
> +	spmi_gpio_clk(bus, 1);
> +	spmi_gpio_data(bus, 0);
> +	spmi_gpio_delay(bus);
> +	if (!bus->error)
> +		bus->error =3D gpiod_direction_input(bus->sdata);
> +	spmi_gpio_clk(bus, 0);
> +	spmi_gpio_delay(bus);
> +}

[Severity: Medium]
Does spmi_gpio_bus_park() release SDATA too early?

Per the MIPI SPMI bus park cycle specification, the transmitter must hold
SDATA driven low across the falling edge of SCLK and release it on or after
that edge.  Releasing SDATA while SCLK is still high leaves it floating
across the falling edge, risking intermittent bus-park or transfer failures.

Moving gpiod_direction_input(bus->sdata) after spmi_gpio_clk(bus, 0) and
before spmi_gpio_delay(bus) keeps SDATA driven low across the falling edge
while still releasing it a full clock phase before the slave drives the bus.

[ ... ]

> +static int spmi_gpio_start(struct spmi_gpio *bus, u8 opcode, u8 sid, u16=
 addr,
> +			   size_t len)
> +{

[ ... ]

> +	if (opcode =3D=3D SPMI_CMD_EXT_READL || opcode =3D=3D SPMI_CMD_EXT_WRIT=
EL)
> +		spmi_gpio_send_frame(bus, addr >> 8, SPMI_GPIO_DATA_BITS);
> +	if (opcode !=3D SPMI_CMD_READ && opcode !=3D SPMI_CMD_WRITE)
> +		spmi_gpio_send_frame(bus, addr & 0xff, SPMI_GPIO_DATA_BITS);

[Severity: High]
Is the 16-bit address byte order reversed here for extended long commands?

In MIPI SPMI, Extended Register Read Long (SPMI_CMD_EXT_READL) and Extended
Register Write Long (SPMI_CMD_EXT_WRITEL) send the least-significant address
byte (addr & 0xff) first, followed by the upper byte (addr >> 8).  Sending
addr >> 8 first accesses the byte-swapped register on the slave.

Swapping the two checks so addr & 0xff is sent before addr >> 8 restores
the expected wire order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231120937.3607=
2-2-luka.gejak@linux.dev?part=3D3
