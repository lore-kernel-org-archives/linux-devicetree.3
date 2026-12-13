Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121038;
	b=0RSDi7rKF99iMKgcPMgcWCsHwZvuzjFF7qdvp8zgR361yJZ9jvs03d1AbmDJQIVuj5y7
	 PVWmX5l5/gswvmdJR6+kmVcNmZNfV4hfILydZWK1MjYMtrwMpcH4h3dDK78pTEcSk1c9L
	 Z88d09KTTzmtkr5Np+K1FQdPtrzMbQTX//TWZrBYg6VuNeJ/b4bUZvBE+fp7fHBJy1+N1
	 4W+4jJWetOwl91p3N5Y+NqvtLkgTrSr/lQv7raeb6Ri/SFnENPaj+doH4ANBydM2ZjMSm
	 CQc5qIb8uYKo0h7M+QKBgKqEwUuFQhVE/yfqavI+pOTlIlzy+tDYErj0+qnhHzyaPhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
	b=cvIhGDYEsxdHoTkFDQIAtyCAgNDDytrKvzUy7PVLZFFTnrRnFfouRkaOCzLjsGp6gHPb
	 XpO1XLeLxDy9VEkHebdK8rS9nkA55n5Bij/CXT2oqXYqbi93gGAkk55pOdLFqYRTusxX2
	 TQGiZdi7755+HEYYRG/9g4P+y5b7eWFVwBOoq7yHvz6oWnkg5Mw+HLwbnAgbRqapVy8bE
	 CeCG7Z51OICO+BDaHaE7VnwylOgF2TK8R1zsRdkDu40lso9j57xct1UYFEBLG6wJrM4dK
	 M6D72lHMyIO8ql8VDuEySA+HAUN0XbQzcC+VyAQCPygdGU9Sa3irGgp5ejLWc6apAzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KB5Ngyq5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F13B606A31A
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 00:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F13B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KB5Ngyq5
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b6fc6923f7so21602497b3.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 16:17:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797121037; cv=none;
        d=google.com; s=arc-20260327;
        b=ShX1o9FqtfldbHaSMNp6SNwWFvRVpDK5pPYuYLrrkUVe2ekZFBAx5bnJesHB6N4cxA
         vRGIpDDcqMxZFGTDMKd/4V/bh48BhInwV3wo0PrXvSnDPN73m/lIC9FW8BKWy/vuc+q3
         iClALjz6hheUv3Y/Z6QN1KRkh8iKJ3jpFeWIY3t+RSroF5/YlahYpov1OT3DXa+FIIR2
         YEkIdBiDY9UsQ+9Jjnr+T3QJifUpNn8751BEgJtg2W18VFz8fzYoaC4uMKQYVeHW1/ou
         aYW4ZkGqPdyfAW3k163BrhRGlM4I8zmMPdiQNE3U3K3YlYIvzIAOZZ7e4BJN9qP75lrG
         l5/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
        fh=dkx16dAxI+/v/4os7/FfjkHc5RMYeZFGHD2k/oMwlq4=;
        b=heO5i126ZaNmVX/L87mx5bSU5mf4/BMsIdIlhdcKnrvNObjweFKdRdjne1mImPq44x
         HV9TbadYLqWhOOAC9LWTKXvXhsKQjtj/iUpIAW8Ip7YAHLxfG4tftQ+Z1m0HSD9dRgnt
         SR3jgAGkYPGtbshWUwbr8Sx4NK3x1BQIhr5fOp7+o3zL5YZKyDdxaFckbgRmqq12e+C5
         hU6Q/IbGfmz1pawJ4NYAqMLBbQQhWB7ZYsPpUebTu3zVLFPcRya40Itz/r9jVvcJfi7M
         PdkdamAD8eyoTf/RajM3V/I54mGuBJR1dNlC5g0r8tEGb9MzGvJDeVeqAwVasVjpLKNL
         3xbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121037; x=1797725837; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
        b=KB5Ngyq5nkXBIJuT2ZFIDcToT/2GQRDqbuSzNibyITqH3Qt3HZ6HHdXJpUQXizIUMX
         XUn8KER9ag9Ych5S64SJ7Qiq71KngH9WCMBBsjJaU+g5ucoq5bPTCcx4kC6aNp3pEPHX
         6o32fERT9J0FT8FS4tJPret0vfzxjTpCOQB1mslXFLGjk54zEGDCqIZivIf+GH1yhXUn
         w02jP4KV0fQ8WnWS6PoXfwKRWDt2R+Y9IbMXM3zQTT1n6A/Qs8jTVKJ3UOW5/YyW7iZC
         dAdCg2ZhyMbNeypHSGsnwIV/TYHmn7zjmB6pNUlkTT9D5ybTkMN42O4Sw5To1QSBV+tG
         94pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121037; x=1797725837;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
        b=m5FXzJ/b6tvEgpR8Vrf6N2lUbUqYwwSy2vVtEYZU8he1VDUH0a+DOykZ8QFnr8lUDv
         9CXCGM56U4ebJ4Rek8LnV+g3KbSl+1rki4Hy/V8oQKsDWqOnbzFyoldGTzITm1fEd9k4
         OtbSCe7RdhJsiWRaPgYqTKc3/ezS5WYGeqMbKEkVm1Zm8nveqPF+f9TZ2AGZjKSDzjmm
         mnc85jUVvuFA5XpzZN28rXqX+yB+bRE/wKPQjCQ9s7YW/wa9iRIeERjMZvSbPTYErWuc
         c+k+wyTjUc2W0Fc3bsfDTjLisQwchSGhZ5sQA8rfmK8uzFCakSpDJmaIufMg14Mtofza
         o2Pw==
