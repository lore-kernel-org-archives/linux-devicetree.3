Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875793;
	b=lUx36skEEFdMRqkUBbwOxvwCWa7K0bePMTvyLq8PmbsYyju9sP4yLMt6SBSKLZkvczoC
	 uvqDCg1AGyUc1JpUb1Folf6Nb6dmTnTHqH52CuEA5H6AFPoEjkm+ilP/NsqSFSnx5oBzG
	 8lgHejH3WfzqMZAGoOmrnqSjiY820F/RXUzQlm0tJ0UfwiOzZZKuy8cj4JnICIAt0CbU9
	 7AYloZAMxrho/KIyh7AMYqVB4UAetfj37UJkEM6kxCjXwXJGDMl3mg6Sv1hrzFoGVxZzI
	 573cvLUZyA3W8PA+pOabp6wd6in0B4Y1SYL2ZYIeRXcEXtUYIq0RhqZgcOhWPyc3d4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7MJzk76tW+lXvknWnxyDr4HLizlK/TAQSGz1uSgFE/I=;
	b=EXxmufAI71+0vrERq9Nl4mT2T3Cvn7FwT3XaJ1muMqvoHTUJPd23SqIxi4NX/QBfpcvs
	 VdCn1sFaLYFokhbJ78T8rX3l+bY6MQuzgTrxdHb/CmaVRfj5FP6Lnk7u1tHY8fbeXLAB/
	 ITwTUGjsOsvySEu6f3ChsMeZ1FuJy1D+BqCWAg5/f06u/JcOc12XULRKmuh3hN7CTt5jb
	 dcU8kMT9e+GU/LB76ASpaevlHssk7eHj6EHt8tqLVrVk25t+oA47OfCIZm8iIXvSuok/T
	 Y7DOhjXjzfjMkUsam4U0XRyFAUoSdg4HtkmXO1gHEgdZT3VrfWL+eUPBSXasxIi+aAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKTeaENc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE19A606A32F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKTeaENc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 737F11F00A1E;
	Thu, 10 Dec 2026 04:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875793;
	bh=7MJzk76tW+lXvknWnxyDr4HLizlK/TAQSGz1uSgFE/I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JKTeaENckfpwpuefTUyXoBPWFGu+XvMqZ1qBvxzZ0Mby/UCmY/Lh7mj6HiQQj/XUr
	 LgQtHjCEK0euzG0vtkCMyJz8zT9CmiFvVrQ7bWx59mg4KTc+6H0BXuaSkjXz11G8F3
	 5dDBu5Yiy/0Y82cY6/FHnonm9Y+B/06sd0aeSpUn5yR1ZGRyLXbMZzdB8q+dsvB2oX
	 0zTiuhC9YrB50t6tmOZbRJ4BLeI8ShGP8B9KJS8BAi7k2rgywyX8pvrAtDmfESET8I
	 PoQfyQXkGw9lQLQvJ8WOT7btikVroh17Ud0jQftp2yTs9+67xyQKetOqETPeS3SkiY
	 ZhaD12ygIvzhw==
Message-ID: <sashiko-outbox-260151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 21/23] net: phy: as21xxx: Support reversed MDI
 pair routing on AS22xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-as21xxx-gen2-v1-21-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-21-f38c790f65bb@collabora.com>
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
Date: Thu, 10 Dec 2026 04:09:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: phy: as21xxx: pair order unapplied when first
  config_aneg() is forced
- [Medium] net: phy: as21xxx: missing -ENOSYS check in
  as22xxx_config_pair_order()
- [Low] net: phy: as21xxx: as22xxx_config_pair_order() does not ignore
  -ENOSYS
--

commit eedda5754ae0a58575241777be15f99a4c2baaf3
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

net: phy: as21xxx: Support reversed MDI pair routing on AS22xxx

This commit reads the enet-phy-pair-order device tree property during
AS22xxx post-firmware setup and sends an IPC command to configure
reversed MDI pair routing when present.

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 7b098460c7ad6..97e6cc86ecb5d 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c

[ ... ]

> +static int as22xxx_config_pair_order(struct phy_device *phydev)
> +{
> +	struct device_node *np =3D phydev->mdio.dev.of_node;
> +	u32 order;
> +	int ret;
> +
> +	ret =3D of_property_read_u32(np, "enet-phy-pair-order", &order);
> +
> +	/* Keep the mapping the firmware defaults to when not described */
> +	if (ret =3D=3D -EINVAL)
> +		return 0;
> +
> +	if (ret || order > 1) {
> +		if (!ret)
> +			ret =3D -EINVAL;
> +
> +		phydev_err(phydev, "Failed to get enet-phy-pair-order: %d\n", ret);
> +		return ret;
> +	}

[Severity: Low]
Should as22xxx_config_pair_order() also ignore -ENOSYS from
of_property_read_u32()?

CONFIG_AS21XXX_PHY does not depend on OF, so with CONFIG_OF disabled
of_property_read_u32() returns -ENOSYS instead of -EINVAL.

When a PHY with pre-loaded firmware is bound via sysfs bind_store()
(which treats the -ENOSYS return from aeon_match_phy_device() as a
match), aeon_probe() fails here instead of keeping the firmware default.

Ignoring both -EINVAL and -ENOSYS, as rtl8226_config_mdi_order() does,
avoids this failure.

[Severity: Medium]
Does missing the -ENOSYS check here regress as22xxx_post_fw_setup() on
CONFIG_OF=3Dn kernels?

as22xxx_post_fw_setup() previously tolerated CONFIG_OF=3Dn because
of_get_child_by_name() returns NULL.  With this change,
of_property_read_u32() hits the !CONFIG_OF stub and returns -ENOSYS,
causing aeon_probe() to log an error and fail during sysfs bind_store().

Checking ret =3D=3D -EINVAL || ret =3D=3D -ENOSYS, returning early when !np=
, or
using device_property_read_u32() preserves !CONFIG_OF support.

> +
> +	/* The reverse order exchanges TRD[0]<->TRD[3] and TRD[1]<->TRD[2],
> +	 * which Auto-MDI/MDI-X cannot produce. The firmware only applies the
> +	 * mapping when autoneg runs. As it leaves autoneg disabled once loaded,
> +	 * the first aeon_config_aneg() call always enables and restarts it, so
> +	 * there is no need to do it here.
> +	 */
> +	return as22xxx_set_trd_swap(phydev, order);
> +}

[Severity: Medium]
Can the reversed pair mapping remain unapplied if the first
aeon_config_aneg() call runs in forced mode?

If userspace configures forced speed and duplex while the PHY is attached
in PHY_READY before phy_start() (for example via ethtool -s eth0 autoneg
off speed 100 duplex full), phy_ethtool_ksettings_set() sets
phydev->autoneg =3D AUTONEG_DISABLE and calls _phy_start_aneg().

That reaches aeon_config_aneg(), which returns early via
genphy_c45_pma_setup_forced() without calling
aeon_check_and_restart_aneg() or aeon_restart_aneg().

Because auto-negotiation never runs, the firmware never applies the
TRD[0]<->TRD[3] and TRD[1]<->TRD[2] swap, leaving forced-mode links
unable to come up on boards with enet-phy-pair-order =3D <1>.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-as21xxx-ge=
n2-v1-0-f38c790f65bb@collabora.com?part=3D21
