Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632248;
	b=JJpOT6KHXhTR4xs16xE+cE+J5Q+EQEjuaKrNgkbIqzFz0JbvWp5EXwtzKG71G3dEec1N
	 IjuCZ7o/U9RYArf8/iFF2a2/5QY5P4gs47aMSs0URGPADVOrytUm2uoaU/wYZ8Pm06tyy
	 n62eTYUDWhPuxMEh5bmLOckBy78+4k+KuqdQswRaa211bJfNTGavu4P5J9DxCH76YeOmy
	 OnHu8uQ/C8oqrOfuI8yz/lrUvY8MYAZ4OB9aT1qM1pUbnxZwamQwNte76AVlLQC6LINUd
	 OtK55hTmeG0+umzwo/jyT78o2FgrolWKRCfE16V8KSwHnNM/u735pR2wHoaA3l7eINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YSNDJBGbHDEt+nARwTADWY/1SpbqVjdcpsGOAV63KuI=;
	b=Ms/Nq8st9slNBI423khLn8p4y6Ixw81Yz+ssJze99PQtvOCcgawocNAj7dUowg33RnFs
	 mA5p7EvK3lFbEBrsG+8dATzJ0jh8MnuhYCwt4b6/has621Fj42Xw/MlzYA+PO2xnpdxSI
	 0w7mWCqUWZ7qEsodRJNe3aX7V1TczNYyV/h3iJMN/2HNYQhRNnfByYll3T2T7allwu52h
	 cjAn/mz/pnETdryGhI5kFuM/YW7K/4GY4gsiqtG6dQ0/2/Ul90kXWOC8WOjqF071F34bX
	 e4Oo44XrgcIt7reDs280hDNSCf1aeeCXltpq7HTIIk/D3+yfvCl+77uZDY5oMY5Au7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j9c82X/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877C4606A6A0
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9c82X/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82CAD1F000D9;
	Fri, 18 Dec 2026 22:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797632247;
	bh=YSNDJBGbHDEt+nARwTADWY/1SpbqVjdcpsGOAV63KuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9c82X/MArWbUEVMyRsvdr01LEwwstVJ9sv4JAMxByC/M5R+FkubV7WEI9LXfg9pS
	 irpEey5R44xEQEWsJEnIsAYSWfAeM4i9+snXTjNSIcvN8YgHzUSoOn8wJlcVT5nG57
	 QgbLsDJwW3ZBj/vorSJrBIPt92KZ03OnuW9XF900PSZE7MoYOPSNdYzbGPyUb4TT/G
	 Rku+JXToPXyqbaGTEusareeHlOMUb3PvomEjKw/vYxWrMIXJkl2K1qQ/HbOVvrAEEE
	 1SG3eoVfDO3iWE/zbm1mH2RQVM7aPmb44VolQImyXbJN+XpJv6BkDTGJ1Be9YEcvJL
	 /tnRITZOgfQdQ==
Message-ID: <sashiko-outbox-278724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
 driver for R-Car X5H
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218220333.547237-3-marek.vasut+renesas@mailbox.org>
References: <20261218220333.547237-1-marek.vasut+renesas@mailbox.org>
 <20261218220333.547237-3-marek.vasut+renesas@mailbox.org>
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
Date: Fri, 18 Dec 2026 22:17:27 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] phy: renesas: PCIe 1 channel mapping mismatch breaks PCIe 1 PHY
  ops
- [High] phy: renesas: normal sleep PM ops break noirq consumers and
  active PHYs
- [High] phy: renesas: OOB loop, wrong bound, and PM leak in
  mp_phy_init_dom_multi()
- [Medium] phy: renesas: regmap_set_bits() skips TCA_TCPC trigger in
  mp_phy_power_on_usb()
- [Medium] phy: renesas: SRAM_EXT_LD_DONE not cleared on channel exit or
  PCIe power-off
- [Medium] phy: renesas: async pm_runtime_put() race in
  mp_phy_exit_dom_multi()
