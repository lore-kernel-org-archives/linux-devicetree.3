Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905335;
	b=hpJaXXt5wRGJXtcFGnKoEcG92MOEmVgJ/HiIhbWjTPEeql0e/6J4KfqsjiT1BPbjbtS/
	 fsbiqa/0+JJr2xRIOaql75QCFKQXvuCML1wulMPnQRao5GVZKuoduxd1k+zXfe23fMV7R
	 omvNCMs8BCC/XN3tohU+nfnbYgjFREFk+2rDGvDPMh5o75qbzZ/zghkqaDz+VRMvw+nW0
	 WRcFnFgM1DhGTyC6fwyAMneEq1DqUrl7AKgVMpZfc866ajgKSqy2olrmYfPLMJGY+2ijM
	 V35N22uwTvMl5tHHnc5HCCme7aWsjxzgRwH+epyWFcO+0SKYpNncn3qV6GP20+IBnKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905335;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P8ojJjMuwkfLIg4Rp2dQbJNIL0OJSdTDCe62R6+6Phc=;
	b=lFC1m6vUUNM9Ob+o/LC6CRk6mYXbD7ummywUxwZaqdhnZU1/nO6xtKUJIKClYJgg1M8U
	 yyhVr1czdk829raV9u09FGSq25VHYrdde8WluJqI2DVi39IVdlpdXR7Ws13K4Cv2vX3wn
	 52Lew6XJ1qzhVopARgWkjs/tuckxdWgqhleW6fxNyA7eYwIy3cKeTCKLxo8zOg6K3iJzu
	 jLf7ILfUfVtDk8WWlsohO/Peuc+Ap6/TYkpZsQJGe8FHvG1gDKpWzubKkXrZrfAAfF8FV
	 ENZHAyU+OCjNQUpC0eK6Rd21g7WFyG89bs/7gKm5tehKaQyv0ZgCvfAOBc4SMB5gV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrXonLv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BC3606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 02:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrXonLv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12A901F000D9;
	Tue, 22 Dec 2026 02:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905334;
	bh=P8ojJjMuwkfLIg4Rp2dQbJNIL0OJSdTDCe62R6+6Phc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LrXonLv8NQrJ3lmqLWfbO6IYlJKxCFLX7WrJMYQJY2c+nPmbsIWAPk7sWWudC2ENZ
	 /sMWGlD77UU+hNHmhdCtEi7ANYhg/qzH0IIkuhhx0lU90Ig7cfWlP8MfoYaHGQSNSy
	 qBwm/Ls/Pbn5Hg9EIOfAh4HJAGfkLt1CMDNIKJvBBhrUxwPKJWsDiWBBI2lElgUwWQ
	 1fYihwd1rIV9hg3iMkKJvLoK43DRjSvcPgjQ3xDd+4VP+ZcfcGo/zwWa2ySe3Fhufc
	 RMZGDG2odkrLHSj/jkwq7ty4xG6GtHAfgF2U1Fz+IkyYP8j+p9KGnEi93oYAzH7Nj/
	 e6jvlcDDNUsdw==
Message-ID: <sashiko-outbox-283614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO
 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marex@nabladev.com>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222015515.258218-1-marex@nabladev.com>
References: <20261222015515.258218-1-marex@nabladev.com>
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
Date: Tue, 22 Dec 2026 02:08:49 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] phy: stm32: unsupported reset_control_reset() and missing reset
  assert
- [High] phy: stm32: AB-BA deadlock between phy_lock and CCF
  prepare_lock
- [Medium] phy: stm32: broken rollback and refcount leak in
  stm32_usb2phy_disable()
- [Low] phy: stm32: uncoordinated USB2PHY2CMN writes in set_mode() and
  clkcmn
- [Low] phy: stm32: of_node_full_name() used on own DT node in
  stm32_usb2phy_probe()
- [Low] phy: stm32: dead write-only submode field and unused usb/role.h
  include
--

commit 3935a8c9efb1b1f96c53f3202c6f8de43420cda9
Author: Pankaj Dev <pankaj.dev@st.com>

phy: stm32: Add support for ST STM32MP25 USB2-FEMTO PHY

This commit adds a generic PHY and clock provider driver for the two
USB 2.0 FEMTO PHYs on STMicroelectronics STM32MP25 SoCs.

> diff --git a/drivers/phy/st/phy-stm32-usb2phy.c b/drivers/phy/st/phy-stm3=
2-usb2phy.c
> new file mode 100644
> index 0000000000000..4e47d19a63d34
> --- /dev/null
> +++ b/drivers/phy/st/phy-stm32-usb2phy.c

[ ... ]

