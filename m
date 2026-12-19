Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708893;
	b=5kEuOADdtno4c8+oEi/nZsLOpuSTEDj6SZ4vhG27qkmwc4+u8PpDbEieKjBN+YxGJNFY
	 0a2CnEcrjspKenxCIY0Gbl0pd8k/jvzO+3yQfMX17cjLD+JCMg6uZSQNbuxn+RqSMAUxF
	 PtmAhnVH/wl5sSbmJBa4kUc4JifKdlZ9w+fzJ6lY25n017skYUND7mtuy9Ql0457YBtqE
	 e0z9NT6xfy0QC73hDnPyV49HB0rUuxfRUzJGBxd202b/yQO7C8qUjtAZkyTy91r9IbyBl
	 qxuJ5h2t8Q/weJtnfBed5wA2zuTpkAmNn1I1nEaC5CRjAMFSdxA31HTEUXkXLBjbAiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I1MvhfSCFbCeMpTUAaY/dWMhqRwXjTFgu+XmPS4Jk88=;
	b=KI5cXQkspe/qvO951Y7G4jfm2eF0Sn5VyXxVE7NBu7C8Ty6cEK0O+0c67iEP3pCRr294
	 u4ZwTlmK5z9APeryei65PRbu+KGdy4SNSrn4Q0c9fPvJrxj2tjQqADZeYL8p0jy8TY0Ta
	 yK5h/utgwOCC60qNoS/wwUTuPnNeZ/GPaBqXfmD0rm/Mt3l9ZV7XXJ3R7qc9JD4dS7Sxg
	 a4lKI2U1UvzQxijHB9IYZYHHt5J1erpyBqrC/FU1q2VeSVnLWJ1sElD+zibcx6IpfLyOJ
	 FdDL4N3aUkYYodUSPBmVrFA3VFz2OqC14vcepE/fBr36Fq/IRRwFunRCGYl6JdxU0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyRFmTuP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3FB606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 19:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyRFmTuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1091F000DA;
	Sat, 19 Dec 2026 19:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708892;
	bh=I1MvhfSCFbCeMpTUAaY/dWMhqRwXjTFgu+XmPS4Jk88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AyRFmTuPcUg2sZ4/VuXdkVxmvQIC4Ep0cadW6MOBXoycj/yxRcb+lKUK8LwD8zudd
	 /tbDicZ02jP4D0UVaeSb9K9WaFr6RvGSG9p55POZLcmpsTPpTK1f6r9seFfQM2l39Y
	 nlONL7Bxc/5pWVmbONlpYBswxSBFx5FJuJsMPHGsRZAkvErho14BOQrxVX1nN+H/l6
	 KyE0j3ay9zBEgWINJCKA9vs+OZxonZo0DwMjlFyPgjkC63UYNj0B4YYvbOg7guAN+L
	 N8wUGLKyaMBUXO2G2/ph1LKXehibj2YtP1reLmS6QMEk0PGwgLhv7LTMkqtxbw8LmQ
	 PK1iJzkRI6Czw==
Message-ID: <sashiko-outbox-279793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
 driver for R-Car X5H
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261219192003.84129-3-marek.vasut+renesas@mailbox.org>
References: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
 <20261219192003.84129-3-marek.vasut+renesas@mailbox.org>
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
Date: Sat, 19 Dec 2026 19:34:50 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] phy: renesas: PCIe callbacks confuse PHY channel ID with
  controller index
- [High] phy: renesas: NOIRQ PM ops with PD_FLAG_NO_DEV_LINK break sleep
  and resume
- [Medium] phy: renesas: non-forcing TCA_TCPC write breaks
  mp_phy_power_on_usb()
- [Medium] phy: renesas: SRAM_EXT_LD_DONE not cleared on channel exit
  breaks re-init
- [Low] phy: renesas: missing power_off op lets PCIe power_on()
  overwrite live SRAM
--

