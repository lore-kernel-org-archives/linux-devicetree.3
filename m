Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105604;
	b=YatDgPZay8Z2HqONgme6uO4+mQ9avlCgOT6Xr3Qp0obTf2WlSsScpgqWSTFU2S6yPNmu
	 O+elRmRXgEjjnCZSB7nhs6Ob3JCOJJ26JVXnvPmjBFKIMSFmgbeJoiialEL/64g3cqFMk
	 GU5az+p9FZjcmeqLZyj92KYh8XdG2hnQDoPM3OLbupITR0IosezBOCyQ8TTT+60XRxqfa
	 EHEqesVohR5jkAdAc5Sd9MUKWNsQL7MwykKK2xJmbJfOqZEX+xedggFl0n/ERSnCYA53k
	 pXrkpLKtGzTFeVCrDgYxqzDEyfTO15fHuu38WFOlsOOoWQnDGSgqLQ1wL+f1HFbDwsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ix5WaU17JRWP+Rob0Xi+lQYsBy1fSuDjE0OkZBAZLus=;
	b=v46YD1hAVGbcnqaJQNleqsC7agclfqpFa7Pk5arY64cHnl7StX5n5/N4lhvx5iE7HmiG
	 K22Ucu5JmBSdxsZ13dnC8o0ePI90MbCZ1cgvxiXZMnXuzThWzLk5N3KSwSlEcBDGw2nsK
	 4O1opojwmISO+S5sHB4KgrVyMA+r/72RKHrSnaC2+ouZBfU/S+60iT+nIorMNhZhxa3Wi
	 t77rGUJ3IQVHDpSlvYeIkElUGDWSqTnBehWNNS7CKGdxIfm8RbPDxenVwCFCfAZYUGCRB
	 SraNVSVw59A25UOBEVmc5ju4/sxOCgmw7ueaz3RkWqYqnx28hbWTeLxdnMIsNVqut6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewzk3LEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCA7606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewzk3LEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885D01F000D9;
	Thu, 24 Dec 2026 09:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105603;
	bh=ix5WaU17JRWP+Rob0Xi+lQYsBy1fSuDjE0OkZBAZLus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ewzk3LEMzst4n2Y0+JroXWfN2kkN6DQor45f1oUEit6CtO6gUZrwBb/WzWKDZiq7N
	 STSvujHmXU4AXJDBJANTL7cwn/in+Q6TcfqIwWtjJfNWz3a30fJ2wCIKIZEZ8Zujmu
	 9MIw8Kb7uBsajv0u945ullYWTUMK1g7dv2pyI8++SYPehiMBse56pKvuNqYdkRY4Xn
	 lvvUgPuoPuE4HErluw5uSVuM3iWOkaOqRas22M0v962EiPG5UksrCEsOdla0NYtuQG
	 fG2cCovwl2v6eP80uLHnhZOSiXLVD5UB8IioZ5/3B2NOAW4absMdOnZpt4qLLHSzE7
	 WSvXEGNJMAHvA==
Message-ID: <sashiko-outbox-287158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] bus: Add Altera AXI Timeout Bridge driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vyacheslav Yurkov" <V.Yurkov.EXT@bruker.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-feature-timeout-ip-v4-2-aa195b1a6542@bruker.com>
References: <20261224-feature-timeout-ip-v4-0-aa195b1a6542@bruker.com>
 <20261224-feature-timeout-ip-v4-2-aa195b1a6542@bruker.com>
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
Date: Thu, 24 Dec 2026 09:46:43 +0000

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
- [Low] bus: altera-timeout-bridge: NULL deref if probed without
  dev->of_node
- [Low] bus: altera-timeout-bridge: stale pending IRQ not cleared before
  probe request
--

commit 3285857a4553df804af5c5d77aee4e56ef2d250e
Author: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>

bus: Add Altera AXI Timeout Bridge driver

This commit adds a platform bus driver for the Altera AXI Timeout Bridge
that populates child peripherals behind the bridge and handles timeout
interrupts by exposing irq_count and last_timeout_address through sysfs.

> diff --git a/Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge=
 b/Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge
> new file mode 100644
> index 0000000000000..7af69e74668f8
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge
> @@ -0,0 +1,21 @@

[ ... ]

