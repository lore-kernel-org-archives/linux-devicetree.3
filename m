Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206046;
	b=wjQKYbUatugLp1kR1ADj9IRAN54oKkylWe4zZ5mQkgP1fbIAl7o3gG4GDvacjr1aCHx8
	 P8rbX7O3UxHExy3e6OHCP1RMx87YQW0Sdw1H50h4c+ljYaewHNe94QQE1hIf/hGl3nwrD
	 iR9YB6LaYoP567JvIw8S8tWCJ5jPZLvzMSPQLDo/Ggv9o11m8woVs29wyJyyw8nwu6hdE
	 ZeXJQ8iu5F6+34mOGEdJ6pGy3DVEIGD2SBsLa+bt2fuTqGPPAA//qu7pisZPkSDcFtupV
	 ND+BBs+cnDssS3+t9A6oc5byuU22SlSCUkLt6MFqtsrrk5JxqBVOG6izAJszc1QFm4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
	b=TepGtHxkkb8eH+5RdI8aURzSyqqdif1lpTh3Bt86eLPZoq3a0KHAl92I8hEf4MF2rPZM
	 lul5egqIIdqnuVhTQgiWevvRmSs4qzFIGenJS55jASzvqHwNCzSF4CFIXfRXzFCIweB7w
	 h7ycl7wtmG61CZhRzXJPeV/JfwlCH8JsL/AH1lPj23SUlxM4wHhX8+UQj3WttWx1gtLAL
	 7GO4eDZAauw91UCeaz9mr6gWa70ekhy1SXU3T87PYiPLOkeVsayWzNQ/yO3uOb4tANCWb
	 Vwl+9nIf/ec9sIXr/U4fwqWeOhF6n3WKRM2CGEgNwBXQN14U4UkpSd1UxQ60jvaMqlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqq75xY8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461E5606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqq75xY8
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-6767d92cde6so2818156d50.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 15:54:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797206045; cv=none;
        d=google.com; s=arc-20260327;
        b=FOS8HASwzg3K1OX2zTi2E+nZsFdUiDpd7pO3+tNtl25g1aXBQ8R9TvIZrWpp8e+0R8
         S59YrJRB+vwquPLsTZppvK/EG8fgEl1QTL8YtyApHoonhrJNM8Nc/IqGW7fAU43D2AZ0
         TVf8n8kVxPhTYYrsEYCVN+6kOj5iSX02Mcwb0ALOwx1ClK7GGWFrFhOwUYGRqdk4U5YT
         gstJMRoypEXn9yxHgK3+sp8S8Xoc+9nOfN18yy5Exgc8nC+QBkWU7eM3MMzj8SnVGkDs
         8k4QVyW1sKVebxrRMhe+RaYMw0fdx0WgtdPMRSWSMzPN8CaeguRvqGe6NcfFEBkOMvd/
         ajRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
        fh=e6FE7XxuBokA5y5BwuITYp8ukiKzpmsVHTJ5V9mbSvM=;
        b=hBDNidvNUuovZO8x8QXWdVl7osxOJly1WfxbKmrvOxGsl7fZT40Z8sCkppo2Frhv9n
         mBL6Kn/p9y5NftoLVGUln0fRRf7i3nsH+Se4ET1Mf9SEzlY6uiEz2ScGLUn9xJTb4pvb
         1mxNXhFymwKH5/9wsN5UnX90Prra4wpmZERE9UzXHBe7srMPuU2clYBkLatFCZD0EyfV
         n6jpH3METpaLmco/fux26u3mu3jW9RwqwJI6khY9UtznUQ0smZljgETKpZtCW6rZXKHT
         IoKnRwnphalB24o/yxzMvtFj/xvS87k3yBEsqE2wmd8j6IMnhoTRGEdEgLRHa0ggmvT2
         GreQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206045; x=1797810845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
        b=Nqq75xY8CBUZECYNQulGM2zZRVB37/kRmm6H7Z2Gv18cBtPJUXeUy2AgcWpHoQP9/B
         aY7lS0z+DVNR85uKfIsZFow3PR5GjOlNV2yV3l4Pdsn33lURchKJegE69sxD1R5Ode1x
         03n7z2yDds3W5ypDJ6edZUOXIbv3yImxyHERJnSQ3f+io8z6s44Ro5vM9nHjk3OcWhRc
         TEp642Bl0n2DVhvq6BmmmfoIxa4PFuiiEvFhHt+taQjcdkSmyrTta10Iie9ktmsz9P3o
         zB+k5Q4OgoeK8FLsTOs2OXlg4vT1Mbb7sN0bbY25k4vm8dPl+WAO31hnU00zJbSxdXJn
         fCcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206045; x=1797810845;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmAxF/CScy2c2IACH6i8QjkopwIkWb9wTtzvyIbmxhE=;
        b=r3dKucvqiF1BiStXGil+kieq36ttl6ziQY7rLx9VsXUNloTbWq4V0jykLvpdx2/fYA
         VZaQ8v+0VHY+bIT73UyD+DgBYn2BiOYtm6qqqScpLzHw0mcrZ7VvoBTpLtcxGlm9qdLr
         MpK6pwBOriFO3eQ2vkOQs9V6VvOise1JCTK0B7JHuo3hgMdD6dxyKKXm3onfnP8w4P/w
         CBa+rjWpfwjQtg32ziVUHeQIr4a9MgtojpI8pyawOoG4E8vRDU2doPjtf8G7paR0Cus8
         dLDzrgFIX5ZYEtXE4xY8HkVdufKGjNAXrRZfD2ZSsjQeD5jMvASZ69tS5Vfe0ZMzuat2
         jodQ==
