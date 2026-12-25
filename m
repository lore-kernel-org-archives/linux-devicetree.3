Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178473;
	b=YNqFK6u8iMXgyqxsCAb/5CgyOk+yMV4oTMC/hQz9ENKSbFdzSD8OBFGJXH91HeK4m943
	 qMQdtLtsiMkxGilZs5F0tIIp3eRNefPfZblbgK/uLSvGEOxCaVJ15vzkPKUHKXCAXTqZo
	 3pszRDUKHQE20OFKChzlIksyh6LlkgT7i5khUo9kMjesHuJvBvz7U2IwOxPN/HKJgpwPC
	 ZAOw7nP8qqe3e+8wLNVCa2mkO/fylgF0SpwRs/2NUFXtZKA3BnRJ/cdWVFYyKbyvATj0+
	 Zuj3sG0Ec8PPUEHbmaC91df3sCwVR4kKooLk7TQFBPhUeJeYaQduwTL3Fdq00Q279Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IzeOl0uNkAHC8Wekr6BFEzuJkSR/5eY/LCvuMqmEVj8=;
	b=qICTKR2giEOt01l98ZbaK8qgUQBNQzERtjAkMTjhPuHZhnZrOpR25/m4fmiiao/sK9D0
	 ANrWfQIcJT+6Jlbs0cGKy4pzHL1e1eqNu2cYGcVy/MTcOhIHJkv7B8arPC6PW+GD8i9bA
	 fbUN8OmVpBLTshW7PlJJCfAYmZh0rq7Z70l0+Bg3OJXMaN63+MqQstrCdsEmTeI1djFRO
	 bbInD+QP7zZmVtPBjxZp7JlCvDYIKohQb4Ih0oa3bb5qFVm+rUqrjb9qbWCwhnI0R833u
	 b/AhPhu7b3hVFm+nyqwfP6hnaemPmlaiqmf4yGw3vFMmmFLnJWr5Vm/nE08bLDAFlvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOZotUZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A978F606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 06:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOZotUZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6371F000D9;
	Fri, 25 Dec 2026 06:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798178473;
	bh=IzeOl0uNkAHC8Wekr6BFEzuJkSR/5eY/LCvuMqmEVj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eOZotUZE4jtRFdb131++Fwk4KBh45xT6IykFaVKtaBNHpLugsVIMEOPqmFsHH6FV8
	 105jq+jXmH7RihTzYQAXz/ZNJf7Dzcq5YxUFLTHqaZfibC2bCtSAOQ6B4TMSbtBGO0
	 EJN/JnUmRRYGRVspPVz0FjPIMxrPVTKPy8Vv4/kZPgtU0z+qj5TPf3PpHRVC09Iznc
	 aNBfGvHzUJsIWhGjTu0spdZvmhVTO0z/Q/Z4l2AEQ6Ak2arFAT3S5hz+R/0aBbjI7o
	 2lJVF5poftsaKQyxZl6LTcpTZRmO9cys+5ZRV5RN+7RT7xqkvBfm8LdxTaJg3R6Nrc
	 r3Du2RcsatGLQ==
Message-ID: <sashiko-outbox-287939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/5] spi: dw-g2: Add support for memory-mapped XIP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225045916.410247-6-prakriti@synopsys.com>
References: <20261225045916.410247-1-prakriti@synopsys.com>
 <20261225045916.410247-6-prakriti@synopsys.com>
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
Date: Fri, 25 Dec 2026 06:01:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] spi: dw-g2: 4x SPI-NAND write regression in
  dw_spi_g2_dirmap_write()
- [Medium] spi: dw-g2: missing MMIO barriers in dw_spi_g2_dirmap_write()
- [Medium] spi: dw-g2: XIP read throughput regression and stall in
  dirmap_read_xip()
--

commit 2132a4caaf96dc6c5b00f3e24891e4a2acc0cb57
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for memory-mapped XIP

This commit adds spi-mem direct mapping support for the Synopsys DWC SSI
v2.02a controller using an optional xip_mem register window, with fallback
to the indirect FIFO paths and sysfs controls for XIP mode, continuous
mode, and prefetch mode.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> index f37f74159cc89..5c36b84896ee4 100644
> --- a/drivers/spi/spi-dw-g2-core.c
> +++ b/drivers/spi/spi-dw-g2-core.c

[ ... ]

