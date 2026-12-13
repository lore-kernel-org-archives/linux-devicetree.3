Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173914;
	b=eHSs8/IKgtuAvi6Pn7lstwbctVcp4LcDt12NneKtAPOOadWP7g6T0RNmDmkBI+DUHWj0
	 znwB9p5JZmxDMtXzXo0Eha+TKAQWpnXOlnmvPadHtfAhax6b5dhTEuoIAuGEzDc2sv5pN
	 c4v3HQ1XulQfFQZgu+rlXNj5Ir5lD19/uZOOZbqJ8T1wa39WUAhHW14inZxtEJNFQG5Xl
	 NNEtlX/6BKMDfak9LTjj1O/LVDSHkgYpvLceYWQzJ9jstW457AXqKcy4eQjl5SebMg/3o
	 uRVo6NCi/R5iAyFf53wAvLNE0rkdemNV1bY1x2U9ZEg9V4D7pRMi7Zov3x4BqwTwzvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s48LerYtth4g3KZAW+5WOfP2q3vgnY6baTPG+XukMpc=;
	b=k7aDlq4OWeSpLXUKPIfD4OX1ykUQA+6x/aEaW/MAWYWGCi2weWs+ptgdULp5H+h38073
	 ZpqXlA5llDFTMVyuZgBwgwr8dh/ZMTmHS2QkUqhzpe/60qT6y/bAvSK0A/68mmSEBE3DB
	 XDsCviOuREw4jpPXFdN0bczEH2IvwIW6GnZrkhy3ga3cRc8VAOytbNuDsOMpWkP9FlXTu
	 zHCbplv2QRbeTJn2bw+rsQhrJBhy581FDJFXqivtLeWNC7khow5ZaU2YI4PY6r/vvduHv
	 k4A5hkOc34nxb88dFLFtMywzI31oxHod4DYDliT3vOJGQSnay70KcB0mHC8mYjW/HVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMuZin6h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42D2606A330
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 14:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMuZin6h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3BD1F01563;
	Sun, 13 Dec 2026 14:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173914;
	bh=s48LerYtth4g3KZAW+5WOfP2q3vgnY6baTPG+XukMpc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nMuZin6h9odC6qvwWznlsz6Xd3d9ir6bIIaxMAy+4Iz8fIOl2ll6Cqa8Yr0SJaFJl
	 u7+opJS9BkBJSC7pygqn6M10iyOLmeX1nho1eBvSam5zflke8wpxpqUCiKxn1Nfmqn
	 /wwqS4lE8H0enLhVGpJcxfYvqQs6DrkrhBNXjanlnaF/pQJvc4YefyhSL0cB9dHjJO
	 jA9MHelpNO6XZVRr2srKnJVAE+rpbf4jyEMNH0VyOdC2U5e9uHaFX3fNr69QLNHgRD
	 F1n2tTrzloF5SakpLjm8JqcnNBlQbVs4xbJN6KCtcpmW4dzX9z1JfktdZXsx8CKOwN
	 /gimtjMxyVVwA==
Message-ID: <sashiko-outbox-266875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v15 2/3] net: cortina: Add CS7542 CPU network
 datapath
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-cs7542-ethernet-v15-2-97afd80ff2b3@gmail.com>
References: <20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3@gmail.com>
 <20261212-b4-cs7542-ethernet-v15-2-97afd80ff2b3@gmail.com>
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
Date: Sun, 13 Dec 2026 14:58:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: cortina: leaving IFF_TX_SKB_SHARING set causes TX list
  corruption and UAF
- [Medium] net: cortina: cacheline false sharing of rx_pool_lock[] and
  rx_lock
--

commit 7aa976920d2fbb5c1baf90cc69ecd44904f40c74
Author: Fil Dunsky <filipp.dunsky@gmail.com>

net: cortina: Add CS7542 CPU network datapath

This commit adds the Cortina CS7542 network engine Ethernet driver with
phylink support, per-port RX NAPI polling, and a shared coherent TX ring.

> diff --git a/drivers/net/ethernet/cortina/cs752x_ne.c b/drivers/net/ether=
net/cortina/cs752x_ne.c
> new file mode 100644
> index 0000000000000..c1dcbcaa6f2b2
> --- /dev/null
> +++ b/drivers/net/ethernet/cortina/cs752x_ne.c

[ ... ]

> +	struct list_head rx_pending[CS_NE_PORTS];
> +	unsigned long rx_pending_pools;
> +	unsigned int rx_next_pool;
> +	/* Nested inside rx_lock only when handing a buffer to the QM. */
> +	spinlock_t rx_pool_lock[CS_NE_PORTS];
> +	/* Serializes pending lists, FIFO writes and refill work. */
> +	spinlock_t rx_lock;
> +	struct delayed_work rx_retry;
> +	bool rx_stopping;
> +	bool hw_active;
> +	bool hw_accessible;
> +	bool dma_quiesced;
> +	bool dma_pinned;
> +	bool hw_cleanup_done;
> +	/* RX mappings stay registered until hardware has been quiesced. */
> +	struct xarray rx_buffers ____cacheline_aligned_in_smp;

[Severity: Medium]
Can packing rx_pool_lock[] contiguously with rx_lock, rx_pending_pools, and
rx_next_pool cause cacheline false sharing across ports?

All three per-port rx_pool_lock entries and rx_lock fit in 16 bytes on the
same cacheline on non-lockdep SMP builds.  Concurrent RX NAPI polls acquire
rx_pool_lock[port->id] in cs_ne_rx_claim() on every packet, bouncing the
line against other ports and against rx_lock refills in cs_ne_rx_publish().

Padding each per-pool lock with ____cacheline_aligned_in_smp and moving
rx_lock with its shared pending-queue fields to a separate cacheline would
avoid this contention without changing teardown order.

[ ... ]

> +	/* Completion and transmit use the shared TX lock in softirq context. */
> +	ndev->priv_flags |=3D IFF_DISABLE_NETPOLL;

[Severity: High]
Should cs_ne_probe_port() clear IFF_TX_SKB_SHARING from ndev->priv_flags?

devm_alloc_etherdev() sets IFF_TX_SKB_SHARING via ether_setup(), so callers
like pktgen can submit the same skb while earlier descriptors are still in
flight.

When two descriptors for that shared skb complete in one cs_ne_tx_complete()
call, the second __skb_queue_tail(completed, buf->skb) corrupts skb->next
and skb->prev.  cs_ne_tx_consume() then repeatedly dequeues and frees the
same skb, leading to a use-after-free and double free.

Separately, cs_ne_start_xmit() passes shared skbs to skb_linearize() and
skb_padto(), which hit DEBUG_NET_WARN_ON_ONCE(1) and fail in
pskb_expand_head().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-cs7542-=
ethernet-v15-0-97afd80ff2b3@gmail.com?part=3D2
