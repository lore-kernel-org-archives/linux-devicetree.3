Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031674;
	b=a+5N0gls1+o73n5fO7V5bnuc6KE0FHR/SSnTwqBn7r3+9T2IcE+koe31A0se/SlwVpbw
	 wtABs06mJHS/+XwU02eO+RX5co0PS8u6Avx7Y8HGMRldXrsT+PJ9vCrP0JWNNuX4wv7du
	 +MXGDays20ORph3qt9ZUbAQruRmlFVwCK8+oZMGBeDWazJbi+EP1x8vHGbDjuZhmkvDND
	 pOslR45ZVqWxP+KEVWiGoBqNzTq6L+LrTuOgGaOH4xdzuy+f5ibVsrpjsEddCmL2/S7cT
	 LSeMQCK6QghLYa1xAbhEZJg7Y9kS1ntJcv30OJk8zj7ZhNKudGbKEPt0ZG3oKTzacSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Tc8GHCNrCve4IaUt/Q4oP5iCcnv7u3evJkPZlBCaDB8=;
	b=ZO8jqVDaBDp/oSl9kS9+v1d5UFhiHw7gz4sr4adiu1QqZBUce40Zey1DgTL7GffogKUS
	 XQIHnEQpNQaneJMSR3U2fPzP4KewdErlWk0+A0meNebcNWVNQMq2gUOot/9Ej5Z/GWv3r
	 Iij1hmKh4k7TirU6WSVvlpO2d4N12K7WqCvOnQbF8oB08qu+3YGys7/87WH3YLu74+68m
	 ER24IXsEXHxK3uYP9pcz8zylcCtxiT2FDZLeAu7NKLsBidWCYJddVoR3wAeqYNkhSzz4u
	 q3eDvepwrYPQQV6d+gdcpPvJPEzFXaN9oDpi+8zejPUgYwZUg63FuIqtn8ih26Dy5Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fy2EpKz7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAEE606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAEE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fy2EpKz7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso53853865e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031672; x=1796636472; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tc8GHCNrCve4IaUt/Q4oP5iCcnv7u3evJkPZlBCaDB8=;
        b=fy2EpKz79g36+VS4IbJhq3dx/6+xu1ieIbapiLaXpflPjNUwtV4u5OPZ26FPUiD1oP
         fJhX8KzARx86Wa5WLBNoJbiMCHbz7kmMLj6rVDBUmF0r/akJN2BYiuC0Ll2FLQBZvxeT
         M2KAo37RRrbvkzvN5mNGzJj9eEw6y91vZYPcrtWWpWRBn/HCn2bXbPas9Lgsoe1KQLeC
         XvQysLBilT1fS6ToN2MV8eNseacgNiWSWZsFh3jaXyHhj/HhELexFQ1cFhvUWAK/MyOw
         Ffp8gJkQpbfJl6m0YaJV10B+nLFqjhEx0D/rJ3HKeKKmJ1eRpP/UvQtUixuuvVozEW3A
         nj4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031672; x=1796636472;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tc8GHCNrCve4IaUt/Q4oP5iCcnv7u3evJkPZlBCaDB8=;
        b=SHp92LR9OefraRMO5Edno21Ed6Hr6s8XctExD5DZ5wZtWinE7NZLFUE2BvuUC9FXZl
         eKqaXwFrqznDYAV8OPJI+tkTJglFdZTPluq9KGZzx1pIR0wkm2Y8qYUZugGgwnbqWVjc
         0979y9PFeYMb+7o7X3TRaAtN4FdQRn0wL/RZapS2DqjY65F2qsVE55eNAVVsUgoltbOB
         eyJrJAxQMVczbc9GSkGjikHYzzn2fLISaF5GM5eW21bBqWoPV0P1/EYz5ULMi8l79AOy
         2qLO1SXVKQvE4VMb9nseZViBcAcaSTj6OA1KkhtialxIyY6X+OoaSJOPFg20UYeiAZhq
         8whw==
X-Forwarded-Encrypted: i=1; AL+hErE02CnuRLLPh2Pv6A6l+Uj31PCemMYuGx11H+dgsZ7ZySw2eLDCeRALoAlpucRUUUFeEV4mEjnjbZnv@vger.kernel.org
X-Gm-Message-State: APuU4Z8u5uomMlH0rp26+MhUB4XX7wMZoh7KJ4qRELTMhJ2WgKPi0WV+
	wxT9Doyfg14XbPbeS755K2xsz7FiGCXis9hpt2CAClCqqbcHHrWTQdoX9tgn8e/umck=