- [Low] phy: renesas: always-false unsigned bounds check in
  mp_phy_validate_xpcs()
--

commit 60f3371a48765ae18212d79fe39c49ac9936e1d8
Author: Thanh Quan <thanh.quan.xn@renesas.com>

phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H

Add a generic PHY driver for the Renesas R-Car X5H (R8A78000)
Multi-Protocol PHY block, supporting PCIe4, USB 3.2, and Ethernet XPCS
across four multiplexed channels.

> diff --git a/drivers/phy/renesas/phy-rcar-gen5-mpphy.c b/drivers/phy/rene=
sas/phy-rcar-gen5-mpphy.c
> new file mode 100644
> index 0000000000000..3cf2f806ebd0f
> --- /dev/null
> +++ b/drivers/phy/renesas/phy-rcar-gen5-mpphy.c

[ ... ]

> +	for (unsigned int ch =3D ch_first; ch <=3D ch_last; ch++)
> +		mp_phy_write_firmware(priv->chan[ch].phy);
> +
> +	for (unsigned int ch =3D ch_first; ch <=3D ch_last; ch++)
> +		regmap_set_bits(priv->map, MPPHY_PXSRAMCNT(ch), SRAM_EXT_LD_DONE);
> +
> +	for (unsigned int ch =3D ch_first; ch <=3D ch_last; ch++)
> +		regmap_clear_bits(priv->map, MPPHY_PCS0REG5, MPPHY_PCS0REG5_CH(ch));

[Severity: Medium]
Can SRAM_EXT_LD_DONE remain set across channel re-initialization or PCIe
link restart?

SRAM_EXT_LD_DONE is only cleared in mp_phy_resume(). If one channel exits
and re-initializes while another channel keeps priv->dev runtime-active,
mp_phy_resume() never runs, so mp_phy_update_firmware_multi() writes
firmware with SRAM_EXT_LD_DONE already set and regmap_set_bits() skips the
MMIO write. The same happens when rcar_gen5_pcie_ltssm_control() toggles
phy_power_off() and phy_power_on() without phy_exit(), since mp_phy_ops
has no .power_off callback to clear SRAM_EXT_LD_DONE or re-assert
MPPHY_PCS0REG5_CH(ch).

This breaks the SRAM firmware reload handshake and can cause firmware boot
failure or timeouts. Clearing SRAM_EXT_LD_DONE on channel exit and before
firmware upload, and adding a .power_off callback for PCIe, would avoid
this.

[ ... ]

> +static int mp_phy_init_dom_multi(struct mp_phy_priv *priv,
> +				 unsigned int ch_first, unsigned int ch_last)
> +{
> +	unsigned int ch;
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(priv->dev);
> +	if (ret < 0) {
> +		dev_err(priv->dev, "Failed to power on domain for PHY: %pe\n",
> +			ERR_PTR(ret));
> +		return ret;
> +	}
> +
> +	for (ch =3D ch_first; ch <=3D ch_last; ch++) {
> +		ret =3D pm_runtime_resume_and_get(priv->pd_list->pd_devs[ch + 1]);
> +		if (ret < 0) {
> +			dev_err(priv->dev, "Failed to power on domain for channel %u: %pe\n",
> +				ch, ERR_PTR(ret));
> +			goto err_phy;
> +		}
> +	}
> +
> +	for (ch =3D ch_first; ch <=3D ch_last; ch++) {
> +		ret =3D reset_control_reset(priv->resets[ch + 1].rstc);
> +		if (ret) {
> +			dev_err(priv->dev, "Failed to toggle reset for channel %u: %pe\n",
> +				ch, ERR_PTR(ret));
> +			goto err_rst;
> +		}
> +	}
> +
> +	return 0;
> +
> +err_rst:
> +	for (ch =3D ch_first; ch <=3D ch_last; ch++)
> +		reset_control_assert(priv->resets[ch + 1].rstc);
> +
> +	ch =3D ch_last + 1;
> +err_phy:
> +	for (--ch; ch >=3D 0; ch--)
> +		pm_runtime_put(priv->pd_list->pd_devs[ch + 1]);
> +	return ret;
> +}

