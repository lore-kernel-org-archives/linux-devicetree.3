Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206693;
	b=Id6PkTioXswvp/lhAflRTN0oF4TNeviPyVfxBbLalchkb4cHTKm4OlcVaccwSgI+J5Yx
	 FWoFcaCSt4E9WUNJeo7UepRo9CuX4cwIYxqOotX7QwVW3fjBxphtX5+MRiH6QN4JsFxIU
	 samZnWaTeS3tReNQn68PrN4eAWo9V/2eapWGvV6eAjwJWsYoclvObp0r+UM0NC+6m/MtR
	 MqmOCSMTg/7LW17JDY79wG5/pw3Cqnk9XkdHl8JL4rToi5snmocfw+GCSXaUbpz+0Hfh4
	 /U1VyD/gkev+7UGQlZYa8R2tgt7dJcFxNMTomtzQcy6IHZvZ5E8yNr8BhPuiUUlSPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
	b=PszW5wOhqiWTHVoJSnUqNM28JQFnAHxTvXx6D/SU9OfXUkfZOng6F8DI6NhHwwR9KeaF
	 ia0Y7SBYbxNijXrlM1zskJMbaCitogZEb+i5SqpYHUpYgprmqk4bShsR2gNjzA9WX59Cv
	 Ajsd9cwa7ZPoCO2d9EnBO9pylsUk6hQoxAdJKjNknFe6eAdf6IfV4mmbGPecniNKBglLM
	 59/8c4u8LDwpCW1/eTS7imXq3YjaDedjmwUhqggEsU83t4tyyj/LZNMBGy/Q2pJKJ3DkW
	 tKgIIcTjtBftx2pmQTYSMlT4g9Xh0VugzIimffScG71on4a9w9x+dAE/q1RgTortfCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5IpXB1n;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6A4606A330
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6A4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5IpXB1n
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so106088585e9.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206692; x=1796811492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=Q5IpXB1nOqCXAiFpcA9Ip+G/NyxP7UmnL4vuI8M+guxgyEvzTAGSpZitPiP8DKK74T
         sfcfZ6BQA59d2zW2ZQzDEc+3sC3pmrfSFpozU5Xkyt8BgZV3WXB8Vt5Vy0ehR3CISnj/
         V62rq7hKeKZY3K9Rw2rQZlX9Fow8mfuLJrWfrYAPjHR4UsjQ8Jy41114YJGNuk9E2WDD
         9D/HvryoXqXS8cicBVKQCN1JqideMWOovhXuW5NG/KKPvledTKLVqc1J5uNOVdz7TjCU
         tYZxAT6i/okMhoFT/JpIeAZMgcQAfFeL7DgFWrH2KjPjcobLfO1Ac9EwGwzV9CtSY1It
         TA2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206692; x=1796811492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=WPsRw2ToPR+JQG5NO5UsaD3rpA5vx++/x0OzEJpn8eNSq+EkxDmzsb5zpbLk4lxvYh
         rwWBbKIghe5ljdAyEOtKSUTf4TtRLH5ZaTQ7u0kqMDubKm67HhJ079xh1dKuxrxaTzhX
         vWZf4syRmKF3PCP1mrkSBQDgb27Ym2+bopL54g/y9TB0TcbQ/f36+uQIUZ1Scn4nhucC
         Vk4DQHO4HKeyDGK+OaTziPOBTuQBKymbHX1CMcLjxYdVJpTrWKgdLJBvgMXiRIvyAv2x
         n1NKVZaUvERl5kThJH9Q2Ilr8vwRPCAQ1Hn4PwIFf/PfzSwkcGN0aeQuFN+XT1tUR/2Q
         9bXQ==
X-Forwarded-Encrypted: i=1; AL+hErGvVlBzGXFPywxita/hV3LJG4VYUgXe8H/52mHvM43m94SRCCSXghsIpYcXDkW7imWC0XIYvQFzNsee@vger.kernel.org
X-Gm-Message-State: APuU4Z+WoxAyq8JkVMLyK0XaOUOeqSwBLtiKbKqMcLOYGMXaLgoCic6O
	K4w1NyUTu8M0PEQLSPyp2OJwoicpgxCCr5Q4VUHCxYWtrrldg12QM+00
X-Gm-Gg: AZFdTZftbfggd9jiHzkWVS94JSD113R0TXny5RO+irrHIOOO4rckP87d4EcKzPhWLR3
	qyPdz/IFlhMhf0sgnNPv8k6ME3w8h3xwyAHlib3KarUx95NgGzBD3z2U3e0GINeQwJdxuIvYwSQ
	jpaAvL+H2YJgfTBLRNY8FpYt0olji4rE+Gx+8MtsoXvSUgdGUvl4YCisqAV2w2TMzYn/pRWYgQ8
	slw2Ce3yrmLXkxs1WG4P5uj1SOj2HP6GrfjYX8Fq4EJxQAAdvU2p1dxvvxTC5qM+OqXSmvxBfC0
	oLF4wcagfnMRrC7yriB4+FRc33ECfxMHPS0525+0FJwm7eGXBTIPxPJGmamUKjec+fjxDSKjUVY
	fX+fxNV7+pZO3Z15R8a2k8ryk9HoqT7YkoblT4rzNyoPSlf5qMc9zELFmMG0qi6/XJJhdAEiJ2q
	cZgo6sx3LVj0XdGHsqnpXazO5cRE2bg+sSoXzzqKT8vLNNeTQMorpxbAgeWaUzHB2e3e76CVEti
	F6WwNa+LQDf4x3SLcLt6b6GhIyrEAFhoyeQzYlQRpHvtjYUhs6H2KLbE67W3wzOmTkXz34LVwHB
	ZIifLiYxRPlaT7w1mUWASqGJa25OkEcNtqQnHlnR8bNQzA==
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr856749115e9.17.1796206691699;
        Wed, 02 Dec 2026 02:18:11 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm430354255e9.4.2026.12.02.02.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:18:10 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v14 00/30] crypto: amlogic: add support for G12/AXG/A1/S4 and misc fixes
Date: Wed,  2 Dec 2026 11:18:09 +0100
Message-ID: <20261202101809.119906-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
References: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Krzysztof,

Thanks for the review.

> I see here two versions clamped.
>
> Do not attach (thread) your patchsets to some other threads (unrelated
> or older versions).

You are right, sorry about that.  v15 is sent as its own thread.

> Incomplete DCO.
> Also, missing sign off.

Fixed.  I appended my Signed-off-by trailer to every patch carried over
from Alexey, so the DCO is complete now.

> Honestly, we don't do this for each binding.  ... clocks can be after
> interrupts ...

Agreed, the "keep standard property order" binding patch is dropped;
clocks are left after interrupts as before.

I also went through the remaining automated-review (Sashiko) reports
against v13/v14 and either fixed them or checked them:

  - fixed: hasher double completion / DMA context, per-flow completion
    initialized before the IRQ, key/IV descriptor sizing, CBC IV reload on
    every hardware kick, per-request key/IV buffer, algorithm pointers
    cleared on unregister, and the bus clock is enabled again;
  - not an issue here: the reported key/IV DMA length (ctx.keyiv.len
    already covers the CBC IV) and the sg_virt()/sg_dma_len() coalescing
    (no IOMMU, dma_map_sg() keeps entries 1:1 on these SoCs).

Thanks,
Jose
