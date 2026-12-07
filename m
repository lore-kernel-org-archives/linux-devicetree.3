Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635727;
	b=Z0wCQqKXLIFngKOE7YUaDbd80WB9YahJvgsPztM71XCQP/8zaaTm+wnU7h6GXGoB0hyP
	 2TTvX30ebQ1LXM0wMOCsdKITKUbHB6DGHl3196hMMMUUOI1Ny22hBABIXeo0gn5iAbqtT
	 /O+85C8Dimb2Bdk0tDJKL+9xcQxAK385a38ZUWp157ERRQxuQaNJXQeGRup/hLb05h/Yr
	 2FzHBgptxNwJw7Niqx4kV96/v0Uef57GSch4v9viPp6VxXbW5g0qVhTZQy5XL4ExRciY2
	 A/4woneKFXKs3mES8brUxlaQ7QmgOpqpO910nXcHMA3cF6F8ao61wxEgOwWeNxPxcZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=F5aAP9jgVb7a6boKN9lH5hFpWzCJXG7SYIOoDBh5rt4=;
	b=eqdmiKH0BDS1dcn/k5hb2VsmLTRSRHutFvtBQOPngSG2eFj+Vq8Wc7evJmZEfwvQR2BO
	 R+1gx2ibgQbm5jqmOkl2i360vJRQPY1seibb7hgh0A+yAp3ptyG6ZOXjedWLT2Ro0GGhP
	 zaZRwwslRqE2jWUrVJd7MbqiJViGFDSUggYEWYoyaLrvQZaE98lStgYhKBYsKC6VLKWGJ
	 MNjhpFikbF7qgJCMzz8IC3dJObqSnREWB89XVNBQMJHARuXbNhLGamWOm2h9eiDYDHzQs
	 tDuSgfc0pDA3V5QJIzyrnxMes8gXOSHZzMhkAQlgWW+peelJkKCeIk6JoOlzQfC+qMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2OJHZo9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F026C606A699
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2OJHZo9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 614251F00A17;
	Mon,  7 Dec 2026 09:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635726;
	bh=F5aAP9jgVb7a6boKN9lH5hFpWzCJXG7SYIOoDBh5rt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a2OJHZo9hJmBq7YnikqTbVUwgCoFz/KJ1mbFwB5GIqiNOqykaAkp6fUYaACt8WjbV
	 tRFyX0bImgMBQ/j/FoLeGMkll1F39tG7wiLgGFjrFOS0GYeSCo/KeMMrvf5EMGz8/m
	 PrAXRij6+GE7BlXjPL07qlCqWDbsvhTqiUKIV4eV5V/WsNLKPbfwN0ejCvv366D5Lw
	 PBlWshLO3Db8ACmqWTfnbO0qeDNjjcv4ynWoMVlgzjb1enklhU5xvm8mX85fQ9suCK
	 vZM/RMf3obwkTw6BJStxZ8EBUxuTZNDqOdctsDOtxHNbU0/kFjWtbDMUdVO2ZoMjro
	 DWMiGau/KPF9w==
Message-ID: <sashiko-outbox-253695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] spi: dw-g2: Add support for indirect read and
 write for spi-mem transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207085728.190151-4-prakriti@synopsys.com>
References: <20261207085728.190151-1-prakriti@synopsys.com>
 <20261207085728.190151-4-prakriti@synopsys.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:28:46 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] spi: dw-g2: missing CPOL/CPHA in dw_spi_g2_build_ctrlr0() for
  indirect ops
- [Medium] spi: dw-g2: dw_spi_g2_indirect_write_setup() can program
  illegal BAUDR=3D1
- [Medium] spi: dw-g2: dw_spi_g2_indirect_write_setup() may program
  illegal BAUDR=3D1
--

commit ca9f9f0e7a66b94efd9886869e11f98aef153b7d
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for indirect read and write for spi-mem transfers

This commit adds FIFO indirect read and write support to the DesignWare
SPI G2 controller driver for bulk spi-mem data transfers.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> index bda13e9c5e592..12fefdfa29292 100644
> --- a/drivers/spi/spi-dw-g2-core.c
> +++ b/drivers/spi/spi-dw-g2-core.c

[ ... ]

