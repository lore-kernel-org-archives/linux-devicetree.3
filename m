Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207503;
	b=FleoXaCdQoGE2BUJclpFV9f+L9ZsCqqiP31thNmYdADvy5zL9xPcCOiKkaV1rHwVOYZG
	 XJSN/b8UVVOb4Vc/FJ55eaKkzWqo98MdQraKAZRug2ajTh/DBdNfXbZhIpF7GLL5K723E
	 CONcQAyGgmcldqukmW4KSPCniIlO65oE+VtscJlGlabEXzi6mmgHtz+Cx1C9+dFP1SZW4
	 Yk1CujVOtJNIyeDpeHiY1bU/uBwBkkjqEbcPfZkOmXQMx2OBDFZoBwqcLN6orxkvu6XSe
	 JOK5+LsAlLy3oBIi3R46ESFPDb+bCMPCEnnxDaLAzNqOU5yD5hozri36+9vq4pRkPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207503;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m/W+KM2vvrT7rXtCGFAQi4+LycY8LPj+m+51WUOvNjE=;
	b=NFE0RcloJwK2qNoKthmb0VhbWT6lgCxXPFX5VRbB14ZACeP9/UXtoNRdcqGit2kNxUX2
	 7P5OHavj6wP/Fq8XOAZUjXUdKIPdROe7NJrkcFA3MeAj89QoV1SNLh79w0p8JEQWlskfz
	 gjlmCnKovrdC5YYeixv6t99wRnMSLsKIicFJeNvgVxj04swHqFj7br/9zl49xoyzGANE7
	 rnynuXWRI3zWEz5CenAIKGyUlv2XZv2xZkiOAKDuRMKzSY6bP0Grxu5WDKdQcX/acXc+V
	 JprzcVo7+pTKN19QPmk0NS8rp3G/nsOyZ76/HLQSXWud6tsOYOMHffLVuvvpPdYPdsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrU2ZW0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21F3606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrU2ZW0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5311F01563;
	Mon, 14 Dec 2026 00:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207502;
	bh=m/W+KM2vvrT7rXtCGFAQi4+LycY8LPj+m+51WUOvNjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HrU2ZW0JbKR/WRqNiqvnIykNMoVvOTcQJ4NWp98OLbQtQFsGe9GCY3ANdtWvEXmU7
	 EAt+6W6EuQWgxX0zkw6aUZOJSdPS820AyJdcqXG41J5r13/LoLpnyra64NRCHXdBu6
	 PcEpV587LXtBEhOsOoen2X3z/EF4Az+OHa7oZGbKxGLMfp2VKL2Wee1lJgzm2N7ysv
	 9IUS6lJYXG4Hn34KdoVz3CgOeCe7w4aJ+Xba/KcSYWyROJ9rftMFO4o7LHXD0Sv6FN
	 LWV7ahr/4eh1E6gGiIVURS3moF2Lahgim406WQxM0kcZf5ZxPf0TerHkVuzyzNFLAI
	 4BQXsYvxvHFEA==
Message-ID: <sashiko-outbox-267503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v5 1/6] net: ethernet: mtk_eth_soc: honour
 the RX checksum feature flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-mt7620-ethernet-rfc-20261208-v5-1-a301d5ab45d2@gmail.com>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-1-a301d5ab45d2@gmail.com>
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
Date: Mon, 14 Dec 2026 00:18:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: mtk_eth_soc: NETIF_F_RXCSUM stuck on after upper dev
  strips LRO
- [Medium] net: mtk_eth_soc: mtk_hwlro_del_ipaddr() omits
  netdev_update_features()
- [Medium] net: mtk_eth_soc: RXCSUM disable races with in-flight HW LRO
  NAPI poll
- [Medium] net: mtk_eth_soc: per-MAC RXCSUM check drops sibling GMAC HW
  LRO frames
--

commit 6d6f0c180891c606507ab53288030693f1c0aa4f
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: honour the RX checksum feature flag

This commit gates setting CHECKSUM_UNNECESSARY in mtk_poll_rx() on
NETIF_F_RXCSUM, keeps both NETIF_F_LRO and NETIF_F_RXCSUM enabled while
HW LRO rules are programmed, clears NETIF_F_LRO when RX checksumming is
disabled, and checks dev->features before adding new HW LRO rules.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index ba0ba0e893098..37c68311a7f40 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -2387,7 +2387,8 @@ static int mtk_poll_rx(struct napi_struct *napi, in=
t budget,
>  			rxdcsum =3D &trxd.rxd4;
>  		}
> =20
> -		if (*rxdcsum & eth->soc->rx.dma_l4_valid)
> +		if ((READ_ONCE(netdev->features) & NETIF_F_RXCSUM) &&
> +		    (*rxdcsum & eth->soc->rx.dma_l4_valid))
>  			skb->ip_summed =3D CHECKSUM_UNNECESSARY;
>  		else
>  			skb_checksum_none_assert(skb);

