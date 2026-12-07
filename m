Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636311;
	b=1rVYjZw4u29fi0yONHLCSpzuN52IxgOdC+UGZSS3kAJqeVPYxsZhPc+6sPe83bwhRbip
	 1iQ+Cirmnq9NIws1BdALqWOvgBCWjSWiQ7/2kRVY6VuNScDpal3MwoPt3co60b5xB+BDv
	 +dm7mJE6jnUWENxO/1L0r3C5i3U+ZG05A4OfXXyttd8fxSeb+BOiFKce6ELS3mQpHJdYs
	 3F3zJQrU/LZmeX2u5ch2X0S32Lcp38g8kqHw0+nxMtggGU/f27mWgU8lgRIUFH/WkYK7X
	 L2ujkKw93VP4vj98iwjVA1rzk+Vz9FnuHoxx2VWA7MiQr2iXd+HWc/brI5zcZKOJ4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QVj/giRZyaVEu8vy+FhQ+MR51tVMTzPx1u11t3TN/rE=;
	b=olQxP8LZgWlI3Sj+EByEan185H2KXHfYM38KMH4J9mH46WUjLsoIJYPZJDKEJ9T1MgZm
	 uCteJ4h7ZWHur8aSsE0tnLVgaxGzHoeztDjdaGqKIZ1qTJNRUac2ux6zDayWSVA4ZKBPh
	 GiYkTE5yALLPaTFdl3D8CRmjyBvydHf5U1psxSyrWigSK0/crYYJqOjrSLclGIz531ocO
	 P4T4lj34TJwXwnxsnukzAbccsK0jP8ronKdm1Fe+ov9RszetzyYIlgKkU6OzyzqqW0+uA
	 Ffpr84w7p+V5rWT8rN6rpgM3Uxf/zYvc6u7FayNzJqmuS56aeXKv91JHon29cVJqUIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1rK3R+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D04606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1rK3R+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5A31F00A07;
	Mon,  7 Dec 2026 09:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636311;
	bh=QVj/giRZyaVEu8vy+FhQ+MR51tVMTzPx1u11t3TN/rE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m1rK3R+YwShdMmyDXFosAC5RpdgU5DDhtVx9MNI6px4WR1pnEyLQcwIiP5k3wsrHJ
	 jw1SroBYqf8rVIawNlvTrQ+ta4E4WSHwP08RNylbqgeojbiBFAVFgCgvo9MoqNG7hG
	 c7pB9XdP24KLbE1+6sGRE5IOudl4yST2VakQvxsZ+y4gCIyAVSNLw01Y/FdB1L49+n
	 lISKXdHvQ/g63Ro83MJpaAi6xxqWWjQhBhpWVLKYcUt8k8egrf/sShTTcauoqI+njL
	 kyupjqxonC/YbUAvj7I90BQ2x4/lNk4IB7sqgh3PA5YzOrD7ZjzWCIY4QLq+q7MWw2
	 C9PhFt9nNGXsA==
Message-ID: <sashiko-outbox-253708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] spi: dw-g2: Add support for memory-mapped XIP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207085728.190151-6-prakriti@synopsys.com>
References: <20261207085728.190151-1-prakriti@synopsys.com>
 <20261207085728.190151-6-prakriti@synopsys.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:38:30 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] spi: dw-g2: 4x SPI-NAND write regression in
  dw_spi_g2_dirmap_write()
- [Medium] spi: dw-g2: missing idle wait and wrong teardown order in XIP
  dirmap paths
- [Medium] spi: dw-g2: dirmap write misroutes 2-byte NOR and bypasses
  dw_spi_g2_reg_op()
- [Medium] spi: dw-g2: indirect dirmap read fallback folds dummy bytes
  into address
- [Medium] spi: dw-g2: missing SPI_CPOL/SPI_CPHA setup in
  dw_spi_g2_build_ctrlr0()
- [Medium] spi: dw-g2: controller-wide XIP sysfs ABI breaks per-CS flash
  configuration
- [Medium] spi: dw-g2: unbounded lock hold and busy-poll in
  dw_spi_g2_dirmap_read()
- [Medium] spi: dw-g2: dw_spi_g2_dirmap_create() rejects flashes larger
  than xip_len
- [Low] spi: dw-g2: sysfs stores directly lock SPI core internal
  ctlr->io_mutex
