Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611175;
	b=rOyPF+RtL4UCoGUgIz0CU1cjsBZ+AqlklbovRSHgEWGaPxfAhUvvpc7LVcqxHYqdZ/DU
	 RQDFfZRqxpj1K+iSJIHx56ZEKSuumDDuJUSH7xPrRgQTmq99agdVc8nL6xhCtJwdqrxvR
	 6O3fV8ORxt/NylAFHBoKoHL8czmZVjEBMIPo9xCWT67y3d/FJI5Usa3tEKziE09P/+MjG
	 KRCD8aJv+lcjDiRCn79wEGrKIMHVbL9YVFAxpMPJvyoglFhXWKhB2gAn87/QRuJdub57x
	 aUKzA691YjqVPpGFxB0KK+RcMRfNRQHx4okFLB73cwNqIxHpGPMjL8bJ9Enew+9YqYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dk0l6d2kVXEO1HX5wDXs54gZiwPyL+JErLIbs6/qacw=;
	b=YJVurEplVQ/loYgwXO5NeG1ozdMxUjpmuFQuOWOtZwjGtH88Jtl/2+akQuhLGdWrYjja
	 +O4HKv+kYVa7+kuHYjtcB/JrXpWKMEQ/lAgpdCW3FRNan5thtOIlsaSjbRr9JPHybB4Zf
	 FFkn0dFQGgImDKp2jlllhS14wmcP8OocjBNZg+q+5MYoWoV3FfwgmITyKqiw30AlEZbzX
	 Va4hY78Wn2EeoZTGAoYp9Q44cD0xze6agpe1iq8POwHFx80SAS96rRAb2hfpcq1RZDvhZ
	 YgYLIyz3OnqsPydEZbdgt2neLNaknROXtJ4/MIkZW//CHgHlgOPl8onpMS39gRXk/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPY2LWxk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CAF606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 02:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPY2LWxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFEE01F00936;
	Mon,  7 Dec 2026 02:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796611175;
	bh=dk0l6d2kVXEO1HX5wDXs54gZiwPyL+JErLIbs6/qacw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FPY2LWxkLYLnAa/57nZuvwcJmul8g7zylyLvz1IKSCvFOFu+EgUb3jSRKPrn+/HEU
	 urM2GA363fLozK38xuktHLqCu6OjwLmS3uNGNS1IIUlhlSCVgdd2CMGFAxltvY0JOK
	 3igP+2n9s3pMXBEZCpl1h4PMTKj66lZzRzHKkoJODd5tsU27duLa9lKxTzSlP0lrsd
	 YGLFRXO00kZr0OJrdJow30EhDzhe8lPNs7sncCXx/Hb8LO/6h2isbsxe4aGNNuTGoX
	 /xL04NBcMPQZIgQ0OUDxK3yoV0L2f1GnbK3AQgVgVMN+BNGRBPghZazk2v3SpIsbKs
	 bnPLdkU7NNJwA==
Message-ID: <sashiko-outbox-253132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/2] phy: cix: add Sky1 USB/DP combo PHY driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207021533.1117005-3-gary.yang@cixtech.com>
References: <20261207021533.1117005-1-gary.yang@cixtech.com>
 <20261207021533.1117005-3-gary.yang@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:39:34 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] phy: cix: udphy_dp_phy_power_off() error return desyncs phy
  power_count
- [Medium] phy: cix: missing MMIO readback before
  reset_control_deassert()
- [Low] phy: cix: udphy_dp_phy_power_off() skips sync after failed DP
  power-on
- [Low] phy: cix: duplicate common and PLL entries across Sky1 mode
  tables
--

commit 6e4b50a2898dd2b007c90247ede5d0fc1aef9415
Author: Gary Yang <gary.yang@cixtech.com>

phy: cix: add Sky1 USB/DP combo PHY driver

This commit adds a driver for the CIX Sky1 USB/DP combo PHY, exposing
separate USB3 and DisplayPort PHYs along with a Type-C orientation switch
and mux.

> diff --git a/drivers/phy/cix/phy-cix-usbdp.c b/drivers/phy/cix/phy-cix-us=
bdp.c
> new file mode 100644
> index 0000000000000..47cf3a432fcc4
> --- /dev/null
> +++ b/drivers/phy/cix/phy-cix-usbdp.c
> @@ -0,0 +1,1850 @@

[ ... ]

