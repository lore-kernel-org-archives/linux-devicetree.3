Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414693;
	b=gu1cRADGp7p5L8TE9djaJ4DXhEjNcsnlbLfzn/G4vDjagkFHm2uI/qu1zkUIGmvc13vW
	 apHBlKTCVMHQTlbQrQhKbNceh8076qoszu4noLwx2F1JdSSG90olcE4JO3SnWYesU1sjD
	 6/rqzfJUou44Nmsfu8EvTePbIL/e8BdwomN1mHpGXREaldanPLNTdap2UtFr0AFLHfrMk
	 Vec2vUZAdZX2Hn2OfN67MNwz8mhxiBQldb5LJJx/uqiPIepOnZw2+eA16mFwjfQvGq1Bf
	 dRqbkxVjD8i9w3WDEVAGh9S8sta5dcuxNQLUz8DJlZD+oM+Q+Wz4SVElkS0yok+3+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
	b=EPqOuhyMqqkOjAs2mRiKXWGtIWHaV8kO/rnS6Qzo6RpPdzjn5auceFZ0/BKxU7t5gpJP
	 n8wuXerfAu7/ameqPIrNqcANHIGFKB1L7tqCj7av3TkRVD76UuBqgjSK3uTZbZy+ZjNzg
	 n5jKHo0leLvBANAmgdfZtgC6GeEbnB86vPdYbmj49qMj3uiwdZOfhBwZykN0xqvDmnYiL
	 fme9dflrgAtgzPkJydEsTot52qc60Y7or2vPSlyUchGMrWzRZ2sUNk2un9ejfvpJzvVLS
	 WAR1M/Cml4VgTcMeiep3Z7hckZ94+mwm40e7NUG9Jb9/nOFl5R+tMxDxeV2J+8Nk2pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G//S85Jo";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6754606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6754606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G//S85Jo
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo151746f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414691; x=1798019491; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
        b=G//S85JohtJhkP37w4q3QDc8vgLamF4qaV9xIcHszXUgePy39ZcS+iwDLxPAbjvAaN
         qimGidj4FRYqgfjUwbNDp5kidohhRipLCgMu+8BOL/yJbKKwvYTNgDIqohOtKXbHDLgh
         dBOuduSD8QP27IAiZMj96QMyQAB4R6li6QMVkHF5/Jz3w9jTAweKsC2eHzPj0z9fG3u6
         q/UFARNkxjM1EjknxvwwH+4SU9LtgEvyrp6xp2YoqGJZT+kXQiC59AFxz5L8WdunbOvR
         pjYwkT6pZa8O400j81ba598FDFS1z+uITJmBZfdBnI8/ccit9xIidBR7VZJtH7aQmV4O
         SQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414691; x=1798019491;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
        b=ZWge1Jqy3cSc0UrNyI12GMABYcFSR+UFAyJFbCRYc19iwksrgHEHSjYzzlOq4KTUtt
         iYAh/i/t/OJkImtk+bok/FW1tQJG+jMak8LpTNqK4rarQTZxakeRCw9wAcRuyiApwOC5
         eiJJ9U8MOOickDrZK+B0f1+s4DJx8dJgiYLIcc+dByzbMdwCLw1dcNBx+uHs1Y1SYJtk
         L5Uf0PnE5RdN6EvlkT1nJMofcjZV1Ycn+lFH5WNtMaQ+J9WzPWk+mhRy7YQhQUUXoyQv
         vdm4cOxByvhW9iYfyLaNewDo5i5SVdP8YEXsqGOiQvulUpY0wdLx7u2QmKG3ueElfcr6
         1dcg==
X-Forwarded-Encrypted: i=1; AL+hErG7xS3qkKDyKGKHNvhxMamK/Scz3Md9iyVxPDienyqny+cgDjjdLQHvzXQFxfgwfndZW8YNc+3AFZvT@vger.kernel.org
X-Gm-Message-State: AB4q+uF/ViCRA4V1U2w1JUOq1KQLZ/fREvBCYOWOjBgWU+0cfoRKbow/
	E2N2j2DYB8tPM/KYBNMi4Lwt2+xMbKqmqILqkQOZCqA9yfHH7wcAJ2+R