X-Forwarded-Encrypted: i=1; AL+hErGLT2+OoUOmOh4qCfvFUZX1kFlQJtyU+U9TpGWHUkbQfHC6KDTLdd0ZE50xPizUi7SiAfXyVVtoFmw/@vger.kernel.org
X-Gm-Message-State: AB4q+uHrupL2jInJ2Iceq0gLCVN8jvBs+mKtdhBM5DfghYIkJNJ3c0+0
	31l4q0C2+mfRRPvRpytbjGFUCvdmK0lw2mSs6FwoGa3glMUxuAq7C77SLQI4wuEBJXW0maEeLp8
	QddmBT3enp9eWDZC6MZO22n3OIulVlkU=
X-Gm-Gg: AZFdTZcrLdJJ+AsD31N8ngOLEE+7wAt2WQPss+XvvQMeARARo9x6G9C4qzExbkNVBT6
	RaXL8B60ddMeSkEFznH2CJ7zYD4yEi11dOFAPONQ6oXkcJeD94NJiNtjZKdM9n0pheUbe92JpMv
	kkxBONz9ZhH1iHppWaP6eriS/IX8t1g4Fp+wCJta/ywRFeb8z/lnnOStevQCSyQtnEVx7T9aVHb
	jUMkPDtnrD+wq5aN6GqGtMuGe4Pl6erUEbRnSJzxdmJWAsZ7QTiDPK9XE0ryaudOhewCfy17tDd
	clb79bhffchz2Qyd4++yJ8EngDpOyH/KlN9nZqfhqv6cOT5Sf1HxoqJ2XeusL9yQclJlaBii26t
	BtgQaoylKaXGPeYydQhLsQqUES9hNbDXDmw85r0BCTvdCMyhZm6LYuVG/3R88gi006wle2fiBXp
	9qq8AKysXItAvA489JIWSo5k02xi+0xlNGYUeKBZtbeM4w5R5n5cJ/9Ap41oSJQm4xhNdRusyp+
	BTWZQ+buHndstVdWtjH1nLNT9mycKx5lUu81HjTRA==
X-Received: by 2002:a05:690e:d82:b0:67c:8ea:be13 with SMTP id
 956f58d0204a3-68067df6966mr1758050d50.52.1797206045309; Sun, 13 Dec 2026
 15:54:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 18:54:05 -0500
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
In-Reply-To: <sashiko-outbox-267296@kernel.org>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-2-a2e0513944e9@gmail.com> <sashiko-outbox-267296@kernel.org>
Date: Sun, 13 Dec 2026 18:54:05 -0500
X-Gm-Features: Aa3M54qVeRXo1hw2Kf3vHDbZECwrg2mWZtpL_lAODvjRkomiPCP91PCCXUE7KeE
Message-ID: <CAKb52UQ-jpN6wSgyG+FMLSwgUE9oa9EXf=9mBNiasWdUQ+mxrQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 2/8] net: dsa: add a tagger for MediaTek
 DMA descriptor metadata
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

