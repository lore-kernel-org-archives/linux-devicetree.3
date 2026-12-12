Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099792;
	b=E7MmWxKpkKpju1JFuaTw70Lumz1BCX955DNLtyJsnrO8GkcTviY2fVqsX0z9WvAeAsEV
	 G8gBMle/mPoEBcua3VeO7OKc3XnADmsJUMRhxCEvOnpsdR6txTFRWQ9MVRkIfaJkoJ4Zd
	 0xWdqvotL156KP+NwJZeJfue3evpLKErzU+hOl7ZHW3cYXlX3bltOb3XmNqku4I2Od1ZX
	 hycuoqUkaawnFz67geQ32l1RL1sVghJ64aqkCTOOs5kcfN5UuwxpWyD0CgAAA4K8dlggL
	 Kmb1/0MtmqOP4dlLzMSgwUHNisUnOnV7jg4TwcbUJPJoo19IgxeKdu5dQ6oDx93IgAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WsURgswXJQwMwfOK4sYOEiFfDTiz+4/rUFjX6Yxnd74=;
	b=l/ebhM5lDLu/ePCSfa/zPMWG5pBfKi/M9pN+WXBul1eUwERhfczdvkPLJjddLYx4pDV9
	 JdLwwaIfxEW/ouJL1WJ53SoQX7625aQVoJxMUys/gCmFoHroH79Sz98BLtTFP2tnFB64z
	 J7HpzneG7m/qY3BOd0DeI+8mK0CUmLQk+fQajndvUKAbaxTGSO4UhR2h4KRLsEfC1YZSl
	 FAJp3jk05BxwsH/ZZEr4gMwYz8yLnUdn5x4+gEg1fU1McbRCxvpm4N+mH+9RwhZqKizvS
	 Iflz0FVt9J5JrtGGuS7VJo2elFS7iI0mTGfcvs5uS0sTrfXo5ZLiTAqu7yM61H7Q7wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aW6MMa//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2665F606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aW6MMa//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525B51F00936;
	Sat, 12 Dec 2026 18:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099791;
	bh=WsURgswXJQwMwfOK4sYOEiFfDTiz+4/rUFjX6Yxnd74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aW6MMa//+Nw9Ha900FjU+pu21gRJ03H9g77TZHIJpnzGLT+R/g0aCX9guuTigAqe2
	 JaLY2HfuarZIfS5vrwYqkMyR1U4h6QjF8L+cZJPU9oQVsF9KpFHVqmZbyY3+4zHJUr
	 +1qJX6PFT3eZ9j8JeX8KJi/1NE0QPeZU5BWCPLpjcnAnFwaOZMdfe86PwDHAHCh8gG
	 lTtfEmxWcsgbaWPHObScc5/fLT0wfE7DsY/ABW6CWidie7eah2K9wsNC0qbpaLu+BD
	 ErgkMKnsR231hmUvxxC5/nDrfsJ6DN9rYVQ8nW56L2BIfygcJZZ8UOB2EMrTfBb2Iv
	 qSF9Z+zv1ASWQ==
Message-ID: <sashiko-outbox-265870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO
 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marex@nabladev.com>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261212180851.160666-1-marex@nabladev.com>
References: <20261212180851.160666-1-marex@nabladev.com>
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
Date: Sat, 12 Dec 2026 18:23:10 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] phy: stm32: stm32_usb2phy_set_mode() breaks phy_set_mode() via
  submode check
- [High] phy: stm32: unsynchronized en_refcnt race in enable() and
  disable()
- [Medium] phy: stm32: stm32_usb2phy_suspend() unconditionally disables
  and resets PHY
- [Medium] phy: stm32: stm32_usb2phy_resume() omits cached mode and
  submode restore
- [Medium] phy: stm32: VBUSVLDEXTSEL stays set on device-to-host switch
  in set_mode()
- [Medium] phy: stm32: premature devm_of_phy_provider_register() risks
  probe-failure UAF
- [Medium] phy: stm32: en_refcnt underflow and resource leak in
  stm32_usb2phy_disable()
- [Medium] phy: stm32: missing en_refcnt rollback on error in
  stm32_usb2phy_enable()
