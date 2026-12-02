Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796220328;
	b=sIBNQHjRDpyd3broDkSZX4A/cDlGKsf/YRHe6M+w5Z6WV3p3w4hlcu7VWIsKGd1pe6au
	 FWK3R5CGTjJ8DTpEe+dJ4hJsoKe5Tgm0o+sfp6QFGE94NK0jKIEbs+dUEqdqxF3ekksj+
	 UBj3CKvEeCt82TeYaIec5oXhGI2Zw2dkAd6sSprNZXgmTl7+0mzFMNuX6VVJnVZ75rlDk
	 3Wf5tj2EWjLb/A7Gi4wxO7hVNtE4If/241gyOT9fYL68lP+2GCcTwa3i4Ybz7Tdoh3+nZ
	 UOANs0zCUEKnJLDa3X5V8aMcEso/4eZH+jtmn2QG41ADv//78QdjNJlxMbbHQgrv5fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
	b=4BRelIQNDcqAjFZhbcyA0laX9ku4b5SyaKVk808BEZFtAjMmnYXjcKJ9iXhvmNzQ3xwf
	 nFDzfygQ28oEIFuSgF/ybN9HFOWEiwJGX4LfzhX2H62CQej8qfoqHKyWFweWaHimpoBVG
	 ZMXCe6e5IHr6xWxJZsmp+0T8ApXp0f6TcXGyOeda1wj7YM2xoIjxo69ssIyH9kbj913s7
	 vAx4z2UPkI+uYYlPQHXt20vmTsHo1cJHoOJ/WQCFuuwJgVgWn1rs0Bksc6yo645NPC3PM
	 84qcfeuF5TGi/1mohY6gG7gB431gN/6QSZRW2DrUXzEjwnX20oaj9CTtRUbciRiFiXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkW1UPKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483E5606A330
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483E5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkW1UPKK
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b6b22be970so4977908b3a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:05:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796220327; cv=none;
        d=google.com; s=arc-20260327;
        b=IkDmYu+Er+4kd/+ip2nmFl4qL9f5x9GuLJ3dIuyoJ4KHATMQu+R4uHl65yRy8BDlns
         rWIURETTBgpxle0KzBmblsF64rQcrExyUvD775aLZyoo9pPoSYkq6FZAOchheET5y4vd
         kHpvPzl3YclZU5X8l8UbTg7qApIyLhAJBpIzbLtO+5tDmNF1W9ucWVzLMfqrWPnffoJj
         fE/PS8Gcy6AMGDmX1MO1JR07IAPXAFVbuX7oVrTUW2cwlHU/oY5loLwxYZifFqALz7bN
         jnedgapy3fW7DJPqVhSXwNM3bJRmdZC7tnICv2osspbhy2cCMcH/u6nIHJS/9QXOZFD7
         F4RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        fh=FN+RUMc4bmSUNfharku/tMiEQZi5nGED3X0I1WmAjKU=;
        b=JRt0dYFqW0cn7K5LfaIB3G6jGjDtqzMyhKxbx+jj1rsvboh2CiqlSi2D4BMIZpTkiC
         yT3Boi57ZokFhNZtiCJIHdNZx+T/6ckhYEOVMEIw9ww6l1+7aec4+rCf2Ag41a6gfd6I
         ApcFgAKquTTBJFd8Zgsf7DntQjRrCNGwjCgSI5wCDHnF6mxo72FJw1/VzdiRP3eMdcE9
         2e5oOra+bCTKmRgJc/Tu5yP2paDRT2NW6xO/HO2ygC0d7Gz88P915hBptxZgRAAMDCDn
         K+DaYN84jX7Nb9piKNKQ7PtumdsLDwh19TifCde3m2RUDdqLj126herV1Bvrzlwsuc1j
         Qkpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220327; x=1796825127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        b=ZkW1UPKKgjvs6VgQjv9ZPbtJneCjohq2/0WV0VVkAd9aAfYEco77VlkGC4EYe6na5b
         T9CDrkpCKGV9hUTBIg1f5/k4uuEgEDqgfWDflc1IDCRiVWZt6Hf1BkMUhcaxSX8vMz5m
         Ymg5jaoE0Ct2Ztk7X3Fmb1g04wjfQCdtZeGb0lG2lGdv63RSmIdrsRPIw4P3+tO7XBXk
         B6R3sHFVP4pUGfS7IiXJMuPYoDVSLhxdRPyxojmusqmCZz86pI4jcmPrp8fJBNQfKg32
         sAgPipD3HNgnXigjhuTMRDjedf8A4KdRalARZgf9hg3I1iLDpMLD/pfmyPSumRyhk96k
         DtMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220327; x=1796825127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        b=yQqfHNqhqaBcluHrp8YX4/I0AHXc0O+bS8prBCOdcq0I8Wyhp9bL919WFnhifNBjcr
         j2fjWoH/xrp1qrWxYoXQpsn6SEECe795WIY9kZax3bVyovyEjC6/+w6Wi/eAUv+f9fKn
         ByPU2O8RHsjihUsQU3PuQ2IHEsTwHfqS/6zZud1fjOvlgqtxdIui3HgSZRiLCuDa7X6p
         PfhKQzv0U+RGf16CR5JDIfURhD6aOY80G2bzOaWh8UXug2oC//UYqpq+kK8RItw9C8YR
         tMKJlQGeft96Ch3+m9WOQReZHUsTi+j90EK6gia1iaHoDexIwST9/Y4pkv6Dzf7p3wFf
         0n8Q==
