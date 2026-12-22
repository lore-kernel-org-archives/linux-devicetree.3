Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899927;
	b=0Of2vAVNC3rS0PfxKdNunBFjrXR9tOKs5bFordG/Ow8CkfqVYKJ5M9OQrm5BAlMfpQTa
	 vn1OMWnN2Hl1fAjXS8hLvQr0238/nxcaUV1d6FU97EEU6vLeXHVPtVlSScFlvLy4lKABb
	 BIG4GNC6mAuP9ikS9LscMaA1rn3PAFzYzMaXRDPi4YhKAUGwDGfbwDLh00xCVodThIbVM
	 ZuJcIIwxC1U7MrEEj256qHC5M5KLy2U+h5JlbyDL7ezEf3CIqwombnt3itggndI5jOnIs
	 PQjGeY6YvRWPAj/B7F5l4NPu/+x0zzk1C9vJBQmBKxzmVP2NPAGJikN4w6Y6OP/B47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=IcSvWt82xzjYbM9FWFWaXWeeo4gwDevh6qQdajOEQG0=;
	b=KxaJt+XwlO+aFKjiOtiRbaUtAKwuMffzCb0w6ybYDgYpcEZw+uzLI8Hdzohk3wHGNnBR
	 zeK3+fp0Xq3VLsZGevmXNo2vwIdXtvCChH0SpO83eFnE6kF78qGlbDZsXjRHMubYK9PdL
	 g87udn/Gkks/aN1UTRA8bbhJyCzyLATlJ3z58PM9OPvPPeezk/NIz9X/RVE/QBxOmnRYt
	 BiMskOlrUm3aa+uaxwpqjwxlzdl8wmrBq7LlxaT90gZ9l+je+VTPm/BYGWH7e43yikZzy
	 D/la6Tdkizfry5GyKlhmAaOGia1bFPnb/CsArSFHGabXhj/7xTMLjXkh9ot8kOLvsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FE0606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so309365a12.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797899920; x=1798504720; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IcSvWt82xzjYbM9FWFWaXWeeo4gwDevh6qQdajOEQG0=;
        b=DBm/cl+zC2epO2Mh0tfafc92pckCvUOux1pMh/DHn1ksy8pJa65uDjilTmHKZzoXfC
         VrokC0F2gnxri0wPo4V+UR9heu/DimYXGEf7aDmeGgYVDtNO+fWHE1y7U4whHTASITQ2
         Ds/SAuVkBXwKmgxAXMPo2HsyUhDPkcYuniWw4zydkdc85DRnQzZL7BlztsBWw+k+ztJb
         W1TZK/i44HZjIEvy8cufg+/DAEy+YNwjvmZ7OIWkT8GgZHaQ19LDWqN5tpyocIv/XrOt
         fz3eZSYQGHPY9WCE9UUxKZYkGBoBchSlOr7d24ubQoj2bKE5ywxzrPl6Q0c96btcgFVd
         GCdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899920; x=1798504720;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IcSvWt82xzjYbM9FWFWaXWeeo4gwDevh6qQdajOEQG0=;
        b=OMrogHcdz3ng8tM6DMdglqPdOut30H3ImvjW1Zf11V6RoAaoy8D1nbCelNjwSAfLJf
         F68ERYDfBVcGwldpmvU09kTKF1P5z/ztE951W+FQOKm/bIZdMe/IW3XgTpIXpSRKy5zd
         Xu6J4uNcv7zUUDhWM3bm5XMWJsI9gVFBpUa1R5xzWV+4vYfvSBG1u49hcHIKmZCmxiaE
         P51wsDdZdCjNbHsbJdBhIhHpUIUgleC5HmJiInY9G931E1MX9vMcbIe2kwugJc/aCbXN
         SuRMRkXEF6Z9AoKI2dlzawrXHp3cmSupy8UreQEIYN+cdNRjOJiFi0XZIcgBXXuLkw9q
         ysjQ==
X-Forwarded-Encrypted: i=1; AL+hErHP74+HvHjyVUqKNr5r+kJAZq85kIqPadtjhtuaV1WOWpacLd2WxPpQ8Gm/DzvsmdhZuOfOZ1/e4Zkr@vger.kernel.org
X-Gm-Message-State: AB4q+uGmbebmB0S59s3qU/lfMkiwWmhWIPFVtuyc0kymR9lg1YAi5MJQ
	SZZHnFnyHbBRNaA0QFJat1N5a8U+KOQZHunvo6yJGT+tcsgf+GWQkjqArgkjZJZr2Q==
