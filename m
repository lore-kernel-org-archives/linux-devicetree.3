Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832863;
	b=IQQHO5Sn59vEfKVHTSoxJPCVqAZKsel/0zehJ39dW8SuOLDG6PLxytNrYpccMMTYKBNv
	 FmoeRSMYF3i7yU0Yq7xKmi4aZK2TKlOEGWfnBMcuCMLTdm7kjlZCDsvhVsDkHyMOqM8mZ
	 TVg4IGDpDa+I5L0yz15OLD1Psga8PacFubWZUOUXGuQFBs/qAyBF1SjOMJOcMyvYVTLGE
	 +CoJCNl/RbcgrUEhj/Am/nqxbXgZezCldPN7ta488MPggtWTiRg7bKygCgST/mLPc8Bm1
	 mFqwbhSUpxkNqaLBUzK8r0cTax4COSPBnucfUL9ZecHKfxHPOrh8C9bVeOxXXzeKySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ee/n2VR+Se9E0LEX6zdWW+Oaobc5/1bqcTVAG1HxGmA=;
	b=1js5q1F84PHZ4t3OJjIh54i20xvTvNcfBPADK39iWWcXXqA5JOSIJQSxTeJpEpmV0YcG
	 Pji1wRrq6LnSvrkAPLFV6trK9HeSSdxnFWAexefej3E+pHEPABhNxFSQ2pJVHAW7Ptj3D
	 ukrjWGc7RRZSu2PiOpfOsB422w0LhaWvUfEGOJDPn+cXPczP1PGU3BfrO48AzpIGgRUmM
	 MNyqxUDb5Cj3QcXey4ZbyYDIOYP7+ixD0Kfd9YdEn8s5A/Fzj+GL/qO/8WMM0EXj+0FAG
	 B4rOkwH1IgkHyOc4EvYydAr4UOJn4zwvlk1J4ApI9C1ouCwdNKIV7sGvQMKq8a38M7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRzQqkUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD6B606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRzQqkUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21AA61F0092B;
	Wed,  9 Dec 2026 16:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832863;
	bh=ee/n2VR+Se9E0LEX6zdWW+Oaobc5/1bqcTVAG1HxGmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kRzQqkUuOKIWyjP2Rfn6XprHDq3e81/Eovqi1WqH/v/s6ZIRzGarfr77vnJvgsaw3
	 NJDMw2y3MIu0aqr1Z6YZ+0Lw5V7IZs9ZYqMFiqsbiU4mX3pBjbyWbK9jWk4XOIexIQ
	 4wEl4/bykmHbSdTnupulMlT8CeyNqAmxdJEQajBz5z9cxhvfWtng1c0a2c/2yEupAE
	 u8Tg4Wy8V/YjGO8gzmzbxnrgnHVX3jhrdqdfnwMeLmwu9P0flvFQihBIpyVRMhSuxz
	 1xtxUmLDw40LIMAfD0mhte4GfHfFnug5e69gd8Jiw4UHWuBSEqLE9m3a8S/6aYt2v5
	 H7RA4razgBp6Q==
Message-ID: <sashiko-outbox-259156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 3/3] net: ethernet: mtk_eth_soc: expose the
 MT7620 CPU GDM1 counters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-mt7620-ethernet-rfc-20261208-v1-3-44b4251d6e6d@gmail.com>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-3-44b4251d6e6d@gmail.com>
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
Date: Wed, 09 Dec 2026 16:14:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: mtk_eth_soc: missing mt7620_stats_work cancel in
  mtk_cleanup() causes UAF
- [Medium] net: mtk_eth_soc: mtk_get_ethtool_stats() races with
  mtk_remove() FE reset
- [Low] net: mtk_eth_soc: new MT7620 ethtool -S counters duplicate
  standard uAPIs
--

commit 8df24d3c2745ba48a7d1f482ee85260520a1a49f
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: expose the MT7620 CPU GDM1 counters