- [Low] spi: dw-g2: unlocked reads of XIP flags in sysfs show callbacks
- [Low] spi: dw-g2: undocumented rx-sample-delay-ns property and
  changelog omissions
- [Low] spi: dw-g2: non-static file-local functions and duplicated
  dummy-cycle checks
- [Low] spi: dw-g2: stale DT comment in dw_spi_g2_xip_setup() and wrong
  ABI version
- [Low] spi: dw-g2: XIP engine registers not cleared in hw_init() or
  transfer_one()
- [Low] spi: dw-g2: dw_spi_g2_clear_xip_engine() runs before
  DEDICATED_CS_EN clear
--

commit 1e8cf4c6b3da7d8a7498fe679396715aa472e0a0
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for memory-mapped XIP

This commit adds spi-mem direct mapping support to the Synopsys DWC SSI
v2.02a driver using the optional second MMIO window (xip_mem), with an
indirect FIFO fallback when XIP is disabled or unavailable. It also
exposes xip_mode, xip_continuous_mode, and xip_prefetch_mode controls via
sysfs.

> diff --git a/Documentation/ABI/testing/sysfs-driver-spi-dw-g2 b/Documenta=
tion/ABI/testing/sysfs-driver-spi-dw-g2
> new file mode 100644
> index 0000000000000..b0f2da43c2df5
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-spi-dw-g2
> @@ -0,0 +1,31 @@
> +What:		/sys/bus/platform/devices/<dev>/xip_mode
> +Date:		November 2026
> +KernelVersion:	7.6
> +Contact:	Prakriti Sharma <prakriti@synopsys.com>
> +Description:	(RW) Selects how spi-mem direct mappings access the flash
> +		on a Synopsys DWC SSI v2.02a controller. Only present when
> +		the controller has an XIP memory window in Device Tree.
> +
> +		- 0: indirect FIFO transfers
> +		- 1: memory-mapped XIP transfers
> +
> +		Defaults to 1 when the XIP window is described. Writing 0
> +		also clears xip_continuous_mode and xip_prefetch_mode.
> +
> +What:		/sys/bus/platform/devices/<dev>/xip_continuous_mode
> +Date:		November 2026
> +KernelVersion:	7.6
> +Contact:	Prakriti Sharma <prakriti@synopsys.com>
> +Description:	(RW) Enables XIP continuous-transfer mode, where the
> +		controller omits the command on sequential reads while chip
> +		select stays asserted. The attached flash must support
> +		continuous read. Writing 1 fails with -EINVAL unless
> +		xip_mode is 1. Defaults to 0.

[Severity: Medium]
Should these XIP mode controls be per-CS (or live in debugfs) rather than
permanent controller-wide sysfs attributes?

The controller supports up to four chip selects with per-CS XIP_CTRL(cs)
registers, and continuous or prefetch mode depends on the attached flash.
Because struct dw_spi_g2 stores a single controller-wide flag for each
mode, enabling xip_continuous_mode or xip_prefetch_mode forces it onto
every CS in dw_spi_g2_xip_setup(), breaking an incompatible flash on
another CS on a multi-CS board and locking in a userspace ABI that cannot
represent per-device capabilities.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> index 8468c0b3d475a..2b51ce9dcc631 100644
> --- a/drivers/spi/spi-dw-g2-core.c
> +++ b/drivers/spi/spi-dw-g2-core.c
> @@ -154,6 +154,18 @@ void dw_spi_g2_set_sampling_mode(struct dw_spi_g2 *d=
ws, u8 cs,
>  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SPI_CTRLR0(cs), spictrlr0);
>  }
> =20
> +static void dw_spi_g2_clear_xip_engine(struct dw_spi_g2 *dws)
> +{
> +	u32 cs =3D dws->cs;
> +
> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_SER, 0);
> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_WR_SER, 0);
> +	if (cs < DW_SPI_G2_MAX_CS) {
> +		dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_CTRL(cs), 0);
> +		dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_WRITE_CTRL(cs), 0);
> +	}
> +}
> +

[ ... ]

> @@ -217,6 +229,7 @@ static void dw_spi_g2_controller_reset(struct dw_spi_=
g2 *dws)
>  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, 0);
>  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
>  	dws->irq_xfer =3D false;
> +	dw_spi_g2_clear_xip_engine(dws);

