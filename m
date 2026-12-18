Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578945;
	b=Ony7OfxgjCaNKjwKqLTiCcaa+w4kN8xNmyxKhR4CPYV+Oah9E/y8E0dsDtVl98lROE1J
	 xA1VEcUD1VYZ7VMw7MRDRyFaPmm67VOcd3P7oMMl5xDEvQrTz0ewnr5zo8i3fs2dACRqe
	 S9U3XguEhJYg3aRqZkknByuqWLqdv4An7hWdvx49pMMDrKLHda2JHw5o4TkG24eOXQAq5
	 7baD4Lusfe+n4qPDsm2ry8GSVsJwSsR9AplUVVlIkX017tfHQRpuRJmOFlxxaA8KGa7qG
	 yTlaTL/kJZyECCtiw+LTvTLAGJ23DOL++p00VqaFFsAL4F/StAkTpAuk6lMxA2KJ8LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q9598eomyyyPAn4xoOpnLlsXI/8w4oXw46Vx0ml7XaI=;
	b=0TuLqKoU3SrpBvPdPmbF2GdFry4BGKNP4BLgfYrZG6xScsQmrYL2RQvIuCP5I0zORgbU
	 g8Q1O2sD60Mr92Umxu3ObYw7ssSc6PNQpUboZfNCWbMMuINdIzNUNN7qLLQQ7gIbG8lIe
	 xT9bgovFFrAEG1kuYATU/uvnjy9KQo2ydT6oZfgUZeVtUfC5+9Fmmsp7qlJ2aQ7+P8duU
	 +vQapYq49HCe4uChZq0GSPwIRpsYT3DsruBBTfZKsCoknqZR1BWdArQwPfP8j8YaAss3q
	 5zInsDpX/TcutW4l+quASoZQiJsCofZQPxNFcKEwGMpyIGUIolEtKfV/tkKCfq4VuRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdPY3nSp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80902606A69A
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdPY3nSp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF60C1F000E8;
	Fri, 18 Dec 2026 07:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578945;
	bh=Q9598eomyyyPAn4xoOpnLlsXI/8w4oXw46Vx0ml7XaI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BdPY3nSp/W6YK3XMbQaYHEMF/PFGRe63zkba3jlsI4NqblqZdQoTh56/7zpIHZT4M
	 KOUO/BYTIVqg1dlFQvxmBCsryFxp5IGlf/PQV4p8zd7OMtSwqtRjBK8q0XlBmNH2ry
	 dR7gMhL7XgitinJySGqJ+jib1J175oO8DUFdMCP5Al/BHP7M/RHVh5eBJPka1L3gaG
	 gRiyCj/P9y4JPTICS77ZerDzeMmzxjYuir8XG9Ssltjm++XUOg4CTTE+O7hM/YS/Nb
	 u/SE7iY6iQgSeC9IWLRMwwc6VAVRXDWOSss5sa8s40mVbzXEqFDDJ3lM9I1MfvsMnl
	 L1YRQrCAiNz9A==
Message-ID: <sashiko-outbox-276905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/5] spi: dw-g2: Add support for SPI-NAND devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218071053.127477-5-prakriti@synopsys.com>
References: <20261218071053.127477-1-prakriti@synopsys.com>
 <20261218071053.127477-5-prakriti@synopsys.com>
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
Date: Fri, 18 Dec 2026 07:29:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] spi: dw-g2: sniffed spi-nand DT delay ignores cs_inactive and
  non-reg_op paths
- [Medium] spi: dw-g2: unconditional usleep_range() in reg_op() slows
  SPI-NAND I/O
- [Low] spi: dw-g2: supports_op() omits DTR cmd buswidth and nbytes
  1S-xD-xD checks
--

commit 7e95e2285ad4339955f19378491134694db21b30
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for SPI-NAND devices

This commit adds SPI-NAND support to the Synopsys DWC SSI G2 driver by
validating enhanced and 1S-xD-xD DTR read operations in supports_op(),
advertising DTR in mem_caps, capping enhanced reads to the RX FIFO depth,
and inserting a CS deselect delay before SPI-NAND register operations.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> index 65b933a2b77cc..fec19eac22e65 100644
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
Should this controller driver honor spi->cs_inactive instead of sniffing the
child DT compatible string for "spi-nand"?