> Can mtk_oob_xmit() mutate skb->_skb_refdst in place on a shared skb?

Yes. In v5 the tagger calls skb_share_check(skb, GFP_ATOMIC) before
dropping the old dst. This gives it a private skb header. If cloning
fails, the helper has already consumed our reference, so the tagger
returns NULL without freeing the skb again.

I verified the ownership rules in the code. I haven't reproduced
the shared-skb case on hardware.

https://lore.kernel.org/netdev/20261213-mt7620-dsa-rfc-draft-20261208-v5-2-=
04f79bebed10@gmail.com/

Thanks,
Gleb


On Sun, 13 Dec 2026 21:39:21 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: dsa: tag_mtk_oob: in-place dst mutation on shared skb in
>   mtk_oob_xmit()
> --
>
> commit d772e032de66793dfb527314f8605f6629907979
> Author: Gleb Pesin <dormancygrace@gmail.com>
>
> net: dsa: add a tagger for MediaTek DMA descriptor metadata
>
> This commit adds the mtk-oob DSA tag driver for MediaTek switches that pa=
ss
> the switch port in DMA descriptor metadata rather than an in-band tag.  O=
n
> transmit it attaches a per-port METADATA_HW_PORT_MUX dst to each skb, and=
 on
> receive it drops frames that arrive without hardware-port metadata.
>
> > diff --git a/net/dsa/tag_mtk_oob.c b/net/dsa/tag_mtk_oob.c
> > new file mode 100644
> > index 0000000000000..93d8f3ad3a010
> > --- /dev/null
> > +++ b/net/dsa/tag_mtk_oob.c
> > @@ -0,0 +1,96 @@
>
> [ ... ]
>
> > +static struct sk_buff *mtk_oob_xmit(struct sk_buff *skb,
> > +				    struct net_device *dev)
> > +{
> > +	struct dsa_port *dp =3D dsa_user_to_port(dev);
> > +	struct mtk_oob_tagger_data *data =3D dp->ds->tagger_data;
> > +
> > +	skb_dst_drop(skb);
> > +	/* Take a reference: netpoll may hold the skb beyond the RCU section.=
 */
> > +	dst_hold(&data->meta[dp->index]->dst);
> > +	skb_dst_set(skb, &data->meta[dp->index]->dst);
> > +
> > +	return skb;
> > +}
>
> [Severity: Medium]
> Can mtk_oob_xmit() mutate skb->_skb_refdst in place on a shared skb?
>
> DSA user devices are set up with ether_setup(), which leaves
> IFF_TX_SKB_SHARING enabled, so pktgen can pass shared skbs (skb->users > =
1)
> to dsa_user_xmit().  Because mtk_oob_ops has zero needed_headroom and
> needed_tailroom, skb_ensure_writable_head_tail() does not unshare them.
>
> While a shared skb is still in flight on a qdisc-backed conduit on anothe=
r
> CPU, mtk_oob_xmit() clears and replaces skb->_skb_refdst in place:
>
> CPU0                                CPU1
> pktgen_xmit() (shared skb)
>   dsa_user_xmit()
>     mtk_oob_xmit()
>       skb_dst_drop(skb)
>                                     conduit TX (qdisc)
>                                       skb_metadata_dst(skb)  <-- NULL dst
>       dst_hold(&meta->dst)
>       skb_dst_set(skb, &meta->dst)
>
> The conduit then transmits without the destination port map.  If an
> asynchronous conduit TX path also calls skb_dst_drop(skb), concurrent
> non-atomic drops can double-release the metadata_dst and cause a
> use-after-free on subsequent transmits.
>
> Calling skb_share_check(skb, GFP_ATOMIC) before updating the dst would av=
oid
> mutating a shared skb.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-d=
sa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D2
