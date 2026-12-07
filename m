Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635903;
	b=ja+0z5mDw6t06RtbmMrmHR6ZAHo+nhclf8z1RF5lhkgBuocpVw0pzxlASvortxL1Rcab
	 KaxacLrKdklKqAlhyRv6ARnxAqosyoJWUzr/+JlZMZD/5TPIAMF94O9cJFhrzRrDYgSgc
	 V2u+kexErowgrtq9j/buUXGmjqH8jmuQjdpt2G9kVZasWyI9ZlhyiU/08gOI37brGUfMw
	 /Rcz7IWojqJt3gtwW0ihylCEDo/V18+vNpycb6pEKHVZKv6L7ApciMKiaoiGespJlVLma
	 7R9wf1ej3GJWVyPHPlEpazBKPuhr0Yo977+WXjgvMqWWb7ZMWxLSWdv/yRMZY/iT+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635903;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ROyhs4kxq+jcPFc1IFODT2gW2n/YVdG4Jyb3imTSD98=;
	b=gqDRaks4E1+stakHgZmU4CUNaP+IPB6DRcYDvQqTNfDfyMa1msmXW8JWIkKd8/HW7MdW
	 XrFlxz711K3G4JGw4yOg33ABEZOOYKzXBJAbkhYoNX6F13xQu+xOyAfRNj32fuFhMt4xE
	 9RyETMmq8nDJbrIDkrbY5h1ggiwBzfTEGaCCQlZAUHJjiyIAD32wriLc6Eor1VSLporYv
	 5AcQcB6UI2krxM5FD65p5JB9iDEYQvb5vWvVPk13OjjSXoAansnQwLP5Vuka4d7/9Pagj
	 gu9LUP/RiC/3sdzA3YvuRzTZiTMGmJIdfMyoPzuI8EKTmTpSN5cpw8ceGpRg3gjnW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhNnqqhA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F21606A684
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhNnqqhA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F37C1F00A07;
	Mon,  7 Dec 2026 09:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635902;
	bh=ROyhs4kxq+jcPFc1IFODT2gW2n/YVdG4Jyb3imTSD98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hhNnqqhAa8FE0bHMkFpBWq8TLsd2Bs2q1sIJKCtWTYrLx51ABYr+POjAmQUCizWd0
	 td+zb1z/wAg/z0wNQQTQ5UV0zoAVvfrqsDvvS5beWaEE8pN6V+O9hr3cu2S8OVVkTZ
	 CERxQ8z0xmsUHihwWAgIivd4D7wRzsEx7kyTJna6IftyuWntLxQKgF+X7oTFe7e46t
	 61Ygvo08AcPUrN3zC2IG7g31r//euXK1tTriCO/h7Z6dv9EeSTxCGIYdWzGJasooyo
	 qsIE9VDlc0fCy/IWyW4e8wSkWkcI8Z3aVa/XYHvjVvPDLRL9RQtMcRYZGn0D3TEfmW
	 pGGpJYzG0YB/g==
Message-ID: <sashiko-outbox-253697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] spi: dw-g2: Add support for SPI-NAND devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207085728.190151-5-prakriti@synopsys.com>
References: <20261207085728.190151-1-prakriti@synopsys.com>
 <20261207085728.190151-5-prakriti@synopsys.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:31:42 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] spi: dw-g2: asymmetric DTR support breaks Octal-DTR SPI-NOR and
  SPI-NAND DTR
- [High] spi: dw-g2: dw_spi_g2_supports_mem_ops() allows 1-wire DTR
  cmd/addr phases
- [High] spi: dw-g2: BAUDR=3D1 allowed in standard-SPI setup without
  INST_L/ADDR_L
- [Medium] spi: dw-g2: DTR reads unconditionally enable RXDS strobe
  without DQS check
- [Medium] spi: dw-g2: misplaced SPI-NAND delay after SER assert in
  dw_spi_g2_reg_op()
- [Medium] spi: dw-g2: hot-path of_device_is_compatible() lock in
  dw_spi_g2_reg_op()
--

commit 5a35694ca99e0eb14ca0c8264684677d78bc112e
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for SPI-NAND devices

This commit adds operation validation in dw_spi_g2_supports_mem_ops(),
advertises DTR support in dw_spi_g2_mem_caps, caps enhanced reads to the
RX FIFO depth, and adds a post-CS delay in dw_spi_g2_reg_op() for
SPI-NAND devices.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> index 12fefdfa29292..8468c0b3d475a 100644
> --- a/drivers/spi/spi-dw-g2-core.c
> +++ b/drivers/spi/spi-dw-g2-core.c
> @@ -338,6 +338,12 @@ static inline bool dw_spi_g2_is_reg_op(struct dw_spi=
_g2 *dws,
>  	       op->data.nbytes > 0 && total <=3D limit;
>  }
> =20
> +static bool dw_spi_g2_spi_is_nand(struct spi_device *spi)
> +{
> +	return spi && spi->dev.of_node &&
> +	       of_device_is_compatible(spi->dev.of_node, "spi-nand");
> +}