commit deb2ac2ebde776ddeab6ed484032f0319628c99f
Author: Thanh Quan <thanh.quan.xn@renesas.com>

phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H

This commit adds the Multi-Protocol PHY driver for Renesas R-Car X5H
(R8A78000) SoCs, supporting multiplexed PCIe4, USB 3.2, and Ethernet
XPCS channels across four PHY blocks.

> diff --git a/drivers/phy/renesas/phy-rcar-gen5-mpphy.c b/drivers/phy/rene=
sas/phy-rcar-gen5-mpphy.c
> new file mode 100644
> index 0000000000000..09b64469b91d4
> --- /dev/null
> +++ b/drivers/phy/renesas/phy-rcar-gen5-mpphy.c

[ ... ]

> +static int mp_phy_exit_dom_multi(struct mp_phy_priv *priv,
> +				 unsigned int ch_first, unsigned int ch_last)
> +{
> +	int ret, rv =3D 0;
> +
> +	for (unsigned int ch =3D ch_first; ch <=3D ch_last; ch++)
> +		regmap_set_bits(priv->map, MPPHY_PCS0REG5, MPPHY_PCS0REG5_CH(ch));
> +
> +	for (unsigned int ch =3D ch_first; ch <=3D ch_last; ch++) {
> +		ret =3D reset_control_assert(priv->resets[ch + 1].rstc);

[Severity: Medium]
Should mp_phy_exit_dom_multi() also clear SRAM_EXT_LD_DONE in
MPPHY_PXSRAMCNT(ch)?

mp_phy_resume() is currently the only place that clears SRAM_EXT_LD_DONE.
When one channel exits and later re-initializes while another channel keeps
priv->dev runtime-active, mp_phy_resume() never runs.  On re-init,
SRAM_EXT_LD_DONE is still set when the channel comes out of reset, so the
PHY treats external SRAM loading as already complete before
mp_phy_write_firmware() writes the image, and regmap_set_bits() in
mp_phy_update_firmware_multi() skips the MMIO write because the bit already
reads as 1.

[ ... ]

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
Does mp_phy_validate_pcie4() confuse the physical PHY channel ID with the
PCIe controller index?

The DT binding defines the first #phy-cells argument as the physical PHY ID
(0..3), and mp_phy_parse_dt() populates priv->chan[] by physical channel so
PCIe.1 starts at channel 2.  However, mp_phy_validate_pcie4() rejects any
chan->ch other than 0 or 1 and indexes priv->num_lanes[chan->ch], and
mp_phy_init_pcie4(), mp_phy_power_on_pcie4(), and mp_phy_exit() likewise
treat chan->ch as controller index 0 or 1 (deriving hardware channels from
2 * chan->ch).

When a DT consumer references PCIe.1 as <&mpphy 2 0>, validation fails with
-EINVAL; passing <&mpphy 1 0> instead collides with Ethernet channel 1 in
every configuration where PHY1 is PHY_TYPE_XPCS.  Validating chan->ch as 0
or 2 and deriving the controller index from chan->ch / 2 (or storing
mode_idx in struct mp_phy_chan_priv) would match the binding.

[ ... ]

> +	regmap_set_bits(priv->map, TCA_OFFSET(chan->ch) + TCA_TCPC, TCA_TCPC_VA=
LID);
> +	ret =3D mp_phy_reg_wait(priv, TCA_OFFSET(chan->ch) + TCA_INTR_STS, 0x1,=
 0x1);
> +	if (ret)
> +		return ret;
> +
> +	regmap_write(priv->map, TCA_OFFSET(chan->ch) + TCA_INTR_STS, 0x1503);
> +	regmap_write_bits(priv->map, TCA_OFFSET(chan->ch) + TCA_TCPC,
> +			  TCA_TCPC_VALID | TCA_TCPC_MUX_CONTRL,
> +			  TCA_TCPC_VALID |
> +			  FIELD_PREP(TCA_TCPC_MUX_CONTRL,
> +				     TCA_TCPC_MUX_CONTRL_USB_CONN));

[Severity: Medium]
Can regmap_set_bits() on TCA_TCPC skip the MMIO write and cause
mp_phy_power_on_usb() to time out?

regmap_set_bits() uses force =3D false, so _regmap_update_bits() omits the
hardware write whenever TCA_TCPC_VALID already reads as 1.  Because
mp_phy_ops has no .power_off callback, usb_phy_roothub_suspend() followed
by usb_phy_roothub_resume() when wakeup is enabled cycles phy_power_off()
and phy_power_on() without phy_exit(), leaving TCA_TCPC_VALID set from the
previous power-on; the write is then elided and the TCA_INTR_STS poll fails
with -ETIMEDOUT.

Using regmap_write_bits() with mask TCA_TCPC_VALID | TCA_TCPC_MUX_CONTRL to
write TCA_TCPC_VALID | FIELD_PREP(TCA_TCPC_MUX_CONTRL,
TCA_TCPC_MUX_CONTRL_NO_CONN) would both force the write and reset the mux
control field.  Clearing any stale TCA_INTR_STS bits before triggering
TCA_TCPC would also avoid a premature poll match.

[ ... ]

> +static const struct phy_ops mp_phy_ops =3D {
> +	.init		=3D mp_phy_init,
> +	.exit		=3D mp_phy_exit,
> +	.power_on	=3D mp_phy_power_on,
> +	.owner		=3D THIS_MODULE,
> +};

[Severity: Low]
Without a .power_off callback, can a phy_power_off() -> phy_power_on()
cycle without phy_exit() overwrite live PCIe PHY SRAM?

phy_power_off() still decrements phy->power_count to 0 when .power_off is
NULL, so a subsequent phy_power_on() re-enters mp_phy_power_on_pcie4() ->
mp_phy_update_firmware_multi() and writes firmware into channel SRAM while
the PHY is actively running out of reset.

[ ... ]

> +static const struct dev_pm_ops mp_phy_pm_ops =3D {
> +	RUNTIME_PM_OPS(mp_phy_suspend, mp_phy_resume, NULL)
> +	NOIRQ_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_re=
sume)
> +};

[Severity: High]
Do NOIRQ_SYSTEM_SLEEP_PM_OPS and PD_FLAG_NO_DEV_LINK break system suspend
and resume here?

Because mp_phy_probe() attaches pd_devs[0..4] with PD_FLAG_NO_DEV_LINK, no
device links are created and pd_devs[] sit after priv->dev in dpm_list.
During dpm_suspend_noirq(), genpd_suspend_noirq() powers off pd_devs[0]
before mp_phy_suspend() accesses MMIO registers and core reset.  During
dpm_resume_noirq(), mp_phy_resume() runs before genpd_resume_noirq() powers
pd_devs[0] back on, while runtime PM is disabled;
pm_runtime_resume_and_get(pd_devs[0]) then either returns 1 with the core
domain still off or fails resume with -EACCES.

This also breaks noirq resume for pcie-rcar-gen4, which calls phy_exit() in
suspend_noirq and phy_init() in resume_noirq.  pm_runtime_force_suspend()
suspends priv->dev and leaves needs_force_resume false, so
pm_runtime_force_resume() skips mp_phy_resume() and leaves priv->dev in
RPM_SUSPENDED with disable_depth =3D=3D 1; mp_phy_init_dom_multi() ->
pm_runtime_resume_and_get(priv->dev) then fails with -EACCES.

Finally, for any channel that stays initialized across sleep (such as USB
with wakeup enabled), mp_phy_suspend() asserts MPPHY_PCS0REG5,
MPPHY_PXTEST, and core reset while leaving chan[i].initialized true, and
mp_phy_resume() clears SRAM_EXT_LD_DONE without restoring channel
configuration or reloading firmware, wedging the channel after resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219192003.8412=
9-1-marek.vasut+renesas@mailbox.org?part=3D2
