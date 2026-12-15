Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329690;
	b=y2EOBLOob2sptVY2g16fSoW1MeCsZvWHEkWuW4WA6mZh4aAimVMvbfvBQkmDbnb1ygMv
	 sMlYCwmMmyPBp7tLq4I4ZPD5y8kwGcvRDNUh/eq9sNCpALpFisujqKaefZcDTPOiTQS3t
	 0yGE5/JYib0c6PU58W8OFUkYRfH0feTG/rZh9RM2Xw1idT02tlWWVkXDKAk1wbbarLU9H
	 gEFZ3ybGt5VcTcqTd+LiBp1dJfahxVVoeDrxx7pjfDg0wB0hLAM4YAiK354SI8OcLds45
	 2Pji7gJ4zBiNbI/CUhOhZzL9yKPQKSRsxQUPoeOV56rD6U4ghYS4hEg9/p/Ij6byIIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
	b=ZBCe4i4N6Q8y7y8kz2Sk2fHAS5s20UJ0+pjRpy3cLstYfebj4pFbcInNHP3brFB+y5v4
	 TS8h9C7G+Ve7RpakmdgardXDJhh7LEOkS611ax5mu0A4xqY8MBUvYzSCwvjq7ypVI+Ivq
	 yRI8eqa5ekU/w4U04F72NRmK25BTLzBVB6zpvbF2su5RFWjU5vigjNhUUUVlifwJLBpk+
	 5lzY1L1Cuf9wO6ThYZfOrAjXFucyZQpqdOf7zqeMu6p3iHOOGaaeBwQ/3u3f11EKynwdA
	 f7hkcaM9oqU0+Hb89rwI5HIDQeMlE0SonppJ1C0MKPJZTxOxoIJXVs5avmbLYxQxcPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sonCD0tr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8600F606A33A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8600F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sonCD0tr
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4c685c751so4996957b3.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:14:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329689; cv=none;
        d=google.com; s=arc-20260327;
        b=NF35Gu3gNtEK+gr04UfQNfOKFHViXpVay+uP445+DFqeJJzJWUcp2dvwrw1tAEJ+na
         ztaA42dj+HmpzW0yuiEdIdPGMFb/ciBMrYJBeLFRVUg+FCFjSy3lFvQtVUZwuXQ+/G2A
         ICnaRmjgMRnOxMqLNsEgV70RlOdBMhMaTKE3IXr4Hb8cw3m6GlLBygfbQHiUycgcycRd
         N/2/tQEDogMmhsFBFka4hefT6p9onLsBAEHvStSMiJfwwUIezpdsbIcPDO9qp8F5fPHr
         5I10Zei+HQPK8ClauVmPIP7N5JWNX80D/iLjUJnxmc44eWU9P1Qnrs218PPCEx9hTQSS
         Lt8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
        fh=HpseSGZn6FvhNjRG5gXxqtIE6Sl1S7wHSeC5m+U82oM=;
        b=b2IZgUXTIiq7BGPvQS2P/UgMjujXMkudxuzH4l37ilCYZJlHX0OtN+AHC7yUNSVgTK
         9RDgec4xpmC1y1fco0MEah7O6Ymuee4uh6KFjhvitt4HnkVtJfgm2cH6ymqyEP1gI7/y
         GQOK7+CnSLiDfVqbLpUVZDE1muWSLens7KYf0YX59kTPWWp8gXtBcCFGcdbp+pf5DQv4
         Em5wTnfzkQqxgg1o1gOsw9jfW9qtJj+Ugn2dpN7veddKp46LerFuciLYL2YK2BipKMA2
         mbM8KvGVUFvt4byedLyE8Y6gUeZsmW49pWEXHz5WBYmFNvRkRZsPRMXs8omcIh1KP+2P
         Bqag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329689; x=1797934489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
        b=sonCD0trDtlg2xZe0C9u88izI4RbpTxEjb3ITkaAgv0JsjtldeXe7t1woNWAHGm8Es
         4lniX6nEycsBOvqKdjStvzJuv6LI/6l8f91X9PDZsQfx2aTT9DQf/oID3g9h/K++l1ba
         JgkWXkXVB3w4Ey5ZV+9xr/8K+rPYLippZJE7In9jW0JdRTHcJLv8pgo3N5DJYwuo3nbo
         T2nDBRxhdhA/PJ7kwrEASh1w7QzSPYCA0OHmjWbhCGseyQFERt26YOevztDX8SyA7Kdp
         8NZ1hMccPQ4z4fJCxa/i73WWuo+Qvrh4CHRiV/dfdkk62NwPjMys7lJBcMAriq3r6Q1/
         0nbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329689; x=1797934489;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
        b=PYorrldcVybx2pInVG+kv4qx98Q4mxTE6T9n//KcZbA0ZSUxyilSjGS1NKp1RWi+yp
         d1F0+WU497lmXxzN6doAG/E7Ed+zQoNaV73mjNpZsq9J8igB8G1zVZKCcvxZoFNTWL5r
         0THuAjSh2IXHcawsbcoCsdwe+1YpyLFxVzfrlLv8WsPZThIeTizld3HhAV+M4gE5Jzjg
         fzfVsycaIdlG7rp1iMJQSiJYXJ1MmPuNfpyHJU+xk2pd6fFJCpFu+OXPKWAfI1H/2QSO
         1waSj2SDKgew7afl8UCIQVp/IwCHCx8LGFTvbkHLLSgfFhr3FirllUzqFNS9X+SBdpRn
         /2oQ==
