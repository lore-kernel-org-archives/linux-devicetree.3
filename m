Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576285;
	b=tVIHjW9bNEbQnQzhYJ2VvAXn7p8DW6ADuTqzlhazmzJe0XiTMeKD0F/wvPjdDl6Dlgbp
	 uAlTbLBMAx5HkpkA3sEKCTtxTE7Gc3VeSE2Bv3wKupPfi7nHIZtdt+2Zhjc2ZCAZX7e8r
	 esmJF8ll0ul4owJy6kkKrQQ4GwoShcCwXIi48oAEHAg6l9uNxj+fL22doVDfpR5Y2Pa1k
	 ChPqqjFVhYjpTmvq2RLLmftyID3630+CkemiXZidywWDMLmtdVoVeWEvRISVakcXHzcqe
	 cKwScOshhvBTbeRIKt962zAOkHJmNiUsU2UBnscKRDGJDrSfnjYHDKlP5J4FBN4BoQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mB6GhJHGOYOKNvUA/VynEWph9CTeDYJXMsZCaGC/kGE=;
	b=1YhzfCwSlGh5xt+/xVCtHnxYvx9BHX07nuh6FyiKPgQxeZpvBs+5tfBCwJrMXeGWuDUx
	 Xtrw0VEL2Sx1bTCldno/ANuxt43dbkD4VerA+HLB0NYILrMnlTlPe96X1jl7hJWQfZCMW
	 CABUbXW/BMC/6X/vQbifRMwST9MrQQsgeJJCmfCE6/uldMU9h5GH7iBqVFsJPlwIpBLyC
	 doe7Q7FzKGmOzcEsyi8jMX1Esx9rnDdQZRzgH8DREhJupXEuZ1QhFXkb5Hnr7MFJ+hGlt
	 wNlL5OXzcLZ2ky1V1LXuMXOov7OiiVMFHh9d/zviY0S3aiw7YXl1yS4o4e6IWq8kBjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX5WzSxs;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FD6606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9FD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX5WzSxs
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so17662315e9.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576283; x=1797181083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mB6GhJHGOYOKNvUA/VynEWph9CTeDYJXMsZCaGC/kGE=;
        b=rX5WzSxsGYYbS6GoK5GWYGlBsGdK19+Jlacx05YFZ5ihKYb0D0svFhbzMKInuWxFJ8
         nUh/KneVI8r1hKVue+u6Ctk0yMTZlfYnjKUk9xd9f9wv/SqbTghL7fLaRVC1AsVktw0C
         x9SgCtnhZq973VocQfLZ44XN0TNQAsKTmTBnxD4ng+oJA64EN5VNET7mW3sGmUAhRW9F
         Q9rsSLj3hMDx/EyLZFIHeYnOl0NOne61dGzz1akpYzYtXufUojNjgepX9QvHB0k8J6Yz
         pMZMf+tEb86vTSrfARo4aBpCDlLEAUa0+hSCXVZ11hNdO8qfn8XxlGcN17WMENOdtxm+
         vUSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576283; x=1797181083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mB6GhJHGOYOKNvUA/VynEWph9CTeDYJXMsZCaGC/kGE=;
        b=vFLoHDsKhmhAaVzgw7RXPyONQ1h7k5lf0NFLUK7t/Un0nLAmA9jJRLhk0K16JJNA40
         h3hyGwbmj+cA3Nzj8ixyIzLGS0CryU4YTTZifYlM9JHErVjHRh0gbsiqJFzD4cZRw4DX
         n2lfSLrzJtN3KEde+wLg7G6aedeAdLv4tu/IOgZiRMtmPyy8Z3F7XCfeDOoCQI8B1kWp
         t9l/L9bvHtAPJajwJwdjgRJPHf9qo9ouF0c0TM210lh5BtlBBm8rnp2exGPgRHLZY1YJ
         YmnCzIZuO8NRIy8/toxXtBoDqfLEe0ATKzCQpXitERXZRuE0EMNgIpifBQ/rZ+DvXTK6
         fB2g==
X-Forwarded-Encrypted: i=1; AL+hErFtwLnyUz+7p+90a6VmYqQVmHnKFX4qelIi4xQLCDkWMAk1hDVSgOIiqKuEuonzfr4t41MfGjJ/ieNz@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z9/yqogcKx9vrQeJOg73zMlyncMr2nkT7vdSzrPOvO+vRJXoG
	sPRh+tYmgk6AkBc9p2dieGXlW2doCRUtcB5Ufh/ryJAqBUWyI0jr+hYR
