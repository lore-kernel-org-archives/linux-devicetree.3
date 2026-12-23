Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046563;
	b=uS/pZt6e+sGg81Cv+/mjSEIqAVly2ZGcPjeYR/5xNq7wvXBnCisiyvEP4sY5tRpIrBrO
	 eQv+jZk2RtA3OJ5aptluw9MDJd0H6twMlJN6KgP/Et2NDx78P4TuIZWB45yPUVEeFFxoo
	 M1tubTCEymD6etOon2dtRn28ajpmoY3y4AAS48bEE81LbDRnFpLM7FXHNznzrbU9Qd97P
	 0NzMOh5XmjBe6YkR1DJkq4ncnv1WZYcNETKVcryYjfBbQoKdOD/1kzIlUcWXTY5E8JARS
	 axhpQJQRl+sIwyX0X4MHuPeeFmQxID8x7TrI32QYdnZWpnNSAOtQOB0VBl2AwIIGLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+jk3qXNnna9FIL+3W41K8JBFhtHNwEVAu70UaVCCjFc=;
	b=Vdc0CwF89TblthjYL0OUGQh8OuzpsudWgGV7tVAqW2v0cUKrNJ6j5AlEroroECq1PSTD
	 a0roxCJWRulEF2C8AUvOOu5aU65Fx/TO3z83chXeQ9ysz3or9j51Zb9kGrVl+JZfpMVUr
	 n3cc0ffX10LDVMjeFl/yoCx9H2I73PaoukA67hI1yDDbbqp3E3WO1q7sjWli9iwLHfSmv
	 wuWI3i0mjmFKZ2vT/whsimZDwhBbsLq5wAG3O7nAayts7WkfWauoe3ZJUggQGNRAhkt02
	 dnqRh4vcWcbWOVO//EOPF0V4GEt5F2jgUhZp6rdUaqrgtTH+R8vGLldYgrSnvMXbUJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdOYIfRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF615606A338;
	Wed, 23 Dec 2026 17:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdOYIfRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925E71F000DD;
	Wed, 23 Dec 2026 17:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046562;
	bh=+jk3qXNnna9FIL+3W41K8JBFhtHNwEVAu70UaVCCjFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gdOYIfRh54jHLYQrU+SGKgLdbsxTncEqg1HM7GWjX4tTFhLG1RylMQieuTkutVnZk
	 G12G/Yv3MEUQU0dSp3+zWnyrOki5ZPJVJSQdJLe0XrNRa9lkCaE4Wju18fOu9g2HLb
	 R2bBtSZ0yCYo7HFGepgpGiJ68PdRR0rFjAQww/1hHb/35sngwvaYulgnVIebKeRH5d
	 cf1he/dJmb5XInbhIRdbMYlWYiMBzXSOSQU6eeeasKy+B6Z9TFoTqfVjHbc+vZhUyh
	 kjKBi3UsREom2wkNhn8PZNrZpIm/HLW3Z4eRgrzVgmvjf1GULps190rNAEf/xGKXmH
	 0Vdh5UJuH9dGw==
Message-ID: <sashiko-outbox-286470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 05/11] net: pcs: Add Qualcomm XPCS
 platform driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 17:22:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net: pcs: DEFINE_RUNTIME_DEV_PM_OPS breaks suspend/resume MDIO
  access
- [High] net: pcs: UAF and freed module text call on qcom-xpcs unbind or
  rmmod
- [Medium] net: pcs: qcom-xpcs maps EEE to unimplemented MMIO and skips
  eee_mult_fact
--

commit 720c7ea54bf11dfc10aaac9e9c8813790906d4aa
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: pcs: Add Qualcomm XPCS platform driver

Add a platform driver for the memory-mapped DesignWare XPCS on Qualcomm Nor=
d,
exposing its register windows over a virtual MDIO bus and managing its CSR
and optional EEE clocks.

> diff --git a/drivers/net/pcs/pcs-xpcs-qcom.c b/drivers/net/pcs/pcs-xpcs-q=
com.c
> new file mode 100644
> index 0000000000000..7b8d8d3444918
> --- /dev/null
> +++ b/drivers/net/pcs/pcs-xpcs-qcom.c
> @@ -0,0 +1,367 @@

[ ... ]

> +	case MDIO_MMD_VEND2:
> +		if (reg & QCOM_XPCS_VENDOR) {
> +			base =3D QCOM_XPCS_VR_MII_BASE;
> +			size =3D QCOM_XPCS_VR_MII_SIZE;
> +		} else {
> +			base =3D QCOM_XPCS_SR_MII_BASE;
> +			size =3D QCOM_XPCS_SR_MII_SIZE;
> +		}
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	reg &=3D ~QCOM_XPCS_VENDOR;
> +	if ((unsigned int)reg >=3D size / sizeof(u32))
> +		return -EINVAL;
> +
> +	return base + reg * sizeof(u32);
> +}

[Severity: Medium]
Does qcom_xpcs_reg_offset() map xpcs_config_eee() accesses to unimplemented
MMIO offsets?

