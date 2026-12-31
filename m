Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683948;
	b=4S9M8UW5ciUcbqWRuughmtbzStnwpguhaVeKTUIHUb9hSUoHp130y9WiluNN9SBY69uH
	 tEbjsv7h6i4PMWlySZ+86yhHtB+wrZDOA1JoRaj0Zk+rXOBjWOYPzAitYOpOlehFJUvLc
	 CuaRWwRV5FqvcfsH6nTfqkdDHBdsSdp55deF1ectGgCQ7nRLxXy9orwud6iTj288tBeIC
	 /icftyYWlRrvnWgMUdeCt4LGBOaTds/mOMC2w4NOt59/A34uELduk0GaZj8BGm+h4y2/O
	 fPbVCvnb1yZKm+WYpwDB4IsYfuQ0kYyH/bX8ri6LkocG0SH7Rdd2fUPwhnJaFK5rQEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oscJhRZmb+1BDgJHc1s8up9Cra5oqyqKvRmCCtnvty0=;
	b=o+f2SXJUVe64H8NWNgczAq1B+LROI9/Mh0pQG3ViSu7maoISgyL3sNvBdXXTMTvedIq6
	 omIXtx4LbSgPREukAcfT3hnuqCE/YV5r6f+6tILCsEy/VNTYzsMRWC5oBFoXaUU+pjUsk
	 RtAHnztvyXb0azrL94iTw/6cUYnj7nFYjCSl3rNPcbnvAGiqtBEBG8sYvl+oIKOM2o2sV
	 bSJDoc/f3Dv+Hfgq8mKztU7X03nc1v3NsESrtMMphraYaMFLpW7HXzAhTXgAtIn+lYo50
	 GCnn5Ru3NW+YG1V6IEZMsCLkir48RvnrWgIQ8+BkL6AWIBgsAN/eWm42jecpCOlgnQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNM4HC5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F90606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNM4HC5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314671F000DB;
	Thu, 31 Dec 2026 02:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683948;
	bh=oscJhRZmb+1BDgJHc1s8up9Cra5oqyqKvRmCCtnvty0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UNM4HC5ZQg3/vbXN4NMrgIEBo8IGZy1+D7ji+z37qUM/Rd4EJF9+ykpdjI/XNeE5v
	 Z5+y4tXtz6K84mKZ8KCdRrUQSVFhqB+mkvbhk40FfGqPZfPCMkm3MgRzdPHrPl9V+U
	 wdHaUXHvd7ffnozLtNZbIoXykpT/58nQOUyLRZi/54IHAs8PN+OLtxUn1WPhm55Rxt
	 X6LCWCwRqHevAg7a5DGx24ZXFxlC+qy8V9KraZ7Ss0wygugZ5rFL4i2VemR5hm4FQd
	 ZzeamGpwCB4d7FubYcuPmyHfKDmuNywxZ6+9H2noXuDyFLv6W83sA3ygccLVNL0tQO
	 M8ktIGuUIOjWg==
Message-ID: <sashiko-outbox-293494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] spmi: Add a GPIO bus controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231021325.365078-3-trijalsaha2012@gmail.com>
References: <20261231021325.365078-1-trijalsaha2012@gmail.com>
 <20261231021325.365078-3-trijalsaha2012@gmail.com>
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
Date: Thu, 31 Dec 2026 02:25:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] spmi: spmi_gpio_recv_frame() samples SDATA immediately on
  rising SCLK edge
- [Medium] spmi: missing SDATA low delay before SSC rising edge in
  spmi_gpio_ssc()
- [Medium] spmi: spmi_gpio_arbitrate() releases SDATA to input before
  delay
- [Low] spmi: bitbanging continues after GPIO error in spmi-gpio
  transfers
--

commit cb8edc7c4d735660132799e55328c2083c850db3
Author: Trijal Saha <trijalsaha2012@gmail.com>

spmi: Add a GPIO bus controller

This patch adds a GPIO-based bitbanging SPMI bus controller driver
supporting short, extended, and extended long register reads and writes.

> diff --git a/drivers/spmi/spmi-gpio.c b/drivers/spmi/spmi-gpio.c
> new file mode 100644
> index 0000000000000..e720bb051efda
> --- /dev/null
> +++ b/drivers/spmi/spmi-gpio.c
> @@ -0,0 +1,368 @@