[Severity: Medium]
Does calling of_device_is_compatible() on every dw_spi_g2_reg_op() add
avoidable locking overhead on the I/O path?

of_device_is_compatible() disables local interrupts, acquires the global
devtree_lock raw spinlock, and walks the device's compatible list.
Because dw_spi_g2_reg_op() handles every status poll and every 1-1-1
read or write chunk (up to 253 bytes) for all DT-backed spi-mem devices,
this runs continuously during normal flash I/O.  Caching a per-CS
boolean in dw_spi_g2_setup(), alongside rx_sample_dly[], would avoid
taking devtree_lock on the hot path.

[ ... ]

> @@ -674,6 +680,15 @@ static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, c=
onst struct spi_mem_op *op)
> =20
>  	dw_spi_g2_cs_assert(dws, dws->cs);
> =20
> +	/*
> +	 * SPI-NAND: short settle after CS before ID/feature reads.
> +	 * Check the current device (not a sticky controller flag).
> +	 */
> +	if (dw_spi_g2_spi_is_nand(dws->curr_spi)) {
> +		(void)dw_spi_g2_readl(dws->regs, DW_SPI_G2_SR);
> +		usleep_range(10, 20);
> +	}

[Severity: Medium]
Does this usleep_range() actually insert a settle delay after CS
assertion before the transfer starts?

By this point dw_spi_g2_reg_op() has already enabled the controller,
pre-filled DW_SPI_G2_DR0 with all len bytes, and written DW_SPI_G2_SER,
which starts clocking the transfer immediately in hardware and
de-asserts native CS as soon as the TX FIFO drains.  Sleeping here
therefore does not delay SCLK after CS assertion; instead it stalls the
CPU for 10-20 us on every SPI-NAND standard-SPI reg_op, including every
GET_FEATURE status poll and 1-1-1 DATA_OUT cache write chunk.

In addition, matching "spi-nand" via of_device_is_compatible() inside
the controller driver bypasses the standard SPI CS timing properties
(spi->cs_setup / cs_hold / cs_inactive) and will not trigger on non-OF
platforms.

[ ... ]

> @@ -1045,11 +1060,73 @@ static int dw_spi_g2_indirect_write(struct dw_spi=
_g2 *dws,
>  static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
>  				       const struct spi_mem_op *op)
>  {
> +	bool op_is_dtr =3D
> +		op->cmd.dtr || op->addr.dtr || op->dummy.dtr || op->data.dtr;
> +
> +	if (op_is_dtr) {
> +		/*
> +		 * DTR requires enhanced SPI modes (Dual/Quad/Octal).
> +		 * Reject standard-width DTR since it has no practical use
> +		 * and the hardware doesn't support it meaningfully.
> +		 */
> +		if (op->data.dir !=3D SPI_MEM_NO_DATA && op->data.buswidth =3D=3D 1)
> +			return false;
> +
> +		/*
> +		 * In DTR mode all phases must agree on DTR =E2=80=94 reject
> +		 * mixed STR/DTR within a single operation.
> +		 */
> +		if (op->addr.nbytes && op->addr.dtr !=3D op->cmd.dtr)
> +			return false;
> +		if (op->data.dir !=3D SPI_MEM_NO_DATA &&
> +		    op->data.dtr !=3D op->cmd.dtr)
> +			return false;
> +		if (op->dummy.nbytes && op->dummy.dtr !=3D op->cmd.dtr)
> +			return false;
> +	}
> +
> +	/*
> +	 * cmd_only / indirect_write stay FRF_STANDARD. Reject multi-wire
> +	 * or DTR data-out and command-only so spi-mem falls back to 1-1-1.
> +	 * Multi-wire reads use the enhanced RO path when get_tt() works.
> +	 */
> +	if (op->data.dir =3D=3D SPI_MEM_DATA_OUT ||
> +	    op->data.dir =3D=3D SPI_MEM_NO_DATA) {
> +		if (!dw_spi_g2_op_is_std_spi(op))
> +			return false;

[Severity: High]
Can standard-SPI spi-mem operations program BAUDR=3D1 without INST_L or
ADDR_L configured?

dw_spi_g2_transfer_one() clamps BAUDR to at least 2 with the comment
that BAUDR=3D1 is not allowed for standard SPI without INST_L/ADDR_L.
However, dw_spi_g2_reg_op_setup(), dw_spi_g2_cmd_only_setup(), and
dw_spi_g2_indirect_write_setup() all configure DW_SPI_G2_FRF_STANDARD
without INST_L/ADDR_L and call dw_spi_g2_program_baudr() directly.  When
a flash device has spi-max-frequency >=3D ssi_clk (or leaves max_speed_hz
unset), dw_spi_g2_baudr() returns 1 and writes BAUDR=3D1, violating the
hardware constraint on standard-SPI reads, writes, and commands.

> +	} else if (!dw_spi_g2_op_is_std_spi(op)) {
> +		u32 dummy_cycles =3D 0;
> +
> +		if (dw_spi_g2_get_tt(op) < 0)
> +			return false;
> +
> +		/* CTRLR0.SPI_FRF is one width for data and multi-wire cmd/addr */
> +		if (op->data.buswidth =3D=3D 1 ||
> +		    (op->cmd.buswidth > 1 &&
> +		     op->cmd.buswidth !=3D op->data.buswidth) ||
> +		    (op->addr.nbytes && op->addr.buswidth > 1 &&
> +		     op->addr.buswidth !=3D op->data.buswidth))
> +			return false;
> +
> +		/* indirect_read() pushes the address as one 32-bit FIFO entry */
> +		if (op->addr.nbytes > 4)
> +			return false;
> +
> +		if (op->dummy.nbytes && op->dummy.buswidth) {
> +			dummy_cycles =3D op->dummy.nbytes * 8 / op->dummy.buswidth;
> +			if (op->dummy.dtr)
> +				dummy_cycles /=3D 2;
> +		}
> +		if (dummy_cycles > DW_SPI_G2_SPI_CTRLR0_WAIT_CYCLES_MAX)
> +			return false;
> +	}

[Severity: High]
Does dw_spi_g2_supports_mem_ops() still allow 1-wire DTR command and
address phases?

The op_is_dtr check only rejects op->data.buswidth =3D=3D 1, and the
enhanced read check only compares cmd.buswidth and addr.buswidth against
data.buswidth when they are > 1, so 1D-2D-2D, 1D-4D-4D, 1D-8D-8D, and
1D-1D-xD reads all pass.  On Dual or Quad SPI-NOR flashes whose SFDP
4BAIT table advertises SNOR_HWCAPS_READ_1_2_2_DTR or
SNOR_HWCAPS_READ_1_4_4_DTR, spi-nor selects those DTR reads over SDR
reads and dw_spi_g2_indirect_read_setup() programs INST_DDR_EN and
DDR_EN with 1-wire TRANS_TYPE=3DTT1, breaking reads.

Also, when op->dummy.dtr is set, dividing dummy_cycles by 2 silently
truncates odd half-cycle counts instead of rejecting them.

>  	return spi_mem_default_supports_op(mem, op);
>  }
> =20
>  /*
>   * Controller capabilities advertised to the spi-mem core:
> + *   - .dtr: the indirect paths program INST_DDR_EN / DDR_EN.
>   *   - .per_op_freq: BAUDR is reprogrammed at the start of every op, so
>   *     op->max_freq may differ from mem->spi->max_speed_hz.
>   *   - .no_cs_assertion: without clock stretching, the native chip select
> @@ -1057,6 +1134,7 @@ static bool dw_spi_g2_supports_mem_ops(struct spi_m=
em *mem,
>   *     across FIFO-sized chunks.
>   */
>  static const struct spi_controller_mem_caps dw_spi_g2_mem_caps =3D {
> +	.dtr =3D true,
>  	.per_op_freq =3D true,
>  	.no_cs_assertion =3D true,
>  };

