Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798688174;
	b=IWlYqaOLFJhrd6M8X4fRvJ1OnDyLTGo5MEhzsq7gSMmcQqbvJCeOGykOwRWsj68fNlf0
	 jSGbzEaZBCBdr9oqRN2RT11BMQHw+SwQEXh79cNkKvte+nCV2knbSb3HCYCjxqM9/+/lU
	 G98bve9LhVBoF9sxR7sSFf4i3J+doTlZ20N6LbUKZ2MC5wWRzAxIE3l4RCoVj2KO/3MHa
	 Qw4UV8J0uDrOzhxYQT8QYeSwTwp9JqLFWgTbdvzJW1JqvJ5QziIs8Y53H7wjxVGGz4/OZ
	 AAUnh8cBCqEjxPF8mtUptsZsX2FF/+e6dthUmQNrmuk9c8dl/ozJZqHMRSABZyOc4tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
	b=esqen4NxjXWR+JCaJm3IwzTMMJywcgmkbQdh/othDJ5T0x1gqfUVkKSyq3vbvxpZSoAb
	 Dv8CT5DxlDNjZ24dD8t7EOKTmszHzHzXCEY/StKMf9tssLe3IOsHRCFLDJNuF6lEuRCpr
	 LhOFjhHz/Q/izAvH8isF5yhxxj92ywTWlCpSUWYxRRfczzcjxouol01UzaVpv//o3ZUj5
	 kuAVzDoANFJKvs9tNXoL4HnzVnNuvVnbKsed64TEz1IXUOrbYmINc0AG0Co2anijzTMdT
	 E1u5dhYZGm5+m6+ykmMYfEyWThDdb68yINkzGEjmc8N7LL/azBmfG/drTP/gbwe+G3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFrsmcNJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBAB606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBAB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFrsmcNJ
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b324c772so4315948a12.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:36:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798688174; cv=none;
        d=google.com; s=arc-20260327;
        b=QLJPeMIv2U3mhxBD5IXjfjxXu0h4KVQoP1B6V+PrbL3zN30KI80qlDT2HuoUl0jpx2
         JjP4j351RZsfambhjsk2P0kClvK9kYcFTnqHx8yFewWVnFMzym99Pif2trnOi85AUUbB
         SbdBWfuo9xgHx2EIt9FywsnF/hIQi2DAdlVF+LtwtkWf/clQ8gREoAiilwt20a+gWq0h
         HCaLGdVVhn6P4tw4Ihy+8bsL0LJxtEu1qDIFfbXreo5YmaHooTyR8qi9hPzNU+Q79LOL
         8IxI2KWTOWaYy94/sYcOe2laLQ9pp3yb61ot8I7gH0KBgw9XMaH5y9kcC//92cPr3lGJ
         8dIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
        fh=ImBAtSFJx4p7+1tGaFN+HDOFTxeG4nuwV38qmIH1trc=;
        b=sovFDjNgn8OQcTNcie+5pzr097O2/7EqHa6AgVYLmsPSHPtuwgS2ISRMnGFzSIjg8t
         9NqB/BxfrUEhtpKksVoBROKvEfuWF94QonpOB76Xw4+m93uwk7mDHunfwZgxOAN0ZPQP
         dQvyjeFU65uyNZtXobeHpMMtReOYfvJKQgkjqY3L65yLt538/IIjKF7cSIylIC3ewagb
         GTkWmDFRPYmsCSBS/rzX4cMnFfE7HfJ4N53dAkeUlyb1alpk9Uo//ItQ3goEmRxtqW4D
         tswDqyhqbyLi25sf+CbhhBHDVZAJ3g3RCv7R0ORpOIQRvkPl2Nd4H6/x6vugG4r8TuBO
         kAjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798688174; x=1799292974; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
        b=WFrsmcNJs5qapH3QRHkOwvMdZKX++IJrgL/vNbAZbydRJXU0upeFOfikAZddztJTip
         ErA1q5DJNPsXvhgIEuy4sSIFhgfQHdKINYEK/SqeY+djadLpKWmcHRPmmZZYroxe0hj0
         +ef0n/r6RferjGcTCRbNRp4YKu/AqWMLrpc+7CzfPS6Lhd7+OaV/W/5wp4qZwUzHbK9L
         TbedcEM5olvO/Jk6R2hC0ljyvR0++18C8OaaNyYZQGm9OwY8xnFv2zNn4Id+0uIZJgpY
         hSBdm3D4KQYT3rUFYXFaBZox7+QKhRqBILjuwXWYik+Urjb03UdO1UVXhrXho7axN9Ln
         NFiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688174; x=1799292974;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6sz2nhFSfsd9iMaF/9LbnJ4c1Prfd3CwpirHNJBjPKg=;
        b=w822M/bxThGrW1gNz8CfGAX3fgOk8wB3LgNLebEHKNah89jHpbUmzb0eR7bk+jxChU
         1pUmcwV6NByTrx2JtMxQRAJqTcxA78POruL/mhaJL16pMTDtSrdGnPl6C2Xj+b9zHPjQ
         b+jO+7vBTqBShfkeZDNhRceOyqCvL23cnz92ZLyFkiSFvZpfO0G/B18wCjjOctv/dbra
         L9OmEFcB8k4qMITIQR1RofY0k7AK6Qg2b8dy+6RI4JyMndcogYLa9vyaL2CcfRt+85XZ
         TvlpCIqEaFrYz2OXgBLP23b/JZELuG8JnBlEP723t+3YYCHUqDF4HO3H/f+RYtzd0QR8
         dqrA==