> @@ -1121,6 +1196,555 @@ static int dw_spi_g2_indirect_write(struct dw_spi=
_g2 *dws,

[ ... ]

> +static ssize_t dw_spi_g2_dirmap_read_xip(struct dw_spi_g2 *dws,
> +					 struct spi_mem_dirmap_desc *desc,
> +					 u64 offs, size_t len, void *buf)
> +{
> +	u64 start =3D desc->info.offset + offs;
> +	u8 __iomem *src;
> +	u32 ctrlr0;
> +	int ret;
> +
> +	len =3D min_t(u64, len, min_t(u64, DW_G2_MAX_CHUNK, dws->xip_len - star=
t));

[ ... ]

> +	memcpy_fromio(buf, src, len);

[Severity: Medium]
Can enabling XIP by default with continuous and prefetch modes off regress
flash read throughput and stall the CPU?

dw_spi_g2_mmio_probe() defaults use_xip to true while leaving continuous
and prefetch modes off, and maps xip_mem as uncached non-gathering MMIO.
Each 4-byte or 8-byte load in memcpy_fromio() then issues a full SPI
transaction instead of a 256-byte FIFO burst, roughly 2x to 6x slower.

In addition, memcpy_fromio() copies up to DW_G2_MAX_CHUNK (64 KiB) with no
cond_resched() while holding ctlr->bus_lock_mutex, ctlr->io_mutex, and
dws->xip_lock, which can stall the CPU for tens to hundreds of
milliseconds on non-preemptible kernels.

[ ... ]

> + * Performs direct memory-mapped write using XIP mode. The controller
> + * automatically sends the configured command and address for each acces=
s.
> + * Supports 8/16/32-bit data frame sizes for optimal performance.

[ ... ]

> +static ssize_t dw_spi_g2_dirmap_write(struct spi_mem_dirmap_desc *desc,
> +				      u64 offs, size_t len, const void *buf)
> +{

[ ... ]

> +	if (!dws->is_nand[dws->cs] ||
> +	    !dw_spi_g2_dirmap_use_xip(dws, desc, offs) ||
> +	    len > dws->xip_len - (desc->info.offset + offs)) {

[ ... ]

> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_WR_SER, BIT(dws->cs));
> +	dw_spi_g2_enable(dws, true);

[ ... ]

> +	{
> +		const u8 *src =3D buf;
> +		size_t i;
> +
> +		for (i =3D 0; i < len; i++)
> +			writeb(src[i], dst + i);
> +	}

[Severity: High]
Does routing SPI-NAND writes through this per-byte writeb() loop cause a
~4x write throughput regression?

Both write paths use 1-1-1 standard SPI, but each writeb() emits a
standalone 4-byte (cmd + addr + 1-byte data) transaction.  A 2,112-byte
page from spinand_write_to_cache_op() therefore takes 2,112 transactions
and 8,448 wire bytes instead of 9 FIFO bursts and 2,139 wire bytes.

The loop also runs for the full page without chunking or cond_resched()
while holding ctlr->bus_lock_mutex, ctlr->io_mutex, and dws->xip_lock.
Routing SPI-NAND writes through the indirect FIFO path, as already done
for SPI-NOR, would avoid this regression.

Also, the kernel-doc above still claims support for 8/16/32-bit data frame
sizes for optimal performance, which contradicts this writeb() workaround.

> +
> +	ret =3D dw_spi_g2_wait_idle(dws);
> +
> +	/* Disable the controller before deselecting XIP write */
> +	dw_spi_g2_enable(dws, false);
> +	dw_spi_g2_writel(dws->regs, DW_SPI_G2_XIP_WR_SER, 0);

[Severity: Medium]
Are MMIO ordering barriers missing around the xip_mem writes here?

dws->regs and dws->xip_mem are separate MMIO mappings.  Unlike
dw_spi_g2_dirmap_read_xip(), this path neither reads back DW_SPI_G2_SSIENR
after dw_spi_g2_enable(dws, true) nor orders the final writeb() before
dw_spi_g2_wait_idle() polls DW_SPI_G2_SR.

On arm64, writeb() has no post-write barrier and readl() has no pre-read
barrier, so posted writes across the two apertures can reorder.  The first
writeb() can reach xip_mem before SSIENR lands, or DW_SPI_G2_SR can report
idle before the last byte reaches the XIP engine, dropping programmed bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225045916.4102=
47-1-prakriti@synopsys.com?part=3D5
