Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010002;
	b=d4mSLY7LNqY8QmQTl3oLgjEK8IvnxK1DG6dQIvWp7SMFIQkBskw9XD+0jcfSFqOrZw3V
	 egN5Urg37JDPzuo4b0x5oQrQtonnJT3zJ5HyUPajNmT2RVRKCqSnnSPcw9/QWqGckrlk6
	 8609xh6U6xkFvT+o5S1eQmbQlVLr+BHaYQwjYLII1A1EZpH/zLlvputbxnSTR15VknROk
	 ZTN+Fy+1q8saYB3KY33HU1eN8Zgmo9W9WploVRbxEJ98qGqVyde8v6uTXBmPcwAvERC0I
	 LYjkKsAtFgUViGaarCu5vgKn5xeEQmyjwsWN3tKDY92iQiNsXTLa+fHXwhHc+YAdJyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ux8kKc4KAtvGCUyI1TNU3h2wyKXMIr0IsxIB7d0nz0Q=;
	b=fGEy9JcIKfMvaG9zRNG8yWYkpkF+0LnNq4RGVw1yic55skNKjAQibxOpdLz5VaG5N7Yw
	 fZLSjSorgz5CtoaqtMYisuljD/MW8ActbKGNVEn+bNMLCcc1fMZWA5iUVmq3dUtIAveXY
	 ziU+OwCWuNbctdOD3wonIcV8pNs2Qchny+PBarpQ+UG2rOcRMXNqmyJ6F0zWkUqPaiUwt
	 oXG/6tYyJmRTsQOtRyK55Xwl2leqNLmatdhLtY3yfPFI9Z7QyDPHSC9GDbikF3smQnku0
	 /s2hdc7nM1lLvKJEELlyUyTkNwqKmMNCdYeZpaJa/mgK1q4BmHSrpdfXPE15WC2xDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7290gw2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA636606A33D
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7290gw2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B16D1F000D9;
	Wed, 23 Dec 2026 07:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010002;
	bh=ux8kKc4KAtvGCUyI1TNU3h2wyKXMIr0IsxIB7d0nz0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E7290gw22pRE7zS6HjGqLWzziB2/Ta1re6gI1sL5wzu0RQUbUrWiiUkJ9BTlfrwWV
	 zVTSsC82khWxOncV1rGZ3ZqS9d9AVokm5+TOiJTM2gN+AzeXkWn1N3Mri4zMt+CP5e
	 UeBGaYWkl9csF5jU6fq4y6ngLvwShPAXqBva2fe9ZglVZ3g3uG46uzIAhl33mPDSju
	 gnacNMPeW0LuZctr+QcqkmQAxdUxgXJ7WqyUEcWczxt9AODjcOgedXa/MWEYA3iFgu
	 ZCs3ZbOit6eH5oqWIbt+zxPijr1TIYuSkNcgf5xkx1AhxyBkOVdVXzc34y2Cs3Uz41
	 oTzxVp09Go97Q==
Message-ID: <sashiko-outbox-285702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 net-next 5/5] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222071251.3430711-6-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
 <20261222071251.3430711-6-kyle.switch@motor-comm.com>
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
Date: Wed, 23 Dec 2026 07:13:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: dsa: yt922x_port_up() compares MLO_AN_* mode to PCS
  neg_mode
- [Medium] net: dsa: yt922x_dsa_port_change_mtu() skips non-CPU MAC MTU
  registers
- [Medium] net: dsa: yt922x_port_up()/down() write FORCE_OP via
  write-eliding RMW
- [Low] net: dsa: yt922x_cpu_port_set() calls __ffs() on unchecked
  cpu_ports_mask
--

commit b255e9cdf6fcbbbc2d91181298d60e181777fa70
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: motorcomm: Add support for Motorcomm YT922x

