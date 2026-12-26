Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274067;
	b=sD12wnpAzpafIUD01QMghyvsIQ/gxWxhriTiAkN8ORRdjBzn5xU4oALGgyXZoKwqtAM6
	 t3ou0ELCl5QpzwQWtNkS3U6m74G5l52x6NqGEppd6Xk3DskuUq15zqcJz3HjVwaEI7ar4
	 wmEN43kVeHKTfBZ7hpltO6egcENU9A1o+g2uDERU3D3cfCKg/d/d95BMPTPUX4WJex1Vu
	 FW1hDlLBe90rvDVfOq6z2fXCTQJWUK/FrD758LX3sTHEXtVwYGQwUCTsehfJS0lwgD1CP
	 blqPIrZ/Rw00gitqvcqIDrhT2C6K0ONqBqwyqrELn5/hqz1IL+XVA7r3HEk46wZOPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xu+A/kwhfyNqGRnw9ug47yn/LHiGl0rrizSqPX2+Q4w=;
	b=aFU9aAmTfc35zZJ2njC4fsvWo+TJB88y4saDQB4TtHM3UhIPHM7+eelbO6aXYN/4vAPy
	 4r3VJerHJu6XYHycN+ZAPyXKpztGQ9IIVdvouWolVf0ZT6mSp7NwsxFGSnsu2Ca9zIwGZ
	 1caOP/Ebpue7GKcrP4O+DofO+Zq2Nv+7n6ujNuLoL0QRqTTmrHruKRRGOe1HH+uaA4lIg
	 cIiGfmZnd/9bJXeHFTkdOVSbszagq0wM6Jlt1fCgVgKRV5Ds8hvk/ufHc7SDowQ9c7Bti
	 3csnhKuvjz02N7Ou/mvj148+0PzpIVCJnlOjR4LUSsYfIyiFQZ1zL3fzMtiV3Wq+rKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAMyngdY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99759606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAMyngdY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 168481F000DA;
	Sat, 26 Dec 2026 08:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798274067;
	bh=xu+A/kwhfyNqGRnw9ug47yn/LHiGl0rrizSqPX2+Q4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cAMyngdYHVQ0gUpTnXsAzOahDv5UASxaSKJVMjVtMccELlUiL1QkgFRRrziDwNRXm
	 iHuaoQ3Rxhh5cvBg3PWiLaV5lDX0JQhBkTEXdvUsJhvvk0HZPQBJ9LhufhfA4ckpyJ
	 JW3NDa+Sqc8Bad2zcyke/ElGamEdiPINGx887zPjnpc416tGCGIcFU9R+p6E+ncJ1T
	 pSsHH6P5p+mptplUJgJIlED/ymPaz2uQ1prA3OM1dLN+fD8I/oAO0Y50mVC3VcYNt0
	 61urrCb74QPaWnJKMOO4M92yrYX341E0xmp7gbfU+gfhrm6D9gbepPhSqqcaXZJxG7
	 OSizmqM2lyfeA==
Message-ID: <sashiko-outbox-288754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] bus: Add Altera AXI Timeout Bridge driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vyacheslav Yurkov" <V.Yurkov.EXT@bruker.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-feature-timeout-ip-v5-2-8bdfccb30891@bruker.com>
References: <20261226-feature-timeout-ip-v5-0-8bdfccb30891@bruker.com>
 <20261226-feature-timeout-ip-v5-2-8bdfccb30891@bruker.com>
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
Date: Sat, 26 Dec 2026 08:34:26 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] bus: altera-timeout-bridge: NULL deref in probe when
  CONFIG_SYSFS=3Dn
- [Medium] bus: altera-timeout-bridge: missing readback flush for
  level-triggered IRQ ack
- [Low] MAINTAINERS: broken DT binding path for Altera AXI Timeout
  Bridge
- [Low] bus: altera-timeout-bridge: ABI doc 0x0 contradicts 0x%016llx
  format
