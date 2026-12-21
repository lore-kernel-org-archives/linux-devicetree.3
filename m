Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892059;
	b=B+3rKv5mH6fFVaRAV6oaTfKZP+sTjLcuZo7DD77YuFBiGyVBqYKDm6/ortZIlmuza3Ak
	 Z2Xtv25AJzvSiLQUYH7Mr1bnUsovLhMpqOAqubk9yse7XdeRbtgu9Y1PRz3ze2TuO+SFR
	 fUQ2qX/zZCPg0LFLNxC4eG6JCCdjKHxAQb5TEcZUNZylCuLa4pFZwqkseUqbx51PIz6vX
	 5m0ZDyNGnjz8lpfwGlvsU2GRDPmAs97MIm7hHtnZmcJLTtCDlDbcRIDll7EYDIJ7s2+1F
	 OImNZ62xISuCg6ewahw0HRXha83fu8ozDwwJKiKhT09WQ8c6oJ2Dr/PUdfiSgz7gdQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0K9MF/C/QqlJy+fNwwdpFC5OZxdU/R4jKFikjk58IxA=;
	b=CGyEZPpCO6/Zhap7Rv52erx7goCYWgqHXLy6A+jDA8fnhlQAKVg8kZC38E1f496NoOH+
	 1u0A6x9VLEwaHTMO2Otkj2Qj2DN6nIGsvNj0r4QuC93400x4iA8NphEDnI9H8ELhoTqLG
	 U/rqZwF7wEujd46fXoEwthox8F0ZTfDs687K6bhrRoH1i0RZC6dwj5iuojlq9Nj6lcrzn
	 42bzdkxmkIBoN1fR2ni6oBkqTN2oxo2hc0VdFvoJ7ouq9bfg3akInGLJVjxcyM7aohSEg
	 XqeQYQDK8stwVTIYx6Dv4VwKEM1GBc5zltNcndnKCy4vFlqnbSWE+cWqa6t9jZKtPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ga9KQFbR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E01606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 22:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ga9KQFbR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D131F000D9;
	Mon, 21 Dec 2026 22:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892058;
	bh=0K9MF/C/QqlJy+fNwwdpFC5OZxdU/R4jKFikjk58IxA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ga9KQFbRQjrH/wo6Q7IyOPApBnPWXvbRs9VD0Qf/k8qhDJ2dYtjveN0APTaoMwbOQ
	 8aQtj4/9Crv75VvNysJd/cGZ/tkfh82sGH11xkV11ca8h3kBHyWsuc92z75jQiNiUw
	 vAXyM0gjyEEikSp/4evc6WVKynB5W0ADqG9012GcWUeAE6apppW+RpAZrRPbVgQXA/
	 RYmolMRCtH+Emug5H5Nmy67YH1nBm5IsAugTFln0rpE9TfKBhMX7aKoaNmZJNBgBZY
	 ktx6lXhJUmmM2ZYdhNlhysEFzpDeGk2UsBkyjvc/JlxmQ/Qm6SMBvVqGM4g0wc4YaK
	 pAa95HjxcsK7A==
Message-ID: <sashiko-outbox-283400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO
 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marex@nabladev.com>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221221242.191142-1-marex@nabladev.com>
References: <20261221221242.191142-1-marex@nabladev.com>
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
Date: Mon, 21 Dec 2026 22:27:37 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] phy: stm32: missing en_refcnt increment in
  stm32_usb2phy_enable()
- [High] phy: stm32: unsupported reset_control_reset() in
  stm32_usb2phy_enable()
- [High] phy: stm32: AB-BA deadlock between prepare_lock and phy_lock
- [Medium] phy: stm32: VBUSVLDEXTSEL stays set on host switch in
  set_mode()
- [Medium] phy: stm32: broken rollback and refcount leak in
  stm32_usb2phy_disable()
- [Low] phy: stm32: PHY_STM32_USB2PHY selects MFD_SYSCON without
  HAS_IOMEM
- [Low] phy: stm32: mix of guard(mutex) and goto error handling in
  enable/disable
- [Low] phy: stm32: dead write-only is_init and submode fields in
  stm32_usb2phy
- [Low] phy: stm32: uncoordinated USB2PHY2CMN writes in set_mode() and
  clkcmn
- [Low] phy: stm32: PLL clock named _48m despite 480 MHz recalc_rate
--

commit 7c4739891c9b8b3b441f7c8aab774349e83c8495
Author: Pankaj Dev <pankaj.dev@st.com>

phy: stm32: Add support for ST STM32MP25 USB2-FEMTO PHY

This commit adds a USB 2.0 PHY driver for the two Synopsys FEMTO-PHY
instances on STM32MP25 SoCs, exposing both the generic PHY interface
and their PLL and CMN clocks.

