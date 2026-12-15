Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361252;
	b=4obfm2iIY/BCAEv+NG0zfc1EuQq1XpkWAN4d9mUCa5dTVTYdS9wZkQq8huYK+HleDE+j
	 F20a5YwgWjjIDKCDkidYmX+J7Xuf8ruQxAXbNAk6uX6Uuc9UqtN+X+PFYq/XgGJTVmx+C
	 iyQn3gpXMuRbsPfv+ywrtVQK/cLoTWSyLqUbZt3LnigdCJ43UdrYDJQOeWZ5vn8ZyInt9
	 MyZO/RUbKaautkPXqLlsllGebHYn1xHXuDK4Pb8D+x6hywfjGbXU3afxjrt6YOCIB/+VB
	 X31irxrjQUuZ8oHhZkWYmI0e71Bmf64PvmTPsNkSHp8ezB+0sCqYDtsYr6nlYjGi83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fPqmgkJi/TKCSAz3hvQxJDUvFUIPCVFQC+SJIKBYMg4=;
	b=J/s7FhSStgd3LbCiwGYjNiW7RKAV1SZNlEHXzUM8ZpjP90xi9Hq995mHwmL1+b1AaSfE
	 +NjmWQ9AKkCx0gLZ5WM1JH5yuHB4KcpPB6SVCefstDKGcqKQPOt3zvsIt5YYyvGefKM9n
	 q6pAQlH1tUYEDmxfPg+hpHBugcu56tc5PzfR/eFKs4cbdJpjwSo+pWr1kNWNHFwxVKSJx
	 XHoz4cYALpeGxIDz6Aa+OQkxCoaRZiXHa8FwCjFF7z9qN8axbPkU/90mQBAmibFS9jnxx
	 ssKS+MEZeR+5Yy5wYSuu7If1b6FNcVpVzErDduFd3lR+NntRIA+/8WrNS+0QruXnnBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9ueStgL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48993606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9ueStgL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60661F01564;
	Tue, 15 Dec 2026 19:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361252;
	bh=fPqmgkJi/TKCSAz3hvQxJDUvFUIPCVFQC+SJIKBYMg4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m9ueStgLbOIjiI/lzJiAvRZauN5WY7huCL/qIsz6nIXWSU1Supdx7WyUSKT/dtsFq
	 AnC3BoRLtB/Kjnphr8YXuM8m8dEzBSzuHS6o44CRLLJKHs8WtYgFrA/yxVajsw3AMD
	 2UP65CAVUriOnjRIzVuGvttCHdmy6PcIyN7Lm7Vg0KwHN69mK1xBT307/9vM2Vk2oo
	 oTEfSCrulBkogqU8hFx4joo5QVkINBOMX2lZJAXbM46mU9pmny9i6YaVCMVyhfUQ5Q
	 5OKd2bxq1UG3eHoDGd6SksgXCHM6OTqHTmSwbyc7Jl2TnWorMfGlLANBfQgRgWu8wI
	 ACfBJD/ev8o7Q==
Message-ID: <sashiko-outbox-271303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
 driver for R-Car X5H
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261215184723.332083-3-marek.vasut+renesas@mailbox.org>
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-3-marek.vasut+renesas@mailbox.org>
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
Date: Tue, 15 Dec 2026 19:00:51 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] phy: renesas: global phy->id used as 0..3 channel index causes
  OOB access
- [High] phy: renesas: PCIe 1 channel mapping mismatch breaks PCIe 1 PHY
  ops
- [High] phy: renesas: broken unwind loop and OOB wrap in
  mp_phy_init_pcie4_ch_dom()
- [Medium] phy: renesas: missing PD_FLAG_NO_DEV_LINK breaks per-channel
  PD gating
- [Medium] phy: renesas: devm_pm_runtime_enable() called after PHY
  provider setup
- [Medium] phy: renesas: mp_phy_probe() returns 0 on missing power
  domains
- [Medium] phy: renesas: mp_phy_remove() double-disables devm-managed
  clocks
- [Medium] phy: renesas: missing mp_phy_exit_dom() error unwind in
  mp_phy_init_usb()
- [Medium] phy: renesas: runtime PM usage_count leak on
  pm_runtime_get_sync() errors
- [Medium] phy: renesas: regmap_set_bits() skips TCA_TCPC trigger in
  mp_phy_power_on_usb()
- [Medium] phy: renesas: regmap_set_bits() fails to clear MPPHY_CMNCNT1
  mux bits on resume
- [Medium] phy: renesas: missing system sleep PM ops and PM dependency
  in gen5 mpphy
