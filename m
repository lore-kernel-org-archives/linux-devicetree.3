Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028945;
	b=IzrKpLD/mirAtMACVy7SAwOASy2sKpoGgM6hEFTc9hmq9njbZvy+APCiHYxq/1ZyMIah
	 HnRKv6n3kIySxBk3pHoqPTMLwnnNvLaVUFyexFsCokBJUM5GfAXyxH/7uP3JagNR/BQMk
	 js9i/RgVVfWutwlO+aM5ICJcXsexyIKLJBgzVOwGqigYNy2bwHEYTWM2u3YGdNuUY40ec
	 My97St0P3r19a/2ZDFeFjGuD+SRCVLBIexBMoiJ0Yg16/0YsASrGC2tUTQt10ggNqBYwr
	 ARcBiQwAg7RBfXOWdzv0LIYUCSrptXjS/wQaglP76ZtWtAietyBMVUFtISLuuKw0eIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
	b=Jmi/+5NS/2oyUNFQKoWpCI/dVPjp3qlj6X2GqR0fe42N3ZAwv+wgfhJBHhI83R+Hquxd
	 QVmyZqa+LJBtC7x0uVr7SP2cWwMUWbv2EFVprreHLP3+8/VqmDDk+e85MOXann4CV6V9A
	 6x93SpMO5VqcsZt3OOmuE4GiIPU2bS5dnNnKtR+pIWO71AMPqfSusxDIBAO/c+xNfuMrM
	 Fhgw7CNTYneT+2VBPaFl7n76PXgLlRGzjA4yLNVF3hOsqw5EwTMpvxoI7tGAcb8r4WTFt
	 Vmh/zPxRXohTnOMhs7ZnrIQwr57eKWDVc5gB2Dc+UxkDL7UxTHkuQPCBSaqGkPwttFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6ApWp6G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802CB606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802CB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6ApWp6G
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1343332d50.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:42:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797028944; cv=none;
        d=google.com; s=arc-20260327;
        b=n8XjkwjDfUUTiGMWyOrkT1thzD0jkeZVz2lQl4OKAc6Busc24nJRjm3rsIa8ra1p3t
         TaAlbM9UT51Qjwa1gZ+9ty2eJP2AjacRowPr4q1zAusuXeqrF/TFmk88sCucPob5lkbn
         9jiy0IYLUVTEBHuBoCpscZ/TENLI++5PYExopmqrVBCfUcOOLVBxEx0jaC3XNYQaiH6o
         0ptp7g14odnaNEiT36WP8N69fctqyG8rusROBCDZPqZQz9J7van+ME60MWnhVFW02zx8
         ulwwfv5UiUkJJTdG96/7cqUS9dib7gADdgL2mBDpTBKOVZhhc5QhC1MkVHvD3yYzFkpG
         SqxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        fh=b+lbeTg5h9G/o3CTyRRd6Ak6PXdmySWiQBuFo1usA+g=;
        b=WNv0Kw2lZX4OpsmlQnH5MhhPUp4fEzyV0nTo7+M0WnmneO10JO+SNpwKSj2xMPi0td
         lbwg6OXcHnPFqnihgDTf37SI3HkTNK7FVtBuhTBxVMVSznvEoKBXPKQcXdmJBOEes1Wh
         bmuYQ16Atbvw2ad8dpdxx8qfMzQv4/2/a75V7WT1RELNbTWz/uXXFv1to1Lkzzrjc4Ne
         0FmeFGLau2vOZGDUIn3BC0Nv81wA2PPS6nuWUW0Ko9Sq5/g238IfxC9FRKi+7jDN7vGK
         aH+CG7j/tMv3+SCH2JKl+a/BQXT7NGxIZ9sKzctt7lcTMW90dAUB+yhr0Wn6+PmZmmfT
         vaPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028944; x=1797633744; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=E6ApWp6GLW8PNsmP+pq8qHIVUetyeF1NE5xJGkuMYUtri/PGo6G0kfJ5yssHA7KNoh
         5+Z2SZT0ETik/8yCqpA+g5Z5BVmlr/+FnZ4kOL3JcpzVsIYNwjhHlpOCUPsn6ndMB2FJ
         ZSlf3kkrJvOaE5BgfLok9ldlk4JY9J0FAqt+mI5T5SJk34rf05GBvymA2BZdO9ys9t1r
         9+sJ26e2i9XjT1P7frFag+o5WlykH+4XjJoLOcUUd8FrYpl1xcaSYEMyg/K9tYkB7f4F
         uCG0yOSJaR+tvtNFiKuDj1N6jDnvseFD9SYeIw2+tDHVPyq/DuHm6mK3u+MKv7gF2sWW
         SZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028944; x=1797633744;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=uexH+WRD+41KTIMO9W7qD++90k8Y2jsozi64ceGKgQCfSJuvRSH/7F3aJk4vnZ78AW
         NMQr6FBvvSWvWxf0qGeHpp4nrlr2oIt14EnyzD0HgcuvUww/Yf2pWpmiVrCy0zV4Xtjr
         eBted0vgk7ybjPcLBt9KvoUCK+ffc1BuPiGPZyN0coyDEX9iYZC9w+qUYoh5yuP+HMoG
         CRyquh9wW+iQj4GEtfvbXReAKHfK2XwSrHpIQvb8eaZ54FXpP/fOr5ki6LOoxGSp4NxU
         nm5I1X5FcQwOvrbtC2VilxDIvoihAKAb8kSAzfPY4/TCY918XPXYVfnLi46UqUSuO9IH
         VQbA==
