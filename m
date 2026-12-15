Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343606;
	b=vXsHKhlnYVtTfhNMTN3+YWz03bQjqiUWY2pDru3Sf1/yqDuTaQuALjO1YdL8YyWzC8Ad
	 4TRt/pVNb2Fztnr79CHVBhMBgGHMJtsU91J6vpriuZQUWy3NiCFgbHmqX+COlMCKnlzxF
	 b58Kmqw4+hdU/RuximKQamJOifLzKAnjFnrrtx3iHrx4ENPRU//XIdqqho5OjYbMT/j5b
	 eXATdGNvIFezrJ0b9gDkvoj++aIbLnUu0GY2g0/w2d+mI05gP0nSGyAXtx9Gtc0hb2OOm
	 BO1xS7VALcZVgQHMUg2Nzwi8a5eBdQ/79gaR8w5LsW6YuDp+vlH+3heQqv/+xic8xIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OnADJ7S3d6aNtsCUcQbKNiron/AI6ujnNiKNWS4jdyY=;
	b=RLVmzUDMf6FqdMmWgwH+oa2lBUi0TTE3obe49bvK5ejK6Pq6K4Mv1S/BxbEgLJeUVYGu
	 k7+u+H0OMMPYFq8/m7Lhkp1PqH4U5gb3dYScCG56P0MoTo3QXeDyG3uzCdEZYBzsfyfin
	 e0IiQkAMoYxDfAKySzpIuqhnCIbK0XZhixj4359a02STqMhnm6BcLo7kxEJqDgYKjERCE
	 HKsQ4lKLiCaEln8zQmbwEzsfM+A181xCWhxIM7yae8hzUY+oHUwng5mVgUixY2iVRSyjI
	 Kw0XnGl1lffppCSAQotvlzLK2k/YA+DW15VciskzVV8rD0Z/1Uy+0ZLjsHYu3xyzJUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+pKT4L5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0BD606A32D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+pKT4L5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1951F00936;
	Tue, 15 Dec 2026 14:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343606;
	bh=OnADJ7S3d6aNtsCUcQbKNiron/AI6ujnNiKNWS4jdyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R+pKT4L51vzHH0UPTW4F6ww0ex+51Uo+wNtUeAisF3OwKsPTz+01hdpkyYna3+bP3
	 7gVvmdGNBs9hBUHGaPSBcj6GqPh9QiOfKi3YnIJRbUa4SnxkSuh/KsDLebg0b06MFI
	 H8nXz24m7rSvBF5/wpoQYt7bIhe3XQzRPVKX+i5uuyncs4uU1UaGX6BZa2wXDRCzle
	 PTtkCVpbbRx9LGEYnuAVLBM6Q2vIN8oM5Lht6XwRosI2sxSXNCfO5SZrf4aud4LqYA
	 1wIuzdH64aGGiuwqIRP+2AYlUKiPyh2GuSsxytXiujMB6cL1zXxhfy0mIZwpDTGi/0
	 sxfzgM29ltJpw==
Message-ID: <sashiko-outbox-270769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] soc: ti: Add TDA54 SCM configuration syscon
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Moteen Shah" <m-shah@ti.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215135147.1094419-5-m-shah@ti.com>
References: <20261215135147.1094419-1-m-shah@ti.com>
 <20261215135147.1094419-5-m-shah@ti.com>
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
Date: Tue, 15 Dec 2026 14:06:45 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] soc: ti: dangling syscon regmap UAF on tda54-mcu-sysconf module
  unload
- [Medium] soc: ti: unchecked NULL of_device_get_match_data() in
  tda54_scm_conf_probe()
- [Medium] soc: ti: cross-proxy RMW race in regmap_update_bits() on
  TDA54 SCM syscon
- [Medium] soc: ti: cross-proxy TOCTOU write drop on proxy-0 in
  tda54_scm_conf_claim()
- [Medium] soc: ti: missing resume PM callback to re-unlock LOCK_KICK on
  TDA54 SCM