X-Gm-Gg: AZFdTZcjAACv7qwO4SDIiUB18fU1U6K2HpTutspH7X0k3mXZeuhPvwjO+bIGORQW397
	ZU8yjZZp8xpf/gwo6B59MURvRuUu2TmL8eM7TDXMLckwWCRIn+iD8QDf5fJRD/mgrng0wISPDC3
	OwCPtDVzas+k+cvq5HxNcPEn4SvtG87rhx3k8H/Zrz5KOFu/baTiizyEXb5NLWuL/hXjiEtjjp9
	cGY/TZILcX/9ouTf+wuqTGd4yxobsEp5K/Wlp2cj+5bYATlVOhlTWvEFfj9l1MZ1zmZ90JiELai
	2utlvZGd4Had3bI1T3djVJ2Aix1P8B4rGANcIMCyVVGNL9Xg968i1rl+0ZlVWr2dtSZsvRwLNRD
	CEP2mHnJyYr7eVcYmzqpgiKFoWuO8G4hY2I3o8m20gaEbszTpcYUa8mDYJqknKZFA1M+F7PWUzZ
	q/tgxmcWOtQSPVtWW+cO7rLobvn/7qSb2/ECL2pDrQE9dzDmFO3MVjxcpSf8nJ/FHhjd2RTrUih
	jeS00nNegByoD8SJEaQqtz75d8wyF/sAQYhqZb/S9v2hnINd9jtzEekUXHPLQIX/MzSsSCex33O
	lnsWXYFxhD+YpQzLU9iw8R2wcv3pesdK6SK9Bx1AQX/OBytjaVIJMYtH7jnE0MD9dqatxQ==
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr655933335e9.26.1796031672373;
        Mon, 30 Nov 2026 01:41:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm901879105e9.2.2026.11.30.01.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:41:11 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 0/2] A proposal to add a gpio-enabled clock driver.
From: Jerome Brunet <jbrunet@baylibre.com>
To: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Jyri Sarha <jsarha@ti.com>, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, Vyacheslav Yurkov <uvv.mail@gmail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
References: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
Date: Mon, 30 Nov 2026 10:41:09 +0100
Message-Id: <179603166961.3729322.2241747840642770671.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1313; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=injpDI/lU9ynHzK7EHuePeQfIAx6kzKsFT91Ed6lGzM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNm8LtteL7o759eDi9tvyXY3hUmvS110ZM5yl3s1bktP3
 T27dHP4ro5SFgYxLgZZMUWWGu5q8XeSWl9mTde5DTOHlQlkCAMXpwBMxHkVI0Mbr+f3mb9tBEQT
 P1TLbvjcKPmJiWtmpYjvK7YNX9qTL2Qz/FMME3XpffFl4rNq/k+fBd493t81zal4ctC1rB3xf7h
 u3GMBAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> A gpio-enabled clock represents an input clock, which state is determined
> by a GPIO signal. It's similar to a gated-fixed-clock, but GPIO direction
> is inverted. Consumers can use the output clock to wait until the clock
> is ready and only then initialize / access dependent peripherals.
> 
> The usage example for such a driver is when peripherals depend on PLLs in
> a FPGA, which can't be directly accessed by the CPU, but need a GPIO pin
> to check whether clock is actually usable. E.g. some of the IPs might not
> have a proper split between registers and IP core, which means that if an
> external clock and/or PLL lock is missing and one tries to access the 
> registers, the response never comes, thus the CPU stalls.
> 
> Signed-off-by: Vyacheslav Yurkov <uvv.mail@gmail.com>
> Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
> ---
> Changes in v12:
> - Use new devm_kzalloc_obj() API
> - Make poll-timeout-us mandatory, use polling inteval as a max of 1/10 of
>   the specified timeout or 10us.

What is the reason for this change ?

> - Remove range check from the driver
> - Link to v11: https://lore.kernel.org/r/20261121-feature-clock-guard-v11-0-00c633a667a2@bruker.com
>

I had also asked to wait for the DT guys review before reposting

-- 
Jerome

