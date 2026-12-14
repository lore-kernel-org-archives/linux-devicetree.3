Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207503;
	b=pohAWz0Oq/aexgZVNfdR3j18aIhgLBHZFOJnufxewY0yn5NDFlAPKdh5WvGTsOhfNYCs
	 KzAnijp+dDveOm/okMativG0lptK5cFDe8zFMn26xaLlifFi6eaErRRcyYIeGfV5dj7BI
	 pnIzHpIa9C08guqvbPHgWazFzFb7XHsKqeKVJDHYylqoC4XPPQiQ3bxAplWpULmuDLvcU
	 gBOGyyvZVmoCb0MoEAkVAAmw7llZbW6FcfnZhXfHejYXR0bi3bWeqc5fRqzew3u3nhlL/
	 QI48ebMsaskdSZFDqwJtulL5t4Q8E+XbLhNE6TZ00opnwQBiiqeeNKGE23xuwUnmVYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207503;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KDykYpXm9L80DotmiDI+2fc7ssnZLg0qcDt7ivypbcw=;
	b=lgZ88UlTGEYmMA3Hn+qD5Rp8uBUYFCSWrfWAWryTm2OzMKQ4FQX+QPfkguy71QqFe94q
	 IfLiu7RgIAYllo81m9zH2q+JmEfudYW+PgKzfrYCySBAht7LUChcJuLnlya6CFPzA8n1a
	 nZnVKBAKoNo2MmkBBdg7nDUzDffSgWE02Vv5XInvjL/PMbmoSfPU52zvAYKE6aXGV/oQe
	 ar13LSpeS0gZHv6roaKbXqJDelbOdPxN9rksy06535S8qtB4xRTmGXCgKaqej1JF/lcgZ
	 GpQCO5Wo8EIEsG0uGXD1f4ZLbRQ6gvloM0pg000zWAfbsg36GXRgHas8vhS3TX3kTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR3TZEkn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7841E606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR3TZEkn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDDBF1F01564;
	Mon, 14 Dec 2026 00:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207503;
	bh=KDykYpXm9L80DotmiDI+2fc7ssnZLg0qcDt7ivypbcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GR3TZEkn4J6aD6BJwnWhItC2ZEVzHFiecibYQ/4rzHWzs51Pzs1nsx7ubqwehbeoj
	 sS3Tdqjet75tpmMDkyMOW1Onynrqh2K/dd1W24EfV0JlMEQeNyKv3gaL19i2lKvCTe
	 soGfcV3+2IK4ZS4gSFYezM5/dIbKPWPQNwKkSB0JRvvOzoXmW3mnRVPR19GE2n4Xx/
	 ZPRmw2Yrbe4SuxF3DTKcIvXZESLj14MveuDVWWEYEwtArCF+tJsgfmOKJIK0Isv4YQ
	 Q7ckssOi9noVyueUOoRqi/Nkxg6qQhZsmMg0yLx8CQOjq9v03OIyvtE8Gr7V4bNiFk
	 G/C1pbKb3uQIA==
Message-ID: <sashiko-outbox-267504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v5 2/6] net: ethernet: mtk_wed: serialize
 hardware lookup with teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-mt7620-ethernet-rfc-20261208-v5-2-a301d5ab45d2@gmail.com>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-2-a301d5ab45d2@gmail.com>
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
Date: Mon, 14 Dec 2026 00:18:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: mtk_wed: racing mtk_wed_attach() can beat mtk_wed_exit()
  to hw_lock
--

commit 3eece2a3b1a278840960dafe2de4169fa86f8ea8
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_wed: serialize hardware lookup with teardown

This patch serializes hw_list[] teardown in mtk_wed_exit() and lookups in
mtk_wed_flow_add() and mtk_wed_flow_remove() under hw_lock, and defers
mtk_wed_add_hw() in mtk_probe() until after all fallible setup steps.

> diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethern=
et/mediatek/mtk_wed.c
> index 0f215dd3d2d44..880d57608b5dd 100644
> --- a/drivers/net/ethernet/mediatek/mtk_wed.c
> +++ b/drivers/net/ethernet/mediatek/mtk_wed.c

[ ... ]

> @@ -2913,6 +2913,8 @@ void mtk_wed_exit(void)
> =20
>  	synchronize_rcu();
> =20
> +	/* attach drops its RCU read lock before looking up the hardware. */
> +	mutex_lock(&hw_lock);
>  	for (i =3D 0; i < ARRAY_SIZE(hw_list); i++) {
>  		struct mtk_wed_hw *hw;
> =20
> @@ -2926,4 +2928,5 @@ void mtk_wed_exit(void)
>  		of_node_put(hw->node);
>  		kfree(hw);
>  	}
> +	mutex_unlock(&hw_lock);
>  }

[Severity: Medium]
Can a racing mtk_wed_attach() still win hw_lock ahead of mtk_wed_exit() and
leave the caller with a freed struct mtk_wed_hw?

CPU0 (mtk_remove)                 CPU1 (mtk_wed_device_attach)
                                  rcu_read_lock()
                                  mtk_wed_attach()
                                    try_module_get(THIS_MODULE)
                                    rcu_read_unlock()
mtk_wed_exit()
  rcu_assign_pointer(..., NULL)
  synchronize_rcu()
                                    mutex_lock(&hw_lock)
                                    hw =3D mtk_wed_assign(dev)
                                    dev->hw =3D hw
                                    mtk_wed_hw_init_early() / wo_init()
                                    mutex_unlock(&hw_lock)
  mutex_lock(&hw_lock)
  hw_list[i] =3D NULL
  kfree(hw)                       <-- dev->hw is now dangling
  mutex_unlock(&hw_lock)
mtk_hw_deinit(eth)

During a platform device unbind, try_module_get() does not prevent
mtk_remove() from running.  Because mtk_wed_exit() waits in synchronize_rcu=
()
before taking hw_lock, an attach that already called rcu_read_unlock() can
acquire hw_lock first while hw_list[] is still populated.

Since mtk_wed_attach() never re-checks mtk_soc_wed_ops under hw_lock, it
succeeds and initializes WED/WO hardware, and mtk_wed_exit() then frees hw
without checking hw->wed_dev.  That leaves a use-after-free on dev->hw,
leaked WED/WO allocations and IRQ, and active hardware across mtk_hw_deinit=
().

Re-checking rcu_access_pointer(mtk_soc_wed_ops) under hw_lock in
mtk_wed_attach() would reject an attach once teardown has begun.

In this patch alone, mtk_remove() leaves IFF_UP set before mtk_wed_exit(),
letting a racing attach reopen netdevs via mtk_eth_set_dma_device(); commit
"net: ethernet: mtk_eth_soc: unregister the MACs together on removal" fixes
that side effect, while the mtk_wed_hw use-after-free remains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-mt7620-eth=
ernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com?part=3D2