> diff --git a/drivers/phy/st/Kconfig b/drivers/phy/st/Kconfig
> index 49206185e5633..ac76970ae830a 100644
> --- a/drivers/phy/st/Kconfig
> +++ b/drivers/phy/st/Kconfig
> @@ -58,3 +58,15 @@ config PHY_STM32_USBPHYC
>  	  used by an HS USB Host controller, and the second one is shared
>  	  between an HS USB OTG controller and an HS USB Host controller,
>  	  selected by a USB switch.
> +
> +config PHY_STM32_USB2PHY
> +	tristate "STMicroelectronics STM32MP25 USB2.0 PHY Controller driver"
> +	depends on ARCH_STM32 || COMPILE_TEST
> +	depends on COMMON_CLK
> +	depends on RESET_CONTROLLER
> +	select GENERIC_PHY
> +	select MFD_SYSCON

[Severity: Low]
Should PHY_STM32_USB2PHY depend on HAS_IOMEM?  MFD_SYSCON is gated by
HAS_IOMEM and selects REGMAP_MMIO, so enabling COMPILE_TEST on an
architecture without HAS_IOMEM (such as ARCH=3Dum) triggers an unmet direct
dependency warning and build failure.

> diff --git a/drivers/phy/st/phy-stm32-usb2phy.c b/drivers/phy/st/phy-stm3=
2-usb2phy.c
> new file mode 100644
> index 0000000000000..13b316907c233
> --- /dev/null
> +++ b/drivers/phy/st/phy-stm32-usb2phy.c

[ ... ]

> +	enum phy_mode				mode;
> +	unsigned int				en_refcnt;
> +	int					submode;
> +	u32					cr_offset;
> +	bool					is_init;

[Severity: Low]
Are is_init and submode still needed?  is_init is only ever written in
stm32_usb2phy1_init(), stm32_usb2phy2_init(), and stm32_usb2phy_exit() and
never read.  submode is initialized to USB_ROLE_NONE (the only use of
linux/usb/role.h), saved in stm32_usb2phy_set_mode(), and passed back into
stm32_usb2phy_set_mode(), where the parameter is ignored.

[ ... ]

> +static int stm32_usb2phy_enable(struct stm32_usb2phy *phy_dev)
> +{
> +	const struct stm32mp2_usb2phy_hw_data *phy_data =3D phy_dev->hw_data;
> +	unsigned int refsel;
> +	unsigned long rate;
> +	int ret;
> +
> +	guard(mutex)(&phy_dev->phy_lock);

[Severity: Low]
Both stm32_usb2phy_enable() and stm32_usb2phy_disable() mix guard(mutex)
with goto-based error unwinding.  In newly introduced functions, the
cleanup API convention is to use either explicit mutex_lock()/mutex_unlock()
with goto unwinding or scope-based cleanup throughout.

> +
> +	/* Check if a phy is already init or clkpll in use */
> +	if (phy_dev->en_refcnt)
> +		return 0;
> +
> +	phy_dev->en_refcnt++;

[Severity: High]
Does this early return skip incrementing phy_dev->en_refcnt when a second
consumer enables an already-active PHY?

On STM32MP25, usbh_ohci and usbh_ehci consume both the clocks and the PHY
from usb2_phy1, so clkpll_prepare and phy_init overlap.  Because en_refcnt
never exceeds 1, the first stm32_usb2phy_disable() drops it to 0 and
asserts reset, disables phyref, and disables vdd33 while the other consumer
is still active.  The remaining consumer's disable then underflows and
returns -EINVAL; on the phy_exit() path, phy-core aborts before decrementing
phy->init_count, leaving the PHY wedged against re-initialization.

Incrementing en_refcnt on the fast path (if (phy_dev->en_refcnt++) return 0)
would keep the reference count balanced.

[ ... ]

> +	ret =3D reset_control_reset(phy_dev->rstc);
> +	if (ret)
> +		goto error_clkdis;

[Severity: High]
As reported by Fabrice Gasnier on v6 [1], can reset_control_reset() succeed
on STM32MP25?

Both usb2_phy1 and usb2_phy2 use the STM32 RCC reset controller
(stm32_reset_ops), which implements .assert, .deassert, and .status but has
no .reset callback.  reset_control_reset() therefore unconditionally returns
-ENOTSUPP, breaking every PHY init and PLL clock prepare.

In addition, stm32_usb2phy_disable() uses reset_control_assert() and
reset_control_deassert(), and neither probe nor enable asserts phy_dev->rstc
before writing phyrefsel_mask, so a warm-rebooted or bootloader-active PHY
would be reconfigured while out of reset.  Asserting reset before updating
phyrefsel_mask (or in probe) and calling reset_control_deassert() here
would handle both.

[ ... ]

> +	ret =3D regulator_disable(phy_dev->vdd33);
> +	if (ret)
> +		goto error_reg;
> +
> +	return 0;
> +
> +error_reg:
> +	clk_prepare_enable(phy_dev->phyref);
> +	reset_control_deassert(phy_dev->rstc);
> +error_refcnt:
> +	phy_dev->en_refcnt++;
> +
> +	return ret;
> +}

