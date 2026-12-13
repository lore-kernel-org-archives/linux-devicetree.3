Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121035;
	b=UUbGwgvVm8VNpGzpfZ7N6xnsiPq/Ca9Q69Bqm2NCx/C+RrHwjzzNjRJ2NjyF9+Y4KU+s
	 cyKwzGCS8WiI5oedGThqHEJr7qn7jZxnDpav+mh+yuToTb45qDvNigL9ewmLbe8Ba47ms
	 G4WQxpAMAO+28s0EbD4rpJ+m18up9ldP8vHPHBfD+r3QmMKSXvPNcfNJzvoq24WwyKO9p
	 GTx03EeqkcBFAZtBeSV8Oi2J/UQYFEX2kCF9aQ5lU8/EBwLCTx3pfJDufq/+f2muxwzOr
	 obevouNp3197y15EMHytZ1tFTU/sGpL4ikFqDuhCoyoIjqAysntNz1+3AU8acdlYhdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
	b=NuMWckhVJKw0xrx8PFLvhQ8Ob1h4+l6/l0vE6You76rq0aJkDHzyEOqJpjGv4GxC3ZHH
	 j2SiIMzce6fNPtBtwqFqu1wjdIGHzjlRLy0XfNwMxXllJfYYWKR07Fp8tMe7eJU3Y9JrR
	 Vvax9dqxH2108fN8O60MH4bphPOvM1Dv1Be4rDbdhKwxH9PR6w0DiqwC828j9T2BxGUHX
	 wtOxswlVMe9wkCjWyAxWL+fiE1LGToegBQQErEag+LfaRR1aTxfN3GO+x4jAkQnFGvjIg
	 JJXf8J1EvvgTXdzC2k4uDaQ4yljEdKOaaKEIu9BS4lMbZ1HXIBG/bm2y0pM1hw0FFAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZRJpH80;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE6E606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 00:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZRJpH80
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4e2ec4b42so11488747b3.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 16:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797121034; cv=none;
        d=google.com; s=arc-20260327;
        b=hkmoxIFEKilYRCC+Z509YLoayLM3sok5aI9m3pXxhUDJuvcJj1VUAnF7M86oi9Qire
         m90WEgQrJ2j1IZEXsdA6wwjr+QsRTPfO+I/CBIWlMPIoIa0ZbdDDAhh71GFBHagcfl6k
         af+vHBck+eLBTBMbi8j5JBdZtSxTCtlTdmoXfyjPXtdsJqTHPUA+WU/DYnJQNRxNOhQW
         ICvhbA6n9uZVmldBTHIWGGwXy2ZVztsdxc9yKoDKcpqHRb8x7PyzdyapjTN38MaM5fbL
         sRgZ6JTyoCu2ee/7gcMFliCfcpE+Q9DRjn5QziC/8RoF1Zutv4jY6LsoXZwhU9T9S97R
         UZ3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
        fh=GbWwClgZurmkxHap+F1KGMLJZsfUVkI9p28evHKSvqk=;
        b=HIhy300WlkSNJA59VGbX5EMs4JYkKOkCOv9ZFD+ZThhKtQrbphZLCSbfo14fUMqtcX
         98NXFJLGeRTYhg6T7mbGggIQxYArjH4ikXQJJwh1Hxdxw6n6Emw+fZZyutPcswFQa2bG
         gA5/BcHAzD5GXSBbUXrOdudiZTUXYZesK7yY/dql70rrHEFJiqbHbCW+cCS5LIxGnA4/
         3ZmLzwzRz5vCBrp8P93E5wKJjCulWIbjs4qSlBq6nYBhVZrgPSnPkK7pzQOUibgQ/cY2
         kDnTkoMg/MQdtOxxAvwZLAl9GlMvK3LhmClPCaJ6JLjoTwZdbiqdm9KNxdJUvvaulNCv
         +2Kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121034; x=1797725834; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
        b=fZRJpH80TZMMQ/V7iFIlLpzIQpbL71if2M+dRDG+FgiQR6kukwu0NP2mGBL7V3fbRx
         ZDAQNdRW+9gAmsYDTu95IiJujlFYlhpbnrDxe4zCKcqPSHGfT3OIBaEqPvmsGu5QO9Pv
         T+Xf5dvB58Ghy97JFmSNZfe9XaOCSyafowhs7Bf69Edtb9Y0ofH7jAWJyXsvZNMeu5mf
         IRpLkN5Aq3aqLpp09/GLjgr1LCRo/FmjrkFrxfdHDFiOSqQSOIvmaKScZUbXOGy9l94T
         fgzDtnUcXbYoWqbNYS/H1w+yinNohlUYDZqhG0dduDutzS6MwK7SCPLkG6scnWaKKk9I
         +9xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121034; x=1797725834;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
        b=HXf1hGfUs+XZYBQ44gGQyt20NNgFYVpUoP3cGmQyneHGQ3AB7kLBkNeYuM7145vOdM
         7aAdTaglO1qhxDDxX6DVzNMjjCeUW7NAUlQclNFnzDwuvdeP++XcnIBTUi4GCpAaR+pv
         6r9qbu1CNFevDxs113UFGhrZX3X/YME93cfXVTRzHmc+zn4JkbTsqDtYxnySNZxWfO9b
         oMx7nlLNmx3HSHVQmIiRoIFPa9wlbR0Ndxs5CJCXF7RyEOM9Ym5QHIzRoVr8uCWwlHyp
         A8s7bqQ3YvC/AkLRWNGbKp+eM+vvGfTQg2vr5G7HK3BiZdkYj4lzLZZ+vDDkyU36BXtQ
         cSsw==
