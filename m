Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178047;
	b=bX4557fZpNj0JioAzx7Y+egqdHv5UizQh7H6mqHewA4DkDkMPr4TL/64svtUjixTTCKx
	 RttO6fqV4vvWk7Z4fY4347twQoowQfQFv06nO1L+i2V0NmtiDENumLzFNTESWICQtYcV7
	 l4TOJbIkoDrobb8S/ONDHODHTM4raIa5GotiU+ugUYr4Ba18MzYpiAp8IJW860qK7aktf
	 zTmIxe4O8nIPEFxSOMCAMECqrvUlvFfjfFFO9Mug+CxZn/6FZi4ZR97G4yCVLLH1+I85K
	 AF/SlZlhR1x7KfW8xmjMRkcZsMU9FeNZt/qq3R/AJ3HBzvMB8BwZQIkOmX9drAWKdrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178047;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ch/PqS16iEWkCk3/Luf2BdzHv1QdhVe095vN7zdeW14=;
	b=eIL6A9+K0mu4i/blOM6LsFVKSeMSE9Zq5115qcGeMvxqxYjspeQt+kXovZc3ghP9uMc6
	 /OsGKH/jhK18I6m5qQWmxWVhpI5n0EuEnH0SE8FpMc+JahBIUTEeHspCn28Ia+D1Rmuzb
	 q39bTGS3OdXOv46UYU6jRgv5rmDcvW7315+UI/0KCdGT33WpR+7mfb4CAdyloJqX8HWTd
	 s67UFISg0ycuH+wD62c08RIARLDkz3dOEBSCj5xFT5a0jaAoJpWRDuRAKwVtGDKLRp8U0
	 p+UBymSd/kmbKJKZQT23JPulOTBOI30pWPQNMaHJi1l1pBAA/16/nny+f+jgwaDaRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOF2+Gaq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E45606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 05:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOF2+Gaq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07F21F000D9;
	Fri, 25 Dec 2026 05:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798178046;
	bh=Ch/PqS16iEWkCk3/Luf2BdzHv1QdhVe095vN7zdeW14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eOF2+GaqiZ1TKZ9YLLMHQ37EbMUByfBjZmaysPH36gvEAgx0PPQ6tSABTwQra0rQy
	 yYb5k24OhOYCXjy2RR0YWRpTQl9/GJcGjy60Ui6iN9w9OagFY8aztppYOzfzk+p9mm
	 Kbk1A2duTswdjU2JqZ0If+plXdQbb7F7hELaw1kEwRR3ucygQ36J9y5H76Ehayiwkf
	 m1GquEiaBKfw8191c3gHOqWFj7YywU7+zV9nsxPIhmq5pNLKGOdhAOzN2C2ycRUpVF
	 CsW1qd3oOP+PK+k8P3/WKpn5zet16lO06HaHI6ModSOHbvtnGdbf8+FUEAqMfbwJ0W
	 h7YJtG0AmJaMg==
Message-ID: <sashiko-outbox-287936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] spi: dw-g2: Add support for SPI-NAND devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225045916.410247-5-prakriti@synopsys.com>
References: <20261225045916.410247-1-prakriti@synopsys.com>
 <20261225045916.410247-5-prakriti@synopsys.com>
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
Date: Fri, 25 Dec 2026 05:54:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] spi: dw-g2: sniffed spi-nand delay ignores cs_inactive and
  other mem paths
- [Medium] spi: dw-g2: usleep_range() in dw_spi_g2_reg_op() slows
  SPI-NAND I/O
--

commit b5e6861cdc914da5469bd850e767bf15bd98c221
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for SPI-NAND devices

This commit adds SPI-NAND support to the DesignWare G2 SPI driver by
validating 1S-xD-xD DTR and multi-wire enhanced reads in supports_op(),
advertising DTR capability, capping enhanced reads at the RX FIFO depth, and
inserting a CS deselect delay before SPI-NAND register operations.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> index 68b8276564659..f37f74159cc89 100644
> --- a/drivers/spi/spi-dw-g2-core.c
> +++ b/drivers/spi/spi-dw-g2-core.c
> @@ -212,6 +212,8 @@ static int dw_spi_g2_setup(struct spi_device *spi)
>  	 * block and only use transfer_one(), which programs it per transfer.
>  	 */
>  	if (native) {
> +		dws->is_nand[dws->cs] =3D spi->dev.of_node &&
> +			of_device_is_compatible(spi->dev.of_node, "spi-nand");
>  		dws->rx_sample_dly[dws->cs] =3D dw_spi_g2_rx_sample_dly(dws, spi);
>  		dw_spi_g2_update_rx_sample_dly(dws, dws->cs,
>  					       dws->rx_sample_dly[dws->cs]);

[Severity: Medium]
Should the controller driver sniff the child DT compatible string instead of
using spi->cs_inactive?

of_register_spi_device() already parses spi-cs-inactive-delay-ns into
spi->cs_inactive.  Checking of_device_is_compatible(..., "spi-nand") ignores
spi->cs_inactive and evaluates to false when CONFIG_OF is disabled or for
non-OF SPI devices.

Placing the delay only in dw_spi_g2_reg_op() also misses dw_spi_g2_cmd_only=
(),
dw_spi_g2_indirect_read(), and dw_spi_g2_indirect_write(), so back-to-back
ops like write-enable then block-erase or chunked cache reads get no CS high
time.  Honoring spi->cs_inactive across all native-CS paths would cover the=
m.

[ ... ]

> @@ -787,6 +818,15 @@ static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, c=
onst struct spi_mem_op *op)
>  	for (i =3D 0; i < len; i++)
>  		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DR0, buf[i]);
> =20
> +	/*
> +	 * The command shifts out as soon as CS is asserted, so any extra
> +	 * deselect time has to come before it. Back-to-back register ops
> +	 * otherwise leave too little CS high time for SPI-NAND ID and
> +	 * feature commands on W25N01JW.
> +	 */
> +	if (dws->is_nand[dws->cs])
> +		usleep_range(10, 20);
> +
>  	dw_spi_g2_cs_assert(dws, dws->cs);

[Severity: Medium]
Does calling usleep_range(10, 20) here regress SPI-NAND throughput and
status-polling latency?

Every SPI-NAND status poll via spi_mem_poll_status() runs through
dw_spi_g2_reg_op(), where read polling targets a 5-6 us cadence
(SPINAND_READ_POLL_DELAY_US).  Sleeping 10-20+ us per poll inflates read
polling latency 3-5x.

Because dw_spi_g2_supports_mem_ops() restricts writes to 1-1-1 and
dw_spi_g2_adjust_mem_op_size() clamps them to the FIFO depth, page writes
without dirmap also hit this sleep 9-17 times per page via
spinand_write_to_cache_op().

SPI-NAND CS deselect time is tens of nanoseconds, so ndelay()/udelay() or
spi_delay_exec(&spi->cs_inactive, NULL) would avoid the hrtimer sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225045916.4102=
47-1-prakriti@synopsys.com?part=3D4
