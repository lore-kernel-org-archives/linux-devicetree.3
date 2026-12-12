Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114527;
	b=K5U9OyU5W7PXx1VtK+V67n8PQzNtY2juo0hODL8ZeNVcLvEkWR1UBPnzTh0KgUiwbhZt
	 3IDn1AEEii2F4ojPTuFsZ1qca1wLUFPKFpfBPuUd073vlcTRyEsTamJ8aPXCRRuAGy3FG
	 ug2GtSNEuoACs6W6NXi5+S98tTdukUeN7sG9F2hlR8ynjN8gOnVyFAOZczcSxI2nlycys
	 vm6c5zVpSVt+qi7Vm03pT2uhYE0stvM/EHxLwrGXHXC2FN3XXzfZ30bh6tYmOgu+xAONO
	 YI2bf+3irQNyDcWomd2cGIQwqM9eG5NQYACwnctbG6o6yOSvoqNGwU9t9NXwBxiN8Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IyfbdF1WI85Wk/C2Zfu6pYCSM64P9QdsVwEss1RVWRM=;
	b=4KogTAuvyv6hJDd8kTIPungiyfQts2gxE9yQ9LOX246ZUe1a3lbAOte1eaRWJcAdFbk/
	 PiQdMLjYg1bAggvalHMox6cBiHnIQrbKXoMmH+vP9o3kWMJ8IdgxP9YeXdFfZHDY/jGSB
	 YyO5wcplQtWAhYolBCzR8xODrYKTOYnt1jQTJGsThUjTMugh/qwCtEB3qiaV6tbCiCNuT
	 CgxzwpJzqxZvv1bM20nyJK6TZ3Ts0Rh/lIPHwI71IzplK0/Ku40mr8xb1E8oYPgnzqPl+
	 bSB+XoWKoOB3XuzyI3ARVGHKlUHmNwFmPwBs8rq9bQUBMf1djdT+omdo3Nyv7OYwoNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieey8MHk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF04606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieey8MHk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BDF41F00936;
	Sat, 12 Dec 2026 22:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114527;
	bh=IyfbdF1WI85Wk/C2Zfu6pYCSM64P9QdsVwEss1RVWRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ieey8MHkY/q9zutnzMCw2QEgTw5apF/q1d0aWETyl5A06Lz1Zoi9gwQvfQNa4NKeH
	 iGvptqO4jxTjjFLbPztq/M6TVrS4RkN10IzD+mh3Vk2babVQ8HM8g7dvBqz1BnOkai
	 XO942AXBVj4t2H5emLbbM9C4JGOVP6aegL4LLkhyuJhOc/+/8J9OEI0Q611ojERlXP
	 oXs3JNNzdIglhLn90jLkFL9Z8iesdwUgUSpFBYXRt65O8ZfkjD37bwMXXHUcJfCmPP
	 7kI5q3Q7hvxEv52w7/c75BYFFe6q41p73iG6+e2YFRtv8yLhzn98K/CVEGHgaMwKct
	 izGxfxJl1R18A==
Message-ID: <sashiko-outbox-266085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v4 1/5] net: ethernet: mtk_eth_soc: honour
 the RX checksum feature flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-mt7620-ethernet-rfc-20261208-v4-1-9c7c415f278f@gmail.com>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-1-9c7c415f278f@gmail.com>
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
Date: Sat, 12 Dec 2026 22:28:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: mtk_eth_soc: disabling RXCSUM leaves HW LRO active in
  mtk_fix_features()
--

commit 93620544adaff0c6eaa52cdafdbe919322b65cc0
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: honour the RX checksum feature flag

This commit gates setting skb->ip_summed to CHECKSUM_UNNECESSARY in
mtk_poll_rx() on NETIF_F_RXCSUM being enabled in netdev->features.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index ba0ba0e893098..4d2baee8a6450 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -2387,7 +2387,8 @@ static int mtk_poll_rx(struct napi_struct *napi, in=
t budget,
>  			rxdcsum =3D &trxd.rxd4;
>  		}
> =20
> -		if (*rxdcsum & eth->soc->rx.dma_l4_valid)
> +		if ((netdev->features & NETIF_F_RXCSUM) &&
> +		    (*rxdcsum & eth->soc->rx.dma_l4_valid))
>  			skb->ip_summed =3D CHECKSUM_UNNECESSARY;
>  		else
>  			skb_checksum_none_assert(skb);

[Severity: Medium]
Can disabling NETIF_F_RXCSUM now cause HW-LRO-coalesced TCP frames to be
dropped when HW LRO flows are active?

mtk_poll_rx() processes both the normal RX ring and HW LRO rings
rx_ring[1..3].  netdev_fix_features() only drops NETIF_F_GRO_HW when
NETIF_F_RXCSUM is cleared, while mtk_fix_features() never checks
NETIF_F_RXCSUM and mtk_set_features() only disables HW LRO on NETIF_F_LRO.

If NETIF_F_RXCSUM is cleared via ethtool -K with HW LRO flows configured,
PDMA still coalesces TCP segments while mtk_poll_rx() leaves them at
CHECKSUM_NONE.  Because mtk_hwlro_rx_init() only enables IPv4 L3 checksum
updates (MTK_L3_CKS_UPD_EN), coalesced frames can fail L4 verification.

In addition, mtk_set_rxnfc() checks dev->hw_features & NETIF_F_LRO rather
than dev->features, allowing new HW LRO flows to be added while
NETIF_F_RXCSUM or NETIF_F_LRO is disabled.

Should mtk_fix_features() clear NETIF_F_LRO (or keep NETIF_F_RXCSUM on
while HW LRO flows are programmed) and mtk_set_rxnfc() check dev->features?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mt7620-eth=
ernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com?part=3D1