> @@ -653,6 +747,301 @@ void dw_spi_g2_program_baudr(struct dw_spi_g2 *dws,=
 u32 freq)

[ ... ]

> +static int dw_spi_g2_indirect_read_setup(struct dw_spi_g2 *dws,
> +					 const struct spi_mem_op *op)
> +{
> +	u32 ctrlr0 =3D dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_RO,
> +					    dw_spi_g2_get_frf(op));

[ ... ]

> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);

[Severity: Medium]
Do dw_spi_g2_indirect_read_setup() and dw_spi_g2_indirect_write_setup()
drop the device's SPI_CPOL and SPI_CPHA settings?

dw_spi_g2_init() advertises SPI_CPOL | SPI_CPHA in ctlr->mode_bits, and
dw_spi_g2_supports_mem_ops() accepts non-Mode-0 devices.  Unlike
dw_spi_g2_transfer_one(), which ORs DW_SPI_G2_CTRLR0_SCPOL and
DW_SPI_G2_CTRLR0_SCPHA from spi->mode, dw_spi_g2_build_ctrlr0() only sets
DFS, TMOD, and FRF.

A flash device configured for SPI Mode 1, 2, or 3 will therefore silently
run indirect reads and writes in Mode 0, breaking communication.  Should
dw_spi_g2_build_ctrlr0() program SCPOL/SCPHA from dws->curr_spi->mode, or
should dw_spi_g2_supports_mem_ops() reject unsupported SPI modes?

[ ... ]

> +static void dw_spi_g2_indirect_write_setup(struct dw_spi_g2 *dws,
> +					   const struct spi_mem_op *op)
> +{
> +	u32 ctrlr0 =3D dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TO,
> +					    DW_SPI_G2_FRF_STANDARD);
> +	u32 spictrlr0 =3D 0;

[ ... ]

> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);
> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR1(dws->cs), 0);
> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(dws->cs), spictrlr0);
> +
> +	/* Per-op BAUDR: tuned ops use op->max_freq, others cap to safe rate */
> +	dw_spi_g2_program_baudr(dws, dw_spi_g2_op_freq(dws, op));

[Severity: Medium]
Can dw_spi_g2_indirect_write_setup() program an illegal BAUDR=3D1 here?

This path configures CTRLR0 with DW_SPI_G2_FRF_STANDARD and leaves
INST_L=3D0 and ADDR_L=3D0 in SPI_CTRLR0, where dw_spi_g2_transfer_one()
enforces a minimum divisor of 2:

drivers/spi/spi-dw-g2-core.c:dw_spi_g2_transfer_one() {
	...
	/* BAUDR=3D1 is not allowed for standard SPI without INST_L/ADDR_L */
	dw_spi_g2_writel(dws->regs, DW_SPI_G2_BAUDR(dws->cs),
			 max(dw_spi_g2_baudr(dws, xfer->speed_hz), 2U));
	...
}

Because dw_spi_g2_mmio_probe() sets dws->max_freq equal to dws->clk_rate,
any write whose op->max_freq or spi->max_speed_hz reaches dws->clk_rate
(or is unset) gets BAUDR=3D1 from dw_spi_g2_baudr(), which can cause
malformed clocking or failed bulk flash writes.

[Severity: Medium]
Does calling dw_spi_g2_program_baudr() without a >=3D 2 floor violate the
controller's BAUDR=3D1 restriction on standard-SPI page programs?

In spi_setup(), a flash device whose spi-max-frequency is omitted or
greater than or equal to ssi_clk gets spi->max_speed_hz set to
ctlr->max_speed_hz (dws->clk_rate).  Standard-SPI writes routed through
dw_spi_g2_indirect_write() (including SPI-NOR page programs in commit
"spi: dw-g2: Add support for memory-mapped XIP") then write BAUDR=3D1 with
INST_L=3D0 and ADDR_L=3D0, risking corrupted flash writes.

The same missing BAUDR >=3D 2 clamp also affects dw_spi_g2_cmd_only_setup()
and dw_spi_g2_reg_op_setup() from commit "spi: dw-g2: Add support for
Synopsys DWC SSI v2.02a controller".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085728.1901=
51-1-prakriti@synopsys.com?part=3D3
