Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468384;
	b=baTNYDVymuquGZjpIdJHKMO2GTEcjffaPZVvg7u+MmfX6CP54y+0ytp2SAk++Kh4m/+V
	 5DurZsGvI18m7gnTfKH6ct7YyXqECGzFK4PdLcZdwKlPcnZqOCYZZ3YiPVgehLbDNmbFT
	 JgnaT+k8CU1QfSFnh3dHa8LZXjiNq/2VombziyXOZzM2GzepVmzLa/rTVeZg6lQ3Y0e3d
	 i7dVtTwB6s8aCV4dutyHFoldm0xpkLzeqqybJA0x5I+XZpfAssdZ0tg5jlHdzn/zxHPcT
	 Ruxhy8mazFsIQ3HujVU3DeLsDJHcFcJN5JWGQGdwmMG1/dTRbtfO3WoYNPElPGkfelw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HzbLfB7X9ACyuCPiNLSCHbrBR5hydM9cUpIrRPqZDQ8=;
	b=zbKYxbt5pg+0GGb+nRuVv+3HUzT2P/C6T55On3CASte9TUucy6tPlRletpKp1z+Co9QF
	 g5RtMOmJBtCjPGXG/5sEdtt7Hxa5qNp2bkrBk1+ZB/UqoWlTdQI5b9zDRq0SKEwcmeWkU
	 mg1ybfwZiEZ+dFEawsT9KEnqIwBxRAXxM2cAeFan1vw9ThmDbvG8KLShoxYSc42GaEByX
	 oGgQID9OxqgD83jAO1Eiy5fh5c3OLtuEcf/N2AH/aLXkf2PDiXtKRdBXEHTQWTw0jw4Zx
	 mVGXlNPtna3xyh5iLqau6ObSfEGhWYoFn9pWB39uCSx1+T6S4CJpBDMpxkgXAmpixTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWRwlrCo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935F1606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWRwlrCo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23921F000DA;
	Mon, 28 Dec 2026 14:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468384;
	bh=HzbLfB7X9ACyuCPiNLSCHbrBR5hydM9cUpIrRPqZDQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gWRwlrCohCQGxY6Fza/z4jIjhh1bG4gTOZIKDFpq0loAgDmPU0UC3ccPSpVC2jeup
	 hSN9zlEX3GyCWWT9qvPRChi4J8IvFQivqYb0r26CHTskl7NdfdzfjnGNQouWUhCI8P
	 YD/+YilFHZ0xDABxqzwwRZ7SbU+uLbVrv0UqXGW4e5j/nAdt1zC7gPYkReUwRs+ZwY
	 9bIWeAh6rQV6z2HKlTZLbIXlbTTt2plkrM2Pv2QLX7LT/uP6cFgMGcq2cPT42ht+b2
	 wAJoKqsjbvIxzYrqzg1gxQreCm7f2Yq/7Jz9RfmdY34NZk+rz5RtEuBHuyG0nEIk7j
	 pB1ct39/ptkhQ==
Message-ID: <sashiko-outbox-290534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Iker Pedrosa" <ipedrosa@redhat.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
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
Date: Mon, 28 Dec 2026 14:33:03 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] phy: spacemit: k3_usb3_typec_register() fails probe when
  CONFIG_TYPEC=3Dn
- [Medium] phy: spacemit: k3_usb3_phy_probe() exposes PHY before typec
  registration
- [Medium] phy: spacemit: missing error unwind in k3_usb3_phy_init()
- [Low] phy: spacemit: PHY_SPACEMIT_K3_USB3_PHY missing HAS_IOMEM
  dependency
- [Low] phy: spacemit: remove unused PHY_PU_SEL macros and duplicate
  register defs
--

commit b8d1ad3bfcedcad73668fd6fe232f687b8559e2d
Author: Iker Pedrosa <ipedrosa@redhat.com>