- [Medium] phy: stm32: devm_regulator_get_optional() fails probe for
  mandatory vdd33
- [Medium] phy: stm32: missing reset_control_assert() before phyrefsel
  programming
- [Low] phy: stm32: missing MFD_SYSCON and RESET_CONTROLLER Kconfig
  dependencies
- [Low] phy: stm32: of_node_full_name() used for clock names in
  stm32_usb2phy_probe()
- [Low] phy: stm32: unchecked dev->of_node and device_get_match_data()
  in probe
- [Low] phy: stm32: PLL clock named _48m despite reporting 480 MHz rate
- [Low] phy: stm32: uncoordinated USB2PHY2CMN writes in set_mode() and
  clkcmn ops
--

commit 7bda870c5dddca65785dd285b805fc6a1dc9dcc3
Author: Pankaj Dev <pankaj.dev@st.com>

phy: stm32: Add support for ST STM32MP25 USB2-FEMTO PHY

This commit adds a USB2 PHY driver for the two STM32MP25 USB2 controllers,
exposing both a Generic PHY interface and two clocks per PHY.

> diff --git a/drivers/phy/st/Kconfig b/drivers/phy/st/Kconfig
> index 49206185e5633..2835bb67bca9e 100644
> --- a/drivers/phy/st/Kconfig
> +++ b/drivers/phy/st/Kconfig
> @@ -58,3 +58,13 @@ config PHY_STM32_USBPHYC
>  	  used by an HS USB Host controller, and the second one is shared
>  	  between an HS USB OTG controller and an HS USB Host controller,
>  	  selected by a USB switch.
> +
> +config PHY_STM32_USB2PHY
> +	tristate "STMicroelectronics STM32MP25 USB2.0 PHY Controller driver"
> +	depends on ARCH_STM32 || COMPILE_TEST
> +	depends on COMMON_CLK
> +	select GENERIC_PHY
> +	help
> +	  Enable this to support the High-Speed USB 2.0 transceivers that are
> +	  part of the STMicroelectronics STM32MP25 SoCs. The PHY itself is a
> +	  Synopsys FEMTO-PHY.

[Severity: Low]
Should PHY_STM32_USB2PHY also select MFD_SYSCON and depend on
RESET_CONTROLLER?

ARCH_STM32 on arm64 does not select either option, and stm32_usb2phy_probe()
unconditionally calls devm_reset_control_get() and syscon_node_to_regmap().
Without those options enabled, both calls compile to stubs that return
ERR_PTR(-ENOTSUPP) and probe always fails.

> diff --git a/drivers/phy/st/phy-stm32-usb2phy.c b/drivers/phy/st/phy-stm3=
2-usb2phy.c
> new file mode 100644
> index 0000000000000..e173557a3cb59
> --- /dev/null
> +++ b/drivers/phy/st/phy-stm32-usb2phy.c

[ ... ]

