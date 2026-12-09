Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824975;
	b=EwRb/LCIzEI1pZqvry4IbSuEsZyi/edJy327TTltZb2R/yBDIkMXgKDGCkOGqmWPuzAS
	 TIUF/jBUVrhFZXtN9V7Xq5GZ1CjmMykVznjPW8YGcSQbumTzHuDDBKZubTLMGap/htuW3
	 /c0LT71bAaiENiNlI3tnVkZqa67r9G/xuYFoOgFhFA42tNu0qc2FM2qBArfkkygxHjBNz
	 Qikb8rMv84iwlh75QvRn6gPFjRzFOL0BogWt3kY6QoDlQVMnxCF3YpEfnJWEGqd+7uoeT
	 Vix1/bhKYctbE9fWqMqYE4Ew5UsTuhClq75J7YgwP7qeP0q+jpc+IEPPkwLaF/KyX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yGN670qIVp3VAGMaNv6LSkHTG5LDvuuUxDXBqM1RZIg=;
	b=cPv54yUlZrbxSGL/4Z75iulSCp7zovigIusNiAyUVWnNu0LOqMunXOg86UbsfWL1Grx4
	 77ReLHN1loop2ghVJMXEy1NzDwqA61dttzMBH6i928RsRslT+voSSbnK1GdMf6oaWEJIM
	 h1VZA0Xj3j5j11LMzJN2U+NrOiE6wKMvcy4hlow42yhn46YsjFkgxLifMDUPq5j1XKcsX
	 uyK40XNsjdHvBBeam/ORyOSbRpbGDoht13gQX4Dy90rgcCIEZ8NyN5IRc6QhWVUXL5t2p
	 KNQdHl5VsthIeUD2UPfFGw4Z4pj87Y3dn6F2unLUkl8fncxpj+7pdN8Ecn3fWabC9Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="gGmIz/Ts";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62787606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62787606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gGmIz/Ts
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so9578515e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796824973; x=1797429773; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yGN670qIVp3VAGMaNv6LSkHTG5LDvuuUxDXBqM1RZIg=;
        b=gGmIz/TsnipU7Db7oD305jtjL9bC0utg+4cUjHkTbgD4coD6gDP0L/0TMMEptJZH9P
         WELLGd3n7raEcHvmus/NlPG1b5Dogb14ilkq2xI7Pst0shadSbHI2Is0AcU2JTAXxAdE
         lNGhmFUTxTMz9iCXPsDUn5mBA0M9RYpm4AkrBUVbKk4/vc/UOFj/Gy8nGIXHux+6VKTQ
         6FKTBccDPDZi/VJ4E0lQi5cfGBfL+JaqG6rZNQX6PtPZo5ZEEAzn9etcXS4bjRbYyF1T
         H6LZhj2Zv7upXaRqhppcQZ6P2ObI0wqvJyWDSZbvKzuvQGPdmo5IzG5wMPVUZ3hwKxpu
         7byQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824973; x=1797429773;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGN670qIVp3VAGMaNv6LSkHTG5LDvuuUxDXBqM1RZIg=;
        b=Qshq8K3ixXH2FgcgaLC7kMFSKCqY+mIABpuMNgEssOTgAl18cvpv7aFwx7corFFkG0
         AiqgiFONPeCD4/su4S7yluhCU8QigFEsho3g1aiqbREbllZdaz46dG5QdX2w1DjoCnGZ
         FSLB90YdTjKVS9dDvcJC1qesMGCmwoDLUmrGty+3wAA7YuXjCX/aaaxTnGUssqnKe+yb
         WrdhnUJmipfCMIQ0+WzSHIELWqaIb4T37c+E0aTrhI8PN+dQeRjMFu5ztnBqyTwpAj1I
         f61ti91O/Kf03D+Jrc9SFc6578zuxB06ABsiXMxhcD2J1M8Qt124cgKFEuYa+N8PtQCy
         1i3w==
