Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206048;
	b=hA3LfeiMQSNeC1EXVVkzc0bD2VwwQ9Oj4UgmqQvH1GawSrRv3eLVNdtN++joKFhc75hH
	 coTxQ7epwyAvDHQuYXVLEwJ4TPkTzD1x/TlqUzylexqCx1Bq47r97ikh73FBiHLdx2qt9
	 EXdojuHlsHHNoTyhHf02NBjr2Rnptf9Ian3tN6p3Qieq6rZNLMjccooEgyans853mF+W+
	 KyvWwR0joMoYkDJXH24QiCWWDkZLcIehj9WV/DaZ+6BIIr6zA+lLw53fwkTnhmXGJDS9h
	 i6pWcKKlLNQP0ffujA8XTC+GRqzmrl5Vm9jtMKkAFOA19OjsNY0V6I04gOQgrJ8ZR3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
	b=ozz7U0U8rOI57pSYU3+RGaBILQfhnjVjmHE4qnuPngH4vq8t60W9af7gA+1e4YiPj3QV
	 2Ulv3wErdVMpK+jwwAHm1Zy6ngPsifWkqbPRqF9hY4XJK+3XKAvShsJJGGQU7P7VSPnzV
	 s5/xQ8vQs+n2fa2XkoefiQxuKkU8CfWpKsaYdvlY92gpEa83O95Zo66Y102H9Uar7wYzt
	 cf1zO54ImWcskX2HSx7106JD17XzlXwdTCdPQkOmdZ2mEhe2fCOROTY0Fxgz5HBYg+uZd
	 RS1vGllyA+kqsews1C1TyM5sVMYNXEOwiTfKJjKepfZylgYUBt9CY5RU9BePiVV6Xrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntAaclRY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93732606A33A
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93732606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntAaclRY
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5c0d8a835so21798607b3.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 15:54:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206047; cv=none;
        d=google.com; s=arc-20260327;
        b=kNQTLzbibbUucbJ9/qa0dZ0J0c+LZeqTweCgmf/brIRfCdV7MCHgMwB91u7dOathpX
         Q4IyzVu8a2afgrodNs/p/KuvDk3AjYRBmoQUkA6ZuSR592G1BrEfSqPLTkebsjIZnBIW
         xS+vNfr2UGNEfq3dlXjulJLDmOU7lWVEG/ap2A2M5XZ1RZ/J6s4np4ZDkmBSSZs+Q7UH
         udHoWTgetGxqe0WjtSZvzAxSV5ZtX1TkSKuqelKb209YllcQ18eVkurp1J4yHmE7ut0y
         NpqvBTMwVtZMBGGGqjQvuTtP6NbdYeOjkjPpU5cDCQW0qRX5/YJDLbeHFEQvm6DKkK1P
         mFtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
        fh=B5KG/zj4+Xxr8n2fcb11CLZ/9QXks67xNdBLAJVCIrM=;
        b=SyexKfqDqo8DRMCMYj3M9qZNblPD63Sqsck3HI3MXGB4ToEN2luFJtb7tgkaAu5zuK
         sD5DI7NQKp92sZSa2rUbJ1CFk8j+qI5QWoCYon7Cr2dN+wq2lcjiHsJHYMbRhCwH+siw
         bF5iEMlntvBBQPU++iJ8+TFSQCrurZ9Pwtband53Osm+2V4/HK8WUa2DxEpNdvLD9Koc
         EmTEZcagHH6fTnm3IoWD0+vnkOqzEfnjebwPmr/ZklvFEW7jCDzHXOLM4dw/caZ4tNE6
         369cmSxr971gaDt6mTpXSnHkP3RXCJQmkZ8RC5X4FH9HufsfOSKIPuOGikgEgk7Kh15d
         KNIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206047; x=1797810847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
        b=ntAaclRYF8py9qvK87GA0OJbS4I6THaMtJZfAhXDgPMSqA+vM7zdUYI7cgf+iytZoA
         SRsaTcUWvP9EJkzPMuWQNyFhRYOFpZlPAEy0qeI5vwmtd5ve/S3VxXVF8kgEn3N28NG/
         6Lo3MJnpCNOc6AHBPPjZrHUEQ5nlTfieZfG2cSNm16NdF5Y+QQRXFuLmfH1pZX16yOjB
         dvoNghLLrNrCHlEjaoTENDznW073KW3xl9+qhsYgPYpcw8Y8kmG/SKnw/OVLUA3c1tmS
         JNIvjEVtt0MKqO2Fr6WM2053dZiOxudPSAnYCmI+U7jxCK80830ugyIQ5MOgijJ87aoQ
         lJhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206047; x=1797810847;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ia91f1Tm3guEdd6moonWpO4aXPtWp7ljPMEch61qzHI=;
        b=gEwIeTv83osoEdK/6Bl1/wwcNwd7fn6pg3QqWy1Lq0cGi+O+1PS6ntpLOkqLjZY+zN
         adoXU8l+7ytk1TtY8KtuBZEk5ZXSvwbZkvbPYQvnG/k+OgCPuV8sY1TAKfxWjY3A+14C
         MZ1SsFUi0XHVHB3/SESlvImkwnTYt1QxdU/gQ1kyRRyApcyUjdAC+raY1Ikr3/Ob1/X+
         PE7Tysj10jepY+iCe5GqytUcpuolO6+4TnJsvxrlciM/jkWFOP3zD9Gf4JUs3Emh/7ni
         UOjPAdExJgB4HV+IwG2v9xQtX086oJPFRGgqPNPwRIvQQ8J6PwgNzDFA6gX7n3/83o+G
         Jh0A==