phy: spacemit: add K3 USB3 Port A PHY driver

This commit adds a driver for the dedicated USB 3.0 PHY of Port A on the
SpacemiT K3 SoC, sharing its register initialization and calibration with
the combo PHY driver through phy-k3-common.c and optionally exposing a
Type-C orientation switch.

> diff --git a/drivers/phy/spacemit/Kconfig b/drivers/phy/spacemit/Kconfig
> index b5f36621b2075..edc8ccdae0f76 100644
> --- a/drivers/phy/spacemit/Kconfig
> +++ b/drivers/phy/spacemit/Kconfig
> @@ -42,3 +42,15 @@ config PHY_SPACEMIT_K3_COMBO_PHY
>  	  driver takes care of enabling and clock setup and will be used
>  	  by K3 dwc3 driver.
>  	  If unsure, say N.
> +
> +config PHY_SPACEMIT_K3_USB3_PHY
> +	tristate "SpacemiT K3 USB3 Port A PHY support"
> +	depends on (ARCH_SPACEMIT || COMPILE_TEST) && OF
> +	depends on TYPEC || !TYPEC
> +	select PHY_SPACEMIT_K3_COMMON_OPS

[Severity: Low]
Does PHY_SPACEMIT_K3_USB3_PHY also need to depend on HAS_IOMEM?

It selects PHY_SPACEMIT_K3_COMMON_OPS, which selects MFD_SYSCON (defined
under if HAS_IOMEM in drivers/mfd/Kconfig), and both drivers call MMIO
helpers such as readl(), writel(), and devm_platform_ioremap_resource().
On COMPILE_TEST && OF builds without HAS_IOMEM (such as UML without IOMEM),
this triggers an unmet direct dependency warning for MFD_SYSCON and breaks
the build.

[ ... ]

> diff --git a/drivers/phy/spacemit/phy-k3-usb3.c b/drivers/phy/spacemit/ph=
y-k3-usb3.c
> new file mode 100644
> index 0000000000000..0331fc7eebfc8
> --- /dev/null
> +++ b/drivers/phy/spacemit/phy-k3-usb3.c

[ ... ]

> +/* PHY registers not handled by phy-k3-common.c */
> +#define PHY_OVERRIDE			0x18
> +#define PHY_OVERRIDE_MPU_U3		BIT(17)
> +#define PHY_OVERRIDE_CFG_MPU_U3		BIT(16)
> +
> +#define PHY_MODE_CFG			0x0c
> +#define CFG_LFPS_RX_FILTER_EN		BIT(11)
> +
> +#define PHY_PU_SEL			0x40
> +#define PHY_PU_CFG_STATUS		BIT(9)
> +#define PHY_PU_OVRD_STATUS		BIT(10)
> +
> +#define PHY_CLK_CFG			0x08
> +#define CFG_SW_INIT_DONE		BIT(11)

[Severity: Low]
Are PHY_PU_SEL, PHY_PU_CFG_STATUS, and PHY_PU_OVRD_STATUS unused here?

They are never referenced in phy-k3-usb3.c, and the comment above contradic=
ts
phy-k3-common.c, which already defines PHY_CLK_CFG, PHY_CLK_SW_INIT_DONE
(redefined as CFG_SW_INIT_DONE here), PHY_MODE_CFG, and PHY_PU_SEL along wi=
th
its status bits.  Removing the unused PHY_PU_* macros and sharing the common
register definitions in phy-k3-common.h would avoid dead code and definition
drift.

[ ... ]