The SPI core populates spi->cs_inactive from spi-cs-inactive-delay-ns in
of_register_spi_device(), which can be enforced via spi_delay_exec().
Checking of_device_is_compatible() silently skips the delay when CONFIG_OF =
is
disabled or a SPI-NAND device binds without an of_node.

The delay is also only applied in dw_spi_g2_reg_op(), leaving
dw_spi_g2_cmd_only(), dw_spi_g2_indirect_read(), and
dw_spi_g2_indirect_write() with no CS high time on back-to-back commands
such as WREN followed by BLOCK_ERASE or chunked page reads.

[ ... ]

> @@ -757,6 +788,15 @@ static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, c=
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
Won't an unconditional usleep_range(10, 20) in dw_spi_g2_reg_op() severely
slow down SPI-NAND writes and status polling?

Because dw_spi_g2_supports_mem_ops() forces writes to 1-1-1 standard SPI and
dw_spi_g2_adjust_mem_op_size() clamps them to the FIFO size,
spinand_write_to_cache_op() hits dw_spi_g2_reg_op() 9 times per 2048+64 byte
page write, arming an hrtimer and adding 90-180+ us of sleep per page.

Every spinand_wait() status poll also hits dw_spi_g2_reg_op(), inflating its
5-6 us cadence (SPINAND_READ_POLL_DELAY_US) by 3x-5x.  Typical SPI-NAND CS
high time is tens of nanoseconds, so ndelay()/udelay() or spi_delay_exec()
would avoid sleeping on every chunk and poll.

[ ... ]

> @@ -1067,19 +1094,84 @@ static int dw_spi_g2_indirect_write(struct dw_spi=
_g2 *dws,
>  static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
>  				       const struct spi_mem_op *op)
>  {

[ ... ]

> +	if (op_is_dtr) {
> +		/*
> +		 * DDR framing only exists for Dual/Quad/Octal reads; writes and
> +		 * command-only ops always use the standard frame format.
> +		 *
> +		 * The instruction could be sent in DDR too, but a flash put in
> +		 * a full-DTR protocol (e.g. 8D-8D-8D) needs every op in that
> +		 * protocol, including writes, so only accept reads that send
> +		 * the instruction in SDR and address, dummy and data in DDR
> +		 * (1S-xD-xD). One enable bit covers address and data, and a
> +		 * DDR read needs at least one wait cycle.
> +		 */
> +		if (op->data.dir !=3D SPI_MEM_DATA_IN || op->cmd.dtr)
> +			return false;
> +		if (op->data.buswidth =3D=3D 1 || !op->data.dtr)
> +			return false;
> +		if (!op->addr.nbytes || !op->addr.dtr ||
> +		    op->addr.buswidth !=3D op->data.buswidth)
> +			return false;
> +		if (!op->dummy.nbytes || !op->dummy.dtr)
> +			return false;
> +	}

[Severity: Low]
Does this DTR check allow multi-wire and multi-byte SDR instructions despite
the 1S-xD-xD contract described in the comment and commit message?

The enhanced-read check below permits op->cmd.buswidth =3D=3D op->data.busw=
idth,
so 2S-2D-2D, 4S-4D-4D, and 8S-8D-8D ops pass validation.

In addition, spi_mem_default_supports_op() skips its op->cmd.nbytes !=3D 1
check when op_is_dtr is true and op->cmd.dtr is false, so values above 2 go
unchecked and dw_spi_g2_inst_len() silently maps them to DW_SPI_G2_INST_L_8.

Checking op->cmd.buswidth !=3D 1 || op->cmd.nbytes !=3D 1 here, as
dw_spi_supports_enh_ddr_op() in drivers/spi/spi-dw-core.c does, would enfor=
ce
the intended 1S-xD-xD framing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218071053.1274=
77-1-prakriti@synopsys.com?part=3D4