X-Forwarded-Encrypted: i=1; AL+hErE5gVdj8UgyWp/e3a6fj8nAVNetN+rwnDsEm6V7Lx0EJ/N3Cq0pJJhn21jBPrcDWLoHSQxemNMZAzqA@vger.kernel.org
X-Gm-Message-State: APuU4Z9vqAzWTmm5eb9h5aswslIJpt/gr4bP+uFQDmFPagETa8cbye7k
	w/Wny/Wff6Br+z4xjzDZKBe6JJw/tXQK/yXbW3REtXuld3oZSN/BgaPQRKul0x3BMXnMO4Encgk
	bPZ+LXnRjrYDFL9TFFiN0uehgAuTMoEWg0MRrgv7tH61V
X-Gm-Gg: AZFdTZcYYD1yAaWzZ2YcrPdz5mFCmNS+fbY0BPQQAgjZfzjrhkBoNHCBRab0vzNQviN
	etUaNlPKXGs9ist7/mQEhiYfy+X2KBsgTpFOdSUhioYDvennFUUjSldV01HRPbzwsite3gDZvCd
	739aLvohGdjwc2DrAZEguR7Pth/kakMNjr5G5WLeacLWJhqmO9u/fgYTSFEQEHHoZVel5/AE03o
	NgzyNAi+8mj8BEKLiQq4mXG9dfJxipc9WCl99zrAcMn2+6bsGNuOxjLWAjYCFWlSMjhJolcmfNs
	kvoQEpvYCVJH5l27QlklD1ubsxtxDp512x3oLhrsPG5F/pef75hGrLjYYjE4JPubn3WJ+qVDQdc
	dWGbv4AImzX6wUlz7+mkwGonhsgmLIZ5XX43dIlUDpjvVyn5DkUEp2RcYBi7LDJ298CQbzyrx4O
	IZ8xpg5SEPKJ473/YcEH1Qw2GNGUQnkeNzUQ==
X-Received: by 2002:a05:6300:8941:b0:3e1:1e99:9463 with SMTP id
 adf61e73a8af0-4014d4663c7mr42479994637.38.1796220327461; Wed, 02 Dec 2026
 06:05:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103431.3727508-1-arthur@aheymans.xyz> <20261202123225.45487-1-pmazzini@gmail.com>
 <20261202132255.1-reply-pablo@aheymans.xyz>
In-Reply-To: <20261202132255.1-reply-pablo@aheymans.xyz>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Wed, 2 Dec 2026 14:04:23 +0000
X-Gm-Features: Aa3M54qFqxBqsk6Qs20UXDdjqZEqEP-YoU6c47ZiPat-teRB57OD8D87mYCpl_Q
Message-ID: <CAAxh=jtF26vsZhS5j6N0usP8G-M=34_1qs7-00KKT-0jNjxMRg@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:22 PM Arthur Heymans <arthur@aheymans.xyz> wrote:
> As far as I know the vendor firmware isn't redistributable (at least
> it's not in linux-firmware), and I'm not sure what the linux-wireless
> policy is on adding driver workarounds for it

Several upstream drivers support firmware that is not in linux-firmware.

These are not workarounds either. The vendor firmware supports a few
things differently from the cw1200 firmware, and my series describes
that per chip, with flags for the join and the channel switch, like
other drivers describe firmware capabilities.

Thanks,
Pablo

On Wed, Dec 2, 2026 at 1:23=E2=80=AFPM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> On Wed, Dec 02, 2026 at 12:32:25PM +0000, Pablo Mazzini wrote:
> > The vendor firmware is what existing XR819 boards ship. My series
> > "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
> > from Nov 2 runs it in station mode. Now that the open firmware has its
> > own file names, could cw1200 also support the vendor firmware?
>
> Hi Pablo,
>
> As far as I know the vendor firmware isn't redistributable (at least
> it's not in linux-firmware), and I'm not sure what the linux-wireless
> policy is on adding driver workarounds for it =E2=80=94 maybe the maintai=
ners
> can weigh in on that.
>
> For what it's worth, the open firmware detects the host WSM dialect
> from CONFIGURATION_REQ and works with both the upstream cw1200 and
> the XR819 vendor firmware WSM dialects, so once it's in
> linux-firmware it shouldn't need vendor-specific quirks in cw1200.
>
> With the separate *_open.bin filenames in v3, nothing here gets in
> the way of adding a fallback to the vendor firmware as a follow-up
> patch on top if the maintainers are fine with carrying those quirks.
>
> Thanks,
> Arthur