> +static const struct reg_sequence sky1_udphy_usbdp_conf_normal[] =3D {
> +	{CMN_SSM_BIAS_TMR,              0x0018},
> +	{CMN_PLLSM0_PLLPRE_TMR,         0x0030},
> +	{CMN_PLLSM0_PLLLOCK_TMR,        0x00f0},

[Severity: Low]
This isn't a bug, but sky1_udphy_usbdp_conf_normal, sky1_udphy_dp_conf,
and sky1_udphy_usbdp_conf_flip duplicate roughly 80 common timer, PLL0/PLL1,
and PMA register entries verbatim, and expand identical per-lane writes
four times even though PHY_LANE_STRIDE is already defined.

Factoring out the shared common table and smaller mode/orientation delta
tables would cut down the repetition and make future table updates less
likely to drift out of sync.

[ ... ]

> +static int sky1_udphy_reinit(struct cix_udphy *udphy)
> +{
> +	int ret;
> +
> +	udphy->active_flip =3D udphy->flip;
> +
> +	sky1_udphy_set_orientation(udphy);
> +
> +	/*
> +	 * The APB clock is still enabled, so the block can be reset without
> +	 * running the full power-on sequence again.
> +	 */
> +	reset_control_assert(udphy->reset);
> +	reset_control_assert(udphy->preset);
> +	reset_control_deassert(udphy->preset);
> +
> +	sky1_udphy_write_mode_table(udphy);
> +
> +	reset_control_deassert(udphy->reset);
> +
> +	ret =3D sky1_udphy_wait_common_ready(udphy);
> +	if (ret)
> +		dev_err(udphy->dev, "PMA common block not ready\n");
> +
> +	return ret;
> +}
> +
> +static int sky1_udphy_init(struct cix_udphy *udphy)
> +{
> +	int ret;
> +
> +	udphy->active_flip =3D udphy->flip;
> +
> +	sky1_udphy_set_orientation(udphy);
> +
> +	/* usb rcsu reset is default deassert */
> +	reset_control_assert(udphy->reset);
> +	reset_control_assert(udphy->preset);
> +
> +	ret =3D sky1_udphy_clk_enable(udphy->apb_clk);
> +	if (ret) {
> +		dev_err(udphy->dev, "failed to enable APB clock\n");
> +		return ret;
> +	}
> +
> +	reset_control_deassert(udphy->preset);
> +
> +	sky1_udphy_write_mode_table(udphy);
> +
> +	reset_control_deassert(udphy->reset);

[Severity: Medium]
Can reset_control_deassert(udphy->reset) release core reset before the final
mode-table writes reach the PHY?

udphy_write_table() issues posted writel() calls to udphy->base, which on
arm64 is mapped Device-nGnRE and only orders accesses to the same
peripheral.  reset_control_deassert() writes to the separate s5_syscon
regmap in sky1_reset_deassert() before sleeping, so it does not flush
posted writes to udphy->base.

If the final writes are still in flight when core reset is deasserted, the
PMA can come up with an incomplete configuration.  A single readl() from
udphy->base at the end of sky1_udphy_write_mode_table() would ensure the
table writes have drained first.

[ ... ]

> +static int udphy_dp_phy_power_off(struct phy *phy)
> +{
> +	struct cix_udphy *udphy =3D phy_get_drvdata(phy);
> +
> +	guard(mutex)(&udphy->mutex);
> +
> +	udphy->dp_powered =3D false;
> +
> +	if (!(udphy->cur_mode & UDPHY_MODE_DP))
> +		return 0;

[Severity: Low]
Does this early return leave the PHY powered on after a failed deferred DP
power-on?

When udphy_dp_phy_power_on() defers power-on while USB3 is active and a
4-lane DP mux switch fails in udphy_dp_phy_power_on_locked(),
usbdp_typec_mux_set() returns before udphy_sync_mode().  cur_mode stays
UDPHY_MODE_USB with next_mode set to UDPHY_MODE_DP and needs_reinit true.

When the DP consumer later calls phy_power_off(), returning 0 here skips
udphy_sync_mode(), leaving the PHY powered with apb_clk enabled until the
next mux change or USB3 exit.

> +	udphy->cur_mode &=3D ~UDPHY_MODE_DP;
> +	phy_set_bus_width(phy, 0);
> +
> +	if (udphy->cur_mode !=3D UDPHY_MODE_NONE)
> +		return udphy_sync_mode(udphy);
> +
> +	/*
> +	 * The DP PHY was the last user, but the USB3 controller may still hold
> +	 * the PHY initialized. The PHY is still powered here, so account the
> +	 * USB mode again and only apply a deferred reprogramming instead of
> +	 * running the power-on sequence a second time.
> +	 */
> +	if (udphy->u3_initialized && (udphy->next_mode & UDPHY_MODE_USB)) {
> +		udphy->cur_mode |=3D UDPHY_MODE_USB;
> +		return udphy_sync_mode(udphy);
> +	}
> +
> +	return cix_usbdp_phy_power_off(udphy);
> +}

[Severity: Medium]
Can returning the error from udphy_sync_mode() here desynchronize driver
state from phy->power_count?

By this point dp_powered, UDPHY_MODE_DP, and the bus width are already
cleared.  If sky1_udphy_reinit() inside udphy_sync_mode() fails with
-ETIMEDOUT, phy_power_off() aborts before decrementing phy->power_count,
calling phy_pm_runtime_put(), or disabling phy->pwr.

Consumers like dw-dp ignore the return value of phy_power_off().  On the
next enable, phy_power_on() sees power_count =3D=3D 1 and skips
udphy_dp_phy_power_on(), leaving UDPHY_MODE_DP cleared so all later
udphy_dp_phy_configure() calls are ignored.

Since DP teardown has already completed and udphy_sync_mode() logs the
error while keeping needs_reinit set, should udphy_dp_phy_power_off()
return 0 after calling udphy_sync_mode()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207021533.1117=
005-1-gary.yang@cixtech.com?part=3D2
