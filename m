Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042838;
	b=Oz6zW2zKOYI2HANTdzu+vNI+7pdTds1OdVvdBfnlL364D8Z6A5z+HzKxjr2FahCMbmn8
	 v9p5e2+XiqJjd53bQnIIAPvKIT2vsHEq2zZbMagF2WjLAxXJigEJuyGWWYpB0eNCtjbCC
	 Z8zjuG8j6dh13VsNsEXMrSqAqkO+LqrI25vGrgt4E5WVBxm3qX6uTLrOF+qo9iX6QRnkC
	 1TZQhYjXI0InbcZv9DREAbBc43vRvIn4Z21su/PSNOFVs54xFnCWhHKNtr92eh2ZphPZ1
	 ChJ7AessA5hn3lclaQpBC4gPXdkKs21wuIgKiTfHJH3mH+NzW3OdA5Zw8rYbpv9QtEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0e/P13QFHNjPOKZ59Y5/c7nundHp3EgTjFoB/P+/Q+I=;
	b=tO0ByyRYx7y3HYjZ4/cLT4MJKhaSAaoSz7QQqpn0fjXMy3mpTps2LfYV+94t96Z3Y7uP
	 ZtDbUACdCxuxQPyN/hELYgH8ZYhaeQuUuRugz0nR9vr8yOKGZkym7UY8KoQA5k8SzQWIL
	 Ikdz+RDkX5nDJQfIz7sYISTLjnbcye9a+2idnj+jyjHsao5lXsnUGYe08JrapI9r3Lz2j
	 nbNkLnKPXlnEcfAkcrVD2qHTwLKB22Xa2ry0rhpujDsqklBOOrag0AI3jV67glc92D71k
	 79raa+djW42dhxIR14LaTVfqRgRRlBn7YPn46SnVFSfYebEfF2zhcL9E8TrrOmXOGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcF3sg2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4A4606A687
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcF3sg2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AD251F000D9;
	Wed, 23 Dec 2026 16:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042838;
	bh=0e/P13QFHNjPOKZ59Y5/c7nundHp3EgTjFoB/P+/Q+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LcF3sg2JaiPtstMeOs42meHFm7QRxH8B4ar5Sqxz3auU2AsDhWE9u0vwbVVWCMjqE
	 TJ41vEFSf+hlAsuiMyOTKEoZSvaH3rcd2nX8z8Ye8uEzGhApKb2r3BAyvY0fQV7xao
	 +HH/WV9los2vONMDPBcXkF9iZ8KrXiUX+IVKnstEEEZ7FtvNHtL8seRfgFolno8NS4
	 53ov90p8NiFtVkx6TDKWt3W7AVJTnjGIbiaeP0AOGmRociLfgrUdzOOK2MsaCkXfpR
	 wS57Xr8s9ty96dbAtNr8FXNEIspQEpn0JIPN9ahG17/l2HKXOhGELBVNV6TmED4nb7
	 PNGQt4HLoNvmg==
Message-ID: <sashiko-outbox-286371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 01/15] net: phylink: make PCS phylink
 instance access RCU protected
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-1-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-1-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net: phylink: use-after-free of pl->pcs in phylink_destroy()
- [Medium] net: phylink: premature pl->pcs->phylink restore in
  phylink_start()
- [Medium] net: phylink: per-port synchronize_rcu() stall on DSA shared
  port teardown
--

commit 61d2134cc8d747b34ced6f02eb78d3bf18199f06
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: make PCS phylink instance access RCU protected

This commit protects the phylink pointer in struct phylink_pcs with RCU
so phylink_pcs_change() accesses it under an RCU read lock. It clears the
association in phylink_stop() and phylink_destroy(), restores it in
phylink_start(), and waits for in-flight RCU readers before freeing
phylink.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 23a7479e37cc2..cd23743c71b34 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -2159,7 +2177,16 @@ void phylink_destroy(struct phylink *pl)
>  	if (pl->link_gpio)
>  		gpiod_put(pl->link_gpio);
> =20
> -	cancel_work_sync(&pl->resolve);
> +	disable_work_sync(&pl->resolve);
> +
> +	phylink_pcs_clear_phylink(pl, pl->pcs);

[Severity: High]
Can this cause a use-after-free on pl->pcs if the driver frees the PCS
between phylink_stop() and phylink_destroy()?

phylink_stop() clears pl->pcs->phylink via phylink_pcs_clear_phylink(),
but leaves pl->pcs non-NULL. When phylink_destroy() passes pl->pcs again,
rcu_access_pointer(pcs->phylink) reads freed memory and, if reused with
non-zero bytes, rcu_assign_pointer(pcs->phylink, NULL) corrupts it.

For example, in drivers/net/ethernet/mediatek/mtk_eth_soc.c, mtk_remove()
calls mtk_stop() -> phylink_stop(), then mtk_cleanup() frees the PCS via
mtk_sgmii_destroy() -> mtk_pcs_lynxi_destroy() -> kfree(mpcs) before
mtk_free_dev() calls phylink_destroy().

Setting pl->pcs =3D NULL in phylink_stop() after phylink_pcs_clear_phylink()
would prevent phylink_destroy() from dereferencing it.

> +
> +	/*
> +	 * Wait for readers that may have obtained this phylink through
> +	 * a PCS while phylink_major_config() was clearing the association.
> +	 */
> +	cond_synchronize_rcu(pl->pcs_rcu_state);

[Severity: Medium]
Does this still stall sequentially in synchronize_rcu() once per shared
port during DSA switch-tree teardown?

DSA CPU and inter-switch DSA ports use PHYLINK_DEV and have no
unregister_netdev(). In net/dsa/dsa.c, dsa_tree_teardown_ports() runs
dsa_port_disable() -> phylink_stop() immediately before
dsa_shared_port_link_unregister_of() -> phylink_destroy() on each port.

With no grace period in between, cond_synchronize_rcu() falls back to a
blocking synchronize_rcu() for every CPU and inter-switch DSA port with a
PCS, adding per-port teardown latency across multi-switch trees.

Disabling all shared ports in dsa_tree_teardown_ports() before destroying
their phylink instances would coalesce those waits into one grace period.

[ ... ]

> @@ -2663,6 +2695,9 @@ void phylink_start(struct phylink *pl)
> =20
>  	pl->pcs_state =3D PCS_STATE_STARTING;
> =20
> +	if (pl->pcs)
> +		rcu_assign_pointer(pl->pcs->phylink, pl);
> +
>  	/* Apply the link configuration to the MAC when starting. This allows

[Severity: Medium]
Is it safe to restore pl->pcs->phylink here before
phylink_mac_initial_config() selects and prepares the active PCS?

While stopped, pl->link_config.interface can change without running
phylink_major_config(), for example via phylink_ethtool_ksettings_set() or
phylink_sfp_set_config(). If mac_select_pcs() or mac_prepare() then fails,
the early return leaves the old disabled PCS attached to pl with no rollbac=
k.

When mac_select_pcs() selects a different PCS or NULL, this also
transiently re-attaches the stale disabled PCS until phylink_major_config()
clears it again and starts an unnecessary RCU grace period.

On hardware with a shared muxed PCS such as MTK_SHARED_SGMII in
mtk_mac_select_pcs(), starting a stopped port after switching away from
SGMII can overwrite another active port's pcs->phylink and then clear it to
NULL, breaking PCS notifications for the active port.

Clearing pl->pcs =3D NULL in phylink_stop(), or restoring pcs->phylink in
phylink_major_config() only after mac_select_pcs() and mac_prepare()
succeed, would avoid all three issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D1