X-Forwarded-Encrypted: i=1; AL+hErFwtcWtW6/qg6FAaOqmQx+dm2xMBzaf8pc+WObogi4dFKXBIm+xCVQ5N4GRTD1NvzkH47+GRIrQ75rX@vger.kernel.org
X-Gm-Message-State: AB4q+uFOONSSo6uFj4uxFn0NNvq0AORzRnv2keNF2qcCRlHDcI5yKwba
	HUbl4K180WnkuPx52n/rcb4jqmre1HNBAKGOv7aUdrthfHWn9QpkCFI2T73zNLD9qP0oNy05CGX
	lRNwhFZuN3JlTMkCv0fIi2CW3+YEoOT9PHA==
X-Gm-Gg: AZFdTZee4Mmfy15lZCa+A7zS1KNmlKSrEi5SGMzHryyyXKdNVezRdDBBiXXWhkks4/7
	rMojTmjoRZTeWvj5KpOYI/pzKm3L7NYgP4KbT3ypLjuYPzp8CYD2Vhbd7wgk0n8nxnMp3OrUjee
	xcZWNHUp9n+Hi+wknN/73XYAlitfnCLpPtqL+wY4EHLGAvxdKSlVhJiSjp0YwhEUS1iamA3GuUq
	zHfqiLFUKDh2srWFJIHrPSDtCgoZzSoQMdSWVbk1lRLl7cIYA8tsxoWcDcN2WKY7sxjdst4dFYd
	+RBivGvAfRDfCk5pm/Bf4bA+hzGvJwbToqf39XO7cBcr4VvNRYdLmBBc4Y+L8/j+jILcqkEmVAR
	WGLgRuRCPY81yzI5Mwq9Ad7eu3rBr7kHQOv2SR/9XYUYU6JOq9jWhvN7QA/Z83nRDYZ9tx5fQUq
	ZgeISF5nrZx6BW2R5lM43dVZO5zLKDO9s7QWGmof+Bphz04d6vEAmw4wQeBzP52Fa4fHerXM9fc
	ukiODCRvaC6WxHaZzJjiyGhjaMY/hLUdZaJ4cqLEw==
X-Received: by 2002:a05:690c:660a:b0:8b5:6873:52c2 with SMTP id
 00721157ae682-8b77719b607mr8074557b3.0.1797121034176; Sat, 12 Dec 2026
 16:17:14 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 16:17:12 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:16:27 -0500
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
 Sat, 12 Dec 2026 19:16:09 -0500
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-266085@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-1-9c7c415f278f@gmail.com> <sashiko-outbox-266085@kernel.org>
Date: Sat, 12 Dec 2026 16:17:12 -0800
X-Gm-Features: Aa3M54o6kNcL8xNUdq3jqwNe70V2-HyXZY4LYgPrMZWSmfrW0t74jd5Ng8n_K6I
Message-ID: <CAKb52USXPWMAUmuCUtX9d9vF-42JHQeEB5mn=z_vNMb=t8eH+A@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 1/5] net: ethernet: mtk_eth_soc: honour
 the RX checksum feature flag
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can disabling NETIF_F_RXCSUM now cause HW-LRO-coalesced TCP frames to be
> dropped when HW LRO flows are active?

I could confirm the feature mismatch in v4. The driver can keep LRO
enabled while clearing RXCSUM. The core dependency for GRO_HW does
not cover LRO.

In v5 I keep both features enabled while a rule is programmed. Without
rules, disabling RX checksumming also disables LRO. Insertion checks
the active LRO bit, and deletion still checks the capability.

I exercised the feature and rule callbacks in isolation. On MT7620A
the UDP socket received all valid test packets and none with a bad
checksum in either mode. In a separate diagnostic build, I sampled
eight descriptors with the L4-valid bit set per mode before GRO.
All eight frames had CHECKSUM_UNNECESSARY with RX checksumming on,
and none had it with RX checksumming off. This SoC has no HW LRO,
so I cannot confirm the TCP loss scenario on hardware.

Thanks,
Gleb