X-Gm-Gg: AZFdTZfFnH9nfCV0xkovQvFII0PaGw04Nn30Sy3WEQ9p8gAJzdfn7bDyMnpBWUARuTV
	xQG4aXyYjxnnz8unI/k25T6QPWcwMJXAgiOdprE7+LhCK+6BTt8NVoYUJI7WceYGJfhlomDEgxc
	5lhGrzvk2DZSvCo6bL0FuQy8XMXCMo8D+TjZsDqAZb+3PdHB8+kTz2AUykmXzgalFF/3rLK3PTf
	RyJM6DhDKcZX4wKYMi4Jsh/rJsjactuGXCuNxKhv/is8kouKGmfs/P11Vss/FpVCNSotXNOulf/
	8bHACLqooFi0dLxjbfwmhrGTw++KiT97DFL4qOI91ED86E9QJTi8t5JRT12C7pSt0RpMlOZnvRy
	2V2Zov4NJqhbEzo/on/Qd6Iif979Fl3zmks14v3k35Io5GlJzPogZEcLXJ0saVgMqpM5BI1fTg+
	7D6BhYprbWt+ghIq6U8U0ejwSAfqmjBX92wcT+jvTL6l8db41fBlvuj/v7URPo/27u3exokBPsK
	ZxWaJ2zLeac1Jmj/mUpOZY+aJto5EaRbCCXU5IcwjhY5Bb5eRaXGVaMa7XXvcJSu8tHIcol4Ugu
	MmT8pDSjBPQUsqMjC7+H0lvBPh0nWOndjVQkrvMKUGNpb2Hw95OhFFHgN9MvFqkKmMSSFg==
X-Received: by 2002:a05:6402:13d5:b0:6b7:1d67:eeec with SMTP id 4fb4d7f45d1cf-6d2ff5e4c19mr167058a12.14.1797899920306;
        Mon, 21 Dec 2026 16:38:40 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60cd2sm2117899a12.11.2026.12.21.16.38.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 16:38:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 01:38:38 +0100
Message-Id: <DNQUBW9A0PT3.1JZ9BFTDCSHUJ@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <ratbert@faraday-tech.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <179787964766.3147.16663954144813611385@kernel.org>
In-Reply-To: <179787964766.3147.16663954144813611385@kernel.org>

