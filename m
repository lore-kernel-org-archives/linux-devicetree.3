Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796493023;
	b=pyAT2ha3e0ioAamIl/1qcFdq3QJV1Z9PbSZIHUEsxO+7JjEGiTiTD7XES/+13mkueCaH
	 8nJecD2E+7ZcsWZslhJ/h3QVxaXxXwVrCwgX5/ajLCYkcosdzoOBuKsoKJXF9bvXyrc4B
	 TTInOeh5LL9FketQm+tZBS1dphULAlhcHNRVDAdo+iyxHRelIpajX76X8jpIlgpe9VxZp
	 gxvrOQMr8MfAW4d05L/mhcYPBVeNOs9t31hV964zbEc3hGKnWX3G6JsSZ1ffsnzZTqRBf
	 FFmb7TqD1DNE7NQtLItb3cGedfviSHw51dofnDGXHLjRtPmzHMyfo29v+G6+98Ci36Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
	b=OgfSULiZqac2zw6jOct7hvD3HV+DKvLYz+fUAe/jjNE28q9LrADrOtI3TwfhP2TExp9O
	 bqnce1A3lTgkDptRnlSFxfgfFykvqYeoYyeen8JviHnSIQBMPl/3fvMtYtWxXVEL5aWaO
	 GVFNbaYz0XTNV5THAggQbDFIWnYHuJXbpbLbr+T+uaoTwUmDkkjgaNjUqT6psrVtGvCfD
	 vGf3FFLD8Y8CUvW8ef4QiCRDB7VfScS/iz81fOJpxy/hFtb7xsfWHkB06hXhJyl5FZVpI
	 sLTc8eZDo2OxlLNe1ulPVGEEE0q1bw3DFjVpQXn3XQvThSGDED4py3YXkkFLbXrh8kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFmDG21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669C5606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 17:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 669C5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFmDG21
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso729425fac.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 09:50:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796493022; cv=none;
        d=google.com; s=arc-20260327;
        b=Tdc2FFOPIeJWZK8+hQ5MZtBGHQPw8MvUIpg15mjNhVXWMwVicCakHelc/SA2gNc1W+
         mIUzEWo0yG68goZ+/I8kst6/WTHiFNPNizvPDLOVOie7Q2MnAZ7sOOgvYgNym8svd04T
         hTze4EFIePquz5p3Qu0OQpgwYyZlKjzaxGE1Tn6lfCtbXiLmmrJUGpWeW78rTAdDmre2
         kRJ7/sZ+mF0ErM6yJlN7FOJwpAb3UBJv+nqfYxp5D1CzEe4+cy8oDs8QBqisd+fCysQb
         1wuB/nblU6zRve0tG2jwnQ9BEiIk56TJqp1KInnQh1pmb7WeNK6emRtTNOxx2LMVlhJZ
         GjaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        fh=tHOobxC95awa67TJTVSoIrKnvVTmeetMY34oE4dDLqU=;
        b=DC4KZOPMzlpSXWNdgdRDzjQcdBRv8tyKC1ylRerWYlRg6GM92GvSlA2wmtKtJjq2Jn
         Ee06Y69wGDTLMLXyVA1iqbbJirq+7IJ+lU6kLtlN0QOCTBg/xgdOyiPhHTB7cMU1HU3W
         5gBG5+Am3Nq6IYC0Usm2DneSckQMrUPGk5uNsO3CkYi1ttp19GGWgoqt6N0dA8Ngvsgq
         WyWicKoq1IfU3YoTs5DnvVxTsUFR6z2Cmx1LCMxi5q5Bpv+rEi3kfw1aiW7FobscELYH
         Zm64vZuLw0D3axIXgeD0bzoyLIcPkC8SPFR9ZllD7c1JS6F3C53b3BQ9/nunvBEKMtQU
         lfXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493022; x=1797097822; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=VIFmDG21PNiXurKJEMn+A9tMec7w90idm9LMnYan5V0lfsUS/7LwemIlq6/qSx6oiL
         TFCkWBT3rG/Jd9sS66B2uJFGphkBjJz1i9G6ei3JnCmRXkGzdIHRf3ITL8WmZgTNEzfa
         RiBO6TFgXkaDtr0NEFZkOgQXUBIarJh5PkYYsFkVaTZJMBoJf800NnK7h/xjyrGQJj8+
         wSu0d8WkAPol/YVgMb3io57Kl/uabHIF2iwCsj+OAARKtN98SRNTSUNE0cu0Uu41lAzl
         n1zAf22YuE841iAbwiIjOHYGc9kmtBdOr+uhm59LfWKbhgZrIagTkiq/KSN3okk56YpS
         YVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493022; x=1797097822;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=eeHHmAMQPVao/EtiIMjXn7TJiJjVgmcpphNVs/zeFlw+738zagU0iSTjLruIb2/96t
         Hdmf2SJ4nClOhpXytX+e6H8Yqgbg6fKej0fOdgSYAMAsDY6svKr5BdM7cXgaH4Cto251
         rrwGzY0++tlykQN0EHxU6sxz5mJJrCyoCjKjKTEIbSRppaenNHOQHOS68LI6s8ntkojH
         szJD6hZusYLhdPaK9MX6eKgJL67Ylaj2P34PE2On5WJj7RIyjm+Qunv4eKoAs0t/Hhd0
         GX7jh8KO3tUy8dd32jBg9Lt5JvTaPlWUMXdnmtEO6wo91T8lRnjfwhBB0xB+XW3NFtRr
         o8Xg==
