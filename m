Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579116;
	b=mT+aJYfthEnb60tVfP/0bgXlIS4IYlTBBM+/iLnPLPqmoaV3fMnzUTuetHm+tLqDqvRs
	 6HeA/Tlncc92RFux0v52Yd3WtbGmTymfN5ieJxbIZ76YBC9eq52QU8RYXN7wlM5JaEgH4
	 KtI4RV/IVHkTcE9MIHAzE2KVSnbT9ilOTIZECcfZApbVHAPPuGFZ5jRlhP2S5/oGMCrif
	 iCRJ488srqjXeWtTOe3I5Qz/N/PSG5isN5g8Z26Od2dOenZ5qU03IgOkEOwKOxiTsowkB
	 G4yV2pgr51lOh0Docg2Xq2MbqwQZWjA2xNzpOuENxGJrP1hVP+pCS7Y9J4fUlBppvvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dknoECrZsfOYjlUgBItMi6qjnmDzJH7dSredY7QaovU=;
	b=pxF8mqHeETiHtf8lUGW4ePY0jxVakjPoxiJGJRqWDTkuaCl7eZN8jIZkGctWSbkCtjNj
	 NNwfIuQoRlu6fCPY1zXZ/EQAJ8UFQQjsSSBiJwXZeGixUV4r9U3K8m9eJbiH3eV/5hiUC
	 O1Vu9KaZ6I9mIZMqYW0MGogxjG54iND9GEx0ZjQTu6fOnm9nNfbs4ypDo/pjV9fuvnuCH
	 wTX56+pGnuK+5IYuc7e+MyjifSY4IhQbn4OvDoAIdSAge2F38munCJ6z0YA2ZAGkwdv6a
	 2eSJ6D1uEpWrh1uO5HfXJL1CsOobpisjk58iPTdbUy2VgZTbX/3AebdjbgvjCDn8RvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gudu+s6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C224606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gudu+s6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0811F000D9;
	Fri, 18 Dec 2026 07:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579116;
	bh=dknoECrZsfOYjlUgBItMi6qjnmDzJH7dSredY7QaovU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gudu+s6kYIr+z6B/gIYrpdfYGTLYXopsmIllu9g2PZhsTiBSZtirQVfDMjhhimOOK
	 4byeO+qX927zZOx7gJb5aKNd5a6VTPcdyV1nAeuBTqnmuqPf3qUzk1e6D5D9FTsfIX
	 9lLJjPa3xAyGP549o9cyRJ+kgopRZBj0K6la/AO2pUhK1JIExJkRRfq0KXsDRbh1tH
	 JKttWuEgKV+zU54q3mCNusABCC1I8Lov8h5VCpBfogaDWMC/VfPdoV+8htr0Qy4KDt
	 RrlU4ymvm65wj+sJBDC/ioxdxn6z/2YWWfqjzvAcgH1EMF3hri6YCf5zBeygzCY4Mn
	 1atqDcqE4FteQ==
Message-ID: <sashiko-outbox-276912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] spi: dw-g2: Add support for memory-mapped XIP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218071053.127477-6-prakriti@synopsys.com>
References: <20261218071053.127477-1-prakriti@synopsys.com>
 <20261218071053.127477-6-prakriti@synopsys.com>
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
Date: Fri, 18 Dec 2026 07:31:55 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] spi: dw-g2: 4x SPI-NAND write regression in
  dw_spi_g2_dirmap_write()
- [Medium] spi: dw-g2: controller-wide XIP sysfs ABI breaks per-CS flash
  configuration
- [Medium] spi: dw-g2: dw_spi_g2_dirmap_use_xip() demotes
  window-crossing reads to FIFO
- [Medium] spi: dw-g2: dw_spi_g2_dirmap_read_fifo() folds dummy bytes
  into address
- [Medium] spi: dw-g2: missing MMIO barriers between ssi_base and
  xip_mem in XIP paths
- [Low] spi: dw-g2: unused xip_phys field in struct dw_spi_g2
--

commit 88f6be284a9bfec1c02b5e8bdf04f7d95654baf0
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for memory-mapped XIP

This commit adds spi-mem direct mapping support to the Synopsys DWC SSI
v2.02a driver using an optional memory-mapped XIP window, with sysfs
attributes to toggle XIP, continuous-transfer, and prefetch modes.

