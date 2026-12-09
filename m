Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827080;
	b=sJFc4IbRQ93rzhK8RkXUxnwMvWU3BwDsJgdYhp290onIYW8yeKmCjZd64DnHyb79Zipa
	 pzoiW1mwgAwjXyLRn1O3jBaw7qSFv9Cx6IlzOyDEXoXRlrR/hgjdZ5AuRVuMI83KrtK6d
	 +Xxf1FcR/kvlFWmfwRqEBSYQ4p808kTgNLS99htVAPFdgZXNo9+4iWn6//kw2YuwspKYf
	 th2wclncXHylfSR7FIfBCCtYnjKjcnUZ/WDDihk3SPehD07a9n5KAdDyFkS5oeHFKkJv1
	 iEfR8oAFDNs86TiiV2qcv9xAi9TISHwQTytFguc1/h2mIpYvNcU/8/b/tlDsS8G1SRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Emv5FPobGbUPU6iPwO9qAKX8mejLUNISYlCyEQ4B16Y=;
	b=uOO/SotZolTXDW5xQRixeuKlfZnwfo3hVyYl0sjo/c4VlY/rjGNMYu+k3J4o2FVZ9w0p
	 znMn0OUjm9oB6wK1vgqlJ9pEH4YHSiLjXw860zprsIGAGRUPnqLxznkP3/zN+7HULSXso
	 IHjP9eST3WAWfDNHfQs3FEjv+dXph+iFD1Cb0IWmmXBFAJLuZLoH3Y92On24PbxhMxIxv
	 uL9hQjxq3zBsjLr9Qm+6R1Tn1b+KCzgzBfN2Bj+/hAeyfDcnEY5pwzjHZB1DGDGSvwjAV
	 YRNM/FC2j6qUnUrumP2jVcJBfrVmG1WQqB3feq5efPdqsr+/oaCfiyn+5rhppmfF04A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qws61k1B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A4A606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qws61k1B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A591F00A12;
	Wed,  9 Dec 2026 14:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827080;
	bh=Emv5FPobGbUPU6iPwO9qAKX8mejLUNISYlCyEQ4B16Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qws61k1Bt81TfLGkU6E15BuwxbUgJcs+VPr/OlPLyjcwKqw7i6BQGgNGt5raFOxR4
	 a4qEES1NuSdOIc+1EgMX4fX+6sqeEATE56Gnva2BkgF8WpHKfwH1NW9cv3Psp/Zeyx
	 eD0nlqj+67A08o0Yel6JgE7+to2YcZ4c0ROOohvBlJPn1exeQVnrFBnm00PP7moLyB
	 QT7gIWMGkogZkywsdbKVBd/CYAxU4Zsv3pqoB1qLzD6FnDNmSrJaCE2Zb4i7G7YEVy
	 0GKxnRFhqM1XLs/3Z+Na0QPGEedryXXO3NnjFS3yitYTRHhyoWwFPv0VBnBGQC6JFT
	 5Gu0PTsYpcPUg==
Message-ID: <sashiko-outbox-258936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 06/15] net: phylink: add capabilities
 helpers and track modified advertising
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-7-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-7-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:37:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: phylink: stale pl->advertising used on SFP interface
  switch
- [Medium] net: phylink: stale user_disabled_advertising breaks SFP
  insert
- [Medium] net: phylink: AUTONEG_DISABLE poisons
  user_disabled_advertising
--

commit 84e411a16b404ccf454a1f3098f0dc04be7da213
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: add capabilities helpers and track modified advertising