X-Forwarded-Encrypted: i=1; AL+hErH5mZb04X+1oJnG2S5RflFQrgu/JC1cUyi04XE8yeb8SiwqAvEPxklYXV3curNNeUzEFEIekWDxGeQO@vger.kernel.org
X-Gm-Message-State: APuU4Z/hs86vsZrgNwQVxc6AkDPYuSeWudlN2S+E/iqwXhPUSyDjAK/K
	lz/TfIPn4N8Vwq2mQCsvCu7pnj7I7cF3KORiPtUs78RGsN7X9EooBoH92pNczfEZXWjUyL8gquJ
	QsQ98dc2vkh8QisHPkyDQoysgHjL+Ygo=
X-Gm-Gg: AZFdTZcN0/CPbMqdST4UApqpFu8/umvxhABEmmPjkhsjkmJrzuuedDhJxhNgUHgLIb5
	poDSQKC2JnecOAvW97eo2tfBdryaTLAzlrLgJgpn5Qw/HyDBogYg+hC1QLlUXl48P9LNTufNbmd
	8P7cBtO4dCDkIqjpQKRge9SzKSL5QNXvGcFvDe37kdYWCc1R0LUlGu25+A5cx4egY68W1r4YIRu
	pi9Tyy4jzrOlIdIH2sSImwHH2T3Vm7Hjbr19u1X24HVMiAhUWCb8Hag8wYApV2yB6rQ+d8fD+H5
	iwXe/DAZUTuOuDFHdFf5Xr3TTAH7JhwMJZ8Q0Hb80+NjGQ6Iy27Bqh+p/wsfvbjhmlfnMj7Y/Yo
	F/QMk5w/G942I787iWYsE6eEJ3mu8WJWdATNQ6CvhpwS6aZvb3KgrIXbp45aFEvXlUDZ1IvFgTb
	+C7ZdANgW1YPXjvYxdWmFrGYCkuyamoIqS7oTxuvzd70/fyJjMrhpd9WlMaj7EbJ8EsOJDqvjgO
	7lR4GNsTTXdygOh1YSrA7j3z7dHPqvlXJ/sv0Drw+zAM3cxd/GJ4DFfad7B/ght
X-Received: by 2002:a05:690e:1244:b0:67b:fe7e:3795 with SMTP id
 956f58d0204a3-680644e9e3bmr2072877d50.74.1797206047481; Sun, 13 Dec 2026
 15:54:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 15:54:06 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-267297@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-3-a2e0513944e9@gmail.com> <sashiko-outbox-267297@kernel.org>
Date: Sun, 13 Dec 2026 15:54:06 -0800
X-Gm-Features: Aa3M54rrFmQ7CK-oJhmHUKDLNe2rpLoVT1snXsgJvsy_lN4_3BdQClm62nK2sHo
Message-ID: <CAKb52USw8mL6ktziFVGVDkGEDM_5SFZ_NKLVzDDDcw_4EJDMFw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Can mtk_uses_mtk_oob() dereference a NULL dev->dsa_ptr when called
> from mtk_tx_map() or mtk_poll_rx()?

The second lookup had no RTNL protection. I removed it in v5. On
TX the driver checks for METADATA_HW_PORT_MUX, verifies that
lower_dev matches the fixed conduit and limits the port ID to 0-4.
On RX it uses ETH_P_XDSA from eth_type_trans().

Sequential unbind and rebind passed on the WE826-T2. I haven't
reproduced a concurrent NULL dereference.

> Does calling netif_keep_dst() unconditionally here add per-packet
> TX dst refcounting on MT7620 systems that do not use mtk-oob DSA?

skb_dst_force() takes a reference only for a no-ref dst. In v5
both netif_keep_dst() on MT7620 and RX metadata allocation are
guarded by IS_ENABLED(CONFIG_NET_DSA_TAG_MTK_OOB).