> +static int stm32_usb2phy_enable(struct stm32_usb2phy *phy_dev)
> +{
> +	const struct stm32mp2_usb2phy_hw_data *phy_data =3D phy_dev->hw_data;
> +	unsigned int refsel;
> +	unsigned long rate;
> +	int ret;
> +
> +	/* Check if a phy is already init or clkpll in use */
> +	if (atomic_inc_return(&phy_dev->en_refcnt) > 1)
> +		return 0;

[Severity: High]
Is atomic_t en_refcnt sufficient to synchronize stm32_usb2phy_enable() and
stm32_usb2phy_disable() across PHY and clock callers?

On STM32MP25, usbh_ohci and usbh_ehci share usb2_phy1 through both the
Generic PHY API (holding phy->mutex) and the clock API (holding CCF
prepare_lock).  Because nothing serializes the two paths against each other,
a concurrent disable can assert reset on an active PHY:

CPU0                              CPU1
stm32_usb2phy_clkpll_unprepare()
  stm32_usb2phy_disable()
    atomic_dec_return() -> 0
    (preempted)
                                  phy_init()
                                    stm32_usb2phy_enable()
                                      atomic_inc_return() -> 1
                                      regulator_enable()
                                      clk_prepare_enable()
                                      reset_control_deassert()
                                      return 0
    reset_control_assert()        <-- resets active PHY

In the reverse case, a second caller to stm32_usb2phy_enable() can observe
en_refcnt > 1 and return 0 while the first caller is still sleeping in
regulator_enable(), before the PHY is powered or out of reset.  Note that
adding a mutex here must respect CCF prepare_lock ordering, since
stm32_usb2phy_clkpll_prepare() already holds prepare_lock while
stm32_usb2phy_enable() calls clk_get_rate() and clk_prepare_enable() on
phyref.

[ ... ]

> +	ret =3D regmap_update_bits(phy_dev->regmap,
> +				 phy_dev->cr_offset,
> +				 phy_data->phyrefsel_mask,
> +				 field_prep(phy_data->phyrefsel_mask, refsel));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regulator_enable(phy_dev->vdd33);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D clk_prepare_enable(phy_dev->phyref);
> +	if (ret)
> +		goto error_regdis;
> +
> +	ret =3D reset_control_deassert(phy_dev->rstc);
> +	if (ret)
> +		goto error_clkdis;
> +
> +	return 0;

[Severity: Medium]
Does stm32_usb2phy_enable() need to assert phy_dev->rstc before programming
phyrefsel_mask and deasserting reset?

If boot firmware such as U-Boot used USB and left the level-controlled reset
bit deasserted, regmap_update_bits() updates phyrefsel_mask on a live PHY
and reset_control_deassert() becomes a no-op, leaving stale bootloader state
intact.

> +error_clkdis:
> +	clk_disable_unprepare(phy_dev->phyref);
> +error_regdis:
> +	regulator_disable(phy_dev->vdd33);
> +
> +	return ret;
> +}

[Severity: Medium]
Do the error paths in stm32_usb2phy_enable() leak phy_dev->en_refcnt?

en_refcnt is incremented to 1 at the start of the function, but none of the
early error returns or unwind labels decrement it.  After any failure here,
en_refcnt stays at 1 while the PHY remains off and in reset, so later
stm32_usb2phy_enable() calls return 0 without enabling the hardware.

> +static int stm32_usb2phy_disable(struct stm32_usb2phy *phy_dev)
> +{
> +	int ret;
> +
> +	/* Check if a phy is still init or clkpll in use */
> +	if (atomic_dec_return(&phy_dev->en_refcnt) > 0)
> +		return 0;
> +
> +	ret =3D reset_control_assert(phy_dev->rstc);
> +	if (ret)
> +		return ret;
> +
> +	clk_disable_unprepare(phy_dev->phyref);
> +
> +	return regulator_disable(phy_dev->vdd33);
> +}

[Severity: Medium]
Can an error in stm32_usb2phy_disable() underflow phy_dev->en_refcnt or leak
phyref and vdd33 enable counts?

en_refcnt is decremented to 0 before reset_control_assert() and
regulator_disable() without rolling back on failure.  If
reset_control_assert() fails during stm32_usb2phy_exit(), phy_dev->is_init
and phy->init_count remain set while en_refcnt is already 0, so a retry or
suspend decrements en_refcnt to -1 and double-disables phyref and vdd33.
When called from void stm32_usb2phy_clkpll_unprepare(), the error is dropped
with phyref and vdd33 still enabled, leaking an enable count on the next
enable.