[Severity: Medium]
Can disabling NETIF_F_RXCSUM race with in-flight HW LRO frames in
mtk_poll_rx()?

mtk_hwlro_del_ipaddr() and mtk_hwlro_netdev_disable() invalidate the
hardware destination-IP entries without relinquishing the HW LRO rings
or draining eth->rx_napi.  Once __netdev_update_features() clears
NETIF_F_RXCSUM on dev->features, mtk_poll_rx() can still dequeue
already-aggregated TCP/IPv4 segments from eth->rx_ring[1..3]:

CPU0                                CPU1
mtk_hwlro_del_ipaddr()
  mac->hwlro_ip_cnt =3D 0
  mtk_hwlro_inval_ipaddr()
__netdev_update_features()
  mtk_fix_features()
  mtk_set_features()
    mtk_hwlro_netdev_disable()
  dev->features =3D features
                                    mtk_napi_rx()
                                      mtk_poll_rx()
                                        READ_ONCE(netdev->features)
                                          <-- CHECKSUM_NONE on LRO skb

Because mtk_hwlro_rx_init() enables only IPv4 header checksum updates
(MTK_L3_CKS_UPD_EN), software TCP checksum verification drops those
aggregated segments.  Draining the HW LRO rings before clearing
NETIF_F_RXCSUM, or exempting eth->rx_ring[1..3], would avoid this.

> @@ -3227,16 +3228,14 @@ static int mtk_hwlro_get_fdir_all(struct net_devi=
ce *dev,
>  static netdev_features_t mtk_fix_features(struct net_device *dev,
>  					  netdev_features_t features)
>  {
> -	if (!(features & NETIF_F_LRO)) {
> -		struct mtk_mac *mac =3D netdev_priv(dev);
> -		int ip_cnt =3D mtk_hwlro_get_ip_cnt(mac);
> +	struct mtk_mac *mac =3D netdev_priv(dev);
> =20
> -		if (ip_cnt) {
> -			netdev_info(dev, "RX flow is programmed, LRO should keep on\n");
> +	/* Aggregated frames rely on the hardware checksum result. */
> +	if (mac->hwlro_ip_cnt)
> +		return features | NETIF_F_LRO | NETIF_F_RXCSUM;
> =20
> -			features |=3D NETIF_F_LRO;
> -		}
> -	}
> +	if (!(features & NETIF_F_RXCSUM))
> +		features &=3D ~NETIF_F_LRO;
> =20
>  	return features;
>  }

[Severity: Medium]
Does forcing NETIF_F_RXCSUM on here leave it stuck enabled when an upper
device strips NETIF_F_LRO?

If a user runs ethtool -K rx off while mac->hwlro_ip_cnt is non-zero,
dev->wanted_features clears NETIF_F_RXCSUM while mtk_fix_features()
keeps both NETIF_F_LRO and NETIF_F_RXCSUM set in dev->features.

When the device is later attached to a bridge (br_add_if() ->
dev_disable_lro()), __netdev_update_features() runs mtk_fix_features()
before netdev_sync_upper_features(), which strips only NETIF_F_LRO.
mtk_set_features() then disables HW LRO, leaving NETIF_F_RXCSUM set.

Subsequent ethtool -K rx off calls via ethnl_set_features() see
dev->wanted_features already has NETIF_F_RXCSUM clear and skip
__netdev_update_features(), leaving RX checksumming stuck on until the
user toggles another feature.

[Severity: Medium]
Should mtk_hwlro_del_ipaddr() call netdev_update_features() once the
last HW LRO rule is removed?

Because mtk_fix_features() now overrides dev->wanted_features to keep
NETIF_F_RXCSUM on while mac->hwlro_ip_cnt is non-zero, deleting the last
rule via ethtool -N delete zeroes mac->hwlro_ip_cnt without reconciling
dev->features against dev->wanted_features.

If an administrator previously tried ethtool -K rx off while a rule was
active, retrying it after deleting the rule becomes a no-op in
ethnl_set_features() because dev->wanted_features already has
NETIF_F_RXCSUM clear, leaving RX checksumming stuck on.

[Severity: Medium]
Is checking mac->hwlro_ip_cnt on only the single net_device sufficient
on dual-GMAC HW LRO SoCs?

Both GMACs share one PDMA engine, the HW LRO rings, and the four
destination-IP slots in mtk_hwlro_val_ipaddr(), with no per-GMAC filter.
Checking only the local mac->hwlro_ip_cnt lets eth1 clear NETIF_F_RXCSUM
while eth0 has an active HW LRO rule.

If TCP/IPv4 traffic for eth0's programmed IP arrives on eth1, PDMA still
aggregates it into eth->rx_ring[1..3] without updating the TCP checksum.
mtk_poll_rx() then sees eth1's NETIF_F_RXCSUM clear, marks the frame
CHECKSUM_NONE, and the TCP stack drops it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-mt7620-eth=
ernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com?part=3D1
