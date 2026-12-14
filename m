Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222762;
	b=RLHfNiI00CTbGA/dBgKGxIj4Ae1p0NzOBETlzJjdR40DlS/qocmJ+YkfkcPA2ePpXkNl
	 q5tcJmkZ6IGy6h4EsZfEaB2nZqCjVJLZKXdIVBPB5YoZHpobI+womRfILb7yiLycuPezB
	 e3fySVAb1+A+42Xl8XyLAvocRVO7Nn84ErPfURWDL0L2PpEloAflNpPcQij2l5wh4ErGE
	 n2w/+4ZoyCQUBNFKo5ZaQa8Z7Z0Rm22xf+wDA1+HLYBtANvwNzp1DID9oIOwZrot3Hq0x
	 Rx33xVr1y/eg+rFKLZeHDxjpuovD1S7lbPz+KOH6C/zUcMoP9eZHopuQFmzqTojpA9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
	b=PjvjRsEnyrYqJkeSa237EQ+enc4ABlWE9/yBcCkw7CxdcJijTCOlSVfgr4Cb9oZ1QrfI
	 lmNrRxD68q1FpPwZc+NEszNSQ3mhqpsfPk8GNRHSMCPFRU4P6nVCVQkmvAWSEI5Oac2gS
	 qSBowwPXHPjYzMntNFZkcz94Rt26xUcno7NMmH6RHqUMR89x8E0FZHHX9sSKkpzoOZwv+
	 2xoyXgYufkVIaxrTphgODCjlhkCKa4SxFbgWxfzfM7qEvwR2hnLZ8j7Qy3dgBsI3Ynljm
	 coHNdk9zZOprCyw4gfD/V6n+9HXrWNckphUIM5I0YM/4qQSUKSNwiPxbIouPXm/RYZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA8D606A32D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3066842a12.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 20:32:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222760; cv=none;
        d=google.com; s=arc-20260327;
        b=GZdoEcZ+cvzooEUoolRJV4wGYn4Ka9ZUREQLsfpZaawZ0PsEOixrVNmrrbXVHgrQaC
         4CJePGojnmIcp+0yqe++bJS6hRxMFyQbJrnDoymIqtkUdYsen5IBZS8UhJ3W+DV475DC
         dC87TNkO4+r+sqv9Y3vUtGxUiGkSKUMLPxx8jKDris4Rrj7OUQPKdbihO8dA7ih8PUSV
         3NsxK4MU3pYFalfaBsd07UYKIhQgvNp7fdMQ+j2ATn787wzINcyBxUoFKDal8LDGj34g
         p6CbEMybLUPq5BAjJu7LJOS750qKmTncArSeMPjvLmfglHmLIaKlsmt7OyRh7Xc4AmT6
         FSsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        fh=NHkEVr34fAWeGlHwe/ZG5Qhft8ltk7wL4CSjKwqFBTs=;
        b=MGmXHabq0FoHR5+MKpks/V/qi/d/l1O57xEC338FIgmKSP8murzN0qCJl6MCx0UnQH
         8JPMlNPJmxR+sBZ3wF/E8dwNppPaM+15uRaDmRcEnK5ShlptxXioN/N/682gfAiay+Jk
         Rv2eFS7EmxrXnCp6pfevIT8Ij+31cNepWxKVNmHK9IAU8CT+qfFxtNw9+1zgN9XJCMQ4
         iw4LKeaZkCjfMgW1rziD5ceTjjUowbBwKT4aIBxOfpBptZ76PUz2aSiXPk1Htqqd0u1i
         EAG7H6TxvJLIgoJ/CTRuaFDdRAkhEB+sY/cQn0mdjw/xozuR+Nhgf0lWzdEftIAtSJQN
         gXFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222760; x=1797827560; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=DndAeBOKhEB1CEgG//sqc2f6bKbQY1ALPqKrIexwV4YN6LixG0OWLZ13LYjaMm/cOz
         gsllAB4Oa09lW34JARRySEBzw7v2ShkUl1zy+j1lH+KQp707K/0ZpQcb3TKVwVaBGt3V
         E0RKRLsD8Ca3UY49w34e1MGsyLzJDKY2lN8ufYURWJ2SFGbYVXhSOuWxLT2e/Xmf59OO
         Y/ioBJ7RPcd+FLvKluZWF4f/wJCRJfZTX8q/lbk7+IFtWOiXvJegrbkS2kirsX8g9ynL
         U5T8900UCJE+mSsqYMzeMS3rbtIXbvzywjaEyeM56H2Ezj+ct+GYH8Te+ZCAxpiMSqTN
         Ettw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222760; x=1797827560;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=WAGvFwEZe8cLcKsadGqe3uCB5Ap4hn01TsC33OnZgiYIckncmMp6zdta1HqS9TWLGw
         UMS6ICETgdiJ0dM8a91VtB6XLdo+f3a4/A4AoGzjLhWITFKXgP+A9ISSJMDp00iiRWHk
         pKGUVQoH1wIT3HowrgbRarDylENtZWyTTBSUdmpmVOlyZGsLAkGhPVQOy/mo4hjL7ggO
         D1Sjty2MuxG/1AD1TVoZNNX86N2uU5DYdlcZVE7JsPoSdv1fEDYev1I/6eGyGD1zOwrN
         7DHSV5Nrc0QKGDEfg6CZRlt0syrs5ez8ZXua3iedinMARc2jlBD5nulF/i4cYMob6okl
         tCnw==