X-Forwarded-Encrypted: i=1; AL+hErGiZ+NB2OIwXbEDWwnzYrtQWXHAoRyrvOWRDLC+NAs/eu6YlWBcozqrCn3wscwZBX1XTAMG4N5/GNOr@vger.kernel.org
X-Gm-Message-State: AB4q+uE34nHyLWhJAXfMnUEV5visvTdg9urJ+aF2w7rMlEoH/lrAvccz
	B+Zd9V9/oDqVCgOSjikBym8eQf7LeY1zsZoeBV0dJMQkB75IMbImu2ewplb4gg/QEfpSHz2mwpO
	E0wmjTQ2srDrcEvUwgbZ5BLwWLWNFOo1JgOHD0IzzYQ==
X-Gm-Gg: AZFdTZdQvnERZC1Tx1YvYt1O/0vBetvxri3BaftWQReGEguIx4NIsOEJ4I7REVxK6Oz
	oOm6zZiJ9Jwk5OhP1MK3u9Z8dfTjyAnFCvLqboA/U3XwpxHllWuct5qz+5gmkzWBU0z3jUqqWmO
	miAgy6uVnGkkAumAVqXb/62UJk/7oMlY1YTveNpSJBAInhXji2BFpJP9YfDMakYG+gIi+Rrv/j4
	F48V5jR93LVXNXfBp6ifkaoJw0S55iafhL8MKBgVhE0n0K4a3ORXaOwVNAX00sOpKP+y+LOCO6P
	6NJWtodWFYY1/iq7kwmgi1v/25ESl+ROEkDOwQayxPqnVdjOX5dSWMfH02hT70o6F07PxeBzvfQ
	WFNjr36LiqSV8JXbvVr1Rn0v2Ri83ZCM7Zxbljme1lOHHoH6OhA9jEdCJYNUZj0VrN8MlKDnpyO
	Ww+8C35Q+t0iSrnxp5NSPwwBw3EGDkhJg=
X-Received: by 2002:a05:6870:2f0b:b0:475:e2e9:4f55 with SMTP id
 586e51a60fabf-4e3d6608462mr5076824fac.35.1796493022393; Sat, 05 Dec 2026
 09:50:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205172152.3142989-1-hjf3108@gmail.com> <179649173545.3305.17875935913926139200@kernel.org>
In-Reply-To: <179649173545.3305.17875935913926139200@kernel.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 01:49:44 +0800
X-Gm-Features: Aa3M54pB2BYr7vmtbB8baJoJkTWsds9DQJDCrWgye1vOdvfW94gBEOoReYcISyA
Message-ID: <CABOQOSWBFS-gZSFbm0v4CD3k8+sSh=-mYjat+_N_ORWakfvKqg@mail.gmail.com>
Subject: Re: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support
 for RT3883 and related SoCs
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 01:28, <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
Only the first commit is a fix, and is obtained from the github link.
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
Other patches do not seem to affect existing chip support, only the
new RT3883 added here.
