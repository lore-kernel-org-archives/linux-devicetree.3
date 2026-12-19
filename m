Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677045;
	b=Cu4yAux6Gqv7XgWjyLhg0JVvra4m60iWEFw9ojFC1Gw7NJFKbn2oJmnOkL/dYtXPVLZl
	 QpQg8tTL6Jv2pVpkoh+1wR7dwuHGXV7F71gC5+BaOMRlzNcbzNOrWrz5UDFomFJR2TSJv
	 EL6EjW/BhC034C1abcaEbf3iwSUtxbVazRee15dATH1xEcTUSL4nET6SzNmt/yfFPlUhv
	 zXuKnd0dWEeExSsZG9tiQt43C1K6YyT9wadeInAlapxjbpGA0C5AvO4GSdAmbthsBehUJ
	 22Q88zyw93qe9ppxV3mTPN4batefHVOtJoT1NvuRVR4RDYwHytIJ0ooau/UoQTcg8ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
	b=25zvEkVBanBP/UgM92K7Tg/lodNLNVmtqplv0vtQwwqPxw63EYcRSeD2HWZEFibSztdM
	 lfiACvtkrkz5zla2cOSOMsApMwF7fmZtvTxWNeQ2oV4+89T1tqVEX84OEu+wKo+nkm5DJ
	 NXPMQ7K9p4N3SaCBiNMSajxZn8FL8hXoB05FODzAcMfrB2PrkcIqTmkygjfE6xnUlMAhW
	 2s0EuPr6f2Cgb27F8WwuC7RxasVDCDPTwRA9tN3F6FHB64BRKS1DS7IkjIgzqcjpHjEE8
	 cUWJV8jNnxDyJmMOFBi4B5F5M8PGDNimutWtCwGQW89HdnWT2XG5Z64wUBDa6Re4qsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2i0Lm+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F49E606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 10:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F49E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2i0Lm+x
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6cf02373c73so20080a12.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 02:44:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677044; cv=none;
        d=google.com; s=arc-20260327;
        b=UWz84ES6WkNbHbdMgqyw9MEAHJMxFG/ORbwbnkwsDzAhc8qYy6NBKHHTpNPBXy30oz
         d3JjYxLbYBpbbi18RpsXh07irVycheLmscAlU5zaQT95YkAmseSn847Iu5i1wQQ8W88q
         inN/fv2MuW+RaXwL6Lz21K3o0DnOIJgK6uZxOZyYZJfd7g9M4Z5dOZwMbcnTWy9tmm3F
         UOL94Lviv+lKQ/jH6fjfhu1PPhXGSYpsLs/AHJPi+xpQzEEwq4BVHMX4hvMcne8WaQUt
         Z0H37wMxmTNZ25gurdWEO0PRCQt+8W3JI2NJBHmKqjGWUpxkwYPsDr0/8jp7z9/78o+3
         0Rhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
        fh=yg9yUgJwNMqIREwU2uiGogOQgrw9e0RaTcjz625Ot9o=;
        b=naaks9tEAJu6+vUJM7ibW/9anfx/3E2eaXILOrze32N317QBFj/1OowY1m93r26DAA
         pMcgGpI+e00Njxhj9ZGhST9U0B/K46YtMoGmlr0D+Ep1EWtqu7KD+d58MDgBeyPVBF5Z
         tOWTDM66nrEmcP05RHRD+WU/ym9A5UrdnHQapgNrIvngcBtl8PCIRn1JJ/Qh0eZlUNx0
         K40TIfzYt5Kw/VZDYxAZ0LzW7FUPJbvf7xzpBgDSiwKPGy6lxEF8zyQdiLhZlcYoS6v5
         evE8fewwgistSEKLOB9XGIu45ME1QPovHZfYnayjQ9F/HOFwB22l21BGdtLRgaQNRq9D
         wodQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677044; x=1798281844; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
        b=m2i0Lm+x5VGqp4BLhwMMOYiVr7VbeUgFpMIx2t9qII7qCoM1RKLVdkVoATfdJs2M5s
         SEasKy6h2SvU6TSxhaPnX47cAtl4p6VDvWtXf4vcAgN6afcWyZFZQYF6+qEZ76YjF0Wg
         AFFccc7J0PdSW6q4AscMJIJp3k37nqk/Pjl4/9Sm2dzZFSqMeVJyHQzuSt1NspoN0Kfq
         xNv0km5bvv06oxMDKro1jHxu1JS0feuYTl2m7ip2X+7Cpcm6mE2uBRobyaBNwU8an7Ob
         kV4Dvn1t5z5uIRRoR4xrjXfXd2M5zCw0BpxNGCTs2KhTgWHxXm1MW2WzoiaAyJnjOY0L
         7EAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677044; x=1798281844;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vvVN8Sbe+N1UlMFETq6ivlGzDaC0ySXPWGs9RU/RUIU=;
        b=lWsq13Z4kqby2gaOALcDuWBe9G98uH5F5IsjCc3WN0WvFvW6lxPOXQJD74w4kHgFnP
         FuCR2Z/voTkmr+zUlx2fcJ4aC0KJUQlOEb4zBY8Yu+BWiKhRsS+UIXWwJwwCgyp/dSjG
         lfbWFqlP6Z4B1iP3LSAJkVnIDFv6utkeAJYyoDO/0ptsDOK63OsXqQvy/5Ubgxi29T6d
         QBGeBBFIHDxfXzSUDTCDoKZW5j4xbqlHG6I5eCY9TxDdr5EWuU8BpLDv2nH4KNhkV20w
         NQgy+jhiPrrK5N46ofzg3ls9QmYDAQgfUYz/b3RNi7hl3VPWfcxQyRHQnpe6pCbb4iSR
         JWtg==