xpcs_config_eee() modifies DW_VR_MII_EEE_MCTRL0 (0x8006) and
DW_VR_MII_EEE_MCTRL1 (0x800b) in MDIO_MMD_VEND2.  Because
QCOM_XPCS_VR_MII_SIZE is 0x0100, qcom_xpcs_reg_offset() translates those to
MMIO offsets 0x5018 and 0x502c, which are not implemented in the VR_MII
window documented above (this IP places VR_XS_PCS_EEE_MCTRL0/1 in
MDIO_MMD_PCS at 0x2018 and 0x202c).

In addition, qcom_xpcs_probe() enables the optional eee clock without
querying its rate or configuring xpcs->eee_mult_fact, so any consumer MAC
that enables LPI/EEE writes unimplemented offsets with a zero multiplier.

[ ... ]

> +	bus =3D devm_mdiobus_alloc_size(dev, 0);
> +	if (!bus)
> +		return -ENOMEM;
> +	bus->name =3D "Qualcomm Nord DW XPCS MCI/APB3";
> +	bus->parent =3D dev;
> +	bus->priv =3D xpcs;
> +	bus->phy_mask =3D ~0;
> +	bus->read =3D qcom_xpcs_read_c22;
> +	bus->write =3D qcom_xpcs_write_c22;
> +	bus->read_c45 =3D qcom_xpcs_read_c45;
> +	bus->write_c45 =3D qcom_xpcs_write_c45;
> +	snprintf(bus->id, MII_BUS_ID_SIZE, "qcom-xpcs-%x", atomic_inc_return(&i=
d));
> +	ret =3D devm_mdiobus_register(dev, bus);
> +	if (ret)
> +		return ret;
> +
> +	mdiodev =3D mdio_device_create(bus, 0);
> +	if (IS_ERR(mdiodev))
> +		return PTR_ERR(mdiodev);
> +	device_set_node(&mdiodev->dev, fwnode_handle_get(dev_fwnode(dev)));
> +	dev_set_of_node_reused(&mdiodev->dev);
> +	/* Consumers find this child with xpcs_create_fwnode(). */
> +	mdiodev->dev.platform_data =3D (void *)xpcs->pdata;
> +	ret =3D mdio_device_register(mdiodev);

[Severity: High]
Can unbinding qcom-xpcs or unloading pcs_xpcs_qcom cause a use-after-free of
bus->priv and calls into freed module text while a consumer holds a dw_xpcs
handle?

xpcs_create_fwnode() only holds a struct device reference on mdiodev without
pinning bus->owner or creating a consumer-supplier device link to the
qcom-xpcs platform device, and qcom_xpcs_driver does not set
suppress_bind_attrs.  On unbind or rmmod, devres_release_all() unregisters
the bus, disables csr_clk in qcom_xpcs_exit_pm(), unmaps xpcs->base, and
frees xpcs (and module text/rodata on rmmod) without acquiring
bus->mdio_lock or waiting for active consumers.

Because __mdiobus_c45_read() and __mdiobus_c45_write() invoke
bus->read_c45()/write_c45() without checking bus->state, the next 1 Hz
phylink poll (xpcs_get_state()) dereferences freed xpcs and unmapped MMIO or
jumps into freed module text.  An in-flight access also races with unbind:

CPU0                               CPU1
qcom_xpcs_read_c45()
  pm_runtime_resume_and_get(...)
                                   device_unbind_cleanup()
                                     mdiobus_unregister(bus)
                                     qcom_xpcs_exit_pm(xpcs)
                                       clk_disable_unprepare(...)
                                     devm_iounmap(xpcs->base)
                                     devm_kfree(xpcs)
  readl(xpcs->base + offset)       <-- use-after-free / unmapped MMIO
  pm_runtime_put(xpcs->dev)        <-- use-after-free

Creating a consumer-supplier device link (as pcs-xpcs-rk.c and
pcs-rzn1-miic.c do) or preventing unbind and module unload while consumers
are attached avoids tearing down provider resources under active callers.

[ ... ]

> +static DEFINE_RUNTIME_DEV_PM_OPS(qcom_xpcs_pm_ops,
> +				qcom_xpcs_runtime_suspend,
> +				qcom_xpcs_runtime_resume, NULL);

[Severity: High]
Will DEFINE_RUNTIME_DEV_PM_OPS() break PCS register accesses during system
suspend and resume?

DEFINE_RUNTIME_DEV_PM_OPS() installs pm_runtime_force_suspend() and
pm_runtime_force_resume() in the normal .suspend/.resume phase.  Because
xpcs_create_fwnode() does not create a device link and fw_devlink has no
pcs-handle binding, qcom-xpcs and a consumer MAC such as qcom-ethqos are
unordered in dpm_list.

If the MAC resumes before qcom-xpcs during dpm_resume(), qcom-xpcs is still
in RPM_SUSPENDED with runtime PM disabled.  stmmac_resume() ->
phylink_resume() -> xpcs_config() then calls
qcom_xpcs_read_c45()/qcom_xpcs_write_c45() -> pm_runtime_resume_and_get(),
which fails with -EACCES and prevents the link from coming back up.  The
symmetric failure occurs during dpm_suspend() if qcom-xpcs suspends before
the MAC.

Using RUNTIME_PM_OPS (as pcs-xpcs-plat.c does) or LATE_SYSTEM_SLEEP_PM_OPS
keeps runtime PM enabled across the normal suspend/resume phase.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom_xpcs_=
nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com?part=3D5