X-Forwarded-Encrypted: i=1; AL+hErHowiaN1LNlVN3dvoJirNkQWTDxliOgxkiTjv5vT70NKPnyco3QtrXxgbCALzVylDLLP1wit+PPWmGr@vger.kernel.org
X-Gm-Message-State: AB4q+uGRHSEq3Xx/RcXZTUcGNcng5w8zNzfctyKhrV0pJ8oH2maSp2FK
	ew/5/LaGs3FrKXaOeX4iT4nqqZKM78JMvvtC6lOnYCIsBU4GQl7rzsGLlDpxlpV1+mMMgcAru5M
	wbKKcA6d4T6quEjJHb5CQyh93mWi6LlY=
X-Gm-Gg: AZFdTZc+ojSXyjVvE6lda87MBmCNEar5qYTyfJZAbBYu1Bjcve7jvuW3RyJqu7xBhF+
	NfVGQ5TZwrH0tsqMyL5HskA1jZNs99jw7dRSgoUre1usrP+qC8f4BDYugbG2CtMc3nr8209N45n
	ohFdkZaBH2LsF74VmZCQgxxpDULFaKZk0cI6/EoW013UHDgG3kK+qM838brA92j7goxmb40UdMJ
	JQIMhH/B5r2RZe+uGXL3FCUTHvfrU3iQN2Qnp0LzMfRrVC4jheEwk9shkVxGNT0WfGKK5B3AQc1
	SctG+XgUXOPiFxUnkccL/2c4LGUH0aTBfrXBfj8+wlMMXwsrz9JDqpx50QN4ET+DvkwkzHtO0q/
	hIfrUpNWhGUSwfKi2ehm0Hcg4LXaP+wByapwN0/EUYQeGfhQnQFuAQim5W0RL/0B7XLNNqo0RNf
	/+BmpxFUiGkT/MHkNpRAhXTTOl/pA2gT85tw+qVPaReGHQXuWYbWH6AyspC46AF4YDOBwo0G90x
	8le2XN+CJAvfZYPa9GufQAHVpIcGKUJHJWZWumT/3vRmmBx2oTsZ/lTxQQ2nMo=
X-Received: by 2002:a05:690c:7001:b0:8b7:1e3d:ae7e with SMTP id
 00721157ae682-8b77277c948mr11121877b3.67.1797121037301; Sat, 12 Dec 2026
 16:17:17 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 16:17:16 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:16:33 -0500
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 19:16:32 -0500
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-266086@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-2-9c7c415f278f@gmail.com> <sashiko-outbox-266086@kernel.org>
Date: Sat, 12 Dec 2026 16:17:16 -0800
X-Gm-Features: Aa3M54rQ7JzNTme3gV1jmxW7INwfoYVajfP1rtV7D_lKf3YYraHNoh0EzI9bS4A
Message-ID: <CAKb52UT72svuAKvpVZYeGXcpm6o+3DxA+xsirOAcGBy47jauWg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 2/5] net: ethernet: mtk_eth_soc: let
 unregister_netdev() stop MACs on removal
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can sequential unregister_netdev() calls in mtk_unreg_dev() deadlock removal
> on multi-MAC SoCs when more than one MAC is up?

The ordering is wrong. The first ndo_uninit can mask the shared
interrupts while a second MAC still holds the DMA reference. In v5
I queue all registered MACs under RTNL and unregister them together,
including on partial probe failure. The last close can then release
the rings before any ndo_uninit runs.

> Does calling mtk_wed_exit() after mtk_free_dev(eth) introduce a use-after-free
> regression on eth->netdev[]?

Yes. I moved WED teardown ahead of freeing the MACs. An attach can
also drop its RCU read lock before looking up the hardware, so I
serialize the lookup and removal with hw_lock in a separate patch.
WED is published only after the MACs have registered. This addresses
the lookup race. The lifetime of already attached WLAN clients is
a separate issue.

I tested unbind and rebind with the conduit up and down on MT7620A.
It has one MAC and no WED, so I could not reproduce the multi-MAC
hang or the WED race on hardware.

Thanks,
Gleb