On Mon Dec 21, 2026 at 8:00 PM CET, netdev-bot+sashiko wrote:
...
>> +static int umac_drop_tx(struct umac_priv *umac)
>> +{
>> +	int ret;
>> +
>> +	umac_wait_idle(umac, UMAC_STS2_IDLE_MASK);
>> +
>> +	/*
>> +	 * With MAC stopped under load, and rings are re-initialised
>> +	 * afterwards, the first frame after re-enabling may be lost.
>> +	 * Thus reset on every path that drops the rings.
>> +	 */
>> +	mutex_lock(&umac->reset_lock);
>> +	ret =3D reset_control_assert(umac->rst);
>> +	if (!ret) {
>> +		usleep_range(10000, 20000);
>> +		ret =3D reset_control_deassert(umac->rst);
>> +	}
>> +	mutex_unlock(&umac->reset_lock);
>
> [Severity: Medium]
> Can this reset break the SGMII PCS that the other UMAC instance uses?
>
> The hpe,gxp-umac binding says the reset line "also includes UMAC's MDIO
> controller". It also says "The internal SGMII PCS used by the
> PHY-connected UMAC sits on the NC-SI UMAC's MDIO bus, which shares that
> UMAC's reset."
>
> umac_drop_tx() runs from umac_stop(), from the umac_open() error paths
> and from umac_tx_timeout_task(). So a normal "ip link set <ncsi-if>
> down", or a TX timeout on the NC-SI interface, pulses the reset that
> covers the bus hosting the peer's PCS.
>
> Nothing tells the PHY-connected instance that the reset happened. That
> instance writes its PCS (BMCR, advertisement, forced speed/duplex) only
> from umac_pcs_enable(), umac_pcs_config() and umac_pcs_link_up().
> umac_pcs_inband_caps() returns LINK_INBAND_DISABLE and pcs.poll isn't
> set, so phylink runs those again only when the external PHY link changes.
>
> umac_setup_phy() adds a device link, but it only covers bind/unbind
> ordering:
>
> 	if (umac->pcs_phy->bus !=3D umac->mii_bus &&
> 	    !device_link_add(&umac->pdev->dev,
> 			     umac->pcs_phy->bus->parent,
> 			     DL_FLAG_AUTOREMOVE_CONSUMER)) {
>
> If the reset also clears the PCS registers, would the management port
> keep reporting carrier at the old speed? Its PCS would stay at reset
> defaults until the external PHY link flaps.

It does not clear PCS regs. In the previous revision there was the same rem=
ark,
and I have checked that case on the board.

>
> reset_lock does serialize MDIO cycles against the reset, so MDIO access
> itself looks safe. The question is only about the PCS register state,
> and I couldn't confirm that from the binding or the code.
>
> The commit message describes the two instances as independent and
> doesn't mention this coupling. Only the binding patch mentions the
> shared reset.

It is documented in the commit msg for the bindings, and in the bindings
description. I think it is fairly enough.

>
> The GXP_UMAC Kconfig help also doesn't say that the PHY-connected port
> needs the NC-SI instance to probe first. Without it, umac_setup_phy()
> keeps returning -EPROBE_DEFER when of_mdio_find_device() fails. Should
> both of these be documented?

Again, all boards "in the wild" are having two UMAC's (phy and ncsi).

>
> [ ... ]
>
>> +	skb_tx_timestamp(skb);
>> +	netdev_tx_sent_queue(txq, skb->len);
>> +
>> +	dma_wmb();
>> +	WRITE_ONCE(ptxdesc->status, cpu_to_le16(UMAC_RING_ENTRY_HW_OWN));
>> +
>> +	WRITE_ONCE(umac->tx_cur, cur + 1);
>
> [ ... ]
>
>> +static void umac_tx_done(struct net_device *ndev, int budget)
>> +{
>> +	struct netdev_queue *txq =3D netdev_get_tx_queue(ndev, 0);
>> +	struct umac_priv *umac =3D netdev_priv(ndev);
>> +	unsigned int cur =3D READ_ONCE(umac->tx_cur);
>> +	struct umac_tx_desc_entry *ptxdesc;
>> +	unsigned int done =3D umac->tx_done;
>> +	unsigned int pkts =3D 0, bytes =3D 0;
>> +	struct sk_buff *skb;
>> +	unsigned int idx;
>> +
>> +	while (done !=3D cur) {
>> +		idx =3D done % UMAC_MAX_TX_DESC_ENTRIES;
>> +		ptxdesc =3D &umac->tx_descs->entrylist[idx];
>> +
>> +		if (le16_to_cpu(READ_ONCE(ptxdesc->status)) &
>> +		    UMAC_RING_ENTRY_HW_OWN)
>> +			break;
>> +
>> +		dma_rmb();
>> +		skb =3D umac->tx_skb[idx];
>> +		dma_unmap_single(&umac->pdev->dev, umac->tx_dma[idx], skb->len,
>> +				 DMA_TO_DEVICE);
>> +		pkts++;
>> +		bytes +=3D skb->len;
>> +		napi_consume_skb(skb, budget);
>
> [Severity: Medium]
> Does anything order the tx_cur load against the descriptor status load?
>
> In umac_start_xmit(), the dma_wmb() comes before both the HW_OWN status
> store and the tx_cur store, so nothing orders those two stores against
> each other.
>
> Here, the READ_ONCE() of tx_cur and the READ_ONCE() of ptxdesc->status
> are separated only by the loop condition. That is a control dependency,
> and it doesn't order a later load.
>
> On a weakly ordered SMP system, umac_tx_done() could run in NAPI on
> another CPU, see the new tx_cur, and still read the old status of that
> slot. HW_OWN would be clear from the previous lap or from the memset in
> umac_init_ring_descriptors().
>
> Would it then unmap and free the skb that was just queued, while the MAC
> is about to DMA from it?
>
> Would smp_store_release() in umac_start_xmit() paired with
> smp_load_acquire() here, or smp_wmb()/smp_rmb(), close this?
>
> The in-tree hpe-gxp.dtsi describes a single Cortex-A9, so this can only
> happen on an SMP configuration of this IP.

SMP related, also already answered.