X-Forwarded-Encrypted: i=1; AL+hErEbYdkt02Gfam/iRWnGzqyMoJo9ZSChsHHifeBYuZaYBoO1hBzJRUNgfygbJNMXgtOLFRskrlQrNrU5@vger.kernel.org
X-Gm-Message-State: AB4q+uF9P+Kh9gZ3X8f59kg3G3oZ3eY9VWd5pk78gsNQUvgai4LMgTav
	Yw3fwYXqqd6t88N9RA14iU31TFSD0YhJFsezoC3YjA9HGt58h42rcdI8w96xO35d6IcrKMqyA43
	eobmfdPjSkN2FbTulIy7w7D0CLqq3U08=
X-Gm-Gg: AZFdTZeOz6BKmGyn/Y5Az9U9BlYXTOK4hrk1KBS/XV+KBMfcp5h63HZUPezkd3yyld5
	dbaqrefPhVWA0Wc9/uuMgpJs4JmR09hD4kotix0dbp/D7BIjJJfSHGoaoOg4gJgeIPqixX+xkTK
	iu10QkYK2Y5NYcFHyhv1Ws1yrzpao+9PQEmrmJ0+y7ZBA4sqgJByIGldDGNOSs5lXMvNKxBW8SJ
	7xUECIct279jwtu0FBb7wd6UboDn8m0lFiP8wYUJStr816i+Wl9eIHqWno5/97RlaWoEauAlKiH
	YmPZisqIfDXRz6eZ3Br7fML4WLgHBMi3s3yi7cg/XDYqOE1KXHA29RRnl8w4qkc47oozYtAeTmL
	lFig4q2yvHHFPBiNvPXPAk0w8QF1DjrAHxyDBJ5v8W9W7rBZimsxk38j1ABFmZNa4BRVpeeEfVQ
	wmBmhJU3MivpKM9OdQJw==
X-Received: by 2002:a05:6402:1eca:b0:6b8:7dd3:b587 with SMTP id
 4fb4d7f45d1cf-6ce637db2ccmr514661a12.19.1797677043712; Sat, 19 Dec 2026
 02:44:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
 <20261219095622.112833-3-jerrysteve1101@gmail.com> <sashiko-outbox-279316@kernel.org>
In-Reply-To: <sashiko-outbox-279316@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Sat, 19 Dec 2026 18:43:52 +0800
X-Gm-Features: Aa3M54pDly31m1WnK6h2PbWyUx3LG57BIjJK1pgbBrHi7F9tztfEZCPGq3QwZbI
Message-ID: <CADOC9A9yyEuzhn8o3ekhVUa-zL8rMZqpnSyPjn9U0QWYkTLS3w@mail.gmail.com>
Subject: Re: [PATCH 2/2] dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> >  allOf:
> > +  - if:
> > +      not:
> > +        properties:
> > +          compatible:
> > +            contains:
> > +              enum:
> > +                - issi,is31fl3236a
> > +    then:
> > +      properties:
> > +        issi,22khz-pwm: false
>
> [Severity: Medium]
> Should issi,is31fl3206 also be allowed to use issi,22khz-pwm?
>
> In drivers/leds/leds-is31fl32xx.c, is31fl3206_cdef sets
> .output_frequency_setting_reg = 0x27, so is31fl32xx_parse_dt() supports
> issi,22khz-pwm on both issi,is31fl3206 and issi,is31fl3236a.  Excluding
> issi,is31fl3206 here will cause valid DT nodes to fail dtbs_check.
>

The IS31FL3206 does not support 22 kHz. As documented in the datasheet
[1], Its output frequency register (0x27) selects 0x00 = 24 kHz (default)
or 0x01 = 3.6 kHz, so issi,22khz-pwm is not applicable to this chip and is
intentionally allowed only for the IS31FL3236A.

The driver's is31fl3206_cdef currently sets
.output_frequency_setting_reg = 0x27, which makes it write 0x01
(3.6 kHz) when issi,22khz-pwm is present. That is a separate driver
bug.

[1] https://www.lumissil.com/assets/pdf/core/IS31FL3206_DS.pdf

> The commit message also states that issi,22khz-pwm is supported only by
> the IS31FL3236A and should be updated to match.