The conduit can already be up when the switch binds, so I still
set the flag before registration. With the tagger configured, the
extra cost for a no-ref dst remains even if no switch attaches.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-3-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:21 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: mtk_eth_soc: unlocked dev->dsa_ptr double read in
>   mtk_uses_mtk_oob()
> - [Medium] net: mtk_eth_soc: unconditional netif_keep_dst() adds TX dst
>   atomics on MT7620
> --
>
> commit ee5f265b40b3059ffb2f7aa07d3c722125e361b6
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: ethernet: mtk_eth_soc: carry MT7620 DSA ports in DMA descriptors
>
> This commit wires MT7620 DMA descriptors to the mtk-oob DSA tagger by
> writing the destination port bitmap to TXD4 and attaching per-port
> METADATA_HW_PORT_MUX destinations from RXD4 on receive.  It also
> allocates the metadata destinations in a shared helper and calls
> netif_keep_dst() on MT7620 netdevs.
>
> > diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/=
ethernet/mediatek/mtk_eth_soc.c
> > index 28873d398cbdc..ca513af1df3d0 100644
> > --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> > +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
>
> [ ... ]
>
> > @@ -3733,6 +3764,16 @@ static bool mtk_uses_dsa(struct net_device *dev)
> >  #endif
> >  }
> >
> > +static bool mtk_uses_mtk_oob(struct net_device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_NET_DSA)
> > +	return netdev_uses_dsa(dev) &&
> > +	       dev->dsa_ptr->tag_ops->proto =3D=3D DSA_TAG_PROTO_MTK_OOB;
> > +#else
> > +	return false;
> > +#endif
> > +}
> > +
> >  static int mtk_device_event(struct notifier_block *n, unsigned long ev=
ent, void *ptr)
> >  {
> >  	struct mtk_mac *mac =3D container_of(n, struct mtk_mac, device_notifi=
er);
>
> [Severity: Medium]
> Can mtk_uses_mtk_oob() dereference a NULL dev->dsa_ptr when called from
> mtk_tx_map() or mtk_poll_rx()?
>
> Unlike mtk_uses_dsa(), which is only called from mtk_open() under
> rtnl_lock(), mtk_uses_mtk_oob() runs on the TX and NAPI RX paths without
> rtnl_lock() and reads dev->dsa_ptr twice without a READ_ONCE() snapshot.
> Unbinding the DSA switch while the conduit is up clears dev->dsa_ptr
> without closing the conduit:
>
> CPU0                              CPU1
> mtk_tx_map()                      dsa_tree_teardown_conduit()
>   mtk_uses_mtk_oob()                dsa_conduit_teardown()
>     netdev_uses_dsa(dev)
>                                       dev->dsa_ptr =3D NULL;
>     dev->dsa_ptr->tag_ops->proto  <-- NULL pointer dereference
>
> Separately, mtk_poll_rx() reads dev->dsa_ptr in eth_type_trans() and
> again in mtk_uses_mtk_oob(); if dsa_conduit_setup() installs
> dev->dsa_ptr between those reads, skb_dst_set_noref() attaches the
> port-mux destination to an skb whose skb->protocol is not ETH_P_XDSA.
>
> Snapshotting dev->dsa_ptr once with READ_ONCE() avoids the NULL
> dereference, and checking skb->protocol =3D=3D htons(ETH_P_XDSA) in
> mtk_poll_rx() avoids the RX protocol/metadata mismatch.
>
> [ ... ]
>
> > @@ -5295,6 +5350,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struc=
t device_node *np)
> >  	eth->netdev[id]->netdev_ops =3D &mtk_netdev_ops;
> >  	eth->netdev[id]->base_addr =3D (unsigned long)eth->base;
> >
> > +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
> > +		netif_keep_dst(eth->netdev[id]);
> > +
> >  	eth->netdev[id]->hw_features =3D eth->soc->hw_features;
> >  	if (eth->hwlro)
> >  		eth->netdev[id]->hw_features |=3D NETIF_F_LRO;
>
> [Severity: Medium]
> Does calling netif_keep_dst() unconditionally here add per-packet TX dst
> refcounting on MT7620 systems that do not use mtk-oob DSA?
>
> Clearing IFF_XMIT_DST_RELEASE switches __dev_queue_xmit() from the
> lockless skb_dst_drop() path to skb_dst_force(), adding an atomic
> dst_hold_safe() and deferred dst_release() on every transmitted packet
> even when CONFIG_NET_DSA is disabled or DSA is not attached.  VLAN and
> master upper devices stacked on the MT7620 netdev also inherit the
> cleared flag.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D3
