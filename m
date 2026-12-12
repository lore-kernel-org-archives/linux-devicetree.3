Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114529;
	b=VVpFjR78cU0NxQ3n5hSlf73DkTmqLKlPrhlftFWxVTdrgbGSJKGDzx0dnRE4qamb1bc1
	 9sMkVNKy4SHBlhCvfJLO8Y/Qz4hiY7a2q4AyBy65R2eLytL/4pp+JE8i9kDt7RxlsFePc
	 OVXjf5+gBi8ozY3KaIJzLSTYdG51gh6csD8BxF58n7/NhDYAtDxZ1v4vqc6q25+EABwmp
	 6UjVwP6lqzQDlMO3P1ZjM/zMXXzmnjYhdLNLfgoGpjdWUqwOVHkVSZsf4/7dCZ2sDSnj0
	 aLJBm9o7g0Ej+I6TPSSwynj/20ICWjR5j7qTwNq7q+GyZpKIr8Vxq6tvptIBHR+CLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/vw7j/D3gSxP6dfANkWEI2xwndOCUb2JHosOtmDF9CU=;
	b=iEZZtMBKSuPTUvSs6U8zW/6MlwcX9x43WmH4sXTVV0YiGPBmVAc7FGBfa/3+r65xaHBo
	 bD+nk4j6ki/d5k4lWqLiyJz65xrEDCiPPWnztL47p2U9M5piMKwhDq54JZKgDDsaLgJcf
	 5ZTu29usd3RSvYaNYL7qY7Eq45nuSPiypoTkfuj41rHmMbz5ISkbYE1B0z0piaOeu9r89
	 doeCkaVP/avWwzbRETMGucjsjxzlfZs20kl2lsFg8oiMLkWKfYoLYpOG6VbPStUnM76/F
	 Y+xNlOdg0osMxM1ECmycASGfWNJxoB2Z+9w11rRwoywZsTV5h9CFw+nF1/oN0X9sOtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiRu3hOB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13003606A329
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiRu3hOB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A551F01564;
	Sat, 12 Dec 2026 22:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114528;
	bh=/vw7j/D3gSxP6dfANkWEI2xwndOCUb2JHosOtmDF9CU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YiRu3hOBlxddefdIpkOiT6/7fEKxHIuK3uGld7MU7lHzVIK4rSF97pFfwZNDavSCN
	 N574fgiMN0Q/rc4nfZeOy2Kmiauv5dDMFVIzUf2LaIlkPgy87nsLp65zmD7qSPZvtR
	 1itF0yttSWMIgArV8j0GB9xBN61vaGI3i5oqQ9y3ES4WJE7QnqMvGFX83SKgVKVRNy
	 leEILmUU6+D3qCizHnTiBGGvYpsy7ncCT7hP9wHAM+FckXk9jCPERP5238uSipgHQS
	 64JOAITyylWesmgB60Rf/LqiIT6MqJdnhfbhV2x64a+sD0ln1/2dgvg6e/3muEWjj6
	 uVZIhKna3yw2Q==
Message-ID: <sashiko-outbox-266089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v4 5/5] net: ethernet: mtk_eth_soc: report
 MT7620 CPU GDM1 statistics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-mt7620-ethernet-rfc-20261208-v4-5-9c7c415f278f@gmail.com>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-5-9c7c415f278f@gmail.com>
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
Date: Sat, 12 Dec 2026 22:28:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: mtk_eth_soc: duplicate rx-csum-bad stat in ethtool -S for
  MT7620
--

commit ed418d13c652baf7b917f0e858038416fd6e9aac
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: report MT7620 CPU GDM1 statistics

This commit polls the MT7620 CPU GDM1 hardware counters while the interface
is up and reports them through rtnl_link_stats64, ethtool MAC stats, and a
driver-private ethtool -S counter.

Link: https://w.electrodragon.com/w/images/5/51/MT7620_ProgrammingGuide_201=
21101.pdf

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index dc123447aac5d..28873d398cbdc 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -4765,7 +4817,7 @@ static void mtk_get_drvinfo(struct net_device *dev,
>  	strscpy(info->driver, mac->hw->dev->driver->name, sizeof(info->driver));
>  	strscpy(info->bus_info, dev_name(mac->hw->dev), sizeof(info->bus_info));
>  	info->n_stats =3D MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620) ?
> -			0 : ARRAY_SIZE(mtk_ethtool_stats);
> +			1 : ARRAY_SIZE(mtk_ethtool_stats);
>  }
> =20
>  static u32 mtk_get_msglevel(struct net_device *dev)
> @@ -4800,8 +4852,11 @@ static void mtk_get_strings(struct net_device *dev=
, u32 stringset, u8 *data)
>  	struct mtk_mac *mac =3D netdev_priv(dev);
>  	int i;
> =20
> -	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
> +	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
> +		if (stringset =3D=3D ETH_SS_STATS)
> +			ethtool_puts(&data, "rx_checksum_errors");
>  		return;
> +	}
> =20
>  	switch (stringset) {
>  	case ETH_SS_STATS: {
> @@ -4821,7 +4876,7 @@ static int mtk_get_sset_count(struct net_device *de=
v, int sset)
>  	struct mtk_mac *mac =3D netdev_priv(dev);
> =20
>  	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
> -		return sset =3D=3D ETH_SS_STATS ? 0 : -EOPNOTSUPP;
> +		return sset =3D=3D ETH_SS_STATS ? 1 : -EOPNOTSUPP;
> =20
>  	switch (sset) {
>  	case ETH_SS_STATS: {
> @@ -4861,9 +4916,13 @@ static void mtk_get_ethtool_stats(struct net_devic=
e *dev,
>  	unsigned int start;
>  	int i;
> =20
> -	/* MT7620 has no NETSYS MIB block; rtnetlink uses software counters. */
> -	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
> +	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
> +		do {
> +			start =3D u64_stats_fetch_begin(&hwstats->syncp);
> +			data[0] =3D hwstats->rx_checksum_errors;
> +		} while (u64_stats_fetch_retry(&hwstats->syncp, start));
>  		return;
> +	}
> =20
>  	if (unlikely(test_bit(MTK_RESETTING, &mac->hw->state)))
>  		return;

[Severity: Low]
Should rx_checksum_errors be exposed through netdev_stat_ops instead of
adding a new ethtool -S counter for MT7620?

On MT7620, mtk_gdm_config() enables RX checksum checks without dropping
bad frames, and mtk_poll_rx() passes them to the stack as CHECKSUM_NONE.
That matches the standard rx-csum-bad (netdev_queue_stats_rx::csum_bad)
statistic, reportable at device level via netdev_stat_ops.get_base_stats.

Netdev policy is not to add new ethtool -S counters when a standard uAPI
exists.  If ethtool -S is omitted for MT7620, mtk_get_sset_count() should
return -EOPNOTSUPP rather than 0 for ETH_SS_STATS so ethtool_get_stats()
does not hit WARN_ON_ONCE(!n_stats).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mt7620-eth=
ernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com?part=3D5