This commit exposes the twelve MT7620 CPU GDM1 MIB counters via ethtool
statistics, polling the clear-on-read 32-bit registers once per second
while the interface is open and draining them on close and before a
forced frame engine reset.

Link: https://w.electrodragon.com/w/images/5/51/MT7620_ProgrammingGuide_201=
21101.pdf

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 8f9ea8b5537f0..d09e57f246c8c 100644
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
Should these new MT7620 counters be reported via standard statistics
interfaces instead of ethtool -S?

Per Documentation/networking/statistics.rst, ethtool -S is reserved for
driver-private counters without a standard representation, and adding
standard counters there creates permanent uAPI duplication.  Most of
mt7620_mib[] maps directly to struct rtnl_link_stats64 via
ndo_get_stats64 (which mtk_get_stats64() currently bypasses on MT7620),
and hardware MAC, RMON, and flow-control counters have standard
ethtool_ops callbacks (get_eth_mac_stats, get_rmon_stats, and
get_pause_stats or get_eth_ctrl_stats).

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
Can eth->mt7620_stats_work survive driver teardown and cause a
use-after-free in mt7620_stats_poll()?

mtk_cleanup() cancels eth->pending_work and eth->reset.monitor_work, but
does not cancel eth->mt7620_stats_work, leaving this branch in mtk_stop()
as the only cancellation.  During driver unbind, mtk_remove() calls
mtk_stop() directly without rtnl_lock() and before mtk_cleanup() ->
mtk_unreg_dev() -> unregister_netdev().  If the interface is down,
dma_refcnt is zero, so mtk_stop() saturates it:

CPU0                          CPU1
mtk_remove()
  mtk_stop()
    /* dma_refcnt saturates */
                              dev_open() -> mtk_open()
                                schedule_delayed_work(
                                  &eth->mt7620_stats_work, HZ)
  mtk_cleanup()
    mtk_unreg_dev()
      unregister_netdev()
        mtk_stop()  /* skips cancel: refcnt saturated */
    mtk_free_dev()
  /* devres frees eth */
                              mt7620_stats_poll()
                                mt7620_stats_read(eth)
                                  <-- use-after-free

Because mt7620_stats_poll() re-arms itself and reads eth->mac[0]->hw_stats
and eth->base, it will dereference freed memory and unmapped registers on
the next tick.  Cancelling eth->mt7620_stats_work unconditionally in
mtk_stop() and in mtk_cleanup() after unregistering the netdevs and
cancelling pending_work would avoid this.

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
Can mt7620_stats_read() read the frame engine registers while mtk_remove()
holds the frame engine in reset?

mtk_remove() runs without rtnl_lock() and without setting MTK_RESETTING,
calling mtk_stop() and mtk_hw_deinit() before mtk_cleanup() ->
unregister_netdev().  Because __LINK_STATE_START is only cleared during
unregister_netdev(), all three guards above remain true while
mtk_stop_dma() sleeps with eth->rst_fe asserted and after mtk_hw_deinit()
disables clocks and runtime PM:

CPU0                          CPU1
mtk_remove()
  mtk_stop()
    mtk_stop_dma()
      reset_control_assert(eth->rst_fe)
      usleep_range(60, 120)
                              dev_ethtool() -> mtk_get_ethtool_stats()
                                mt7620_stats_read(mac->hw)
                                  mtk_r32(...)
                                    <-- read while FE is in reset
      reset_control_deassert(eth->rst_fe)
  mtk_hw_deinit()
  mtk_cleanup() -> unregister_netdev()

A concurrent ETHTOOL_GSTATS call during unbind can therefore issue
register reads while the frame engine is in reset, risking bus errors or
corrupted 64-bit statistics accumulation.  Unregistering netdevs before
stopping DMA and deinitializing hardware in mtk_remove() would close this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-mt7620-eth=
ernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com?part=3D3
