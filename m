Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918083;
	b=XBj1vdx5KdMuTNV2heKB+NmH1FrRn2ovv6Qdfkwt5n207GQ/OWth3wftYZg6KcyMIGuO
	 eARYxpDJKPZlclAtOaW69a3tF/XmjG8a3ROlxhhY0nmWuKInLBC3d1SO3TT8RYw1lks9X
	 1ZBApdpC6hiQSlUFgbeE+cc63QQATpeXrFDY+6wjlUyaMg5oKwCKA+WG0ccfu+jtzOTLl
	 LRiMKzLfYSBU47AEJ2PI61FUVFvyP2leKJd0AkAG0JqrX/1vaiHVzIZVwcp5Pg2cUrnRP
	 xg559AILKpJ/cQCizUm4pJWjSArNlwNrkAiIDDLuNDzlIilK7dQ/pUxzCvqmxhxECiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918083;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FyANXRyh4j6ycClyhUfbR95aVqrkggl5XLd19obG7nI=;
	b=tuuJmSDsaZiZghhtVvz9i0Mz2sX29nFKHFsSTd+5rjj3I38e37xRygwAzFG7EHUuE7Bj
	 uc1D+uPlY3oxNJkepSmg/1TwGjGJbejNMEQTM36R+7YZj0pufSN3Hi0sraHYIvC2lXfNK
	 /zlSSQGSbzkJdNEQe2vWkhTM6Claeod/zUf/MeTZ+yUueYcf9viGzX/jG/R6zjzgCOte8
	 zUZTTwq6YzDTVZIiusQzt+1jC2UrgEZNktzbtNdG7I5/Ez/trCM+c9sECX504Z2zWB11c
	 DDB6XuqhtqnRgQBTR8ZweXkhCafQTbwHHJqXO3qGWmhGEbSJ5K5HyPv67tcQFK8xuwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iGUssHR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5836606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGUssHR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 496981F00A04;
	Thu, 10 Dec 2026 15:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918083;
	bh=FyANXRyh4j6ycClyhUfbR95aVqrkggl5XLd19obG7nI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iGUssHR/Htn4+WThnDGXN7HQS6cYd6ICkqFbgmogLtVpO4eEdBGizDqbHaOCMgjm/
	 1YRNmBcFD2agOqohj7FG/zP0e1pAWPppGIPDTNcI0MxPgr53w3+QVWa09L/+qvp8k/
	 nQxlHBZXBRHBW9DfmS8ASTSBXK8B1ECbLa3HDxBKmzl/jw/I3/Gn+s1SsQMWf066vq
	 tJzjZyJLnZkTds+IWkQkOfnQsdOXRoW0lC6OPxnegibN3AS8x9EX1d0xbpGSVpG6f8
	 bkzo32nxuZBOkF7cniTw9d++RwEYkB+JXabAXrvcGojTm9O+OVisDTntxAaF021P0e
	 Bw2p0722+EsBg==
Message-ID: <sashiko-outbox-261520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 3/3] net: ethernet: mtk_eth_soc: expose
 the MT7620 CPU GDM1 counters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-mt7620-ethernet-rfc-20261208-v2-3-e714c1853dd7@gmail.com>
References: <20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com>
 <20261209-mt7620-ethernet-rfc-20261208-v2-3-e714c1853dd7@gmail.com>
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
Date: Thu, 10 Dec 2026 15:54:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: mtk_eth_soc: mt7620_stats_work missing cancel in
  mtk_cleanup() causes UAF
- [Medium] net: mtk_eth_soc: mtk_get_ethtool_stats() races with
  mtk_remove() FE reset
- [Medium] net: mtk_eth_soc: mtk_remove() races with MT7620 stats and
  leaves work armed
- [Low] net: mtk_eth_soc: new MT7620 ethtool -S counters duplicate
  standard uAPIs
--