> +What:       /sys/bus/platform/devices/<dev>/last_timeout_address
> +Date:       October 2026
> +KernelVersion:  7.5
> +Contact:    Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
> +Description:
> +        (RO) Address of the most recent transaction that timed
> +        out, reported as the translated CPU address, formatted as
> +        a hexadecimal number with a 0x prefix. Reads 0x0 until
> +        the first timeout occurs.

[Severity: Low]
Does this match what last_timeout_address_show() actually outputs?
last_timeout_address_show() formats the value with "0x%016llx\n", so it
prints 0x0000000000000000 rather than 0x0 before the first timeout.
Either the format string should use "0x%llx\n" or the ABI documentation
should specify 16-digit zero-padded hex.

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
The devicetree binding file in the tree is
Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-22.2.yaml,
not altr,axi-timeout-bridge-1.0.yaml, so scripts/get_maintainer.pl will
not match the binding to this entry.

> diff --git a/drivers/bus/altera-timeout-bridge.c b/drivers/bus/altera-tim=
eout-bridge.c
> new file mode 100644
> index 0000000000000..cba7ab24e35c4
> --- /dev/null
> +++ b/drivers/bus/altera-timeout-bridge.c
> @@ -0,0 +1,184 @@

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

irq_count is incremented before lo_hi_readq() and read in
irq_count_show() without driver_data->lock:

CPU0                               CPU1
altera_timeout_bridge_isr()
  atomic_inc(&irq_count)
  lo_hi_readq(...)
                                   irq_count_show()  <-- sees 1
                                   last_timeout_address_show()
                                     spin_lock_irqsave(&lock, ...)
                                     reads 0         <-- stale address
                                     spin_unlock_irqrestore(&lock, ...)
  spin_lock(&lock)
  last_timeout_address =3D addr
  spin_unlock(&lock)

Updating a plain unsigned int irq_count alongside last_timeout_address
under driver_data->lock, and reading it under the same lock in
irq_count_show(), keeps the two attributes consistent.

[ ... ]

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
Can this posted writel() allow a spurious interrupt re-entry on the
level-triggered IRQ line?

Because devm_platform_ioremap_resource() maps the registers with posted
writes on ARM and ARM64, the clear write may still be in flight across
the HPS-to-FPGA bridge when the handler returns and the GIC issues EOI.
With IRQ_TYPE_LEVEL_HIGH, the still-asserted line immediately re-triggers
altera_timeout_bridge_isr(), which unconditionally increments irq_count
and sends a duplicate sysfs_notify_dirent() wakeup.

Performing a readl() from the bridge registers after clearing the status
flushes the posted write before returning.

[ ... ]

> +	ret =3D of_range_parser_init(&parser, dev->of_node);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "invalid ranges\n");

[Severity: Low]
Can of_range_parser_init() trigger a NULL pointer dereference if
dev->of_node is NULL?

If a non-OF platform device with an IORESOURCE_MEM resource is bound to
this driver via sysfs driver_override, of_range_parser_init() ->
parser_init() -> of_n_addr_cells() dereferences np->parent without a
NULL check.  Returning -ENODEV when dev->of_node is NULL avoids the oops.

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
What happens here when CONFIG_SYSFS is disabled?

ALTERA_TIMEOUT_BRIDGE has no Kconfig dependency on SYSFS.  When
CONFIG_SYSFS=3Dn, devm_device_add_group() is a no-op stub and dev->kobj.sd
remains NULL.  With CONFIG_KERNFS=3Dy (such as when CONFIG_CGROUPS=3Dy),
sysfs_get_dirent() passes that NULL parent to kernfs_find_and_get_ns() ->
kernfs_root(), causing a NULL pointer dereference.  With CONFIG_KERNFS=3Dn,
sysfs_get_dirent() returns NULL and probe fails with -ENOENT before
populating child devices.

Either depend on SYSFS in Kconfig, or guard sysfs_get_dirent(),
devm_add_action_or_reset(), and sysfs_notify_dirent() against a NULL
dirent.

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
Should ALTERA_TIMEOUT_BRIDGE_REG_IRQ_STATUS_RESET be cleared before
calling devm_request_irq()?

If a timeout was already latched before the driver was bound (for
example during bootloader execution or before a rebind), the
level-triggered interrupt fires immediately inside devm_request_irq(),
leaving irq_count at 1 and last_timeout_address holding the stale
pre-bind address in contradiction to the sysfs ABI documentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-feature-ti=
meout-ip-v4-0-aa195b1a6542@bruker.com?part=3D2
