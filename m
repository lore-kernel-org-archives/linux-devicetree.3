Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291911;
	b=4olBVmk4acJi92oZ5z+wnSWVX8kX7pspw1TsFgrgTkBPddtdnXlS9zv2vIZvaTE1Aw5r
	 RopCwOCJbMLlbIxE0AF9gkbJRbgyj0VZUHoh2gH8kUC2AYdUONCNeL1qE2fW8NXPsTZPE
	 Gb9qKb9tU70Rw7CgFrRJARAwsKauEbaJhWZYQk66ruFKojs1KToUEw7bzSLcxO55666yM
	 Dlpnq+r7mITJAcvWCZ8wjUoIof2jLhjxUG4PeGOqLNWnXglM+nskSRJVlZMnlItfVbRGB
	 nho8K/1Qh0+otXNzNa8ud4SpuizkDVGwjZifwzJQftU3pNsPYQ9kk/zmas7zzmJ0M5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jdt5uM55k+7twlyWCOh1ihtgzTZmtB/HsECvH4aGCgA=;
	b=MP2JoIsHXloh0CJ0LbCyI6d+7ijb10mCu9iNMN2YG9QphGgW4LuKNUcITEjYB7hMouWc
	 sDs/UxAFhku67XtTQ2GpaqMrgWKQECTk3y6irEIrPyC+UPQTy1Yj/f0+qF7FbqkapOkYt
	 vm5TJwCQesxi4Rus96SrJvDWJRPlAuYrCU1EOdKcuLr8Dxo28BizZRpSlBKXBBIop/Qcg
	 AEIsGOR1d800vyyUEQSiBCs4/et+9VH4Aeiuhyx4FoI7U4HT/L1jZHiOJtooo15+42/Vv
	 s+zgu50R7aRm0oIR43GlvMCKvv/uTh9wHa/W2snSc2+GuGEQr4tWRC3ZFLXyUGGFEvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzJJpwZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E12606A321
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzJJpwZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 248CD1F00936;
	Mon, 14 Dec 2026 23:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291911;
	bh=Jdt5uM55k+7twlyWCOh1ihtgzTZmtB/HsECvH4aGCgA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nzJJpwZTWqMZZHNGIzBNFCtvZE38nokyPFSYJfeoZhmslt2DTsL/F1TEun5Yo98LV
	 NfKhLxajmEt9bdR9/SfQ4+o28LhvilfPv8FWbvj9BKxzl2SO6aWO9+MFiuJfdQZ0jl
	 eiWvNj/V+xmivrIMFmNRf3Fvm+xNchxanoa+rpL5XdNeOG7bsxJNA3YgQKGzOJBMKh
	 Uqr1ztQ4q/5aCj7VQJ15QUak81/KLwHVl6zDeT1k/U/BueXyKuGiXwgtkqZIVCYAEH
	 9rx2OUgi2B9TyJzssRA1J5Fxl/Ctxrfvxz6s48eKp5i6rgVcJvzrmgoRKqMbAPorSI
	 DBk4tuTkyN3hQ==
Message-ID: <sashiko-outbox-269632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v5 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com>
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
Date: Mon, 14 Dec 2026 23:45:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: mtk_eth_soc: MT7620 RX hijacks non-OOB DSA taggers via
  dsa_meta
- [Medium] net: mtk_eth_soc: unconditional netif_keep_dst() degrades
  non-DSA MT7620 TX
--

commit 887b7c7600da83ffd4e657fe9930d01a47f28d94
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: carry MT7620 DSA ports in DMA descriptors

This commit passes MT7620 DSA destination and source ports via TXD4 and RXD4
using METADATA_HW_PORT_MUX, and pre-allocates the receive metadata and
preserves TX destinations before netdev registration when
CONFIG_NET_DSA_TAG_MTK_OOB is enabled.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 02061c9cee73d..5387471d74d3f 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -2490,6 +2509,17 @@ static int mtk_poll_rx(struct napi_struct *napi, i=
nt budget,
>  			dev_sw_netstats_rx_add(netdev, skb->len);
>  		skb->protocol =3D eth_type_trans(skb, netdev);
> =20
> +		if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620) &&
> +		    skb->protocol =3D=3D htons(ETH_P_XDSA)) {
> +			unsigned int port;
> +
> +			port =3D FIELD_GET(MT7620_RX_DMA_SP, trxd.rxd4);
> +			if (port < ARRAY_SIZE(eth->dsa_meta) &&
> +			    eth->dsa_meta[port])
> +				skb_dst_set_noref(skb,
> +						  &eth->dsa_meta[port]->dst);
> +		}
> +
>  		/* When using VLAN untagging in combination with DSA, the
>  		 * hardware treats the MTK special tag as a VLAN and untags it.
>  		 */

[Severity: Medium]
Can this hijack RX frames for non-OOB DSA switches bound to an MT7620
conduit?

eth_type_trans() sets ETH_P_XDSA for any DSA tag protocol, and
dsa_switch_rcv() skips cpu_dp->rcv() whenever METADATA_HW_PORT_MUX is
present.  An external in-band DSA switch on MT7620 would have its tags
left unstripped and frames misrouted or dropped using RX_DMA_SP.

mtk_probe() populates eth->dsa_meta[] unconditionally when
CONFIG_NET_DSA_TAG_MTK_OOB is enabled.  Even when it is disabled, moving
mtk_dsa_metadata_init() in mtk_open() ahead of the MTK_SOC_MT7620 early
return now allocates eth->dsa_meta[] for DSA_TAG_PROTO_MTK on MT7620 too.

[ ... ]

> @@ -5324,6 +5368,11 @@ static int mtk_add_mac(struct mtk_eth *eth, struct=
 device_node *np)
>  	eth->netdev[id]->netdev_ops =3D &mtk_netdev_ops;
>  	eth->netdev[id]->base_addr =3D (unsigned long)eth->base;
> =20
> +	/* The conduit can be opened before the switch binds. */
> +	if (IS_ENABLED(CONFIG_NET_DSA_TAG_MTK_OOB) &&
> +	    MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
> +		netif_keep_dst(eth->netdev[id]);
> +
>  	eth->netdev[id]->hw_features =3D eth->soc->hw_features;
>  	if (eth->hwlro)
>  		eth->netdev[id]->hw_features |=3D NETIF_F_LRO;

[Severity: Medium]
Does calling netif_keep_dst() unconditionally here regress TX performance
on non-DSA MT7620 interfaces whenever CONFIG_NET_DSA_TAG_MTK_OOB is built?

Clearing IFF_XMIT_DST_RELEASE diverts every TX packet in
__dev_queue_xmit() from lockless skb_dst_drop() to skb_dst_force(), adding
an atomic dst_hold_safe() on enqueue and a deferred dst_release() on TX
completion.  The cleared flag also propagates to stacked 802.1Q VLANs.

Could netif_keep_dst() be called under RTNL only when an OOB DSA switch
binds in dsa_conduit_setup() instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-mt7620-dsa=
-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com?part=3D3
