Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114528;
	b=kMd1nKpm3u1vEYD4PTu31bOxOhJwKNqIuv3sUuCBYvuOgHxGapaqXkTpcNySEOj6NyjT
	 yh7frY6EQoI2EHmlNlCHlUGfi7X1+CryjdjzX4CGPE7lx9GOUSH2NdJ02peZ0tCm1z2hQ
	 fp7pPzXetTEMrpvoiCqtOeawMyOFIXFqekrTOW5kHjVuPJmQRLEJjdtaRF5w9wzjuFUSN
	 ZGakrN1yczjtBVWW3LlQnRLI2XUiwI5OKeuUEA/vhdz1x0HPjrX2t9tnXmmylV8W8WxZK
	 dOvG/r+0ktBcJ5iJzF+hJcMDmsfmN1fpkqt+fDsMoJXDoTUCAD10WHZMk6bSxpGTs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+L1Yc6Qz1DYInkF+EWa0l7C7XpDryt6EpN4bD5ljIVI=;
	b=q8hGTBPALQJBSwMZbeGlbxogKsLcDwpvl1VKWOI/O+r33FY8FQIA5NQvId8bgCMidySI
	 BYJg9MoocmNiW7HWVLdrwyzzJrI9YIh2pPyeqUWrb1nwzd/08YRktUyUr40WRmJR4n20k
	 sWBYZfivHZghxtKkcp0ZEMPIhJW6xvyfSuCHaYhJMqQEs05QxbsAmeBBpCSgQ+7+AvXK6
	 farCZ8GYDElLfEEiK1SUxgvH4DRtZUdcjUek05Anr7Pfrv30kYA0+/pfIcL6JiDn6h0LN
	 gz/dBaG4pnyBsobJ5UwSWay8mUTjVWIRX+b0C1W7c/bz//JJ63CnhGP+ohGoG9htXZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI6NKlP0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A708606A329
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI6NKlP0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE181F01564;
	Sat, 12 Dec 2026 22:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114528;
	bh=+L1Yc6Qz1DYInkF+EWa0l7C7XpDryt6EpN4bD5ljIVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HI6NKlP0r6V79lM41ibnCY2lKOSWZzqAOLOUh8uT/2pR6uU3FKx65PW+PScyPyilt
	 Lv/aTQkA6WznX/of5HqvmUi2tf3Q68WtLnvp4PpX5LoKYUFexmpfWdBirhiXpj2fD5
	 kxpGZhfuLJO30RdsMw8gtwf04LlbFeOjRe6leBuRQKiiXB8KvEq2gariU/fron6M+c
	 ok7/dP3VLohuPWbMeneHQJPNav09UPKkN+8eZs4etdy/sy0cFVf7Qw/uwFvd9vE6ZR
	 mgR5GESCBuuUryA9R1xyz8iPLoTNF9wrkAX8+Eb/oKmHXOw5VMWBHvK2fMFhF0JHx4
	 C/PDRJv4ELF9w==
Message-ID: <sashiko-outbox-266086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v4 2/5] net: ethernet: mtk_eth_soc: let
 unregister_netdev() stop MACs on removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-mt7620-ethernet-rfc-20261208-v4-2-9c7c415f278f@gmail.com>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-2-9c7c415f278f@gmail.com>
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
Date: Sat, 12 Dec 2026 22:28:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: mtk_eth_soc: sequential unregister_netdev() breaks
  multi-MAC removal
- [Medium] net: mtk_eth_soc: UAF of eth->netdev[] via WED after
  mtk_free_dev()
--

commit 9d1e24b1d5e00b727f56f62eeb7ff804ce5f9ece
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: let unregister_netdev() stop MACs on removal

