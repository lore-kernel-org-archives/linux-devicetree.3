Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207504;
	b=BjlREiQLjnxwoGh0uIAZHLs5t9KG9X4VNOldfU3y5YgkxYDYKH+NM0E68reXC0siID5W
	 uv7BTMgGUppoWIAlbp5L4Ib80GNCco0L9RZ+oivocmP0U5aX80u0StpNSDnPBguhw6pTh
	 I64cOKZzNOiVliv1XBZn0CduofEJpWa2z9wTKsZosN/xFzVn3GOLtnZT60vQxZB4alGzY
	 5L62UzkQW5GbIJRTgGVNYtQRft2y7NFFNGekYHeayOD9ww8B6q7Z2xfX29yLay7M+U6bn
	 YpOlF5yMzkvlzYoVWq3C+wEKEwfNVPjlTJ3BORQRk484fjJoToMC69rKMypPvb8wAXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JkFdKZCmPav5iUkkISnZW4+EVRvKUKKtCzItrFlMGng=;
	b=KWC19Z2AFf2ffYP3m6K4XtVJvbXiswYbrequySEeApFM8bAv54n5/mL04kUPdjvKXSdy
	 3So7lHehrUwtBgZnGAtcY/CDFJOIt1RoekQ1OMEnOo8dIQzlIkPPMaFVaqwMLbyIru1V/
	 fK9t2zvhDBc1G6wKy/2LpxUmtD1lg996L/CWXdY/0z0CiQqA0gnMq0s4zhyoCmki0kIDW
	 9MjiAblHEBSGn/gzcNLbQSWYzI28DgfmGp5usCoKqN4cXAq3SfTSUUPQVHeSpNLEH3XgH
	 JYuE5zgEgsUjhO8l663K2U8m82wUsxptL7MllgCA5Eak+ANL0d49JXtjriEH5h1ZKwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWLyv9Jt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FE2606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWLyv9Jt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2E41F01563;
	Mon, 14 Dec 2026 00:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207503;
	bh=JkFdKZCmPav5iUkkISnZW4+EVRvKUKKtCzItrFlMGng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QWLyv9JtJuNWL2+6dvEUaSu8/OLsg8OJxHE2AOYri5zYYKV28fdPu3FIYfZ4A4iYs
	 yoLgvM0kXAPRDcLpt6X3GYGKzGgSoYzp+XMXjtdk3gIvqVZ+DCxxwVvY+kvUgElzPs
	 r4X8LG2F6YCmSa4QVos4u2pTqUV3Wh68K5muuz8TljUYA8RvEop/pEJifsEmJ9BcV3
	 4etmLAumetDWN+mZbLCDnIDbPNhujVsbtnSfsw3P6cvl2iAXiCIOBSUX44w/Rl+Ll4
	 to0RCzCRmdfbuESk+jf3sP1U9jY/xIGD6qrAo7WWZUFP5qLWKOeaLfmqmQZ9kB+BvD
	 mWGsOEzLuHc9A==
Message-ID: <sashiko-outbox-267508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v5 6/6] net: ethernet: mtk_eth_soc: report
 MT7620 CPU GDM1 statistics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-mt7620-ethernet-rfc-20261208-v5-6-a301d5ab45d2@gmail.com>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-6-a301d5ab45d2@gmail.com>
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
Date: Mon, 14 Dec 2026 00:18:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: mtk_eth_soc: mt7620_stat_ops omits basic packet and byte
  qstats
- [Medium] net: mtk_eth_soc: mtk_get_stats64() adds forwarded csum
  errors to rx_errors
--

commit 9835fce7e024e0958c0503e6968a86a7a4421b2c
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: report MT7620 CPU GDM1 statistics

This patch polls MT7620 CPU GDM1 clear-on-read hardware counters into the
driver's 64-bit stats and exposes them through rtnl_link_stats64, ethtool
MAC stats, and netdev_stat_ops.

Link: https://w.electrodragon.com/w/images/5/51/MT7620_ProgrammingGuide_201=
21101.pdf

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 1218fdfcd66e5..02061c9cee73d 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -1255,7 +1281,24 @@ static void mtk_get_stats64(struct net_device *dev,
>  	unsigned int start;
> =20
>  	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
> +		u64 checksum_errors;
> +
>  		dev_get_tstats64(dev, storage);
> +		do {
> +			start =3D u64_stats_fetch_begin(&hw_stats->syncp);
> +			checksum_errors =3D hw_stats->rx_checksum_errors;
> +			storage->collisions =3D hw_stats->tx_collisions;
> +			storage->tx_aborted_errors =3D hw_stats->tx_skip;
> +			storage->rx_over_errors =3D hw_stats->rx_overflow;
> +			storage->rx_crc_errors =3D hw_stats->rx_fcs_errors;
> +			storage->rx_length_errors =3D hw_stats->rx_short_errors +
> +						    hw_stats->rx_long_errors;
> +		} while (u64_stats_fetch_retry(&hw_stats->syncp, start));
> +		storage->tx_errors +=3D storage->tx_aborted_errors;
> +		storage->rx_errors +=3D checksum_errors +
> +				      storage->rx_over_errors +
> +				      storage->rx_crc_errors +
> +				      storage->rx_length_errors;
>  		return;
>  	}

[Severity: Medium]
Should checksum_errors be excluded from storage->rx_errors here?

GDM1 forwards packets with a bad IP, TCP, or UDP checksum to the stack,
where mtk_poll_rx() counts them in rx_packets via
dev_sw_netstats_rx_add().

Adding hw_stats->rx_checksum_errors to storage->rx_errors double-counts
those delivered packets as both good packets and link-layer receive
errors, while they are already reported as rx-csum-bad via netdev qstats.

[ ... ]

> @@ -4995,7 +5051,44 @@ static u16 mtk_select_queue(struct net_device *dev=
, struct sk_buff *skb,
>  	return queue;
>  }
> =20
> +static void mt7620_get_base_stats(struct net_device *dev,
> +				  struct netdev_queue_stats_rx *rx,
> +				  struct netdev_queue_stats_tx *tx)
> +{
> +	struct mtk_mac *mac =3D netdev_priv(dev);
> +	struct mtk_hw_stats *hw =3D mac->hw_stats;
> +	unsigned int start;
> +
> +	do {
> +		start =3D u64_stats_fetch_begin(&hw->syncp);
> +		rx->csum_bad =3D hw->rx_checksum_errors;
> +	} while (u64_stats_fetch_retry(&hw->syncp, start));
> +}
> +
> +static const struct netdev_stat_ops mt7620_stat_ops =3D {
> +	.get_base_stats	=3D mt7620_get_base_stats,
> +};

[Severity: Medium]
Should mt7620_get_base_stats() also populate rx/tx packets and bytes?

Because mt7620_stat_ops defines no per-queue callbacks and only sets
rx->csum_bad here, netdev_nl_stats_by_netdev() emits a qstats-get entry
for the interface without tx-packets, tx-bytes, rx-packets, or rx-bytes.

This fails tools/testing/selftests/drivers/net/stats.py (pkt_byte_sum),
which expects every device returning qstats to report those four basic
counters matching rtnl_link_stats64.  They can be filled from dev->tstats
via dev_get_tstats64().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-mt7620-eth=
ernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com?part=3D6