> diff --git a/Documentation/ABI/testing/sysfs-driver-spi-dw-g2 b/Documenta=
tion/ABI/testing/sysfs-driver-spi-dw-g2
> new file mode 100644
> index 0000000000000..198ef2992c8ea
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-spi-dw-g2
> @@ -0,0 +1,31 @@
> +What:		/sys/bus/platform/devices/<dev>/xip_mode
> +Date:		December 2026
> +KernelVersion:	7.5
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
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	Prakriti Sharma <prakriti@synopsys.com>
> +Description:	(RW) Enables XIP continuous-transfer mode, where the
> +		controller omits the command on sequential reads while chip
> +		select stays asserted. The attached flash must support
> +		continuous read. Writing 1 fails with -EINVAL unless
> +		xip_mode is 1. Defaults to 0.
> +
> +What:		/sys/bus/platform/devices/<dev>/xip_prefetch_mode
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	Prakriti Sharma <prakriti@synopsys.com>
> +Description:	(RW) Enables XIP hardware prefetch of the next line after a
> +		completed XIP access. Writing 1 fails with -EINVAL unless
> +		xip_mode is 1. Defaults to 0.

[Severity: Medium]
Should xip_continuous_mode and xip_prefetch_mode be per-CS rather than
controller-wide?

The controller supports up to four native chip selects with dedicated
per-CS XIP_CTRL registers, and both continuous read and prefetch depend on
the attached flash.  Storing these flags as single booleans in struct
dw_spi_g2 means dw_spi_g2_xip_setup() applies CONT_XFER_EN and PREFETCH_EN
to every chip select on a multi-CS bus (for example, a continuous-read
SPI-NOR on CS0 and a SPI-NAND on CS1), risking broken reads on sibling
flashes and locking in a controller-global ABI.

The commit message also says "per-CS XIP state is protected by a driver
lock", whereas the state protected by dws->xip_lock is controller-wide.

[ ... ]

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> index fec19eac22e65..db4ea5c812018 100644
> --- a/drivers/spi/spi-dw-g2-core.c
> +++ b/drivers/spi/spi-dw-g2-core.c

[ ... ]

> @@ -290,6 +326,26 @@ static void dw_spi_g2_controller_reset(struct dw_spi=
_g2 *dws)
>  				       dws->rx_sample_dly[dws->cs]);
>  }
> =20
> +/* True if the access fits the XIP window and XIP is enabled */
> +static bool dw_spi_g2_dirmap_use_xip(struct dw_spi_g2 *dws,
> +				     struct spi_mem_dirmap_desc *desc,
> +				     u64 offs, size_t len)
> +{
> +	u64 start =3D desc->info.offset + offs;
> +
> +	return dws->use_xip && dws->xip_mem && start < dws->xip_len &&
> +	       len <=3D dws->xip_len - start;
> +}

[Severity: Medium]
Does requiring len <=3D dws->xip_len - start demote the entire in-window
prefix of a window-crossing read to the FIFO path?

When a flash is larger than dws->xip_len, spi_nor_read() passes the full
remaining length to spi_mem_dirmap_read() and updates from +=3D ret and
len -=3D ret after each chunk, so start + len stays above dws->xip_len for
every iteration inside [0, dws->xip_len).  That sends the whole in-window
prefix through <=3D256-byte FIFO polling in dw_spi_g2_dirmap_read_fifo()
instead of 64 KB XIP reads, contradicting the commit message's statement
that reads are split to stay inside the window.

For reads, checking start < dws->xip_len and clamping len to
dws->xip_len - start in dw_spi_g2_dirmap_read_xip() would keep the
in-window prefix on XIP.

[ ... ]

> +	if (op.dummy.nbytes &&
> +	    op.addr.nbytes + op.dummy.nbytes <=3D 4 &&
> +	    op.dummy.buswidth =3D=3D op.addr.buswidth &&
> +	    op.dummy.dtr =3D=3D op.addr.dtr) {
> +		dummy_shift =3D op.dummy.nbytes * 8;
> +		op.addr.nbytes +=3D op.dummy.nbytes;
> +		op.dummy.nbytes =3D 0;
> +	}

[Severity: Medium]
Can folding dummy bytes into op.addr.nbytes cause bus contention on
multi-wire SDR reads and violate the DDR wait-cycle requirement?

On multi-wire bidirectional reads such as Winbond SPI-NAND 1S-4S-4S or
1S-2S-2S cache reads (2-byte address plus 1 or 2 dummy bytes), this drives
zeros onto the I/O lines through the turnaround phase with WAIT_CYCLES=3D0
instead of tri-stating the bus, diverging from dw_spi_g2_exec_mem_op()
which never folds dummy bytes.

