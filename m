Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274822;
	b=XFexTb1uDeFgNc/KHx2twPpEFpxjUW0T3Z2nynrn9tprNPDxvzafTP4E+Rdnb8QIZZkE
	 1+EnuwIdO/2Vbn20qOeUrGb9fQIjW+wAqpWTrbHVQzew4snaRVzuX9RwRVX8l9YaGH9Ho
	 aPJ+yUJ5WBCnoavwUPGDtlUXoUhumSrUv4DWHnzHTcn+v6n6ax+FGPcf5l7nAhwmbrlaC
	 4AwmiuqErBf/VlVhwhe/Z2yv2wumftCff6vZjrbivJDxs4MCBtEQW9INuPvFbHsjhbBaJ
	 udJrl5XcmtcS4sDRftJNt5JpPmH4XxFTUP4ki0Zyvyu7SHjAWa/G5LeiWu1tf4jbR3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ccR3CPnHJ9QtUkYQiqILdxoAS33YpmwgOKTuqyPu4n4=;
	b=Zk5vZSaHJMOyIvyLFq5RWMKYzd450AekR++upuOGBsKDH7QSZxF5L8a1y8jOZfaWfTkh
	 dJ8umodzzt0E+Vk+WOT6QtPGzMMb2HfIkb76liJrrqQsbuOf8ryvjP+PsrJnHwu7i3s2J
	 3Ewux1t3/hU22xVVCPQAuJkebHWZz9R8uFmylFfFjK+rW0ASUqe5H9YP6ZM66xxt8SxQK
	 78Ua+pVffn4XX6AOK8Vr1M50GpGjLqC8ke56QmnFe1+7pOUxMzcvoJuJJg5Hp9PJJ81g7
	 cBvQlItK2TIWpUIfuA0jYV30FCehBlLd1iKAjM9nvALOH5VpkRffZG+CRaTpfO2xzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vO1OH1l2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCED606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FCED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vO1OH1l2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1921793f8f.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798274820; x=1798879620; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ccR3CPnHJ9QtUkYQiqILdxoAS33YpmwgOKTuqyPu4n4=;
        b=vO1OH1l2iJzJGv75eoI314H/IUgxZnADMbrEe7Fg23dFHpRCxwtl4Upx4p/7PMeT4k
         ryD2zlxsR+oKogmQTq2pOc0mCL80Xz1AIskH10NFZGPNDEJ39DH8Cee9KdJSH4C3U2sG
         6JuaF3Crz8hefI9Nkd2w5AB9SgoF3ShFkX4unfh8VuO/CddvRlk5R8av1pvg1kyzGvcF
         VB/JUk8sOHB40yJ3Q27NY5F0IKdzZ6T1wha1gVQZa4gP0GqzCh/fQa1eRHPXSbvS0Aa/
         ICPL/I7NZzmtV28MQa+EMkrH0xmrqnZNx3f7HR8ehM8K+/aJYuHfx5m93EgUuBfBm9vp
         l6yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274820; x=1798879620;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ccR3CPnHJ9QtUkYQiqILdxoAS33YpmwgOKTuqyPu4n4=;
        b=2RhrLD4J9bGpRUzFji4lD6BzF0V8KMqX8rPTordhPQcHZVZLPqMfPSCjKoMGoiOr2Q
         e6+hq7DaKcXk/T0gyXL3NxS2hE8MUeUbEp1G1q9MAju9VGEwKH74kAipruwvIrrWm+yx
         R/8cHFbv9+fmqgF6giDdnkSy/+0DZyF7wXjmMoJAKMPPHu434dsK2Trv4AlIWOul8ctA
         k10t+y7JblX6q29OxgkD64NbSAk9KQotJMkD8RFoclbFixW/8IRFH61I1krwefbxA1XR
         +lSnbAoHpBoS6ZTFVoAKdBSPww+BR2pWJscdujJPYmPYRcqz5ZHutiKEM7ybnrnk5umH
         9M9w==
X-Gm-Message-State: AB4q+uE4KAV2bprdgML7FG2D0WGnK6cjtW02jLkssjY2hQGprZ7py3qn
	LAb6dyR0eegYK17ony1hKVKKDgyvoAS2UQXQlkDuz3lQHOR4g3qr52NxSR5APeYawTQ82Kvhq0H
	fzHmU4M8=
X-Gm-Gg: AZFdTZcI7chp2q5Xhj6r3ch3ivKA+kqIyd8U2GNwBImw1fujGA/ydlgZ6bO/MXoQ5Wt
	ZvAmpxaa67Mwj3Ry+qTBhbZe/TPG+2CwK6XI8S5FlldQyWi1DUYmdneecBwTHjz6OAw/Au1tyuu
	osFU6mgaB/oAIu0KxYFmOOPlUqMfbMGXAwBLM+q2RvncL+9JWYf7nMf3ZFSA1qwei8FCJ2M7nsH
	7qDzhda+TrZN9iajRe94QXhEQmi+SH0NQc6vGigOn8U/H0rBg1YmBY9HFDlReyF2fikJGxWe+7t
	t0xFV6j2/9izB1hp6E1NEF+IwJ4TLvwGmIn+/pC3YrkcclKZTw8dK4Y914CkRgRj8GSV38F3x1r
	hockkk9/O5ISAsuaCmaBBv2v5kD7tWwdaEwhT9CR0QvGhPsff2i8Qxb8KII4WyOyxmQFWPQmOX6
	q3kLZblD5tbJ/o9ap2DR7p62UkriOBxCQk6vph3JqIUC6tvuehh1nvbntQdzy9hnLLtdffZX2il
	KVcfUFHy51NcEAGNtao1iAywhUKqbu7XElnBL+v8cGxH3rf1zcYvShPsGMWIGoAGZEeQWYFZsSM
	rfyMzMp+mfMtGGjY5hozrKmR+te/8s8ZDx32uTmDujuxIrDbbwGiRiY=
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr12917770f8f.32.1798274820535;
        Sat, 26 Dec 2026 00:47:00 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm39114859f8f.6.2026.12.26.00.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:47:00 -0800 (PST)
Message-ID: <020876d84f45709dd0a808040010dce59f80ce5d.camel@linaro.org>
Subject: Re: [PATCH v9 2/9] pmdomain: samsung: convert to using regmap
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Date: Sat, 26 Dec 2026 08:47:50 +0000
In-Reply-To: <sashiko-outbox-288763@kernel.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
	 <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>
	 <sashiko-outbox-288763@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 08:39 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should EXYNOS_PM_DOMAINS also depend on HAS_IOMEM now that
> exynos_pd_init_regmap() calls devm_ioremap()?
>=20
> devm_ioremap() has no !CONFIG_HAS_IOMEM stub and is only built in
> lib/devres.c when CONFIG_HAS_IOMEM is enabled.=C2=A0 On architectures wit=
h
> NO_IOMEM=3Dy such as ARCH=3Dum, enabling EXYNOS_PM_DOMAINS under COMPILE_=
TEST
> fails to link with an undefined reference to devm_ioremap.

This is a false positive: EXYNOS_PM_DOMAINS can only be enabled via
ARCH_EXYNOS (arm/arm64, which never set NO_IOMEM) or via COMPILE_TEST,
and COMPILE_TEST itself already has depends on HAS_IOMEM.

On any non-ARCH_EXYNOS configuration (including ARCH=3Dum or randconfig),
EXYNOS_PM_DOMAINS cannot be selected when HAS_IOMEM=3Dn, so devm_ioremap()
is always available.


Cheers,
A.