- [Low] soc: ti: TI_TDA54_MCU_SYSCONF selects MFD_SYSCON without
  HAS_IOMEM
--

commit b137153c0654aded1ed28ff8dc49f69dbe1702a6
Author: Moteen Shah <m-shah@ti.com>

soc: ti: Add TDA54 SCM configuration syscon support

This commit adds the TDA54 SCM configuration syscon driver handling
proxy-based register access, lock/claim management, and K3 SoC info
registration, and adds the TDA54 JTAG part number to k3-socinfo.

> diff --git a/drivers/soc/ti/Kconfig b/drivers/soc/ti/Kconfig
> index 163aadd589d3a..ea5da6722da29 100644
> --- a/drivers/soc/ti/Kconfig
> +++ b/drivers/soc/ti/Kconfig
> @@ -82,6 +82,22 @@ config TI_PRUSS
>  	  processors on various TI SoCs. It's safe to say N here if you're
>  	  not interested in the PRU or if you are unsure.
> =20
> +config TI_TDA54_MCU_SYSCONF
> +	tristate "TI TDA54 SCM configuration controller"
> +	depends on ARCH_K3 || COMPILE_TEST
> +	depends on OF
> +	default m if ARCH_K3
> +	select MFD_SYSCON
> +	select TI_K3_SOCINFO

[Severity: Low]
Should TI_TDA54_MCU_SYSCONF depend on HAS_IOMEM?

MFD_SYSCON is enclosed in an if HAS_IOMEM block in drivers/mfd/Kconfig
and selects REGMAP_MMIO.  Enabling TI_TDA54_MCU_SYSCONF under
COMPILE_TEST on architectures without HAS_IOMEM (such as ARCH=3Dum) causes
an unmet direct dependencies warning for MFD_SYSCON.

[ ... ]

> diff --git a/drivers/soc/ti/tda54-mcu-sysconf.c b/drivers/soc/ti/tda54-mc=
u-sysconf.c
> new file mode 100644
> index 0000000000000..ce69a1e6bb7f7
> --- /dev/null
> +++ b/drivers/soc/ti/tda54-mcu-sysconf.c

[ ... ]

> +	if (scm->unclaimed_write_access) {
> +		if (readl(scm->base + status_reg) & BIT(bit))
> +			return -EBUSY;
> +
> +		return 0;
> +	}

[ ... ]

> +static int tda54_scm_conf_reg_write(void *context, unsigned int reg,
> +				    unsigned int val)
> +{
> +	struct tda54_scm_conf *scm =3D context;
> +	int ret;
> +
> +	ret =3D tda54_scm_conf_claim(scm, reg);
> +	if (ret)
> +		return ret;
> +
> +	writel(val, scm->base + reg);
> +
> +	return 0;
> +}

[Severity: Medium]
Can a concurrent claim from another proxy silently drop writes on
proxy-0?

Host0 (proxy-0)                   Host1 (proxy-1..7)
tda54_scm_conf_reg_write()
  tda54_scm_conf_claim()
    readl(status_reg) -> 0
                                  claims reg in hardware
  writel(val, scm->base + reg)    <-- rejected by hardware
  return 0

When ti,unclaimed-write-access is set, tda54_scm_conf_claim() only
checks CLAIM_STAT without taking ownership, and regmap's spinlock only
serializes local CPUs.  If a peer host or VM claims reg before the
writel(), hardware rejects the write and raises a proxy fault while
regmap_write() still returns 0.

> +
> +static const struct regmap_config tda54_scm_conf_regmap_cfg =3D {
> +	.reg_bits =3D 32,
> +	.val_bits =3D 32,
> +	.reg_stride =3D 4,
> +	.max_register =3D 0x3ffc,
> +	.fast_io =3D true,
> +	.reg_read =3D tda54_scm_conf_reg_read,
> +	.reg_write =3D tda54_scm_conf_reg_write,
> +};

[Severity: Medium]
Can regmap_update_bits() overwrite a concurrent update from another
proxy before claiming the register?