- [Low] bus: altera-timeout-bridge: race between irq_count and
  last_timeout_address
- [Low] bus: altera-timeout-bridge: stale pending IRQ not cleared before
  request_irq
- [Low] bus: altera-timeout-bridge: NULL deref in probe when
  dev->of_node is NULL
--

commit f019cdcd728009e38663d714f07799f009b88535
Author: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>

bus: Add Altera AXI Timeout Bridge driver

This commit adds a platform bus driver for the Altera AXI Timeout Bridge
that populates child devices behind the bridge, handles timeout interrupts,
and exposes irq_count and last_timeout_address via sysfs.

> diff --git a/Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge=
 b/Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge
> new file mode 100644
> index 0000000000000..7af69e74668f8
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge
> @@ -0,0 +1,21 @@

[ ... ]

> +Description:
> +        (RO) Address of the most recent transaction that timed
> +        out, reported as the translated CPU address, formatted as
> +        a hexadecimal number with a 0x prefix. Reads 0x0 until
> +        the first timeout occurs.

[Severity: Low]
Does this contradict last_timeout_address_show(), which formats the address
with "0x%016llx\n"?  Before the first timeout it returns
0x0000000000000000 rather than 0x0, so either the driver should use
"0x%llx\n" or the ABI doc should describe the 16-digit zero-padded format.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index f5e41ccacbdbd..80c1f374bcc33 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1004,6 +1004,13 @@ ALPS PS/2 TOUCHPAD DRIVER
>  R:	Pali Roh=C3=A1r <pali@kernel.org>
>  F:	drivers/input/mouse/alps.*
> =20
> +ALTERA AXI TIMEOUT BRIDGE DRIVER
> +M:	Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
> +S:	Maintained
> +F:	Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge
> +F:	Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-1.0.yaml
> +F:	drivers/bus/altera-timeout-bridge.c

[Severity: Low]
As reported by kernel test robot on v4 [1], this file does not exist in the
tree.  The actual Devicetree binding is
Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-22.2.yaml.

> diff --git a/drivers/bus/altera-timeout-bridge.c b/drivers/bus/altera-tim=
eout-bridge.c
> new file mode 100644
> index 0000000000000..61d49b4023a7a
> --- /dev/null
> +++ b/drivers/bus/altera-timeout-bridge.c
> @@ -0,0 +1,183 @@

[ ... ]

> +static irqreturn_t altera_timeout_bridge_isr(int irq, void *data)
> +{
> +	struct altera_timeout_bridge_data *driver_data =3D data;
> +	u64 raw, addr;
> +
> +	atomic_inc(&driver_data->irq_count);
> +
> +	/* Read and print the timed-out address. If the ADDRESS_WIDTH of more
> +	 * than 32 bits, two CSR reads (from addresses 0x8 and 0xc) are
> +	 * required to get the complete address, given that the data width
> +	 * of the CSR interface is only 32 bits wide.
> +	 */
> +	raw =3D lo_hi_readq(driver_data->bridge_registers +
> +		ALTERA_TIMEOUT_BRIDGE_REG_TIMED_OUT_ADDRESS_LO);
> +	addr =3D driver_data->range.cpu_addr +
> +		(raw - driver_data->range.bus_addr);
> +
> +	spin_lock(&driver_data->lock);
> +	driver_data->last_timeout_address =3D addr;
> +	spin_unlock(&driver_data->lock);

[Severity: Low]
Can a sysfs reader observe the incremented irq_count before
last_timeout_address is updated?

CPU0                              CPU1
altera_timeout_bridge_isr()
  atomic_inc(&irq_count)
  lo_hi_readq(...)
                                  irq_count_show() -> reads 1
                                  last_timeout_address_show()
                                    spin_lock_irqsave(&lock)
                                    reads 0x0000000000000000  <-- stale
                                    spin_unlock_irqrestore(&lock)
  spin_lock(&lock)
  last_timeout_address =3D addr
  spin_unlock(&lock)

Updating a plain unsigned int irq_count under driver_data->lock alongside
last_timeout_address, and reading it under the same lock in
irq_count_show(), would keep the two attributes consistent.

> +	dev_err_ratelimited(driver_data->dev, "timeout at 0x%llx\n", addr);
> +
> +	/* Reset IRQ status in the bridge */
> +	writel(0x1,
> +		driver_data->bridge_registers +
> +		ALTERA_TIMEOUT_BRIDGE_REG_IRQ_STATUS_RESET);
> +	/* notify the user space */
> +	sysfs_notify_dirent(driver_data->irq_node);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Can this level-triggered interrupt re-enter immediately because the posted
writel() is not flushed before returning IRQ_HANDLED?

On ARM and ARM64, ioremap() allows posted writes, so the clear write may
not reach the FPGA fabric before GIC EOI runs.  Because the ISR does not
check a hardware status bit, re-entry double-counts irq_count and sends
duplicate poll() notifications; an MMIO readback flushes the clear write.

Clearing IRQ_STATUS_RESET after dev_err_ratelimited() rather than right
after lo_hi_readq() also keeps the hardware latch held across console
logging, widening the window where a concurrent timeout can be lost.

[ ... ]

> +	ret =3D of_range_parser_init(&parser, dev->of_node);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "invalid ranges\n");