X-Forwarded-Encrypted: i=1; AL+hErFmO7AdHaZMAVsCL22ZveV6wIzeWMaeHaCXwHoJdoqjED/v+2VQ8c74BODYQzeoi7rNUhzcTsgcE/gK@vger.kernel.org
X-Gm-Message-State: AB4q+uEXaJUsTa40oLk2EH1ZSQxU7jHeqEYyDrdVV8xXzUjJbEnVzz9y
	5eEVhHtxHTOCBiZDkgLGpp8nEZkZfHxFpwFL2+QtcWiP2LF4buR8W6ns/2/gYHL5zrxyzsYwZb1
	IE83MQXvaiorik3/quzzshl1In2bUsSI=
X-Gm-Gg: AZFdTZfKb46wyedl1nvecwU2/8majBqgKfeh7rABB13hJa91UHLgYba/XHihdX1OirJ
	XkGGWiTBUg+FIxrteOGmHIrJKVBEKei4EIXmp4B/XGWhAfIXgUGFACRUtnQKMLSYwA9ClfMG9Xj
	mz/lq5045WObB8ejxXMgkSWS8mLfwd8SsBHCJK6ZUCodVENqkX1Ii2zL+Ex51FMPvIQRNna+o7E
	Id4NjqPpLPNAAwtUrAxq+CPvqyCMcpz5J2EGsxSG7knoQrPQ3osnCae75RkJkGGFxg9ZETkJGxJ
	gbL22wkKmCvO3pIqf/YTDWTZ0I6cUDjjN5tEg+Bcr6KBv1PEwMsq2EU2nLYTr2UOEDxti9npq13
	YFBUbQJCKvK+V8uczF+b42Zu0EogfEnrSy3HSlKZhiwkeMGy54EIAqU++hkI7d0za8X7NG96KHQ
	QzE1SGctVacgLq2/aH9l+a0YicoQEh
X-Received: by 2002:a05:6402:551a:b0:6ba:728e:2d1f with SMTP id
 4fb4d7f45d1cf-6c3c61b3764mr2265731a12.19.1797222760471; Sun, 13 Dec 2026
 20:32:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722016189.1367844.8269469647512611580.b4-ty@b4>
In-Reply-To: <179722016189.1367844.8269469647512611580.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:02:29 +0530
X-Gm-Features: Aa3M54rlS-moqTEHX9UxwAvuSgz2a6LXYtuojqhKRxA67wPNxSmVe3Zd3wfWtQs
Message-ID: <CAA-+ukJ3WN_jCmra_CN2SOoZi8Uv-kneSAbVeo55Y1D3dALEHg@mail.gmail.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:19, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
> [6/8] dt-bindings: firmware: qcom,scm: Document SM7250 SCM
>       commit: 6a303ed5f5d03d367491956d2c0cc996df75ef0a
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