This commit reorders mtk_remove() to disable the monitor and reset work bef=
ore
unregistering the net devices, letting unregister_netdev() stop each running
MAC instead of calling mtk_stop() directly.  It also frees the IRQs before
deleting NAPI and moves mtk_wed_exit() and mtk_hw_deinit() to the end of
teardown.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 4d2baee8a6450..17cd8062b2be7 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -5433,26 +5422,27 @@ static int mtk_probe(struct platform_device *pdev)
>  static void mtk_remove(struct platform_device *pdev)
>  {
>  	struct mtk_eth *eth =3D platform_get_drvdata(pdev);
> -	struct mtk_mac *mac;
> -	int i;
> =20
> -	/* stop all devices to make sure that dma is properly shut down */
> -	for (i =3D 0; i < MTK_MAX_DEVS; i++) {
> -		if (!eth->netdev[i])
> -			continue;
> -		mtk_stop(eth->netdev[i]);
> -		mac =3D netdev_priv(eth->netdev[i]);
> -		phylink_disconnect_phy(mac->phylink);
> -	}
> +	/* The monitor and TX watchdog can both queue a reset. */
> +	disable_delayed_work_sync(&eth->reset.monitor_work);
> +	disable_work_sync(&eth->pending_work);
> +	mtk_unreg_dev(eth);

[Severity: High]
Can sequential unregister_netdev() calls in mtk_unreg_dev() deadlock removal
on multi-MAC SoCs when more than one MAC is up?

When both eth->netdev[0] and eth->netdev[1] are up, mtk_stop(eth->netdev[0])
decrements eth->dma_refcnt from 2 to 1 and returns early without stopping
DMA or freeing in-flight TX SKBs.  Inside the same unregister_netdev() call,
mtk_uninit() unconditionally masks all shared FE TX and RX interrupts via
mtk_tx_irq_disable(eth, ~0) and mtk_rx_irq_disable(eth, ~0).

CPU0                                CPU1
                                    tpacket_snd()
                                      dev_get_by_index(netdev[0])
                                      mtk_start_xmit() -> tx_ring
                                      wait_for_completion(&skb_completion)
mtk_remove()
  mtk_unreg_dev()
    unregister_netdev(netdev[0])
      mtk_stop(netdev[0])
        dma_refcnt 2 -> 1 (returns)
      mtk_uninit(netdev[0])
        mtk_tx_irq_disable(eth, ~0)
      netdev_wait_allrefs_any()     <-- spins forever

If an in-flight TX SKB from eth->netdev[0] has not yet completed, such as f=
rom
an AF_PACKET PACKET_TX_RING sender in tpacket_snd(), mtk_handle_irq_tx() can
no longer fire to free it.  unregister_netdev(eth->netdev[0]) then blocks
forever in netdev_wait_allrefs_any(), so mtk_dma_free() never runs.

While eth->netdev[1] still holds eth->dma_refcnt > 0, shared rx_napi also
remains active and mtk_poll_rx() does not check netif_running(netdev), so M=
AC
0 frames can still be passed to mtk_xdp_run() and napi_gro_receive() while
eth->netdev[0] is unregistering or already unregistered.

Batching all registered devices in mtk_unreg_dev() under rtnl_lock() with
unregister_netdevice_queue() and unregister_netdevice_many() would let
netif_close_many() stop every running MAC and tear down shared DMA before a=
ny
ndo_uninit() or netdev_run_todo() runs.

[ ... ]

>  	netif_napi_del(&eth->tx_napi);
>  	netif_napi_del(&eth->rx_napi);
> -	mtk_cleanup(eth);
> +	mtk_free_dev(eth);
> +	mtk_sgmii_destroy(eth);
>  	free_netdev(eth->dummy_dev);
> +	mtk_wed_exit();

[Severity: Medium]
Does calling mtk_wed_exit() after mtk_free_dev(eth) introduce a use-after-f=
ree
regression on eth->netdev[]?

mtk_free_dev(eth) frees each eth->netdev[i] without clearing the pointer to
NULL, while mtk_soc_wed_ops and hw_list[] remain published until
mtk_wed_exit() runs.

CPU0                              CPU1
mtk_remove()
  mtk_free_dev(eth)
    free_netdev(eth->netdev[i])
                                  mtk_wed_attach()
                                    mtk_eth_set_dma_device(hw->eth, ...)
                                      dev->flags & IFF_UP  <-- use-after-fr=
ee
  mtk_wed_exit()

A concurrent wireless driver calling mtk_wed_attach() on a DMA-coherent SoC
invokes mtk_eth_set_dma_device(hw->eth, ...), which dereferences dev->flags=
 on
the freed net_device, causing a kernel oops or memory corruption.

Calling mtk_wed_exit() before mtk_free_dev(eth) and clearing eth->netdev[i]=
 to
NULL when freeing would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mt7620-eth=
ernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com?part=3D2
