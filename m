Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197962;
	b=JV5Kt4YkUkAXqKI3oiDWfir+B5lRAqOfgbtPmH+vYLrll2N+Nf+Gol1AMZn4Q13B95jE
	 4skd84po4PAXE4wsuI3MbZxpFNnKKf6hdl6CnGd30DXMbZ9uVGe2Vdshc1Heo0xgWSFTO
	 g5fYOo9BXg7uyL37Zo4l9FVdqVgaaxsESoCXiV4uNBnd8jxe3bVjOdHOThUL9hh18Z2h5
	 5NuaO9wiHBlH7/bI9OPGVedMmvpaC5VzFnRx/UGBAhTvpTQXprJnrhusIf9CnPL4l/IGG
	 tCzcfGLAbtmYTvbeSwMrGagzc6iEcDGwSaPHarekx2fRC70AbD5CgusH11akS4NNH/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tuSQpXi089XmuP8AG/TNh48Oamq+W7/Aa2NjBuvd1WE=;
	b=CTHI2YhkTn+mfDHeiFbA26xUWcAxdUYG5wtp8CqIWtT0TBkuQKzYe0wpaP4fd5voq57Q
	 h2fnvTWQoMc6oG8hozzR06LYVkyfiaEQKCotI0e+cOCHBD8aB9mz7FE6YrrFcc2AxJJI1
	 bS6RXqx+9EGj8VuVsS/CyMdBQQ62azORMsuBVld/S17J2jX0arQknjHKsVuYDEvAajPCZ
	 A+RbmpBY1LUeCzD6fVRVUS2LgrZ+ihvxWy9Dko1lFzvTMTVlp5xC1XXegdxNPGazBycNR
	 cpcBDT8PMDgCyCVkS5aBUERTj6SqQgEWj+pOflWX4ly/0O9OkZbesjozKdDhx25gZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C5d/te0m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71928606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5d/te0m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230251F00936;
	Sun, 13 Dec 2026 21:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197962;
	bh=tuSQpXi089XmuP8AG/TNh48Oamq+W7/Aa2NjBuvd1WE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C5d/te0mOQ6hoqDYgSIjJ8KE4+PwiArAWlduBPrUnkLNFSUYzdstAGm8n/GezZYCZ
	 z9/dSlutvtbwLGXXgLd5aL0LZioLeSGeZaWp8ylTmGhv7RPNuJGhbCEEldSdjplsCQ
	 oQw1MgcBgNzebT4YJe1YB1bujPWSmFYFQYcmju6KUN5VyI16ZXg4vRNncmEfSdeyqI
	 6OagdsbNDipDxSrUzg9dTcXgR12CTOnw/QMKfrcMJhDvNQ10qigw6kaa9KQPsckYvY
	 1IX3qIkN6R5yixtALc8rB1uUQc8stH2/4O8SMrNGeVv8PDfxzTA9QXbFrmi9+UsJ1I
	 sbCexjDAv32kg==
Message-ID: <sashiko-outbox-267297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v4 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-3-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-3-a2e0513944e9@gmail.com>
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
Date: Sun, 13 Dec 2026 21:39:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: mtk_eth_soc: unlocked dev->dsa_ptr double read in
  mtk_uses_mtk_oob()
- [Medium] net: mtk_eth_soc: unconditional netif_keep_dst() adds TX dst
  atomics on MT7620
--

commit ee5f265b40b3059ffb2f7aa07d3c722125e361b6
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: carry MT7620 DSA ports in DMA descriptors

This commit wires MT7620 DMA descriptors to the mtk-oob DSA tagger by
writing the destination port bitmap to TXD4 and attaching per-port
METADATA_HW_PORT_MUX destinations from RXD4 on receive.  It also
allocates the metadata destinations in a shared helper and calls
netif_keep_dst() on MT7620 netdevs.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 28873d398cbdc..ca513af1df3d0 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -3733,6 +3764,16 @@ static bool mtk_uses_dsa(struct net_device *dev)
>  #endif
>  }
> =20
> +static bool mtk_uses_mtk_oob(struct net_device *dev)
> +{
> +#if IS_ENABLED(CONFIG_NET_DSA)
> +	return netdev_uses_dsa(dev) &&
> +	       dev->dsa_ptr->tag_ops->proto =3D=3D DSA_TAG_PROTO_MTK_OOB;
> +#else
> +	return false;
> +#endif
> +}
> +
>  static int mtk_device_event(struct notifier_block *n, unsigned long even=
t, void *ptr)
>  {
>  	struct mtk_mac *mac =3D container_of(n, struct mtk_mac, device_notifier=
);

[Severity: Medium]
Can mtk_uses_mtk_oob() dereference a NULL dev->dsa_ptr when called from
mtk_tx_map() or mtk_poll_rx()?

Unlike mtk_uses_dsa(), which is only called from mtk_open() under
rtnl_lock(), mtk_uses_mtk_oob() runs on the TX and NAPI RX paths without
rtnl_lock() and reads dev->dsa_ptr twice without a READ_ONCE() snapshot.
Unbinding the DSA switch while the conduit is up clears dev->dsa_ptr
without closing the conduit:

CPU0                              CPU1
mtk_tx_map()                      dsa_tree_teardown_conduit()
  mtk_uses_mtk_oob()                dsa_conduit_teardown()
    netdev_uses_dsa(dev)
                                      dev->dsa_ptr =3D NULL;
    dev->dsa_ptr->tag_ops->proto  <-- NULL pointer dereference

Separately, mtk_poll_rx() reads dev->dsa_ptr in eth_type_trans() and
again in mtk_uses_mtk_oob(); if dsa_conduit_setup() installs
dev->dsa_ptr between those reads, skb_dst_set_noref() attaches the
port-mux destination to an skb whose skb->protocol is not ETH_P_XDSA.

Snapshotting dev->dsa_ptr once with READ_ONCE() avoids the NULL
dereference, and checking skb->protocol =3D=3D htons(ETH_P_XDSA) in
mtk_poll_rx() avoids the RX protocol/metadata mismatch.

[ ... ]

> @@ -5295,6 +5350,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struct =
device_node *np)
>  	eth->netdev[id]->netdev_ops =3D &mtk_netdev_ops;
>  	eth->netdev[id]->base_addr =3D (unsigned long)eth->base;
> =20
> +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
> +		netif_keep_dst(eth->netdev[id]);
> +
>  	eth->netdev[id]->hw_features =3D eth->soc->hw_features;
>  	if (eth->hwlro)
>  		eth->netdev[id]->hw_features |=3D NETIF_F_LRO;

[Severity: Medium]
Does calling netif_keep_dst() unconditionally here add per-packet TX dst
refcounting on MT7620 systems that do not use mtk-oob DSA?

Clearing IFF_XMIT_DST_RELEASE switches __dev_queue_xmit() from the
lockless skb_dst_drop() path to skb_dst_force(), adding an atomic
dst_hold_safe() and deferred dst_release() on every transmitted packet
even when CONFIG_NET_DSA is disabled or DSA is not attached.  VLAN and
master upper devices stacked on the MT7620 netdev also inherit the
cleared flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-dsa=
-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D3