- [Low] phy: renesas: PHY_RCAR_GEN5_MPPHY missing FW_LOADER Kconfig
  select
- [Low] phy: renesas: mp_phy_writeable_range overlaps MPPHY_CMNCNT1 and
  channel gaps
--

commit d25c1114859e3e21367618efcfcda4151ddef793
Author: Thanh Quan <thanh.quan.xn@renesas.com>

phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H

This commit adds the Renesas R-Car Gen5 Multi-Protocol PHY driver
supporting PCIe4, USB 3.2, and Ethernet PCS multiplexing across four PHY
channels on R-Car X5H (R8A78000).

> diff --git a/drivers/phy/renesas/Kconfig b/drivers/phy/renesas/Kconfig
> index 90a9ca2db7fc7..aa5b7686bcd49 100644
> --- a/drivers/phy/renesas/Kconfig
> +++ b/drivers/phy/renesas/Kconfig
> @@ -43,6 +43,14 @@ config PHY_RCAR_GEN3_USB3
>  	help
>  	  Support for USB 3.0 PHY found on Renesas R-Car generation 3 SoCs.
> =20
> +config PHY_RCAR_GEN5_MPPHY
> +	tristate "Renesas R-Car generation 5 Multi-Protocol PHY driver"
> +	depends on ARCH_RENESAS || COMPILE_TEST
> +	select GENERIC_PHY
> +	select REGMAP_MMIO
> +	help
> +	  Support for Multi-Protocol PHY found on Renesas R-Car generation 5 So=
Cs.
> +

[Severity: Low]
Should PHY_RCAR_GEN5_MPPHY select or depend on FW_LOADER?  mp_phy_probe()
unconditionally calls request_firmware(), which compiles to an inline stub
returning -EINVAL when CONFIG_FW_LOADER is not reachable (for example,
when PHY_RCAR_GEN5_MPPHY=3Dy and FW_LOADER=3Dm under CONFIG_EXPERT).

[ ... ]

> diff --git a/drivers/phy/renesas/phy-rcar-gen5-mpphy.c b/drivers/phy/rene=
sas/phy-rcar-gen5-mpphy.c
> new file mode 100644
> index 0000000000000..2f0635e77eade
> --- /dev/null
> +++ b/drivers/phy/renesas/phy-rcar-gen5-mpphy.c

[ ... ]