Host0 (proxy-1..7)                Host1 (proxy-0)
_regmap_update_bits()
  _regmap_read() -> orig
                                  modifies other bits of reg
  _regmap_write()
    tda54_scm_conf_claim() -> 0
    writel(tmp, scm->base + reg)  <-- clobbers Host1's update

Without a .reg_update_bits callback, _regmap_update_bits() reads the
register before tda54_scm_conf_reg_write() claims it.  While the
register is still unclaimed, another host can modify other bits in that
window and have its update silently overwritten.

Providing a .reg_update_bits callback that calls tda54_scm_conf_claim()
before reading, modifying, and writing would close this window.

[ ... ]

> +	/* Get register offsets from driver data (matched by compatible) */
> +	scm->pdata =3D of_device_get_match_data(dev);
> +
> +	regmap =3D devm_regmap_init(dev, NULL, scm, &tda54_scm_conf_regmap_cfg);
> +	if (IS_ERR(regmap))
> +		return PTR_ERR(regmap);
> +
> +	writel(TDA54_SCM_CONF_LOCK_KICK0_UNLOCK_VAL, scm->base + scm->pdata->lo=
ck_offset);
> +	writel(TDA54_SCM_CONF_LOCK_KICK1_UNLOCK_VAL, scm->base + scm->pdata->lo=
ck_offset + 4);

[Severity: Medium]
Can scm->pdata be NULL when dereferenced for lock_offset?

of_device_get_match_data() returns NULL if the device did not match via
of_match_table.  Even with suppress_bind_attrs set, an administrator can
still bind a non-matching platform device via sysfs driver_override and
drivers_probe, causing a NULL pointer dereference in probe.

> +
> +	/*
> +	 * There is no way to unregister a syscon regmap, so publish it only
> +	 * once nothing else in probe can fail.
> +	 */
> +	ret =3D of_syscon_register_regmap(dev->of_node, regmap);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to register syscon regmap\n");

[Severity: High]
As reported by Andrew Davis on v1 [1], can unloading the
tda54-mcu-sysconf module leave a dangling regmap pointer on syscon_list
and cause a use-after-free?

TI_TDA54_MCU_SYSCONF is tristate (default m on ARCH_K3) and uses
module_platform_driver(), which generates a module_exit callback.
Setting suppress_bind_attrs only hides sysfs bind/unbind and does not
prevent rmmod.

Because of_syscon_register_regmap() stores the raw regmap pointer on
syscon_list without a module reference or unregister path, unloading the
module frees regmap, scm, and the ioremapped base via devres and unmaps
the regmap callbacks while syscon_list still points to regmap.

Any consumer using that regmap then hits a use-after-free, and reloading
the module fails with -EEXIST.  Using builtin_platform_driver() (or
module_init() without module_exit()) would prevent unload while still
allowing the driver to be built as a module.

[ ... ]

> +static struct platform_driver tda54_scm_conf_driver =3D {
> +	.probe =3D tda54_scm_conf_probe,
> +	.driver =3D {
> +		.name =3D "k3-tda54-scm-conf",
> +		.of_match_table =3D tda54_scm_conf_of_match,
> +		.suppress_bind_attrs =3D true,
> +	},
> +};

[Severity: Medium]
Does tda54_scm_conf_driver need a resume_noirq PM callback to re-unlock
LOCK_KICK0 and LOCK_KICK1 after suspend/resume?

tda54_scm_conf_probe() unlocks the partition only once.  If the MCU SCM
loses context across low-power suspend and relocks LOCK_KICK0/LOCK_KICK1
(as on other K3 MCU/WKUP blocks like drivers/rtc/rtc-ti-k3.c), writes
after resume fail with -EBUSY on proxy-1..7 or drop silently on proxy-0.

Re-unlocking in a DEFINE_NOIRQ_DEV_PM_OPS resume_noirq callback would
ensure the window is unlocked before syscon consumers restore registers
in resume_noirq.

[1] https://lore.kernel.org/r/b5bc4c10-b364-4992-ae84-63e5b86771a3@ti.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215135147.1094=
419-1-m-shah@ti.com?part=3D4