X-Forwarded-Encrypted: i=1; AL+hErHNBkztBihjWPNJZplMsq50U1uv18C8eHKhbeOA8ZMkQWBKXLnmavsSKnEak3pkBvob9oBYVXwFWIjs@vger.kernel.org
X-Gm-Message-State: AB4q+uFAMwa4SUvh+f0ELxfHqqAaEBKD1gos3YEvJ2itI3A5+OaXsWoe
	QUwwEiJCBxLhGupEjniOcd/+2xl+UwK/w5sxARaCOrP8kVLWGvBIdGTIXH/0JfwqojKwy+BycLI
	RmlfvzMJsL4uCJiQfBHE/UFKMIvdcc24=
X-Gm-Gg: AZFdTZf31kcRqlu4tsdOP8mxzxP2pHm2E/PzDMQPxJEsEPxRuXOdUOpTjqc1ypAiBZ1
	JglH6ISki5aCSCf4gvJmpjB+V/2e/op13cjqHVm4oqaTYzkLjb6SgiueeyzWe11E8/ebTKBhs/M
	Ico/2EUYo4vn/wCSr/KBuVp8C5RONh2sgfLSGS0+r3qIn6nUbc2BT5F8BOO1dLEAIwFv2rFPM7j
	Icxj+jPACZXP0M+F2vCXtKTt9V+VXoT0gdTK/pGQIBSOu7Uh1X+nlwdUbBoRCQmq6LBu5YKXrgS
	N+i3urvbPN/IuhfeOR95G9T+fDEYEGX7Okjx9873/tLBZWiQtM7ROUgSUBYB1lso8LC0B7seRq/
	hiPoWOLo210X/U8sVgtFX2A3sD8hDU0azn4/59Lb8EDrUduWpn0Et1VV6quqR91Clcol9OGUgk+
	Lq91bPAoQTWho/z2pQhx7HHmvTyKXbfi+j4iKG79vPaiYD6qgkNLfmX547U6sVLj2VFxMbgSVyS
	1c/YsJQcPuRuoG05xiqLshftXFWVEjd3vJrKSWt+Q==
X-Received: by 2002:a05:690c:e3e4:b0:8b7:aff9:7e4b with SMTP id
 00721157ae682-8b7aff98425mr1430717b3.78.1797329689704; Tue, 15 Dec 2026
 02:14:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:49 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:21 -0600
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
 Tue, 15 Dec 2026 02:14:20 -0800
In-Reply-To: <sashiko-outbox-269637@kernel.org>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-8-04f79bebed10@gmail.com> <sashiko-outbox-269637@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:49 -0800
X-Gm-Features: Aa3M54qclsx08o46BoS1PSRVDsS13YR2-EbRS2IA2f7XibLCZVEJ-QYbMlVBw60
Message-ID: <CAKb52USkXjdjzV2_kqOhNj4=1ogUt1nm1U76B3aSxYSxEYxBVg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Does mt7620_setup() leave priv->ports[port].isolated and
> priv->ports[port].pvid stale across a DSA tree teardown and reprobe?

Thanks. I reset the cached isolation and PVID state during setup.
A full reprobe allocates fresh private data. I also reproduced stale
isolation across bridge leave and join without a reprobe. I split out
a fix to refresh isolation on join and clear it on leave.

> Can taking priv->reg_mutex in mt7620_mib_update() at 50 Hz stall MIB reads
> past the 44 ms CPU-port wraparound window?

The MT7620 counters now use a soft hrtimer and the statistics lock
for MMIO reads, independently of reg_mutex. Polling follows user
links, with a final sample on the last link down. In three successive
3 s windows I saw 0, 150 and 0 callbacks with no link, one link and
no link respectively.

On a WE826-T2 I measured a maximum callback interval of 31.199 ms
during 42 successive FDB dumps of 628 entries each. The CPU port and
frame engine agreed on 240000 frames. The board has two connected
100 Mb/s ports. Longer delays remain possible at higher load.

> Can freeing a VLAN slot without clearing MT7620_VTIM(slot) leave duplicate
> VID entries in hardware?

I now invalidate unused VTIM slots with VID 4095 and publish the VID
after writing the VLAN entry. I checked re-adding VID 200, exhausting
the 15 usable slots and reusing a freed slot for VID 4094.

> Should NET_DSA_MT7530_MMIO also imply MT7620_EPHY alongside
> MEDIATEK_GE_SOC_PHY?

The MMIO switch now implies MEDIATEK_FE_SOC_PHY, the symbol used by
the standalone PHY patch.

Thanks,
Gleb