X-Forwarded-Encrypted: i=1; AL+hErG6E78sCSFhyc6UFoqn2YjRpVcZ/IjcQ0zm2u5Gy4+A5tGB5V5eLUpPUuepF4DbJUM6blzn0BlB/WYU@vger.kernel.org
X-Gm-Message-State: APuU4Z+USgGyLQRyIfSsuyXN+lqZq03vXFyrikV5Zz9Yg94b+nmVyLfl
	T8Odvi2UMo06SgTEtCSO1S+8cQsiOsMHWSv6/rzwsM4l91qwbnP0uXFZsOu/4rK5K7c=
X-Gm-Gg: AZFdTZejuuT/84s/vVy6i/7Ue+qtoJv/+grNZqSFxDDuC1kMmmOnUwsyxnN++vq3xoQ
	5V1ULHvOmh//ZZPgmWDlDaiDcCndlV6EoY1tw7gGwOybwNS0R1uIwBkUuHPioK3pY1CvC8tu6Ra
	Wp/VAqj1JyNZsPnQCO63Gfqp9RjCzeOAlacqROSA3N5z20bty8QOyFFslnHGRoqzitiKooM9Gf+
	UoGCJa8DWOqKlcDf9fAhpzgXmpX1vbwAdD4g4sD4LkQYMQSo2AD113yzqNLeot8K5voVdX8yAEA
	1RKXYG/Gs7/wi/dkRf0GvlG9L9OqJl1+Wozcx3ng3yGxECtkgPr1Xspn/expdDoKOCphviJS9L9
	PKvf7I16Qx2PoEjLU0EKCiec/0eciyhWF/HUhZ9u55DZVk7yth86xm/1fen9XOH+Y5MJCJPopvU
	4IfCc7ghVzd3wEVjpqhSHv8Y3D9OJfuFvBBCgZWM81rspM9LfET2SIVEyIEu03CBCk+rbGQ5tK3
	oz5YF3TK32WBeYZui9hJXdHYT7Z1evimrmQXYrmNKTBPYr9Cp7urJ1m4lniCTbJiulIjkP2c50L
	0mac/SSmvdQ6QKfRP5HvjceEvfqwPnC/PuEtWKX4GQIjD6U2uog+HOq6Qa69rJK9dh5wzA==
X-Received: by 2002:a05:600c:674d:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc0ec6f8f4mr48685785e9.0.1796824972777;
        Wed, 09 Dec 2026 06:02:52 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f16bae3sm37551875e9.2.2026.12.09.06.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:02:52 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <29dbd070-4df7-4a4b-9623-93fb425256f4@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
 <179631186463.3767986.3442138496590879190.b4-review@b4>
 <29dbd070-4df7-4a4b-9623-93fb425256f4@amlogic.com>
Date: Wed, 09 Dec 2026 15:02:43 +0100
Message-Id: <179682496330.3916230.5528377883562741468.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=658; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=2/ZkQ0fZ9BzTsIZFDnSAEUhAd6JZ8Dvthv5yMA3ViPU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmS8c1sUx/8XvKKYeVHb0G2iJOLnjz+v+V4puPn7ypn+
 rN/74370lHKwiDGxSArpshSw10t/k5S68us6Tq3YeawMoEMYeDiFICJtE9lZHh58O7W+Z0cH4+d
 79DQbj97PnL15Y/TD5QHFPU6Sri2rlNlZJglNOtcbgrL37PzNmVL/F6n9pj/2KbdvVeV5rzkcfv
 /xpEBAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-07 20:04 +0800, Jian Hu wrote:
> 
> On 12/3/2026 11:31 PM, Jerome Brunet wrote:
> >> The pre-divider is currently described by a dedicated n parameter,
> >> although it is a plain divider between the input clock and the DCO.
> >>
> >> Model it as a regular divider clock and make it the parent of the DCO.
> >>
> >> The GP1 PLL table lists contiguous multipliers, describe it with a
> >> pll_mult_range instead of a table.
> > Fix the description
> 
> 
> Ok, I will fix GP1 to GP0 in v4.
>

Hey, If it is just say that you will do it, please don't send a reply.
Just do it. Reply if you need to discuss soemthing.

-- 
Jerome

