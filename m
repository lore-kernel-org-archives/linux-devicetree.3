Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856924;
	b=DdSNongPdspKan7UpHrPaJkkfPhmGDR300nVUHTfO9gboNrcdk5dFzo+wPpTpb35gxYV
	 RAHBn9XeQzcIy5XgDPoQ7pjHqjVIlOtKqYCQGGuTKsJRCLtlbQX7JGRNKlf86DPbpJtM0
	 y3dDtcqQR7WM930ullm9bio3lfrOSH8lbgXSt7M3IxCcL/zpB8jHdz/rwYonCK4/ldCGl
	 Xlo7+u0yJqmof8MHZmoIWo10/WbNDwqK720cC3RWig2e5Qu/XMZreCT+CEUFWFPsYHDiF
	 7NtVNvVPLnnaj7JQImyYZQ4Yn4kcXesFg1/3Rgpey3qxqdM0fOMvIYrZN+K1oqBswrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
	b=mtlmh8Zi92hoM7cNktiSImA2EiHin9qD2/52WnulFg/kHdGHzhJjkeosSBMlK34aYc6j
	 6EvkAFGk3QSRUq158HiJd4zg5td2b/KCduZCwn7hY8+k4pRYwieV00UqBk+SVHY70wvDU
	 dLdFuRXZuR+Dmx7zvMZ+wL8PXOs/MI4HJwyPLS26LqDnIHPMmrtQ+JgnKrx6Q720UrJ9q
	 sVoR0iDyIlvPVn8ZP5Gw1lnqX4Kbtiyz+CE/Un+fAgvyDAmQ3tB1UmMk1Lz/TNVcmM7lF
	 n6FwIyFH7GJClsZs68mqlaa4pQ3gLTi8nyKbkOXyZPgyqH2iw4NcWFZM8KORFdk98nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceM0Sfwb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A164606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A164606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceM0Sfwb
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91c801b50bbso3177856d6.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:42:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856922; cv=none;
        d=google.com; s=arc-20260327;
        b=Rkm4NyRpk+Qxg2Bkxfzp5CmMqSsn1PCal9ydgleUIgtuPLcCfGhcxsWYzxBs1s+nRS
         KcVeBymuNmedYf1M2fEqWvcwmiDUC8PGFah8JQyczr+HAOjRMALhZ63DaDDZOGLEpG4h
         4o2n5QXLpotdsn7mU9iIIga8MfUpobX0eJYg6K64jBm3NA+y9uKysdjWPcIHxxCvgjDx
         ch5wEXgC1JDkNTo6uDZyB1m3QaqkDmtnQvgoMmAPRsQlISb4z5Gdthb2huJ8NxNUr1Dm
         ruXNZ3LDlOoAkg4VxlNuhCMipFWRlUq6wtDuIMaZEFYVdZMS2iNwHCyOMzSBDWFfL5yS
         A3zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        fh=73qCmcZhBRw+INQvzPKVroQzu6TIVjxs4fcO/4CieCc=;
        b=UjX7tMG7hGWAboj6iRDHLmY4kSTq1g1Q4ID3fLIeH6G8lF2X1Mp0Erqz1lZ15ev5/j
         2Y4LxEuK/XDWb+PWipJFMUtaX6+pBrfV7N841aGtJExb2jXPFmxQzORzG3xknxkEObxM
         nB0FE/HIwbmJOklwzfEkiuI0VSvJSE0pDhfmiK8AkhlqPaQGg189pfIidplFfZcFZYpt
         QWSb+5j7n5laLKBoFf32U2cHnb+7rFa2O1UqsWmRJaJe6ntKfUy0Ep3yjLnD/iuluy7R
         WLKsxwUuAYiCchGYMG1gKB7NqH9PWmQ7HijBfPsPY3YDviF+npv9x9TC7fzYGlyekz63
         PuRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856922; x=1798461722; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=ceM0SfwbrL0hmLeB4DzRbTtmLuTWNeyh+U5MqqW6LsueeLYNXQb3G9jbGMdtjVfVPY
         Sci9ooQPEd2RYt+vPE2+JTQv/Hz3VqzywltscuM6/XUzjuxW1/6DtsmESgCj3cfE1CaY
         gUsgAoyjv5n+POTrX867tBTLkmR2UoFslTU1XBM/e81srDheNVYzwvNY3AAyhndD/djN
         jzQ9EJbT9VkWgf0VaNCcazueSkpbokmOROuakS7YlEQraJdfYFVmOREEmexbpPFx6eUA
         LalvlAWRyT4BNKcfRXk1xzDh2/LsPBhJvuyFZVuTfnLQjjLiHb1p0K7sfiPHdFVyIqZS
         GoEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856922; x=1798461722;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=i2Bf0YZMdFd30NAsqCwxRFsUL03zrXMBfzMUGIqK9yIXWYW5kEUz8hbM5O1EmQzgKx
         LD8CxVMqUkaP3koYyyju8GxCIX8DURBkS8q+fYb+A55KXK2G4qr+DD/5s1gBKGAMxPdK
         uFcYcRLviiVfXxqXNcO8tD+56pKtzdSHO98nM75l99UeFbaNKsp0bpahs1zV4IuNPn5S
         S7SsPB2TkgC9R3gN2k/c9wqT3EKXeqIZsD4gyXbOABwgQyRCnMxJtlujA3LUGPJrhxYC
         EU0nA2gGBEFSzz7jsfla1Dg22phjWQP0yolJm9ocGm3Yo/IUA/eLiJ8uz3nATh10ysEz
         TXFQ==