[Severity: Medium]
Can error_reg leave phyref disabled while restoring en_refcnt?
clk_prepare_enable() and reset_control_deassert() are unchecked on rollback;
if clk_prepare_enable() fails, en_refcnt is still incremented back to 1 and
the next stm32_usb2phy_disable() will underflow phyref's CCF prepare/enable
counts.

Separately, stm32_usb2phy_clkpll_unprepare() is a void clk_ops callback
that discards errors from stm32_usb2phy_disable().  If
reset_control_assert() or regulator_disable() fails during clk_unprepare(),
CCF still drops clkpll_hw's prepare_count to 0 while en_refcnt rolls back
to 1, permanently leaking en_refcnt, phyref, and vdd33.

> +
> +static int stm32_usb2phy_set_mode(struct phy *phy, enum phy_mode mode, i=
nt submode)
> +{
> +	struct stm32_usb2phy *phy_dev =3D phy_get_drvdata(phy);
> +	u32 mask =3D SYSCFG_USB2PHY2CR_USB2PHY2CMN |
> +		   SYSCFG_USB2PHY2CR_VBUSVALID |
> +		   SYSCFG_USB2PHY2CR_VBUSVLDEXT;
> +	u32 val;
> +	int ret;
> +
> +	if (mode =3D=3D PHY_MODE_USB_HOST) {
> +		val =3D SYSCFG_USB2PHY2CR_VBUSVALID;
> +	} else if (mode =3D=3D PHY_MODE_USB_DEVICE) {
> +		val =3D SYSCFG_USB2PHY2CR_USB2PHY2CMN |
> +		      SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL |
> +		      SYSCFG_USB2PHY2CR_VBUSVLDEXT;
> +		mask |=3D SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL;
> +	} else {
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does switching from PHY_MODE_USB_DEVICE back to PHY_MODE_USB_HOST leave
SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL set?

When DWC3 DRD transitions usb2_phy2 from device mode to host mode, the host
branch omits SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL from mask, so
regmap_update_bits() clears VBUSVLDEXT while leaving VBUSVLDEXTSEL latched
at 1, pointing the VBUS valid mux at a deasserted override.  Including
SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL in the base mask would clear it in host
mode.

[ ... ]

> +static int stm32_usb2phy_clkpll_prepare(struct clk_hw *hw)
> +{
> +	struct stm32_usb2phy *phy_dev =3D container_of(hw, struct stm32_usb2phy,
> +						     clkpll_hw);
> +
> +	return stm32_usb2phy_enable(phy_dev);
> +}
> +
> +static void stm32_usb2phy_clkpll_unprepare(struct clk_hw *hw)
> +{
> +	struct stm32_usb2phy *phy_dev =3D container_of(hw, struct stm32_usb2phy,
> +						     clkpll_hw);
> +
> +	stm32_usb2phy_disable(phy_dev);
> +}

[Severity: High]
Can this cause an ABBA deadlock between CCF's global prepare_lock and
phy_dev->phy_lock?

CPU0                              CPU1
----                              ----
lock(&prepare_lock)
                                  lock(&phy_dev->phy_lock)
lock(&phy_dev->phy_lock)
                                  lock(&prepare_lock)

 *** DEADLOCK ***

CPU0: clk_prepare() -> stm32_usb2phy_clkpll_prepare()
        -> stm32_usb2phy_enable()
CPU1: phy_init() -> stm32_usb2phy1_init() -> stm32_usb2phy_enable()
        -> clk_get_rate() / clk_prepare_enable()

Because usbh_ohci and usbh_ehci concurrently use usb2_phy1 as both a clock
provider and a PHY provider, both lock orders are reachable at runtime and
clk_prepare_lock() blocks across different tasks.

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
Can clkcmn_hw and stm32_usb2phy_set_mode() race and clobber
SYSCFG_USB2PHY2CR_USB2PHY2CMN on st,stm32mp25-usb2phy2?

CPU0                              CPU1
----                              ----
phy_set_mode(PHY_MODE_USB_HOST)
  regmap_update_bits(..., 0)
                                  clk_unprepare(clkcmn)
                                    regmap_set_bits(..., USB2PHY2CMN)
                                      <-- overwrites host-mode bit

stm32_usb2phy_probe() exports clkcmn_hw for both PHYs, while
stm32_usb2phy_set_mode() updates the same bit under phy->mutex with no
shared lock or state coordination with clkcmn_hw (which runs under CCF's
prepare_lock).

[ ... ]

> +	pllname =3D devm_kasprintf(dev, GFP_KERNEL, "clk_%s_48m",
> +				 of_node_full_name(dev->of_node));

[Severity: Low]
Should this suffix be _480m instead of _48m?
stm32_usb2phy_clkpll_recalc_rate() returns 480000000 Hz, so the _48m clock
name in debugfs clk_summary contradicts the actual 480 MHz rate.

[1] https://lore.kernel.org/r/456ec576-0322-4e4a-b9b7-c92c873275a2@foss.st.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221221242.1911=
42-1-marex@nabladev.com?part=3D1