X-Forwarded-Encrypted: i=1; AL+hErHPv5svATgWuntkM68dPFfqXNgy+lGdk/2MrWATpn85eDEl4NBX3G0y0heZMPU8UXmVghhNn7YPqVEw@vger.kernel.org
X-Gm-Message-State: AB4q+uH6eMY5uTLeG9j/j+pgLerGeEX5w9AvyLMqaznFsQ2XfkLp2wno
	fWG6sEqztNO8G2GYaG0m5OaMQ1vSoR2aFI0AdxWMq30Yrz3hmmwSGvvKVTpHr7FYKHXehqvLEYe
	U7oYpeKqrdwj+4yJ36yiWwZSnFevKSr4=
X-Gm-Gg: AZFdTZeOlQkLNAh8Gy64BkgHFQouQvSbx8/QjYtYGcg8IJjbh3y+jgQCsDqte7Fa2WA
	GJmoJ51mV+uo3y7F3gE0mom1O4AeeEG/DQkgJoDlYInN5tHKn2SjYZ01qwVwditQDOxbcMX8bti
	U/S/m8hFJJmCL4zgFGxHCwmSjG6SPUNA2feCGLgGFbh/yCpu7IwHWd4nf5q64Zcdy9e7upiWh2U
	VTfEdH4chShBjm75Al59cFmZxJb3vxeg8eVcq/xrSsQM+3p9OuiVc+WJ4LDHMFjkVVMxWYGVcy/
	PSvJb2L8dsRw/9IARYVIVka81Lv/I/UzLHnLpZKGgSIAOTSS+bRsTQx+iG0VAfHwfXD5VpRrhsb
	pf/6TbGLD6zMTcJcDD5ygiw6/RPFAFSlV/fM2s0LbEHLYzmNN7pIHLdA7WyopBTjZ40GJAoHQ8L
	3ChwfgYa5PZpi67O0SXj2sT5Ctb8m8PDkbWUjeb2iiMbTSQ16toitwzMuj27nYMF/U98I2yanj/
	8fcDOggsD8dC7ZatZLe1juqWjvgTyEvcoUlt9LJnw==
X-Received: by 2002:a05:690e:4388:b0:677:cb43:4b3a with SMTP id
 956f58d0204a3-680501e6c22mr1195586d50.156.1797028944517; Fri, 11 Dec 2026
 14:42:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 16:42:23 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 14:42:17 -0800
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
 Fri, 11 Dec 2026 14:42:01 -0800
In-Reply-To: <179702839082.3307.10475762083942759217@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <179702839082.3307.10475762083942759217@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 11 Dec 2026 16:42:23 -0600
X-Gm-Features: Aa3M54pWaaJ6EFO8YKqyieEcsl763WxegkM0Y916SH77rD7mUcT941C91aXYfik
Message-ID: <CAKb52UT4dMsD2Vr9UiU0N1LN6j6OdWOkhLfJ0a939xL4foP8Eg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 0/5] net: ethernet: mtk_eth_soc: add
 support for the MT7620A/N frame engine
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	Sean Wang <sean.wang@mediatek.com>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
	Alex Guo <alexguo1023@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime).

I found both issues by code inspection. I tested the fixes on a ZBT
WE826-T2 (MT7620A) with the board and DSA patches applied. I don't have
a pre-fix runtime trace for either issue.

For 1/5, mtk_poll_rx() used the descriptor's L4-valid bit to set
CHECKSUM_UNNECESSARY even with NETIF_F_RXCSUM cleared. With the patch
applied, I toggled RX checksumming on the conduit using ethtool. In
each mode the UDP socket received all three valid IPv4 datagrams and
none of the three with a bad checksum. That checks delivery. I didn't
trace skb->ip_summed before GRO or observe bad data reaching the socket.

For 2/5, mtk_remove() called mtk_stop() even for a down MAC. For an
up MAC, unregister_netdev() could then call it a second time through
ndo_stop. Each call decrements the shared DMA reference count. With
the switch driver unbound, I unbound and rebound the patched Ethernet
driver with the conduit up, then again with it down. There were no
refcount or phylink warnings. After rebinding the switch, all ten
pings through the WAN port succeeded.

I'll make the distinction explicit in the next revision.

Thanks,
Gleb