[Severity: Low]
Can the per-CS writes to DW_SPI_G2_XIP_CTRL(cs) and
DW_SPI_G2_XIP_WRITE_CTRL(cs) in dw_spi_g2_clear_xip_engine() be ignored
when BIT(cs) is still set in DW_SPI_G2_DEDICATED_CS_EN?

As noted in dw_spi_g2_setup(), per-CS registers must be written with
DEDICATED_CS_EN cleared for that CS, yet all four spi-mem setup helpers
call dw_spi_g2_controller_reset() before dw_spi_g2_target_disable().  If
a CS was previously used by dw_spi_g2_transfer_one() (which leaves
BIT(cs) set in DEDICATED_CS_EN on exit) and then rebound to a spi-mem
driver, the first spi-mem setup clears the XIP control registers while
the CS block is still enabled.  Calling dw_spi_g2_target_disable() before
dw_spi_g2_clear_xip_engine() ensures those writes take effect.

[ ... ]

> +		 * Both features are disabled by default for maximum flash
> +		 * compatibility and are enabled via device tree when supported.
> +		 */

[Severity: Low]
This isn't a bug, but this comment says continuous transfer and prefetch
modes are enabled via device tree, whereas neither the DT binding nor
dw_spi_g2_mmio_probe() defines DT properties for them and they are
controlled via sysfs instead.  In addition,
Documentation/ABI/testing/sysfs-driver-spi-dw-g2 lists KernelVersion 7.6
against a 7.4-rc3 kernel tree.

[ ... ]

> +	if (desc->info.offset >=3D dws->xip_len ||
> +	    desc->info.length > dws->xip_len - desc->info.offset)
> +		return -EINVAL;

[Severity: Medium]
Does rejecting descriptors larger than dws->xip_len silently disable XIP
for the entire flash whenever the flash exceeds the XIP aperture?

spi_nor_create_read_dirmap() always requests a single descriptor covering
nor->params->size, and spi_mem_dirmap_create() turns the -EINVAL into
desc->nodirmap =3D true without warning, permanently falling back to
256-byte exec_op() transfers even for reads within [0, dws->xip_len)
while sysfs xip_mode still reports 1.  Because dw_spi_g2_dirmap_read()
already has an indirect FIFO fallback, accepting larger descriptors and
falling back per-read when base + offs + len exceeds dws->xip_len would
preserve XIP for the mapped region; it would also remove the unreachable
dws->use_xip aperture check in dw_spi_g2_dirmap_check_bounds().

[ ... ]

> +	/*
> +	 * Configure CTRLR0 with data frame size and SPI mode settings.
> +	 * XIP mode uses these settings for all memory-mapped accesses.
> +	 */
> +	dw_spi_g2_enable(dws, false);
> +	dw_spi_g2_target_disable(dws, dws->cs);
> +
> +	ctrlr0 =3D dw_spi_g2_build_ctrlr0(dws, DW_SPI_G2_CTRLR0_TMOD_TR,
> +					DW_SPI_G2_FRF_STANDARD);
> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_CTRLR0(dws->cs), ctrlr0);

[Severity: Medium]
Does dw_spi_g2_build_ctrlr0() actually program SPI_CPOL and SPI_CPHA?

dw_spi_g2_init() advertises SPI_CPOL | SPI_CPHA in ctlr->mode_bits, and
neither dw_spi_g2_supports_mem_ops() nor dw_spi_g2_dirmap_create()
rejects non-Mode-0 devices, yet dw_spi_g2_build_ctrlr0() never inspects
dws->curr_spi->mode or sets DW_SPI_G2_CTRLR0_SCPOL /
DW_SPI_G2_CTRLR0_SCPHA.  As a result, dirmap_create(), dirmap_read(),
dirmap_write(), and the indirect spi-mem setup helpers all silently run
in Mode 0 even for a Mode 3 flash, causing wrong clock polarity and
corrupted transfers.  Either dw_spi_g2_build_ctrlr0() should program
SCPOL/SCPHA (enforcing any hardware constraints) or unsupported modes
should be rejected in supports_op() and dirmap_create().

[ ... ]

> +		if (op.dummy.nbytes &&
> +		    op.addr.nbytes + op.dummy.nbytes <=3D 4 &&
> +		    op.dummy.buswidth =3D=3D op.addr.buswidth &&
> +		    op.dummy.dtr =3D=3D op.addr.dtr) {
> +			dummy_shift =3D op.dummy.nbytes * 8;
> +			op.addr.nbytes +=3D op.dummy.nbytes;
> +			op.dummy.nbytes =3D 0;
> +		}