> +static const struct regmap_range mp_phy_writeable_range[] =3D {
> +	regmap_reg_range(MPPHY_FW_BASE, MPPHY_FW_BASE + 3 * MPPHY_FW_CH_OFFSET =
+ MPPHY_FW_CH_SIZE),
> +	regmap_reg_range(MPPHY_CMNCNT1, MPPHY_CMNCNT2),

[Severity: Low]
Does the firmware entry in mp_phy_writeable_range[] overlap MPPHY_CMNCNT1
and span the gaps between firmware SRAM windows?  Because
regmap_reg_range() is inclusive, MPPHY_FW_BASE + 3 * MPPHY_FW_CH_OFFSET +
MPPHY_FW_CH_SIZE evaluates to 0x80000 (MPPHY_CMNCNT1), and the single
range also marks three 64 KiB inter-channel holes as writeable even though
mp_phy_update_firmware() uses writew() directly rather than regmap.

[ ... ]

> +static int mp_phy_init_dom(struct mp_phy_priv *priv, unsigned int ch)
> +{
> +	int ret;
> +
> +	ret =3D pm_runtime_get_sync(priv->dev);
> +	if (ret < 0) {
> +		dev_err(priv->dev, "Failed to power on PHY: %pe\n",
> +			ERR_PTR(ret));
> +		return ret;
> +	}
> +
> +	regmap_clear_bits(priv->map, MPPHY_PCS0REG5, MPPHY_PCS0REG5_CH(ch));
> +
> +	fsleep(10000);
> +
> +	ret =3D pm_runtime_get_sync(priv->pd_list->pd_devs[ch + 1]);
> +	if (ret < 0) {
> +		dev_err(priv->dev, "Failed to power on domain for channel %d: %pe\n",
> +			ch, ERR_PTR(ret));
> +		goto err_phy;
> +	}

[Severity: Medium]
Do these pm_runtime_get_sync() error paths leak runtime PM usage_count on
priv->dev and priv->pd_list->pd_devs[ch + 1]?  pm_runtime_get_sync()
leaves usage_count incremented even when it returns a negative error, and
the same leak occurs on priv->pd_list->pd_devs[0] in mp_phy_resume().
Using pm_runtime_resume_and_get() at all three sites would avoid leaking
the reference and blocking future runtime suspend.

[ ... ]

> +static int mp_phy_init_pcie4_ch_dom(struct mp_phy_priv *priv,
> +				    unsigned int ch_first, unsigned int ch_last)
> +{
> +	int ch, ret;
> +
> +	for (ch =3D ch_first; ch <=3D ch_last; ch++) {
> +		ret =3D mp_phy_init_dom(priv, ch);
> +		if (ret)
> +			goto err_pd;
> +	}
> +
> +	return 0;
> +
> +err_pd:
> +	for (; ch >=3D ch_last; ch--)
> +		mp_phy_exit_dom(priv, ch);
> +
> +	return ret;
> +}

[Severity: High]
Can the err_pd cleanup loop in mp_phy_init_pcie4_ch_dom() underflow
runtime PM counts, leak initialized channels, and loop out of bounds?

First, ch is not decremented before unwinding, so a failure at ch_last
calls mp_phy_exit_dom() on the channel that just failed and already rolled
itself back.  Second, stopping at ch >=3D ch_last instead of ch_first leaves
channels ch_first..ch - 1 initialized.

Finally, comparing signed int ch against unsigned int ch_last promotes ch
to unsigned; when PCIe 0 x2 calls mp_phy_init_pcie4_ch_dom(priv, 0, 0) and
channel 0 fails, ch decrements to -1 (0xffffffffU >=3D 0U) and loops
indefinitely, indexing priv->reset_phy[ch] and
priv->pd_list->pd_devs[ch + 1] far out of bounds.  A pre-decrement loop
such as while (ch > ch_first) mp_phy_exit_dom(priv, --ch); avoids all
three issues.

[ ... ]

> +static int mp_phy_init_pcie4(struct phy *phy)
> +{
> +	struct mp_phy_priv *priv =3D phy_get_drvdata(phy);
> +	int ret;
> +
> +	if (phy->id !=3D 0 && phy->id !=3D 1) {
> +		dev_err(priv->dev, "Invalid PHY ID for PCIe 0 or 1\n");
> +		return -EINVAL;
> +	}
> +
> +	switch (priv->num_lanes[phy->id]) {
> +	case 2:
> +		if (phy->id =3D=3D 0) {
> +			ret =3D mp_phy_init_pcie4_ch_dom(priv, 0, 0);
> +			if (ret)
> +				return ret;
> +
> +			mp_phy_init_pcie4_ch_req(priv, 0, 0, 0x2020201, 0x80004);
> +			mp_phy_init_pcie4_ch_clk(priv, 0, 0);
> +			mp_phy_init_pcie4_ch_rst(priv, 0, 0);
> +		} else {
> +			ret =3D mp_phy_init_pcie4_ch_dom(priv, 2, 2);

[Severity: High]
Does mp_phy_init_pcie4() conflate the PCIe controller index (0 or 1) with
the physical MP-PHY channel index (0 or 2)?  In mp_phy_valid_configs[],
PCIe 1 always starts at channel 2 while channel 1 is Ethernet in six
configurations or part of PCIe 0 x4 in the other three, and the DT binding
defines the first phy-cell as the physical PHY ID (0..3).

Rejecting phy->id !=3D 0 && phy->id !=3D 1 causes PCIe 1 consumers specifyi=
ng
channel 2 to fail with -EINVAL in mp_phy_init_pcie4(),
mp_phy_power_on_pcie4(), and mp_phy_exit_pcie4() (and mp_phy_exit() also
ignores the error returned by mp_phy_exit_pcie4() after clearing
chan->initialized).  Mapping physical channel 0 to PCIe 0 and channel 2 to
PCIe 1 would align the driver with both the hardware table and the
binding.

[ ... ]

> +	ret =3D mp_phy_init_dom(priv, phy->id);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D mp_phy_update_firmware_sram(phy);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D mp_phy_reg_wait(priv, MPPHY_PXRXREQ1(phy->id), 0x2, 0);
> +	if (ret)
> +		return ret;
> +
> +	return 0;

[Severity: Medium]
Does mp_phy_init_usb() leak the channel power domain and reset state if
mp_phy_update_firmware_sram() or mp_phy_reg_wait() fails?  On error,
mp_phy_init() leaves chan->initialized false so mp_phy_exit() will never
run, permanently leaking the runtime PM references acquired by
mp_phy_init_dom() unless mp_phy_exit_dom() is called on the error paths.

[ ... ]

> +	regmap_set_bits(priv->map, TCA_OFFSET(phy->id) + TCA_INTR_EN, 0x3);
> +	regmap_set_bits(priv->map, TCA_OFFSET(phy->id) + TCA_TCPC, TCA_TCPC_VAL=
ID);
> +	ret =3D mp_phy_reg_wait(priv, TCA_OFFSET(phy->id) + TCA_INTR_STS, 0x1, =
0x1);
> +	if (ret)
> +		return ret;
> +
> +	regmap_write(priv->map, TCA_OFFSET(phy->id) + TCA_INTR_STS, 0x1503);
> +	regmap_set_bits(priv->map, TCA_OFFSET(phy->id) + TCA_TCPC,
> +			TCA_TCPC_VALID |
> +			FIELD_PREP(TCA_TCPC_MUX_CONTRL,
> +				   TCA_TCPC_MUX_CONTRL_USB_CONN));
> +	ret =3D mp_phy_reg_wait(priv, TCA_OFFSET(phy->id) + TCA_INTR_STS, 0x1, =
0x1);
> +	if (ret)
> +		return ret;
> +
> +	regmap_write(priv->map, TCA_OFFSET(phy->id) + TCA_INTR_STS, 0x1503);

[Severity: Medium]
Can regmap_set_bits() on TCA_TCPC skip the MMIO write and cause
mp_phy_reg_wait() on TCA_INTR_STS to time out?  regmap_set_bits() passes
force =3D false, so if TCA_TCPC_VALID (and bit 0 on the second call) is
already set from a previous phy_power_on() or boot firmware, regmap omits
the write and never triggers the TCA transition.

In addition, passing the value bits as the mask leaves prior
TCA_TCPC_MUX_CONTRL bits set instead of clearing the 3-bit field, and
stale TCA_INTR_STS bits are not cleared before the first write.  Using
regmap_write_bits() with mask (TCA_TCPC_VALID | TCA_TCPC_MUX_CONTRL) would
ensure the write always reaches hardware and updates the full mux field.

[ ... ]

> +	/* Reload configuration */
> +	regmap_set_bits(priv->map, MPPHY_CMNCNT1, priv->cmncnt[0]);
> +	regmap_write(priv->map, MPPHY_CMNCNT2, priv->cmncnt[1]);

[Severity: Medium]
Will regmap_set_bits() on MPPHY_CMNCNT1 fail to clear stale 1-bits in the
2-bit channel mux fields?  PCIe channel 0 is encoded as 0x0 and XPCS/PCIe
channel 1 use 0x1/0x2, so bitwise ORing priv->cmncnt[0] preserves any
non-zero mux bits left by boot firmware (especially since
r8a78000_mdlc_reset() is currently a no-op stub), corrupting channel
protocol multiplexing.  Using regmap_write() or regmap_update_bits() with
the channel mux mask would clear stale bits.

[ ... ]

> +	const struct dev_pm_domain_attach_data pd_attach_data =3D {
> +		.pd_names =3D pd_names,
> +		.num_pd_names =3D ARRAY_SIZE(pd_names),
> +		.pd_flags =3D 0,
> +	};

[Severity: Medium]
Does leaving .pd_flags =3D 0 break per-channel power-domain gating?  Without
PD_FLAG_NO_DEV_LINK, devm_pm_domain_attach_list() creates
DL_FLAG_PM_RUNTIME device links from priv->dev to all five power domains.

As a result, pm_runtime_get_sync(priv->dev) in mp_phy_init_dom() powers on
the core and all four channel domains before mp_phy_resume() runs and
before MPPHY_PCS0REG5 is cleared, and keeps unused or exited channel
domains powered on while any other channel holds a reference on priv->dev.
Setting .pd_flags =3D PD_FLAG_NO_DEV_LINK allows the driver to gate each
domain individually.

[ ... ]

> +	ret =3D devm_pm_domain_attach_list(dev, &pd_attach_data, &priv->pd_list=
);
> +	if (ret !=3D MPPHY_NUM_CHANNELS + 1)
> +		return dev_err_probe(dev, ret, "Failed to attach power domains\n");

[Severity: Medium]
Can mp_phy_probe() return 0 and silently succeed when
devm_pm_domain_attach_list() attaches fewer than five domains?  When
CONFIG_PM_GENERIC_DOMAINS is disabled (or dev->of_node is NULL),
devm_pm_domain_attach_list() returns 0, which dev_err_probe() returns
unchanged, leaving a half-initialized device bound with priv->pd_list =3D=3D
NULL and no PHYs; a count of 1..4 similarly returns a positive non-errno
value.  Passing ret < 0 ? ret : -ENODEV to dev_err_probe() avoids this.

> +
> +	for (unsigned int i =3D 0; i < MPPHY_NUM_CHANNELS; i++) {
> +		priv->chan[i].phy =3D devm_phy_create(dev, NULL, &mp_phy_ops);
> +		if (IS_ERR(priv->chan[i].phy)) {
> +			return dev_err_probe(dev, PTR_ERR(priv->chan[i].phy),
> +					     "Failed to create PHY %d\n", i);
> +		}
> +
> +		phy_set_drvdata(priv->chan[i].phy, priv);
> +	}

[Severity: High]
Can using phy->id as a 0..3 channel index cause out-of-bounds heap and
MMIO accesses?  phy_create() allocates phy->id from the kernel-global
phy_ida allocator, not a 0-based per-controller index.

Because mp_phy_probe() attaches the shared priv to each PHY instead of a
per-channel struct carrying its 0..3 channel index, any system where
another PHY probes first (for example a USB2 PHY under
PROBE_PREFER_ASYNCHRONOUS) gives these PHYs phy->id >=3D 4.  Callbacks like
mp_phy_init(), mp_phy_init_dom(), and mp_phy_update_firmware() then index
priv->chan[4], priv->reset_phy[4], priv->pd_list->pd_devs[5], and
MPPHY_FW_BASE + (MPPHY_FW_CH_OFFSET * phy->id) out of bounds, clobbering
heap memory or TCA registers and rejecting valid PCIe/USB channels.

> +
> +	provider =3D devm_of_phy_provider_register(dev, mp_phy_xlate);
> +	if (IS_ERR(provider)) {
> +		return dev_err_probe(dev, PTR_ERR(provider),
> +				     "Failed to register PHY provider\n");
> +	}
> +
> +	return devm_pm_runtime_enable(dev);
> +}

[Severity: Medium]
Is calling devm_pm_runtime_enable() after devm_phy_create() and
devm_of_phy_provider_register() racing with consumers and inverting
teardown?

CPU0                              CPU1
mp_phy_probe()
  devm_of_phy_provider_register()
                                  phy_init()
                                    mp_phy_init_dom()
                                      pm_runtime_get_sync(priv->dev)
                                        <-- -EACCES, leaks usage_count
  devm_pm_runtime_enable(dev)

Because runtime PM is still disabled when the provider is published, a
concurrent consumer (amplified by PROBE_PREFER_ASYNCHRONOUS) gets -EACCES
from rpm_resume().  Calling devm_pm_runtime_enable() late also prevents
phy_create() from enabling runtime PM on the child &phy->dev devices, and
LIFO devres teardown disables runtime PM before unregistering the PHY
provider on unbind.

> +
> +static void mp_phy_remove(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct mp_phy_priv *priv =3D dev_get_drvdata(dev);
> +
> +	clk_bulk_disable_unprepare(priv->num_clks, priv->clks);
> +}

[Severity: Medium]
Does mp_phy_remove() double-disable the devm-managed clocks?
mp_phy_probe() acquires them with devm_clk_bulk_get_all_enabled(), which
already registers devres teardown to call clk_bulk_disable_unprepare().

Calling clk_bulk_disable_unprepare() manually in mp_phy_remove() gates the
bus clocks before devres unregisters the PHY provider and disables runtime
PM, and then causes a second clk_bulk_disable_unprepare() during devres
release, underflowing clock enable/prepare counts.  Dropping
mp_phy_remove() lets devres tear them down once in LIFO order.

> +
> +static const struct dev_pm_ops mp_phy_pm_ops =3D {
> +	RUNTIME_PM_OPS(mp_phy_suspend, mp_phy_resume, NULL)
> +};

[Severity: Medium]
Does omitting system sleep callbacks from mp_phy_pm_ops leave the MP-PHY
core uninitialized after suspend-to-RAM?  Because device_prepare() takes
pm_runtime_get_noresume(dev) across system sleep, priv->dev stays
RPM_ACTIVE even if consumers call phy_exit(), so mp_phy_suspend() never
runs on suspend and mp_phy_resume() never runs on resume to reload
MPPHY_CMNCNT1/2 and the channel registers after SoC power loss.

Separately, PHY_RCAR_GEN5_MPPHY in Kconfig has no depends on PM even
though hardware initialization depends entirely on power domains and
runtime PM callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184723.3320=
83-1-marek.vasut+renesas@mailbox.org?part=3D2