[Severity: Low]
Can this dereference a NULL dev->of_node if a non-OF platform device is
bound via driver_override?  of_range_parser_init() calls
of_n_addr_cells(node), which dereferences node->parent without a NULL
check; returning -ENODEV when !dev->of_node avoids the oops.

[ ... ]

> +	ret =3D devm_device_add_group(dev, &altera_timeout_bridge_sysfs_group);
> +	if (ret)
> +		return ret;
> +
> +	driver_data->irq_node =3D sysfs_get_dirent(dev->kobj.sd, "last_timeout_=
address");
> +	if (!driver_data->irq_node)
> +		return -ENOENT;

[Severity: Medium]
Will sysfs_get_dirent() crash or abort probe when CONFIG_SYSFS is disabled?

ALTERA_TIMEOUT_BRIDGE does not depend on SYSFS in Kconfig.  When
CONFIG_SYSFS=3Dn, devm_device_add_group() is a no-op leaving dev->kobj.sd
NULL, so sysfs_get_dirent() passes NULL to kernfs_find_and_get_ns() ->
kernfs_root(), causing a NULL pointer dereference under CONFIG_KERNFS=3Dy.

When CONFIG_KERNFS=3Dn as well, sysfs_get_dirent() returns NULL and probe
fails with -ENOENT before calling devm_of_platform_populate(), leaving all
child FPGA peripherals unpopulated.  Either add depends on SYSFS in
Kconfig, or skip sysfs_get_dirent() and sysfs_notify_dirent() when NULL.

[ ... ]

> +	irq =3D platform_get_irq(pdev, 0);
> +	if (irq < 0)
> +		return irq;
> +
> +	ret =3D devm_request_irq(dev, irq,
> +			       altera_timeout_bridge_isr,
> +			       0,
> +			       dev_name(dev),
> +			       driver_data);

[Severity: Low]
Should any stale pending timeout interrupt in
ALTERA_TIMEOUT_BRIDGE_REG_IRQ_STATUS_RESET be cleared and flushed before
devm_request_irq()?

If a timeout was already latched before probe (for example during boot or
while unbound), the level-triggered ISR fires immediately inside
devm_request_irq(), setting irq_count to 1 and last_timeout_address to the
stale address in contradiction with the documented sysfs ABI.

[1] https://lore.kernel.org/r/20261225012709.NGT7veSL-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-feature-ti=
meout-ip-v5-0-8bdfccb30891@bruker.com?part=3D2