[Severity: Medium]
Can folding dummy bytes into op.addr.nbytes cause bus contention or send
unintended mode bits on multi-wire reads when xip_mode is 0?

Operations such as SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP (2-byte
4-wire address plus 2-byte 4-wire dummy) match this branch, which shifts
the address left and makes the controller actively drive 0x00 on IO0..IO3
during the dummy clocks instead of tri-stating the lines via
WAIT_CYCLES.  This also diverges from dw_spi_g2_exec_mem_op(), which
passes WAIT_CYCLES directly to dw_spi_g2_indirect_read() without folding.

> +		while (done < len) {
> +			chunk =3D min_t(size_t, len - done, dws->fifo_len);
> +
> +			op.addr.val =3D (u64)(desc->info.offset + offs + done)
> +				<< dummy_shift;
> +			op.data.nbytes =3D chunk;
> +			op.data.buf.in =3D (u8 *)buf + done;
> +
> +			ret =3D dw_spi_g2_indirect_read(dws, &op);
> +			if (ret)
> +				return ret;
> +
> +			done +=3D chunk;
> +		}

[Severity: Medium]
Can large reads in dw_spi_g2_dirmap_read() hold ctlr->bus_lock_mutex and
ctlr->io_mutex for the entire transfer and stall the CPU?

mtdchar_read() can allocate a linear buffer up to KMALLOC_MAX_SIZE via
mtd_kmalloc_up_to() and pass it unsplit to spi_mem_dirmap_read(), which
holds both controller mutexes across the whole callback.  When
!dws->use_xip, the while (done < len) loops busy-poll DW_SPI_G2_SR in
dw_spi_g2_xfer_fifo() across thousands of FIFO chunks with no
cond_resched(), starving other CS devices and stalling non-preemptible
kernels; similarly, the XIP path runs memcpy_fromio(buf, src, len)
unchunked under both locks.  Returning a single FIFO chunk when
!dws->use_xip (as baseline and dw_spi_g2_dirmap_write() do) and bounding
XIP reads to a chunk size such as DW_G2_MAX_CHUNK avoids both.

[ ... ]

> +	memcpy_fromio(buf, src, len);
> +
> +	/* Disable XIP mode and clean up DEDICATED_CS_EN */
> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_SER, 0);
> +	dw_spi_g2_enable(dws, false);
> +	dw_spi_g2_target_disable(dws, dws->cs);

[Severity: Medium]
Should dw_spi_g2_dirmap_read() call dw_spi_g2_wait_idle(dws) after
memcpy_fromio() and disable SSIENR before clearing DW_SPI_G2_XIP_SER?

When xip_prefetch_mode or xip_continuous_mode is enabled via sysfs, a
speculative prefetch or continuous-mode SPI cycle can still be active
after the final CPU read returns, so tearing down XIP_SER and SSIENR
immediately can abort it mid-frame and leave stale RX data.  Both
dw_spi_g2_dirmap_read() and dw_spi_g2_dirmap_write() also clear
DW_SPI_G2_XIP_SER / DW_SPI_G2_XIP_WR_SER while SSIENR is still enabled,
contrary to dw_spi_g2_transfer_end() and dw_spi_g2_controller_reset()
which disable SSIENR first.

[ ... ]

> +	if (!dws->use_xip || desc->info.op_tmpl->addr.nbytes >=3D 3)
> +		use_indirect =3D true;
> +
> +	if (use_indirect) {
> +		struct spi_mem_op op =3D *desc->info.op_tmpl;
> +		u32 hdr =3D op.cmd.nbytes + op.addr.nbytes + op.dummy.nbytes;
> +
> +		if (hdr >=3D dws->fifo_len)
> +			return -EOPNOTSUPP;
> +
> +		/*
> +		 * CS de-asserts when the TX FIFO drains: write at most one
> +		 * FIFO fill and let spi-nor / spinand issue the remainder.
> +		 */
> +		len =3D min_t(size_t, len, dws->fifo_len - hdr);
> +
> +		dev_dbg(dws->dev,
> +			"dirmap_write: ROUTE=3DINDIRECT-FIFO cmd=3D0x%02x offs=3D0x%llx len=
=3D%zu\n",
> +			op.cmd.opcode, (unsigned long long)offs, len);
> +
> +		op.addr.val =3D desc->info.offset + offs;
> +		op.data.nbytes =3D len;
> +		op.data.buf.out =3D buf;
> +
> +		ret =3D dw_spi_g2_indirect_write(dws, &op);
> +		return ret ? ret : (ssize_t)len;
> +	}