This commit adds basic DSA switch, phylink MAC, and PCS driver support
for the Motorcomm YT9224 switch alongside the existing YT921x driver.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm=
/chip.c
> index 057459660183d..fcaab00bd38ab 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -2697,6 +2714,553 @@ static const struct dsa_switch_ops yt921x_dsa_swi=
tch_ops =3D {
>  	.setup			=3D yt921x_dsa_setup,
>  };
> =20
> +static int yt922x_port_down(struct yt921x_priv *priv, int port)
> +{
> +	u32 mask;
> +	int res;
> +
> +	/* mac force down */
> +	mask =3D YT922X_PORT_LINK | YT922X_PORT_RX_MAC_EN |
> +	YT922X_PORT_TX_MAC_EN | YT922X_PORT_LINK_AN;
> +	res =3D yt921x_reg_clear_bits(priv, YT922X_PORTn_CTRL(port), mask);
> +	if (res)
> +		return res;
> +	/*
> +	 * Need force op to make soft configuration effective
> +	 * FORCE_OP is write-1-to-clear (W1C) to 0.
> +	 */
> +	mask =3D YT922X_PORT_FORCE_OP;
> +	res =3D yt921x_reg_set_bits(priv, YT922X_PORTn_CTRL(port), mask);
> +	if (res)
> +		return res;

[Severity: Medium]
Can yt921x_reg_set_bits() silently skip the YT922X_PORT_FORCE_OP write
here and in yt922x_port_up()?

yt921x_reg_set_bits() forwards to yt921x_reg_update_bits(), which returns
0 without calling yt921x_reg_write() when the read-back register already
has the target bit set.  If YT922X_PORT_FORCE_OP reads back as 1, the
strobe write is elided and the MAC configuration is not latched.

The preceding clear and update calls also omit YT922X_PORT_FORCE_OP from
mask, so a read-back 1 on bit 14 is written back prematurely during the
config update.  Reading YT922X_PORTn_CTRL() once, masking out
YT922X_PORT_FORCE_OP for the config write, and issuing an explicit
yt921x_reg_write() with YT922X_PORT_FORCE_OP set avoids both.

[ ... ]

> +	/* Link auto-negotiation: enable LINK_AN as long as inband is true */
> +	if (pp->inband)
> +		ctrl |=3D YT922X_PORT_LINK_AN;
> +	else
> +		ctrl |=3D YT922X_PORT_LINK;
> +
> +	if (mode =3D=3D PHYLINK_PCS_NEG_INBAND_ENABLED &&
> +	    interface !=3D PHY_INTERFACE_MODE_SGMII)
> +		ctrl |=3D YT922X_PORT_FC_AN;

[Severity: Medium]
As reported by Jakub Kicinski on v17 [1], can mode ever equal
PHYLINK_PCS_NEG_INBAND_ENABLED here?

phylink_link_up() passes pl->act_link_an_mode (MLO_AN_*, values 0..2) to
mac_link_up(), not PHYLINK_PCS_NEG_INBAND_ENABLED (0x50), so
YT922X_PORT_FC_AN is unreachable dead code and is always cleared.

Even with MLO_AN_INBAND, mac_link_up() does not distinguish
PHYLINK_PCS_NEG_INBAND_ENABLED from PHYLINK_PCS_NEG_INBAND_DISABLED, does
not receive permit_pause_to_mac (which yt922x_pcs_config() ignores), and
does not exclude PHY_INTERFACE_MODE_USXGMII or
PHY_INTERFACE_MODE_100BASEX where in-band words do not negotiate pause.

yt922x_pcs_config() also sets pp->inband from
neg_mode & PHYLINK_PCS_NEG_INBAND, which is true for
PHYLINK_PCS_NEG_INBAND_DISABLED even though BMCR_ANENABLE is cleared,
causing yt922x_port_up() to set YT922X_PORT_LINK_AN instead of
YT922X_PORT_LINK.

[ ... ]

> +	if (!dsa_port_is_cpu(dp))
> +		return 0;

[ ... ]

> +	if (port =3D=3D YT922X_SDS0 || port =3D=3D YT922X_SDS1) {
> +		if (port =3D=3D YT922X_SDS1)
> +			index =3D 1;
> +
> +		/* bit4: means the configuration has taken effect */
> +		data =3D ((frame_size / 1024) - 2) | (1 << 4);
> +		res =3D yt921x_reg_update_bits(priv,
> +					     YT922X_XGMAC_WATCHDOG_REG(index),
> +					     YT922X_XGMAC_WDOG_M,
> +					     YT922X_XGMAC_WDOG(data));
> +		if (res)
> +			goto out;
> +	} else {
> +		res =3D yt921x_reg_update_bits(priv,
> +					     YT922X_GAC_GLOBAL_REG,
> +					     YT922X_GMAC_GLOBAL_M,
> +					     YT922X_GMAC_GLOBAL(frame_size));
> +		if (res)
> +			goto out;
> +	}

[Severity: Medium]
Does yt922x_dsa_port_change_mtu() leave the other MAC frame-size registers
unconfigured when changing the MTU?

Non-CPU ports return 0 early, so this branch only runs for the CPU port.
On YT9224, where ports 0 and 8 are SerDes XGMAC and ports 4-7 are internal
GMAC, configuring port 8 as the CPU port only updates
YT922X_XGMAC_WATCHDOG_REG(1), leaving YT922X_XGMAC_WATCHDOG_REG(0) and
YT922X_GAC_GLOBAL_REG at their old limits and dropping jumbo frames on
user ports.

Programming YT922X_GAC_GLOBAL_REG and both YT922X_XGMAC_WATCHDOG_REG(0)
and YT922X_XGMAC_WATCHDOG_REG(1) unconditionally from the CPU port path
would keep all ports in sync with YT922X_JUMBO_CTRL_REG.

[ ... ]

> +	/* Enable DSA */
> +	priv->cpu_ports_mask =3D dsa_cpu_ports(ds);
> +	ctrl =3D YT921X_EXT_CPU_PORT_TAG_EN | YT921X_EXT_CPU_PORT_PORT_EN |
> +	       YT921X_EXT_CPU_PORT_PORT(__ffs(priv->cpu_ports_mask));

[Severity: Low]
Can __ffs(priv->cpu_ports_mask) be called with zero here?

DSA core only verifies that a switch tree has at least one CPU port
overall, so in a multi-switch tree where a YT9224 has no local CPU port,
dsa_cpu_ports(ds) returns 0 and __ffs(0) invokes undefined behavior in
__builtin_ctzl(0).  Checking for !priv->cpu_ports_mask and returning
-EINVAL avoids this.

[1] https://lore.kernel.org/r/20261110232653.2437215-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222071251.3430=
711-1-kyle.switch@motor-comm.com?part=3D5