> +static int stm32_usb2phy_set_mode(struct phy *phy, enum phy_mode mode, i=
nt submode)
> +{
> +	struct stm32_usb2phy *phy_dev =3D phy_get_drvdata(phy);
> +	u32 mask =3D SYSCFG_USB2PHY2CR_USB2PHY2CMN |
> +		   SYSCFG_USB2PHY2CR_VBUSVALID |
> +		   SYSCFG_USB2PHY2CR_VBUSVLDEXT;
> +	u32 val =3D 0;
> +	int ret;
> +
> +	if (mode =3D=3D PHY_MODE_USB_HOST) {
> +		if (submode !=3D USB_ROLE_NONE)
> +			val =3D SYSCFG_USB2PHY2CR_VBUSVALID;
> +	} else if (mode =3D=3D PHY_MODE_USB_DEVICE) {
> +		val =3D SYSCFG_USB2PHY2CR_USB2PHY2CMN |
> +		      SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL;
> +		if (submode !=3D USB_ROLE_NONE)
> +			val |=3D SYSCFG_USB2PHY2CR_VBUSVLDEXT;

[Severity: High]
Does checking submode !=3D USB_ROLE_NONE break callers of phy_set_mode()?

phy_set_mode() expands to phy_set_mode_ext(phy, mode, 0), which collides
with USB_ROLE_NONE (0).  DWC3 only calls phy_set_mode(), so on usb2_phy2
every mode change clears VBUSVALID in host mode and clears VBUSVLDEXT while
setting VBUSVLDEXTSEL in device mode, breaking VBUS valid signaling.

> +		mask |=3D SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL;
> +	} else {
> +		return -EINVAL;
> +	}
> +
> +	ret =3D regmap_update_bits(phy_dev->regmap, phy_dev->cr_offset, mask, v=
al);

[Severity: Medium]
Is SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL left set when switching from device mode
back to host mode?

SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL is only added to mask in the
PHY_MODE_USB_DEVICE branch.  When switching back to PHY_MODE_USB_HOST,
VBUSVLDEXT is cleared while VBUSVLDEXTSEL stays 1, keeping the PHY muxed to
the deasserted external VBUS override.  Including
SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL in the initial mask would clear it in host
mode.

[ ... ]

> +static int stm32_usb2phy_clkcmn_prepare(struct clk_hw *hw)
> +{
> +	struct stm32_usb2phy *phy_dev =3D container_of(hw, struct stm32_usb2phy,
> +						     clkcmn_hw);
> +
> +	return regmap_clear_bits(phy_dev->regmap, phy_dev->cr_offset,
> +				 SYSCFG_USB2PHY2CR_USB2PHY2CMN);
> +}
> +
> +static void stm32_usb2phy_clkcmn_unprepare(struct clk_hw *hw)
> +{
> +	struct stm32_usb2phy *phy_dev =3D container_of(hw, struct stm32_usb2phy,
> +						     clkcmn_hw);
> +
> +	regmap_set_bits(phy_dev->regmap, phy_dev->cr_offset,
> +			SYSCFG_USB2PHY2CR_USB2PHY2CMN);
> +}

[Severity: Low]
Can clkcmn_hw and stm32_usb2phy_set_mode() overwrite each other's
SYSCFG_USB2PHY2CR_USB2PHY2CMN bit on usb2phy2?

stm32_usb2phy_probe() exports clkcmn_hw on both usb2phy1 and usb2phy2.  On
usb2phy2, clkcmn_prepare()/unprepare() toggle BIT(2) under CCF prepare_lock
while stm32_usb2phy_set_mode() writes the same bit under phy->mutex with no
coordination, so either path can clobber the other's hardware state if a
consumer uses usb2phy2 clock index 1.

[ ... ]

> +	phy_dev->vdd33 =3D devm_regulator_get_optional(dev, "vdd33");
> +	if (IS_ERR(phy_dev->vdd33))
> +		return dev_err_probe(dev, PTR_ERR(phy_dev->vdd33), "Failed to get vdd3=
v3 supply\n");

[Severity: Medium]
Should this use devm_regulator_get() instead of
devm_regulator_get_optional()?

The binding marks vdd33-supply as required and probe fails on any error.
Using the _optional variant skips dummy regulator fallback when the supply
is omitted for an always-on rail and unconditionally fails probe with
-ENODEV when CONFIG_REGULATOR is disabled.

> +	phy_dev->regmap =3D syscon_node_to_regmap(dev->of_node->parent);
> +	if (IS_ERR(phy_dev->regmap))
> +		return dev_err_probe(dev, PTR_ERR(phy_dev->regmap), "Failed to get reg=
map\n");
> +
> +	offset =3D of_get_address(dev->of_node, 0, NULL, NULL);
> +	if (!offset)
> +		return dev_err_probe(dev, -EINVAL, "Failed to get regmap offset\n");
> +
> +	phy_dev->cr_offset =3D be32_to_cpu(*offset);
> +
> +	phy_dev->hw_data =3D device_get_match_data(dev);
> +
> +	phy =3D devm_phy_create(dev, NULL, phy_dev->hw_data->phy_ops);

[Severity: Low]
Can dev->of_node or phy_dev->hw_data be NULL here?

If a platform device is bound via driver_override or name matching without a
matching OF entry, dereferencing dev->of_node->parent or
phy_dev->hw_data->phy_ops causes a NULL pointer dereference.

[ ... ]

> +	phy_provider =3D devm_of_phy_provider_register(dev, of_phy_simple_xlate=
);
> +	if (IS_ERR(phy_provider))
> +		return PTR_ERR(phy_provider);

[Severity: Medium]
Can registering the PHY provider before the remaining fallible clock setup
cause a use-after-free on probe failure?

Once devm_of_phy_provider_register() succeeds, a concurrent consumer such as
DWC3 can resolve the PHY via of_phy_get() and hold a reference to struct
phy.  If any later devm_kasprintf(), devm_clk_hw_register(), or
devm_of_clk_add_hw_provider() fails, devres unwinds and frees phy_dev while
the consumer still holds struct phy, leading to a use-after-free on later
PHY ops.  Registering the PHY provider last in probe avoids this window.

> +	pllname =3D devm_kasprintf(dev, GFP_KERNEL, "clk_%s_48m",
> +				 of_node_full_name(dev->of_node));

[Severity: Low]
Should this clock name match the 480 MHz rate returned by
stm32_usb2phy_clkpll_recalc_rate()?

Formatting it as clk_%s_48m contradicts the 480000000 Hz rate reported in
clk_summary.

> +	if (!pllname)
> +		return -ENOMEM;
> +
> +	cmnname =3D devm_kasprintf(dev, GFP_KERNEL, "clk_%s_cmn",
> +				 of_node_full_name(dev->of_node));

[Severity: Low]
Should pllname and cmnname use dev_name(dev) instead of
of_node_full_name(dev->of_node)?

Devicetree bindings do not define the PHY node name as ABI, and
of_node_full_name() should not be used on a device's own node.  Using
dev_name(dev) avoids relying on DT node names and prevents clock-name
collisions under !CONFIG_OF.

[ ... ]

> +static int stm32_usb2phy_suspend(struct device *dev)
> +{
> +	struct stm32_usb2phy *phy_dev =3D dev_get_drvdata(dev);
> +
> +	if (phy_dev->is_init)
> +		return stm32_usb2phy_disable(phy_dev);
> +
> +	return 0;
> +}

[Severity: Medium]
Does stm32_usb2phy_suspend() break USB remote wakeup by unconditionally
disabling and resetting an initialized PHY?

Both usb_phy_roothub_suspend() and dwc3_suspend_common() intentionally skip
phy_exit() during system suspend when device_may_wakeup() is enabled.
Because phy_dev->is_init stays true, stm32_usb2phy_suspend() calls
stm32_usb2phy_disable(), asserting rstc and turning off phyref and vdd33
underneath a controller that expects the PHY to stay active.

> +static int stm32_usb2phy_resume(struct device *dev)
> +{
> +	struct stm32_usb2phy *phy_dev =3D dev_get_drvdata(dev);
> +
> +	if (phy_dev->is_init)
> +		return stm32_usb2phy_enable(phy_dev);
> +
> +	return 0;
> +}

[Severity: Medium]
Does stm32_usb2phy_resume() forget to restore the cached mode and submode
for usb2phy2?

stm32_usb2phy_resume() only calls stm32_usb2phy_enable(), which skips the
stm32_usb2phy_set_mode() call that stm32_usb2phy2_init() performs when
phy_dev->mode !=3D PHY_MODE_INVALID.  When DWC3 resumes in host mode with
wakeup enabled, it does not call phy_init() or phy_set_mode(), leaving
usb2phy2 without its mode and VBUS bits reprogrammed after suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212180851.1606=
66-1-marex@nabladev.com?part=3D1