Checking op.dummy.dtr =3D=3D op.addr.dtr also matches 1S-xD-xD DTR reads wh=
ere
addr.nbytes + dummy.nbytes <=3D 4, clearing op.dummy.nbytes to 0 and
violating the at-least-one wait-cycle constraint enforced by
dw_spi_g2_supports_mem_ops().

[ ... ]

> +	src =3D (u8 __iomem *)dws->xip_mem + desc->info.offset + offs;
> +
> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_SER, BIT(dws->cs));
> +	dw_spi_g2_enable(dws, true);
> +
> +	memcpy_fromio(buf, src, len);
> +
> +	/*
> +	 * Let a prefetch or continuous-mode cycle finish, then disable the
> +	 * controller before deselecting XIP.
> +	 */
> +	ret =3D dw_spi_g2_wait_idle(dws);
> +	dw_spi_g2_enable(dws, false);

[Severity: Medium]
Are cross-aperture MMIO barriers missing between dws->regs and
dws->xip_mem here and in dw_spi_g2_dirmap_write()?

Both regions are mapped separately with devm_ioremap_resource() (posted
Device-nGnRE on arm64, where memcpy_fromio() uses raw loads without
barriers).  Without a readback of dws->regs after dw_spi_g2_enable(dws,
true), the enable write can still be posted when the first xip_mem access
arrives; without a trailing rmb() after memcpy_fromio() (or wmb() after
the writeb() loop in dw_spi_g2_dirmap_write()), dw_spi_g2_wait_idle() and
dw_spi_g2_enable(dws, false) on dws->regs can overtake the final XIP
transfer, corrupting reads or dropping the last written byte.

[ ... ]

> +	{
> +		const u8 *src =3D buf;
> +		size_t i;
> +
> +		for (i =3D 0; i < len; i++)
> +			writeb(src[i], dst + i);
> +	}

[Severity: High]
Does routing SPI-NAND writes through this per-byte writeb() loop introduce
a ~4x write throughput regression compared to the indirect FIFO path?

Because xip_mode defaults to 1 whenever xip_mem is present, every SPI-NAND
page write from spinand_write_to_cache_op() takes this path.  Both paths
use 1-1-1 standard SPI at the same clock divider, but pushing one byte per
AHB beat turns a 2,112-byte (2K+64) page write from 9 FIFO-burst
transactions (2,139 wire bytes) into 2,112 standalone 4-byte transactions
(8,448 wire bytes) and 2,112 ordered writeb() barriers while holding
xip_lock.

Keeping SPI-NAND writes on the indirect FIFO path (or rejecting
SPI_MEM_DATA_OUT with -EOPNOTSUPP in dw_spi_g2_dirmap_create()) avoids the
regression while keeping XIP reads enabled.  The kernel-doc for
dw_spi_g2_dirmap_write() also inaccurately states it uses 8/16/32-bit data
frame sizes for optimal performance.

[ ... ]

> diff --git a/drivers/spi/spi-dw-g2-mmio.c b/drivers/spi/spi-dw-g2-mmio.c
> index a851088fc3c5d..b5853c14c58fc 100644
> --- a/drivers/spi/spi-dw-g2-mmio.c
> +++ b/drivers/spi/spi-dw-g2-mmio.c

[ ... ]

> @@ -48,6 +225,17 @@ static int dw_spi_g2_mmio_probe(struct platform_devic=
e *pdev)
>  	if (IS_ERR(dws->regs))
>  		return PTR_ERR(dws->regs);
> =20
> +	/* XIP memory region for direct mapping */
> +	mem =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "xip_mem");
> +	if (mem) {
> +		dws->xip_mem =3D devm_ioremap_resource(dev, mem);
> +		if (IS_ERR(dws->xip_mem))
> +			return dev_err_probe(dev, PTR_ERR(dws->xip_mem),
> +					     "failed to map xip_mem\n");
> +		dws->xip_phys =3D mem->start;
> +		dws->xip_len =3D resource_size(mem);
> +	}

[Severity: Low]
Is dws->xip_phys read anywhere in the driver?  It looks write-only and can
be dropped from struct dw_spi_g2 along with this assignment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218071053.1274=
77-1-prakriti@synopsys.com?part=3D5