X-Gm-Gg: AZFdTZfDhHxTs9pvgbTISXykFYzsuUYiEXbko9UcDyL025E3Ycx5PLGbW7NmWyVqe7R
	e65gP8dwwcCsse/1uGTBV1WfYmkck/TBI5Am/zLMZzbriyCdtaUpkfeVXrt97GorSyegjWvAb6u
	2IN0X51Rcw/usUzl9GxJvfJdwGhFjXDBwMFmF1tVpYN3VFLQqyA99loDjEe8dpqN8+iqPC9Z1YX
	uZyn/XWnR2ffw8HAi8tiM3m67z+OeZt64H0ZhYOz9+5lDx+rLmHJ28v0dh5x1/HhPgTV7AXgmca
	C2X6r8E9DMlP/Jh8eBE1z8U6g1yzUAKNztXRDvOIAOJjwC5nJWeG17whr/J+GF2cyXX8FdPGpWV
	2WZFtBRAMF1INuq6QlSLVSW3LlBVSsxsLi7uDPIqtY+z2zmhXWrg/ZLdnIQG5vbGRZ1RHkMMnWv
	BTKrKT4faOkW2G4YvQLHsiC5vBkTI8AWddeLlwG0/Wqtnf3S4YbNVyJ3MuNZYTP6ngdtICKBP5X
	RZKua01y/1PSOxKrcexwqxqKUTh/crRRlMlf4t/u0AX/0YEmuqs4h5HUQkye5iZDuYy4Ef/llyY
	xJgwxRInXBuYTgd4IMpsw+BHUJ4HICUk54NC3O54a9ALf1sMMhiTvbaUcqIBbSl4BdqUbGf4zk9
	eaR8E9DScvXxB/cXidpP/QncYoLiM2hH6UcOqHpl+uWa3vtp1rFvop/s=
X-Received: by 2002:a5d:59c4:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4ea807b3f21mr2943492f8f.56.1797414691286;
        Wed, 16 Dec 2026 01:51:31 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm4357519f8f.54.2026.12.16.01.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:51:30 -0800 (PST)
Date: Wed, 16 Dec 2026 09:51:25 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Michael Hennerich <Michael.Hennerich@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216004707.59454aeb@jic23-hlaptop>

On 16/12/26 00:47, Jonathan Cameron wrote:
> 
> > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > +	{
> > > > > +		.name = "calibphase",  
> > > > 
> > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > second user of it though...  
> > >
> > > admv1013 also has a calibphase attr, but in a differential channel.
> > > Then, maybe I could have it documented under:
> > >
> > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > 
> > Also meant that maybe it's time to move it to a normal channel attr
> > mask. Up to Jonathan though.
> 
> This one is 'natural' enough that I think that is a good idea.
> However I think we just ran out of space.
> So we'd need to add a new set of info_mask_* and the available
> counter parts.
> 
> I don't have a particularly clean solution for that.
> 
> Can either go u64 for each of them and have to bounce
> them through bitmap_from_u64() to use the iterators or
> add more unsigned longs.  I guess the first 32 lasted us
> quite a while so another 32 bits should take us through
> a few years.  After that we'll have to just add additional
> elements and have some.  So my preference is use u64 and
> have slightly more complex core code and set with BIT_ULL()
> for the upper bits.
> 
> Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> no impact on 64 bit systems.
> 
> Whilst I have been assuming we'd need to do that sooner or later
> it feels a bit mean to make it Rodrigo's problem.

I would not bother. However, read_raw() and write_raw() callbacks use:

	long mask

as parameter. That would be a massive refactoring, unless new callbacks
are introduced and the old ones deprecated. Maybe that would require a
separate patch series. And I suppose it would need to be done carefully,
for instance, instead of using val and val2, I would have an "union iio_val"
to cover multiple formats in a single type, rather than having this integer
breakdown.

With all the above, that might be too much for now.

> 
> Of course, maybe I can't count and we aren't there yet.
> 
> Jonathan
> 

-- 
Kind regards,

Rodrigo Alencar