X-Gm-Message-State: AB4q+uEOZQ+OArZJaFLh5SRnUfniy+C7fCuuSzcVjUuFuF25Cl3wNkRP
	JGaVFG3U5DxA2hNGjBsxHmzUXcmfohNGkAH4Zc7UHzflhtpJ/yyO+j5Qfv8coF3/BNpoS6EZwKg
	p25hCO2iFzt1X51yqpl7G3zEWqitaECM=
X-Gm-Gg: AZFdTZcr7LLoxQ/Wu+d21JH393QyZk+ydp1geCV0ElU7wP3v7srWYW5b1O6u2MqGMRU
	nD/KazTkACEIpRtxZY6NP1iUQUBo5DwomnPN9R9iudftUZV+LizrKAx88U7yTGqGQn17kBl+U+5
	6zBZgMWgbpxIVaMRan4fbnkjGMljty+c4zSZcQfGRfqCL2NiXxYF2CxJroxY8vgms3o7QxY1QI3
	ODmHUn35PR6N1jw/nnYfhp5iT4jHq1GLMNKBjoy+i/Afi99acp7Y9d4VYrc9MMrnlsB2jfGRb0N
	kURIHnS0TBh6VC5q2QGvkC2HftTGrzx3PssgSuL5+Y1+Qu3cJUwSOIYUHcVzD5xCZDehJqPybxZ
	fCR2pp8VCpKJrWqSnSXdoE8pySttIAu5ugvTxYWgEHiOVLsgOFa+rwW49MmCRdMKloRpTDoG5pZ
	kociVQ6X2qdI7SkfAUnI2CQQA0jtzQ0gUqSsTyJR8Nu2HFvsJx2e3pc6rfsZWYIvAhsH3Axw==
X-Received: by 2002:a05:6a20:10ca:b0:42b:b79a:3459 with SMTP id
 adf61e73a8af0-430de3f3676mr24425406637.61.1798688173524; Wed, 30 Dec 2026
 19:36:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
 <20261231031705.261930-2-phucduc.bui@gmail.com> <sashiko-outbox-293531@kernel.org>
In-Reply-To: <sashiko-outbox-293531@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 31 Dec 2026 10:36:01 +0700
X-Gm-Features: Aa3M54phvQjD2dSrRU0dpjWOA6r6B5brgedKpMjhfAR2QeCoSBXsWGZREC41zis
Message-ID: <CAABR9nG1p33ozR+zrZNLDrtZaa2oOi-Evm+sfShf0pVZQxj+cw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in
 consumer mode
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can es8328->provider still be false here when the link is actually in
> provider mode?
>
> During card init, snd_soc_card_init_pcm_runtime() calls
> snd_soc_link_init() before snd_soc_runtime_set_dai_fmt().  Generic card
> drivers invoke snd_soc_dai_set_sysclk() via simple_init_dai() in link
> init, so es8328_set_sysclk() sees es8328->provider as false.
>
> Because es8328_set_dai_fmt() does not re-validate the clock when enabling
> provider mode, an unsupported SYSCLK is silently accepted with NULL
> constraints.  Card init then succeeds and setup fails later in
> es8328_hw_params() with a misleading "No MCLK configured" error.
>

This Sashiko review is the same as the one from v1; I have already
addressed it in detail in the v1 thread:

https://lore.kernel.org/all/CAABR9nEgetFz3zSRcQriwisoR9TpG3O+7R=fX-N+d4tkFEL+Pg@mail.gmail.com/

I have kept the current approach because this change should not cause
regressions on existing boards that are already operating correctly with
their properly configured MCLK, as the existing SYSCLK validation in
provider mode remains unchanged. This change only extends support for
arbitrary SYSCLK frequencies in consumer mode.

If we want to improve early detection and reporting of invalid clock
configurations when bringing up new boards, that can be addressed in
separate commits.