[ ... ]

> +/* Returns false if the parity is wrong */
> +static bool spmi_gpio_recv_frame(struct spmi_gpio *bus, u8 *payload)
> +{
> +	u32 num_bits =3D SPMI_GPIO_DATA_BITS + 1;
> +	u32 data =3D 0;
> +	bool parity;
> +
> +	spmi_gpio_clk(bus, 0);
> +	while (num_bits--) {
> +		spmi_gpio_clk(bus, 1);
> +		data <<=3D 1;
> +		data |=3D spmi_gpio_sample(bus);
> +		spmi_gpio_delay();
> +		spmi_gpio_clk(bus, 0);
> +		spmi_gpio_delay();
> +	}

[Severity: Medium]
Should spmi_gpio_recv_frame() sample SDATA after spmi_gpio_delay() and
spmi_gpio_clk(bus, 0) instead of right after raising SCLK?

In SPMI, the slave drives each bit on the rising edge of SCLK and the
receiver samples on the falling edge after a half-clock setup period, as
spmi_gpio_recv_ack() does.  Sampling immediately after raising SCLK leaves
no setup time and risks reading the previous bit or a mid-transition level,
causing spurious -EIO parity errors or silent read data corruption.

[ ... ]

> +	spmi_gpio_clk(bus, 1);
> +	spmi_gpio_data(bus, 1);
> +	spmi_gpio_delay();
> +	spmi_gpio_clk(bus, 0);
> +	spmi_gpio_delay();
> +
> +	/* Release SDATA for the priority level. */
> +	spmi_gpio_clk(bus, 1);
> +	spmi_gpio_data(bus, 0);
> +	spmi_gpio_check(bus, gpiod_direction_input(bus->sdata));
> +	spmi_gpio_delay();
> +	spmi_gpio_clk(bus, 0);
> +	spmi_gpio_delay();

[Severity: Medium]
Does releasing SDATA to input before spmi_gpio_delay() leave the bus holder
undischarged?

SDATA was just driven high on the previous clock, so switching it to input
immediately after spmi_gpio_data(bus, 0) can tri-state the pin before the
line discharges below V_IL.  The bus holder can then snap SDATA back high
during the priority clocks and corrupt arbitration.  Putting
spmi_gpio_delay() before gpiod_direction_input(), or calling
spmi_gpio_bus_park(), would keep SDATA driven low for the half-clock phase
first.

[ ... ]

> +	spmi_gpio_clk(bus, 1);
> +	spmi_gpio_check(bus, gpiod_direction_output(bus->sdata, 1));
> +	spmi_gpio_delay();
> +	spmi_gpio_clk(bus, 0);
> +	spmi_gpio_delay();
> +
> +	spmi_gpio_data(bus, 0);
> +}

[Severity: Medium]
Is a spmi_gpio_delay() needed after lowering SDATA here before the sequence
start condition?

spmi_gpio_start() calls spmi_gpio_ssc() immediately after
spmi_gpio_arbitrate(), and spmi_gpio_ssc() drives SDATA high again with no
intervening delay.  On fast MMIO GPIOs this leaves only a brief low glitch
on SDATA that bus capacitance or a slave glitch filter can swallow, causing
the slave to miss the SSC rising edge and fail the transfer.

[ ... ]

> +	/* Go on after an error from here on, so that both lines are released */
> +	bus->error =3D 0;
> +	spmi_gpio_bus_claim(bus);
> +	if (bus->error) {
> +		spmi_gpio_bus_release(bus);
> +		return bus->error;
> +	}
> +
> +	spmi_gpio_arbitrate(bus);
> +	spmi_gpio_ssc(bus);
> +	spmi_gpio_send_cmd_frame(bus, sid, cmd);

[Severity: Low]
Could transfers bail out to spmi_gpio_bus_release() once bus->error is set
rather than continuing to bitbang the rest of the frame?

After spmi_gpio_bus_claim(), bus->error is not checked again until the end
of spmi_gpio_write_cmd() or spmi_gpio_read_cmd().  A mid-transfer GPIO
failure on a 16-byte extended write still runs hundreds of failing GPIO
calls and over 3 ms of udelay() while holding bus->lock, which can amplify
timeouts on sleeping GPIO expanders.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231021325.3650=
78-1-trijalsaha2012@gmail.com?part=3D2