X-Forwarded-Encrypted: i=1; AL+hErHD7R8FnGKZwNZgarE77D3cpZoaOHPWK/c3ox5vqgJB8U2YJPQolJHqCZDLSN54G1gsX0SNUeGoMCc4@vger.kernel.org
X-Gm-Message-State: AB4q+uEWmCdg8ECBa0vcWy+6rlbOH2MtxEiO23NNfY8DBhZ9z3lzF8Mi
	N0v5AXapq7nOjvJxcxTynsEkpt2/sdeizNDmkY8JnN1g1xsnKoNr09edXjfzssyP5FfFMke6Gat
	JYeMeGJJDaFqhnQQw3Kij0FzNVZCCuZkfetLR2198xA==
X-Gm-Gg: AZFdTZeuVzIFBEqeETIfpRq8/f/7amuEj5B4m7f9gu3JdxXHg2QRA1rXX7HAKD9F2gw
	JTGhRvm/Tm5GM4K8z0oALk7EeBGOYaSKiQsu6EriaUigs8HnVd8anl0IkFr3ZbldqAbLnh5/J55
	e9lK21fh3yqePQIdIzPHQtScT04LRorVL7U+vvtf4XDBPfq2Cq36NfMPN5V7t1sm3ZSUUjImDqu
	ncTFRfMH7CbzExYo/NjH7ke/tseb1bssOytWYsgLDH8XWwfu/UM1N8yYixwfB+/tuH6u0T0a4Mb
	jq4R05Jqplt5276kZmjaX4sCVs3T8z1IcjXEaN88nOv4JPSME1YejSBKjR9po8Xzd8Zu4B/JaPc
	uu2arxWY2KuJXspqRsyx1wxJj0faLZQS8EXlhu7iGSd31FH39wEd+rp+W+QNGdstapDjbMdaj++
	ZEAQ==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr179632846d6.3.1797856922482; Mon, 21 Dec 2026
 04:42:02 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
 <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com> <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
In-Reply-To: <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 18:11:51 +0530
X-Gm-Features: Aa3M54qfZDU95bcczBQjJb5ElaHNudHy83JnWBO97H1mJjPYDZE6MS-h2YCT6JY
Message-ID: <CAEsGsFnzw3VU_bUnrABpxLD3zD8zVYiPEz8YSh-TyP-jb4EafQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jian, Jerome,

> So the two controllers cannot just share one set of clock data; sc2
> needs its own data while reusing the common code

Thanks, Jian, for comparing the two controllers. I'll keep separate
SC2 match data for both controllers and reuse the common clock
definitions where they match.

In particular, v1 incorrectly reuses the S4 HiFi PLL fractional base
of 100000. I'll use 2^17 for SC2 and check the system gates against
your list. I'll also drop the HDCP clocks from the SC2 table.

One detail I'd like to confirm: the SC2 vendor driver still lists an
HDCP22 gate at CLKCTRL_SYS_CLK_EN0_REG2 bit 10 [1]. Is that bit
unused on SC2, or does it gate a different block?

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.c#5432

Thanks,
Mayank