commit 3b4ccb0eb2186bce7bac477f2f49790ebb981519
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: expose the MT7620 CPU GDM1 counters

This commit exposes twelve MT7620 CPU GDM1 hardware MIB counters via
ethtool -S, polling them once per second while the interface is open and
draining them on close and before a forced frame engine reset.

Link: https://w.electrodragon.com/w/images/5/51/MT7620_ProgrammingGuide_201=
21101.pdf

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 7bef3a34ca919..fee2371bba0a1 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -267,6 +267,28 @@ static const struct mtk_ethtool_stats {
>  	MTK_ETHTOOL_XDP_STAT(tx_xdp_xmit_errors),
>  };
> =20
> +#define MT7620_MIB_STAT(x, reg) \
> +	{ #x, offsetof(struct mtk_hw_stats, x) / sizeof(u64), reg }
> +
> +static const struct {
> +	char str[ETH_GSTRING_LEN];
> +	u16 offset;
> +	u16 reg;
> +} mt7620_mib[] =3D {
> +	MT7620_MIB_STAT(tx_bytes, 0x00),
> +	MT7620_MIB_STAT(tx_packets, 0x04),
> +	MT7620_MIB_STAT(tx_skip, 0x08),
> +	MT7620_MIB_STAT(tx_collisions, 0x0c),
> +	MT7620_MIB_STAT(rx_bytes, 0x20),
> +	MT7620_MIB_STAT(rx_packets, 0x24),
> +	MT7620_MIB_STAT(rx_overflow, 0x28),
> +	MT7620_MIB_STAT(rx_fcs_errors, 0x2c),
> +	MT7620_MIB_STAT(rx_short_errors, 0x30),
> +	MT7620_MIB_STAT(rx_long_errors, 0x34),
> +	MT7620_MIB_STAT(rx_checksum_errors, 0x38),
> +	MT7620_MIB_STAT(rx_flow_control_packets, 0x3c),
> +};

[Severity: Low]
Should these MT7620 counters be exposed through standard statistics
interfaces instead of driver-private ethtool -S?

Per Documentation/networking/statistics.rst, counters with a standard
uAPI should not be added to ethtool -S.  The byte, packet, collision,
overflow, FCS, length, skip, and checksum error counters map to struct
rtnl_link_stats64, which mtk_get_stats64() skips on MT7620.

If rtnetlink counters need to stay in software for the conduit, standard
ethtool_ops callbacks (get_eth_mac_stats, get_rmon_stats, and
get_pause_stats or get_eth_ctrl_stats) cover the hardware MAC, length,
and flow-control counters without adding permanent ethtool -S ABI.

[ ... ]

> @@ -3848,6 +3895,7 @@ static void mtk_stop_dma(struct mtk_eth *eth, u32 g=
lo_cfg)
>  		break;
>  	}
>  	if (i =3D=3D 10 && MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
> +		mt7620_stats_read(eth);
>  		reset_control_assert(eth->rst_fe);
>  		usleep_range(60, 120);
>  		reset_control_deassert(eth->rst_fe);

[Severity: Medium]
Can mtk_get_ethtool_stats() read the frame engine MIB registers while
eth->rst_fe is asserted here during driver removal?

mtk_remove() calls mtk_stop() without rtnl_lock() or MTK_RESETTING, and
before mtk_cleanup() unregisters the netdev.  Because mtk_stop() leaves
__LINK_STATE_START set, all guards in mtk_get_ethtool_stats() stay true
while mtk_stop_dma() sleeps with reset asserted:

CPU0                                CPU1
mtk_remove()
  mtk_stop() -> mtk_stop_dma()
    reset_control_assert(rst_fe)
    usleep_range(60, 120)
                                    __dev_ethtool() (rtnl_lock)
                                      mtk_get_ethtool_stats()
                                        mt7620_stats_read()
                                          mtk_r32(...)  <-- FE in reset

The same window stays open after mtk_hw_deinit() disables clocks and
runtime PM, risking bus errors or corrupted counter reads.

[ ... ]

> @@ -3872,6 +3920,9 @@ static int mtk_stop(struct net_device *dev)
>  	if (!refcount_dec_and_test(&eth->dma_refcnt))
>  		return 0;
> =20
> +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
> +		cancel_delayed_work_sync(&eth->mt7620_stats_work);
> +
>  	for (i =3D 0; i < MTK_MAX_DEVS; i++)
>  		mtk_gdm_config(eth, i, MTK_GDMA_DROP_ALL);

[Severity: Medium]
Can eth->mt7620_stats_work remain armed past driver removal and trigger a
use-after-free in mt7620_stats_poll()?

mtk_open() schedules mt7620_stats_work unconditionally, and
mt7620_stats_poll() re-arms itself every second, while this is the only
cancel_delayed_work_sync(&eth->mt7620_stats_work) call in the driver.
mtk_cleanup() cancels pending_work and reset.monitor_work, but not this.

If eth->dma_refcnt saturates, refcount_dec_and_test() permanently returns
false and skips the cancel here.  For example, when mtk_open() fails in
mtk_pending_work(), dev_close() calls mtk_stop() on a zero refcount; a
later open leaves the work running after mtk_cleanup() frees eth->netdev[0].

Cancelling mt7620_stats_work unconditionally in mtk_stop() on MT7620 and
also in mtk_cleanup() before freeing netdevs would close this.

[ ... ]

> @@ -4842,9 +4901,20 @@ static void mtk_get_ethtool_stats(struct net_devic=
e *dev,
>  	unsigned int start;
>  	int i;
> =20
> -	/* MT7620 has no NETSYS MIB block; rtnetlink uses software counters. */
> -	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
> +	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
> +		if (netif_running(dev) && netif_device_present(dev) &&
> +		    !test_bit(MTK_RESETTING, &mac->hw->state))
> +			mt7620_stats_read(mac->hw);
> +
> +		data_src =3D (u64 *)hwstats;
> +		do {
> +			start =3D u64_stats_fetch_begin(&hwstats->syncp);
> +			for (i =3D 0; i < ARRAY_SIZE(mt7620_mib); i++)
> +				data[i] =3D data_src[mt7620_mib[i].offset];
> +		} while (u64_stats_fetch_retry(&hwstats->syncp, start));
> +
>  		return;
> +	}

[Severity: Medium]
Can mtk_remove() race with this MT7620 stats path after disabling clocks
and runtime PM, and also leave mt7620_stats_work running past teardown?

mtk_remove() runs mtk_stop() and mtk_hw_deinit() without rtnl_lock()
before mtk_cleanup() unregisters the netdev.  A concurrent ETHTOOL_GSTATS
call still passes the guards here and calls mt7620_stats_read() after
mtk_clk_disable() and pm_runtime_disable():

CPU0                                CPU1
mtk_remove()
  mtk_stop(eth->netdev[0])
  mtk_hw_deinit(eth)
    mtk_clk_disable(eth)
    pm_runtime_disable(eth->dev)
                                    __dev_ethtool() (rtnl_lock)
                                      mtk_get_ethtool_stats()
                                        mt7620_stats_read()  <-- post-deinit
  mtk_cleanup(eth)
    mtk_unreg_dev(eth)

In the same window before mtk_unreg_dev(), if the device was down,
mtk_remove()'s mtk_stop() saturates dma_refcnt; a concurrent dev_open()
then schedules mt7620_stats_work, and unregister_netdev() -> mtk_stop()
skips cancelling it, causing a use-after-free after mtk_free_dev().

Unregistering and closing netdevs under rtnl_lock() before mtk_stop_dma()
and mtk_hw_deinit(), and cancelling mt7620_stats_work in mtk_cleanup(),
would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-mt7620-eth=
ernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com?part=3D3