[Severity: Medium]
Can gating the indirect write path on addr.nbytes >=3D 3 misroute
2-byte-address SPI-NOR devices onto the NAND-only XIP write path?

In-tree SPI-NOR parts such as Everspin mr25h128 and mr25h256 have
.addr_nbytes =3D 2, so with use_xip enabled they enter the per-byte
writeb() loop without re-issuing WREN between transactions, even though
dw_spi_g2_spi_is_nand() already exists to distinguish SPI-NAND.  In
addition, the use_indirect branch duplicates write handling by calling
dw_spi_g2_indirect_write() directly -- which does a kzalloc() per chunk,
omits op.dummy.nbytes from tx_total, and skips dw_spi_g2_reg_op()'s
SPI-NAND post-CS settle delay.  Returning -EOPNOTSUPP for
SPI_MEM_DATA_OUT in dw_spi_g2_dirmap_create() lets spi-mem route writes
through dw_spi_g2_exec_mem_op() -> dw_spi_g2_reg_op() instead.

[ ... ]

> +	{
> +		const u8 *src =3D buf;
> +		size_t i;
> +
> +		for (i =3D 0; i < len; i++)
> +			writeb(src[i], dst + i);
> +	}

[Severity: High]
Does routing SPI-NAND Program Load through this per-byte writeb() loop
cause a ~4x write throughput regression whenever xip_mem is present?

Because dw_spi_g2_mmio_probe() defaults use_xip to true when xip_mem is
mapped, spinand_write_to_cache_op() now sends each byte as its own 4-byte
SPI transaction and ordered MMIO write.  For a 2,112-byte (2K+64) NAND
page, that turns 9 FIFO-burst transactions (2,139 wire bytes) into 2,112
separate transactions (8,448 wire bytes) with 2,112 CS turnarounds.
Rejecting SPI_MEM_DATA_OUT in dw_spi_g2_dirmap_create() (or using the
indirect FIFO path for all writes) preserves baseline burst throughput.

[ ... ]

> +static void dw_spi_g2_hw_init(struct dw_spi_g2 *dws)
>  {
>  	u8 cs;
> =20
>  	dw_spi_g2_enable(dws, false);
>  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_SER, 0);
>  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_DEDICATED_CS_EN, 0);
>  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_IMR, 0);
>  	dw_spi_g2_writel(dws->regs, DW_SPI_G2_ICR, DW_SPI_G2_ICR_ALL);
> =20
> -	for (cs =3D 0; cs < DW_SPI_G2_MAX_CS; cs++)
> +	/*
> +	 * Set DDR_DRIVE_EDGE for all CS. Value of 1 means data is driven
> +	 * on the falling edge of ssi_clk in DDR mode, which aligns the
> +	 * output with the sampling window on the flash side.
> +	 */
> +	for (cs =3D 0; cs < DW_SPI_G2_MAX_CS; cs++) {
>  		dw_spi_g2_writel(dws->regs, DW_SPI_G2_DDR_DRIVE_EDGE(cs), 1);
> +		dws->cur_rx_sample_dly[cs] =3D U8_MAX;
> +	}
> +}

[Severity: Low]
Should dw_spi_g2_hw_init() also clear DW_SPI_G2_XIP_SER,
DW_SPI_G2_XIP_WR_SER, and per-CS DW_SPI_G2_XIP_CTRL(cs) /
DW_SPI_G2_XIP_WRITE_CTRL(cs), and should dw_spi_g2_transfer_one() call
dw_spi_g2_clear_xip_engine()?

dw_spi_g2_mmio_probe() uses an optional shared reset that is never
pulsed, so XIP state left by firmware or a prior dirmap operation can
persist into dw_spi_g2_transfer_one(), which unlike the spi-mem paths
never clears the XIP engine before enabling SSI.

> diff --git a/drivers/spi/spi-dw-g2-mmio.c b/drivers/spi/spi-dw-g2-mmio.c
> index 194779d77aa88..ff99575712591 100644
> --- a/drivers/spi/spi-dw-g2-mmio.c
> +++ b/drivers/spi/spi-dw-g2-mmio.c

[ ... ]