X-Gm-Gg: AZFdTZdMDcCWolJrvnaHNwsb3TTNWvh0BXxaro2f4BhPRyXdVCw8laNXBz8ZIkJAz/+
	vNcWR9wXR1mUm3Bsj74H/LXK9AfN2hfcSTA58mRMqM3ha4BoYMu+PqvmBIZ/etowPeTN7JMmcci
	Ikcuxw6rxrZ9lTngNnFFgAJZiT+gE3jnP0D7daE2N7y9xydF4VvwWATIQJpEkBs6SPsJ74XnS7i
	h0q00wCOBzauAQuI0WmIIAWtP7QTSntHPvczSI0t3LNq0Fd7ntE0G+pFN6RAhJ1xkeuWP0QDyY0
	rWIOJzQUBS8lFrZ0NEDAackrDAFh4gtqDUIZvnZtzePbhdlh+AG8rYN2kwsJvYKvpNYoVT8G7wF
	ZY898tbUQ7DGgAd6hVCtGGSG9AOHZIess48hTZQCH6qBvX4KFlCUgp/Qha6k18QAjaVArN4unxr
	EhrUIrtL/haC3FOaYaB+1x9jDgRAwMif7tGzBXj3TMY2i5pnejaJcu4ATz6aVo5zyyIfDuRic/6
	gRZBerhMZH+QYCwKpp4SVC94C5oofP3cQNVxT294mNCvDnf1UFt3gPeKFhLURV+hfzxndAUO8Bg
	kYMEe0vVEdYEz6m45uf3FCF7L8jFXgd1GvU4XBFSddsAyHSn
X-Received: by 2002:a05:600c:4595:b0:4bb:6c71:b268 with SMTP id 5b1f17b1804b1-4bbeb8ce499mr162865885e9.6.1796576282932;
        Sun, 06 Dec 2026 08:58:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm18851463f8f.58.2026.12.06.08.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:58:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 2/2] net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:58 +0100
Message-ID: <20261206165800.71217-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSXCj2UjN9m0niGiaYmqKp=yFHjxi12X54fMnW-yhk-6yQ@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-3-wafgo01@gmail.com> <CABOQOSXCj2UjN9m0niGiaYmqKp=yFHjxi12X54fMnW-yhk-6yQ@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jie,

thanks a lot for the detailed review. All of this goes
into v2 if not written otherwise.

On Sun, 6 Dec 2026 at 15:57, Jie Feng <hjf3108@gmail.com> wrote:
> > +#define  RXCHK_BIT19                   BIT(19)
> The vendor driver defines this as LLCSNAP_HDR_ERR_ACT, bit 20 as
> PPPOE_HDR_ERR_ACT. Better to give the bits a name instead of an opaque
> "BIT19"

Done, both have names now.

> > +#define  RDMA_RING_CFG                 BIT(1)
> > +#define  RDMA_BIT2                     BIT(2)
> RING_CFG is a two-bit field (bits 2:1), so GENMASK(2, 1) with
> FIELD_PREP() might be better for this.

Done.

> > +#define RSB_FLAGS_OFFSET               0x0e
> > +#define  RSB_FLAG_ERROR                        BIT(0)
> On my side the first word RSB is a copy of the descriptor status word.
> Can you check if this is correct?

I think you are right, it looks like rx_status_len in struct bcm_rsb of
bcmsysport. The flag at 0x0e was my guess from the vendor binary. I will
check it on the hardware and take the error, SOP and EOP bits from the
first word.

> The upper half of RDMA_PINDEX counts frames that found no free buffer.
> It report its delta as rx_missed_errors.

Done.

> A frame longer than UMAC_MAX_FRAME_LEN is truncated length and
> delivered with a good status, so this check does not catch it. A
> possible fix would be to program UMAC_MAX_FRAME_LEN from the MTU and
> check SOP or EOP for a frame longer than the buffer.

UMAC_MAX_FRAME_LEN is set from the MTU now. I also forgot the FCS there,
this is fixed too. The SOP/EOP check comes with the RSB change above.

> RSB_LEN < NET_SKB_PAD, would more headroom be needed so the networking
> stack does not need to reallocate along the way, such as during
> forwarding?

Yes, the buffer has NET_SKB_PAD headroom now.

> sysport_writel() is writel_relaxed(), which is not ordered against
> normal memory accesses, so the refilled descriptors may not be visible
> before the doorbell. writel() here might be better here, then you
> won't need dma_wmb()

Done, writel() without dma_wmb().

> This can race with sysport_xmit(), which reads tx_cons and stops the
> queue under tx_lock, which isn't taken here. The
> netif_txq_maybe_stop() and netif_txq_completed_wake() helpers might be
> better for this

Done, I use the helpers and the tx_lock is gone.

> napi_complete_done() must not be called with a budget of 0. See napi.rst
> Try `if (budget && napi_complete_done(...))`

Will do.

> The TDMA stalls while a received pause frame is in effect. The wait
> then can be exceeded, and the teardown done before all the TX frames
> in flight are drained.
>
> A UniMAC reset pulse with TX/RX disabled ends the pause, and the queue
> then drains.

Thanks, I did not know this. The stop path does the UniMAC reset pulse
now before it waits for the TDMA.

> Do you need to clear bit 20 (PPPOE_HDR_ERR_ACT) here also?

Yes, both are cleared now.

> Magic number 0x00a00020 here, if you can find out the meaning of ths
> bits, please use the names. Same with the other magic numbers in the
> code.
> This seems to be related to coalescing, so you might consider adding
> support for ethtool -C get/set_coalesce in a future patch or in v2.

I will name the fields where I can find the meaning. ethtool -C I would
like to do in a follow-up patch, when the basic driver is in.

> Does this need .ndo_set_rx_mode?

Added. For now it handles only IFF_PROMISC, the multicast filter (MDF)
comes later.

> ether_setup() already fills in these.

Removed.

> Printing out the rev using TOPCTRL_REV_CNTL might also be useful.

Done.

Thanks,
Wadim