[Severity: High]
Will advertising .dtr =3D true while accepting 8D-8D-8D reads and
rejecting DTR writes and command-only ops break Octal-DTR SPI-NOR
flashes?

In spi_nor_spimem_adjust_hwcaps(), read and page-program capabilities
are checked independently, so an Octal-DTR flash without SNOR_F_SWAP16
selects nor->read_proto =3D SNOR_PROTO_8_8_8_DTR while nor->write_proto
falls back to SNOR_PROTO_1_1_1.  spi_nor_set_octal_dtr() then skips
switching the flash into 8D-8D-8D mode because write_proto is not
8D-8D-8D, and spi_nor_init() also skips 4-byte address mode, leaving
the flash in 1S-1S-1S while every read sends 8D-8D-8D frames.

For SPI-NAND, the same rules reject every in-tree DTR protocol:
1S-xD-xD cache reads (such as W25N01JW 1S-4D-4D) fail the cmd.dtr
agreement check even though dw_spi_g2_indirect_read_setup() sets
INST_DDR_EN and DDR_EN independently, and 8D-8D-8D ODTR fails in
spinand_init_odtr_instruction_set() because 8D-0-0 NO_DATA and 8D-8D-8D
DATA_OUT ops are rejected.  The new comment above dw_spi_g2_mem_caps is
also inaccurate, since dw_spi_g2_indirect_write() is unreachable for
DTR ops and hardcodes DW_SPI_G2_FRF_STANDARD.

[Severity: Medium]
Is it safe to advertise .dtr =3D true when dw_spi_g2_indirect_read_setup()
unconditionally enables RXDS data-strobe sampling for every DTR read?

dw_spi_g2_indirect_read_setup() sets
DW_SPI_G2_SPI_CTRLR0_INST_RXDS_EN_MASK and selects
DW_SPI_G2_SAMPLING_DATA_STROBE whenever op->data.dtr is set, without
checking whether the target flash actually provides a DQS/RXDS signal
(for example via spi_mem_has_dqs(mem)).  On Dual or Quad DTR flashes
that have no DQS pin, or Octal DTR boards without DQS wired, sampling
against a nonexistent strobe line causes RX FIFO timeouts or corrupted
reads instead of falling back to DW_SPI_G2_SAMPLING_RX_DELAY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085728.1901=
51-1-prakriti@synopsys.com?part=3D4