> +static ssize_t xip_mode_show(struct device *dev,
> +			     struct device_attribute *attr, char *buf)
> +{
> +	struct spi_controller *ctlr =3D dev_get_drvdata(dev);
> +	struct dw_spi_g2 *dws =3D spi_controller_get_devdata(ctlr);
> +
> +	if (dws->use_xip)
> +		return sysfs_emit(buf, "1\n");
> +
> +	return sysfs_emit(buf, "0\n");
> +}

[Severity: Low]
Is there a data race between the unlocked reads in xip_mode_show(),
xip_continuous_mode_show(), and xip_prefetch_mode_show() and the writes
in the store callbacks?

CPU0                                CPU1
xip_mode_store(..., "0")
  dws->use_xip =3D false;
                                    xip_mode_show() -> "0"
                                    xip_continuous_mode_show() -> "1"
  dws->xip_continuous_mode =3D false;

Because the store path updates the three booleans with plain assignments
while the show handlers read them unlocked, concurrent readers can
trigger KCSAN reports and observe xip_mode=3D0 with continuous or prefetch
still reading 1.  Synchronizing both show and store with a shared lock
(or READ_ONCE()/WRITE_ONCE() if lockless reads are intended) avoids this.

[ ... ]

> +	/* Serialise against in-flight dirmap transfers */
> +	mutex_lock(&ctlr->io_mutex);
> +	ret =3D dw_spi_g2_xip_mode_set(dws, val);
> +	mutex_unlock(&ctlr->io_mutex);

[Severity: Low]
Should xip_mode_store(), xip_continuous_mode_store(), and
xip_prefetch_mode_store() avoid locking the SPI core's internal
ctlr->io_mutex directly?

ctlr->io_mutex is a private SPI core lock nested inside
ctlr->bus_lock_mutex in spi_mem_access_start(), and no other SPI
controller driver acquires it directly.  Using a driver-private mutex in
struct dw_spi_g2 (or the public spi_bus_lock()/spi_bus_unlock() API)
avoids coupling the driver to internal SPI core locking.

[ ... ]

> +	device_property_read_u32(dev, "rx-sample-delay-ns",
> +				 &dws->def_rx_sample_dly_ns);

[Severity: Low]
Is rx-sample-delay-ns allowed on the controller node in
Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml?

That binding sets unevaluatedProperties: false and only allows
rx-sample-delay-ns on child SPI peripheral nodes via
spi-peripheral-props.yaml, so setting it on the controller node fails
dtbs_check.  Neither this property read nor the cur_rx_sample_dly
initialization added in dw_spi_g2_hw_init() is mentioned in the commit
message.

> diff --git a/drivers/spi/spi-dw-g2.h b/drivers/spi/spi-dw-g2.h
> index 980fe7e4117e8..d6a476d88524a 100644
> --- a/drivers/spi/spi-dw-g2.h
> +++ b/drivers/spi/spi-dw-g2.h

[ ... ]

> +/* XIP/Direct mapping support */
> +int dw_spi_g2_dirmap_create(struct spi_mem_dirmap_desc *desc);
> +ssize_t dw_spi_g2_dirmap_read(struct spi_mem_dirmap_desc *desc,
> +			      u64 offs, size_t len, void *buf);
> +ssize_t dw_spi_g2_dirmap_write(struct spi_mem_dirmap_desc *desc,
> +			       u64 offs, size_t len, const void *buf);
> +
>  u32 dw_spi_g2_op_freq(struct dw_spi_g2 *dws,
>  		      const struct spi_mem_op *op);
>  void dw_spi_g2_program_baudr(struct dw_spi_g2 *dws, u32 freq);

[Severity: Low]
This isn't a bug, but dw_spi_g2_dirmap_create(), dw_spi_g2_dirmap_read(),
dw_spi_g2_dirmap_write(), dw_spi_g2_op_freq(), dw_spi_g2_program_baudr(),
and dw_spi_g2_set_sampling_mode() are only used inside
drivers/spi/spi-dw-g2-core.c and are not exported, so they can be marked
static and removed from this header.  Also, the dummy-cycle calculation
and WAIT_CYCLES_MAX check in dw_spi_g2_xip_setup() and
dw_spi_g2_exec_mem_op() duplicates dw_spi_g2_indirect_read_setup() and
could share a single static helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085728.1901=
51-1-prakriti@synopsys.com?part=3D5