[Severity: High]
As reported by Geert Uytterhoeven on v4 [1], can the err_phy unwind loop
underflow ch and read past priv->pd_list->pd_devs[]?

Because ch is unsigned int, ch >=3D 0 is always true. When powering on a
channel domain or toggling a reset fails, --ch wraps to UINT_MAX, causing
an infinite loop and out-of-bounds access on pd_devs[].

When ch_first > 0 (such as USB on channel 2 or 3), unwinding down to 0
also drops runtime PM references on sibling channels that this call did
not acquire. Finally, the error path never calls pm_runtime_put(priv->dev),
leaking the reference taken at the start of the function.

Unwinding with while (ch-- > ch_first) followed by
pm_runtime_put(priv->dev) fixes all three issues.

[ ... ]

> +	for (unsigned int ch =3D ch_first; ch <=3D ch_last; ch++)
> +		pm_runtime_put(priv->pd_list->pd_devs[ch + 1]);
> +
> +	pm_runtime_put(priv->dev);
> +
> +	return rv;
> +}

[Severity: Medium]
Can the async pm_runtime_put() calls here suspend the core domain before
the channel power domains finish suspending?

mp_phy_probe() attaches the power domains with PD_FLAG_NO_DEV_LINK, so no
runtime PM device links order pd_devs[1..4] against priv->dev. Because
pm_runtime_put() queues asynchronous work onto the unbound pm_wq, two
workers can run in reverse order when the last active channel exits:

kworker A (pm_wq)                 kworker B (pm_wq)
mp_phy_suspend(priv->dev)
  reset_control_assert(resets[0])
  pm_runtime_put(pd_devs[0])      <-- core reset/PD torn down first
                                  rpm_suspend(pd_devs[ch + 1])

This violates the hardware power-down order enforced on power-up and risks
bus hangs or corrupted power-domain state on power-gating genpds. Putting
the channel domains with pm_runtime_put_sync() before putting priv->dev
would preserve the ordering.