> +static int k3_usb3_phy_init(struct phy *phy)
> +{
> +	struct k3_usb3_phy *k3 =3D phy_get_drvdata(phy);
> +	u32 val;
> +	int i, ret;
> +
> +	for (i =3D 0; i < K3_USB3_NUM_PHY; i++) {
> +		/* Power the PHY up: clear the power-down override */
> +		val =3D readl(k3->bases[i] + PHY_OVERRIDE);
> +		val =3D u32_replace_bits(val, 0, PHY_OVERRIDE_CFG_MPU_U3 | PHY_OVERRID=
E_MPU_U3);
> +		writel(val, k3->bases[i] + PHY_OVERRIDE);
> +
> +		ret =3D k3_usb3phy_init_port(k3->dev, k3->bases[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
If k3_usb3phy_init_port() times out, does this return leave the PHY register
copies powered up with CFG_SW_INIT_DONE set?

k3_usb3phy_init_port() writes PHY_CLK_SW_INIT_DONE and the clock enable bits
to PHY_CLK_CFG before polling PHY_CLK_PLL_READY, and does not clear them on
timeout.  Because phy_init() does not increment phy->init_count when
ops->init() returns an error, k3_usb3_phy_exit() will never be called to
clean up the failing copy or copy 0 when copy 1 fails.

Unwinding copies 0 through i (clearing CFG_SW_INIT_DONE and restoring the
power-down override in PHY_OVERRIDE, matching k3_usb3_phy_exit()) before
returning ret would avoid leaking partial hardware state.

[ ... ]

> +#else
> +static int k3_usb3_typec_register(struct k3_usb3_phy *k3)
> +{
> +	return dev_err_probe(k3->dev, -EINVAL,
> +			     "orientation-switch requires CONFIG_TYPEC\n");
> +}
> +#endif

[Severity: Medium]
Should this stub return 0 instead of -EINVAL when CONFIG_TYPEC is disabled?

Kconfig permits building this driver without CONFIG_TYPEC, but returning
-EINVAL here causes k3_usb3_phy_probe() to fail and tear down the PHY and
PHY provider on boards whose device tree sets orientation-switch.  Leaving
the SuperSpeed PHY unconfigured blocks even USB 2.0 high-speed enumeration
on Port A, so failing probe disables the port completely rather than only
software orientation switching.

Other generic PHY drivers with optional CONFIG_TYPEC support (such as
qmp_combo_typec_register() in phy-qcom-qmp-combo.c) return 0 in the
!CONFIG_TYPEC stub so the PHY still probes.

[ ... ]

> +	provider =3D devm_of_phy_provider_register(dev, of_phy_simple_xlate);
> +	if (IS_ERR(provider))
> +		return dev_err_probe(dev, PTR_ERR(provider),
> +				     "error registering provider\n");
> +
> +	if (device_property_read_bool(dev, "orientation-switch"))
> +		return k3_usb3_typec_register(k3);
> +
> +	return 0;
> +}

[Severity: Medium]
Can publishing the PHY provider before k3_usb3_typec_register() cause a
use-after-free of k3 and unmapped MMIO access if typec registration fails?

devm_of_phy_provider_register() adds the provider to phy_provider_list befo=
re
k3_usb3_phy_probe() completes.  A concurrently probing consumer can acquire
the PHY in that window; phy_get() only takes a reference on phy->dev and ad=
ds
a stateless device link, which does not stop devres_release_all() from
unmapping k3->bases[] and freeing k3 when k3_usb3_typec_register() fails:

CPU0                                CPU1
k3_usb3_phy_probe()
  devm_of_phy_provider_register()
                                    phy_get()
                                      get_device(&phy->dev)
  k3_usb3_typec_register() -> err
  devres_release_all()
    of_phy_provider_unregister()
    phy_destroy()
    devm_ioremap_release()
    devm_kmalloc_release(k3)
                                    phy_init(phy)
                                      k3_usb3_phy_init()
                                        readl(k3->bases[0] + ...)
                                          <-- use-after-free

Calling k3_usb3_typec_register() before devm_of_phy_provider_register()
ensures the PHY is exposed only once probe setup succeeds and the provider
is unregistered first during removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-usb3-phy-d=
river-v1-0-afedf9d632da@redhat.com?part=3D3