This commit adds capability recalculation helpers and tracks user-disabled
advertising modes in struct phylink so restrictions can be reapplied when
capabilities are recalculated.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 26b867a5b816c..f0e2fa454fa92 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -3531,6 +3729,10 @@ int phylink_ethtool_ksettings_set(struct phylink *=
pl,
>  	 */
>  	linkmode_mod_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, config.advertising,
>  			 kset->base.autoneg =3D=3D AUTONEG_ENABLE);
> +	/* An explicit enable also applies to a temporarily unavailable mode. */
> +	linkmode_copy(requested_advertising, kset->link_modes.advertising);
> +	linkmode_mod_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, requested_advertising,
> +			 kset->base.autoneg =3D=3D AUTONEG_ENABLE);
> =20
>  	/* If this link is with an SFP, ensure that changes to advertised modes
>  	 * also cause the associated interface to be selected such that the

[Severity: Medium]
Can an AUTONEG_DISABLE request poison pl->user_disabled_advertising with
every mode in pl->advertising?

When autoneg is off without an advertise mask, ethnl_update_linkmodes()
keeps kset->link_modes.advertising from phylink_ethtool_ksettings_get().
Before phylink_start(), pl->act_link_an_mode is MLO_AN_PHY, so a non-PHY
link gets an all-zero advertising mask.

Passing that zero mask to phylink_update_user_disabled_advertising() marks
every mode in pl->advertising as disabled.  Later
phylink_update_capabilities() calls wipe pl->link_config.advertising, and
phylink_choose_sfp_interface() rejects all SFP interfaces with -EINVAL.

[ ... ]

> @@ -3578,6 +3780,7 @@ int phylink_ethtool_ksettings_set(struct phylink *p=
l,
>  		return -EINVAL;
> =20
>  	mutex_lock(&pl->state_mutex);
> +	phylink_update_user_disabled_advertising(pl, requested_advertising);
>  	pl->link_config.speed =3D config.speed;
>  	pl->link_config.duplex =3D config.duplex;
> =20
> @@ -3591,6 +3794,18 @@ int phylink_ethtool_ksettings_set(struct phylink *=
pl,
>  		if (!test_bit(PHYLINK_DISABLE_STOPPED,
>  			      &pl->phylink_disable_state))
>  			phylink_major_config(pl, false, &config);
> +
> +		if (pl->sfp_bus) {
> +			struct phylink_link_state state =3D config;
> +
> +			/* Cache the full advertisement of the new interface. */
> +			linkmode_copy(state.advertising, support);
> +			phylink_sfp_update_capabilities(pl->sfp_interfaces,
> +							support, &state,
> +							config.interface);
> +			linkmode_copy(pl->advertising, state.advertising);
> +		}
> +
>  		pl->link_config.interface =3D config.interface;
>  		linkmode_copy(pl->link_config.advertising, config.advertising);
>  	} else if (!linkmode_equal(pl->link_config.advertising,

[Severity: Medium]
Should pl->advertising be updated for the new SFP interface before calling
phylink_update_user_disabled_advertising()?

phylink_update_user_disabled_advertising() only records bits present in
pl->advertising as disabled, so any mode or autoneg setting omitted on the
new interface is missed while pl->advertising still reflects the old one.

For example, on a 10GBASE-R / 1000BASE-X optical SFP starting on 10GBASE-R,
ETHTOOL_LINK_MODE_Autoneg_BIT is absent from pl->advertising.  Switching to
1000BASE-X with autoneg off leaves Autoneg unset in
pl->user_disabled_advertising, then populates pl->advertising with it.

The next phylink_update_capabilities() call then silently re-enables
autonegotiation when computing config->advertising from pl->advertising
minus pl->user_disabled_advertising.

[ ... ]

> @@ -4265,8 +4513,14 @@ static int phylink_sfp_module_insert(void *upstrea=
m,
>  	ASSERT_RTNL();
> =20
>  	caps =3D sfp_get_module_caps(pl->sfp_bus);
> -	phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
> -	linkmode_copy(pl->sfp_support, caps->link_modes);
> +
> +	mutex_lock(&pl->state_mutex);
> +	phylink_sfp_clear_capabilities(pl);
> +	/* Keep interface selection available while waiting for PHY probing. */
> +	if (caps->may_have_phy)
> +		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
> +	mutex_unlock(&pl->state_mutex);
> +
>  	pl->sfp_may_have_phy =3D caps->may_have_phy;
>  	pl->sfp_port =3D caps->port;

[Severity: Medium]
Can stale bits in pl->user_disabled_advertising from an empty cage break
phylink_sfp_module_insert()?

While the SFP cage is empty, an ethtool -s advertisement restriction (such
as 1000baseX/Full) succeeds because sfp_select_interface() does not check
module presence, recording all other modes from pl->advertising in
pl->user_disabled_advertising.

When a 10GBASE-SR optical module is then inserted,
phylink_choose_sfp_interface() masks out pl->user_disabled_advertising,
finds no remaining modes, and fails phylink_sfp_module_insert() with
-EINVAL.

Because sfp_sm_module() moves to SFP_MOD_ERROR (<=3D SFP_MOD_WAITDEV) on
insert failure, unplugging the module skips phylink_sfp_module_remove(),
leaving the stale mask stuck across subsequent unplug and replug cycles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D6