> +static int mp_phy_validate_pcie4(struct phy *phy)
> +{
> +	struct mp_phy_chan_priv *chan =3D phy_get_drvdata(phy);
> +	struct mp_phy_priv *priv =3D chan->priv;
> +
> +	if (chan->ch !=3D 0 && chan->ch !=3D 1) {
> +		dev_err(priv->dev, "Invalid PHY ID %d for PCIe 0 or 1\n", chan->ch);
> +		return -EINVAL;
> +	}
> +
> +	if (priv->num_lanes[chan->ch] !=3D 2 &&
> +	    priv->num_lanes[chan->ch] !=3D 4 &&
> +	    priv->num_lanes[chan->ch] !=3D 8) {
> +		dev_err(priv->dev, "Invalid lane count for PCIe %d\n", chan->ch);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}

[Severity: High]
Does mp_phy_validate_pcie4() confuse the physical channel ID with the PCIe
controller index?

mp_phy_parse_dt() sets chan->ch to the physical channel (0..3) and
mp_phy_xlate() indexes priv->chan[] by the DT PHY ID. In
mp_phy_valid_configs[], PCIe 1 always starts at physical channel 2, while
channel 1 is Ethernet (XPCS) or part of PCIe 0 x4.

Rejecting chan->ch =3D=3D 2 makes every binding-compliant PCIe 1 consumer
(<&mpphy 2 0>) fail with -EINVAL, while passing <&mpphy 1 0> aliases
Ethernet channel 1 or PCIe 0. mp_phy_init_pcie4(), mp_phy_exit(), and
mp_phy_power_on_pcie4() share this mismatch by indexing
priv->num_lanes[chan->ch] and computing channel ranges from 2 * chan->ch.

Storing the PCIe controller index per channel (or validating chan->ch as
0 or 2 and indexing priv->num_lanes[chan->ch / 2] with ranges starting at
chan->ch) would align the callbacks with the DT binding.

[ ... ]

> +static int mp_phy_validate_xpcs(struct phy *phy)
> +{
> +	struct mp_phy_chan_priv *chan =3D phy_get_drvdata(phy);
> +	struct mp_phy_priv *priv =3D chan->priv;
> +
> +	if (chan->ch < 0 && chan->ch > 3) {
> +		dev_err(priv->dev, "Invalid PHY ID %d for XPCS\n", chan->ch);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can this bounds check ever trigger? Because chan->ch is unsigned int and
the condition uses && instead of ||, it is always false. Checking
chan->ch >=3D MPPHY_NUM_CHANNELS (with %u in the format string) would make
it effective.

[ ... ]

> +	regmap_set_bits(priv->map, TCA_OFFSET(chan->ch) + TCA_TCPC, TCA_TCPC_VA=
LID);
> +	ret =3D mp_phy_reg_wait(priv, TCA_OFFSET(chan->ch) + TCA_INTR_STS, 0x1,=
 0x1);
> +	if (ret)
> +		return ret;
> +
> +	regmap_write(priv->map, TCA_OFFSET(chan->ch) + TCA_INTR_STS, 0x1503);
> +	regmap_set_bits(priv->map, TCA_OFFSET(chan->ch) + TCA_TCPC,
> +			TCA_TCPC_VALID |
> +			FIELD_PREP(TCA_TCPC_MUX_CONTRL,
> +				   TCA_TCPC_MUX_CONTRL_USB_CONN));

[Severity: Medium]
Can regmap_set_bits() skip the TCA_TCPC trigger write and cause
mp_phy_reg_wait() to time out?

regmap_set_bits() calls _regmap_update_bits() with force =3D false, so no
MMIO write occurs if TCA_TCPC_VALID (and TCA_TCPC_MUX_CONTRL_USB_CONN) are
already set, such as on a repeated phy_power_on() or after bootloader
initialization. Without an actual write, TCA_INTR_STS never asserts and
mp_phy_power_on_usb() fails with -ETIMEDOUT.

Using regmap_set_bits() also fails to clear stale bits in the 3-bit
TCA_TCPC_MUX_CONTRL field. Calling regmap_write_bits() with mask
(TCA_TCPC_VALID | TCA_TCPC_MUX_CONTRL) would force the write and update
the full mux field.

[ ... ]

> +static const struct dev_pm_ops mp_phy_pm_ops =3D {
> +	RUNTIME_PM_OPS(mp_phy_suspend, mp_phy_resume, NULL)
> +	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
> +};

[Severity: High]
Does wiring pm_runtime_force_suspend/resume into SYSTEM_SLEEP_PM_OPS break
noirq consumers such as pcie-rcar-gen4?

drivers/pci/controller/dwc/pcie-rcar-gen4.c uses DEFINE_NOIRQ_DEV_PM_OPS,
calling phy_exit() in suspend_noirq and phy_init()/phy_power_on() in
resume_noirq. During suspend, normal-phase pm_runtime_force_suspend() runs
first, asserting core reset and powering off pd_devs[0] before
pcie-rcar-gen4 calls phy_exit(). During resume, resume_noirq runs while
runtime PM on priv->dev is still disabled, so pm_runtime_resume_and_get()
either fails with -EACCES or returns 1 without calling mp_phy_resume(),
letting the later normal-phase mp_phy_resume() reset the core and wipe out
the re-initialized PCIe PHY state.

Independently, for any active consumer that does not call phy_exit() and
phy_init() across system sleep, mp_phy_resume() leaves MPPHY_PCS0REG5 set
and SRAM_EXT_LD_DONE cleared while chan->initialized remains true, leaving
the channel wedged after resume.

[1] https://lore.kernel.org/r/793a85ae-d177-45ab-b27a-c9ef174ad8e1@app.fast=
mail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218220333.5472=
37-1-marek.vasut+renesas@mailbox.org?part=3D2