> +struct stm32_usb2phy {
> +	struct phy				*phy;
> +	struct regmap				*regmap;
> +	struct device				*dev;
> +	struct reset_control			*rstc;
> +	struct clk				*phyref;
> +	struct regulator			*vdd33;
> +	const struct stm32mp2_usb2phy_hw_data	*hw_data;
> +	/* Synchronize en_refcnt */
> +	struct mutex				phy_lock;
> +	enum phy_mode				mode;
> +	unsigned int				en_refcnt;
> +	int					submode;

[Severity: Low]
Is phy_dev->submode used anywhere?

stm32_usb2phy_probe() initializes it to USB_ROLE_NONE (the only user of
linux/usb/role.h) and stm32_usb2phy_set_mode() saves the parameter, but
nothing ever inspects it.

[ ... ]

> +	ret =3D regmap_update_bits(phy_dev->regmap,
> +				 phy_dev->cr_offset,
> +				 phy_data->phyrefsel_mask,
> +				 field_prep(phy_data->phyrefsel_mask, refsel));
> +	if (ret)
> +		goto error_refcnt;
> +
> +	ret =3D regulator_enable(phy_dev->vdd33);
> +	if (ret)
> +		goto error_refcnt;
> +
> +	ret =3D clk_prepare_enable(phy_dev->phyref);
> +	if (ret)
> +		goto error_regdis;
> +
> +	ret =3D reset_control_reset(phy_dev->rstc);
> +	if (ret)
> +		goto error_clkdis;

[Severity: High]
As reported by Fabrice Gasnier on v6 [1], does this reset handling break PHY
initialization on STM32MP25?

The STM32MP25 RCC reset controller (stm32_reset_ops in
drivers/clk/stm32/reset-stm32.c) only implements .assert, .deassert, and
.status without a .reset callback, so reset_control_reset() unconditionally
returns -ENOTSUPP and fails every PHY init and PLL clock prepare.

In addition, neither stm32_usb2phy_probe() nor stm32_usb2phy_enable() asser=
ts
phy_dev->rstc before programming phyrefsel_mask.  Simply switching to
reset_control_deassert() without asserting reset first leaves the PHY out of
reset while changing phyrefsel and skips power-on reset on cold boot or warm
reboot.

[ ... ]

> +	ret =3D reset_control_assert(phy_dev->rstc);
> +	if (ret)
> +		goto error_refcnt;
> +
> +	clk_disable_unprepare(phy_dev->phyref);
> +
> +	ret =3D regulator_disable(phy_dev->vdd33);
> +	if (ret)
> +		goto error_reg;
> +
> +	mutex_unlock(&phy_dev->phy_lock);
> +
> +	return 0;
> +
> +error_reg:
> +	clk_prepare_enable(phy_dev->phyref);
> +	reset_control_deassert(phy_dev->rstc);
> +error_refcnt:
> +	phy_dev->en_refcnt++;
> +	mutex_unlock(&phy_dev->phy_lock);
> +
> +	return ret;
> +}

[Severity: Medium]
Can the rollback in stm32_usb2phy_disable() permanently leak en_refcnt or
underflow the phyref clock counts?

When reset_control_assert() or regulator_disable() fails, restoring en_refc=
nt
leaves the PHY enabled while void callers like stm32_usb2phy_clkpll_unprepa=
re()
(where CCF has already decremented prepare_count to 0) or the unchecked err=
or
path in stm32_usb2phy2_init() never retry disable, permanently leaking
en_refcnt, phyref, and vdd33.

In addition, the error_reg path ignores the return values of
clk_prepare_enable() and reset_control_deassert() before incrementing
en_refcnt.  If clk_prepare_enable() fails, the next stm32_usb2phy_disable()
calls clk_disable_unprepare() again and underflows the clock counts.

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
Can calling stm32_usb2phy_enable() and stm32_usb2phy_disable() from both the
PHY ops and the clk_ops cause an ABBA deadlock between phy_lock and CCF's
global prepare_lock?

CPU0                              CPU1
----                              ----
lock(&phy_dev->phy_lock)
                                  lock(prepare_lock)
lock(prepare_lock)
                                  lock(&phy_dev->phy_lock)

 *** DEADLOCK ***

CPU0: phy_init() -> stm32_usb2phy_enable() -> clk_get_rate()
CPU1: clk_prepare() -> stm32_usb2phy_clkpll_prepare() ->
      stm32_usb2phy_enable()

stm32_usb2phy_enable() and stm32_usb2phy_disable() call clk_get_rate(),
clk_prepare_enable(), and clk_disable_unprepare() while holding phy_lock,
which acquires global prepare_lock.  Because usbh_ohci and usbh_ehci are
separate platform devices sharing usb2_phy1 as both a PHY and a clock
provider, concurrent PHY init/exit and clock prepare/unprepare can wedge the
clock subsystem.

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
Can stm32_usb2phy_clkcmn_prepare()/unprepare() and stm32_usb2phy_set_mode()
clobber each other's SYSCFG_USB2PHY2CR_USB2PHY2CMN bit?

stm32_usb2phy_probe() registers clkcmn_hw for both st,stm32mp25-usb2phy1 and
st,stm32mp25-usb2phy2, and clkcmn_prepare()/unprepare() clear and set
SYSCFG_USB2PHY2CR_USB2PHY2CMN under CCF prepare_lock.  On usb2phy2,
stm32_usb2phy_set_mode() writes the same bit under phy->mutex with no shared
lock or state coordination, so interleaved calls silently overwrite the
hardware state.

[ ... ]

> +	pllname =3D devm_kasprintf(dev, GFP_KERNEL, "clk_%s_480m",
> +				 of_node_full_name(dev->of_node));
> +	if (!pllname)
> +		return -ENOMEM;
> +
> +	cmnname =3D devm_kasprintf(dev, GFP_KERNEL, "clk_%s_cmn",
> +				 of_node_full_name(dev->of_node));
> +	if (!cmnname)
> +		return -ENOMEM;

[Severity: Low]
Should dev_name(dev) be used here instead of of_node_full_name()?

Device node names are not ABI for individual drivers unless documented as
child nodes in the Devicetree binding, and two syscons with the same child
node name would collide in the global clock namespace.

[1] https://lore.kernel.org/r/456ec576-0322-4e4a-b9b7-c92c873275a2@foss.st.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015515.2582=
18-1-marex@nabladev.com?part=3D1
