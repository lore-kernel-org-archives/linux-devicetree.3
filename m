Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315137;
	b=eN2mnb9s5Ay/rggad1Czp/zv5cKmIlCcG7K9FJWRk4e1Uolw6gF6Pe+ckfs4TIODW6od
	 9VHY9YlDUj43WJbNhF1s+n6IgP+itc8/slO2F3UiN7/+Hh1sDuPhaJMc+hpH74pTApOjW
	 21hL23t0l4ViEhcOnfijoyCMtViAn4C5QfH4mVF0uH+jNtTAQuS+/9HuIRVIOkUefToBg
	 YYuwbBsX2RsO4/3UBGhyezx3bjlKV8kjzpEKB8l9/PTwIIUEZkOLvOoahPO+ZadcIkBho
	 +zfcWCbgWWnt1/ngcxlYwBa02gTezZ32d1qYKRxVkknwqBFLkegv5Ry5DQ/se+yhTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
	b=nLkZL88O90KNVWcznr1mKtgPKRC+X0AhuxpAk2JbjBI3kfi8TZFJvrQJjSWVJPMniPXz
	 Q1Lfdex1Hb5lUL4nigf0Qr7Au2gulFW/u3rtUzR4eIgK0qSFzcitbkkYGObM3W0wkGyjJ
	 FIANYjAR8V3arN04jyYIYe3CuTTD4WHEtA6tXl+odMiKHgY2UJbHWNichA/xnnYkRw0Kp
	 BlhGWTbAvcCz9KkvgllIGNAAEv5LG/wAhId0wCSqJCBs/UUSir3fAG4q9u4Ykx49E9Vo7
	 UiEQiw3fj0vd4XDS8MaK4SCD4ZHlqRwXFjIVv5aYVQyPkXabq5GB80N4elqGAQYw0kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="za/x03Zl";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBA8606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBA8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za/x03Zl
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso102739215e9.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315135; x=1796919935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
        b=za/x03Zl/rWg/zeaaltVFw4CVoR+P+pbItdMTq1Fgv9aZIPYkh0WunEmadvwnt5FZ8
         2CJ+aKfr3VzAHNn+M4BqJSYeESKLRgfy7ZvkQIPhjuXEHn2r+YrEcP4dvwpfk20wfmdR
         +iFG3W1M15/jq9gwwQwCDD0qweVlCPeaMD/anIVX+SrkREgys5+R7BgvZVIH5z539RdI
         x1n08OnyVKSF+/Pz1vgVfKZqRVe6uzhkT50lkqIDPQOXfD1O9bkOJP3nQuvlDWsCHFQC
         slbKv4ZssEA2bZ3Bky0N4vT/y/AAdKocWgWIGW294HoodH5Osio3Bm5FKqvGxyiUZktg
         bRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315135; x=1796919935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
        b=OyJU2Q6K0iqaA9+EL7J1td6bfANIt9eAaaeHeCQ3M6JShvZt25Cx1F/Vas40d9dB+r
         J38rHt7Dv5+D4IYnWdLzAUPyxDdjh3Aq8exjmNve4Tv2EQn7AvMUYzbte+CicjKxFdgw
         kuGIjOmCfx5g6OwPrEVKlZiScquLKT2CHIhilI1C23qV1oyYXKzGX2/tdpE82Rlo04ZQ
         WeOIAB1XVSQ4MAR4ZVhRaoyGZOojrDEbVKObScEM1pecd54ISNCmgchZekZrKfrd37IA
         JSsLlfKbHfKtt8wUYYuP9Eg9ijKkW/vc02VIE+Y0uQanA4d4VVfeBxURwnYO2CVQ/c2l
         j4cg==
X-Forwarded-Encrypted: i=1; AL+hErFzKQAqvXP+oDvky9Y7cyCtWmt57/LuPPUmR1+rUALYSOLUfuD4RORItLqkH3Tjg65LNpLc41je//ks@vger.kernel.org
X-Gm-Message-State: APuU4Z/fgMMCtRILE16d7FV3EYpaiHZSXasiu8NizDBzjLfa0WvZhA89
	JQAg51kRrgZluKDdIR/Oit1HiI2u6VxQ/dDHnliU1t10Y7BbpnBwafAH
X-Gm-Gg: AZFdTZc5OzyHyWJVlS0quXrmN6sFgXlCnzW7QiNKEEZZAmtZCxSly2d1+1BM2CeHVGe
	dsOKFXBWr/tlsZVMWbZbPPIpxZZr0cRcVcHwkm9LYagUdf8LIKwGznBJcMDx1lX+IefKoTM/U/T
	BwokxuMaJ8pU+8VhOTJfHFE1AHi8I6ce4Ri7/x1OqujBKMXTZHFfawvAK0f1acdqESoozSw80+a
	p5o+QTpogieZQK5D0bcg+JmaWNW0D7CXMffBAMkkwFsZIb5nYaaW5wi03AOFO/mhHPJGzJEN3jE
	HzQgtpRd69KMfqj9asoYIHDhhd+ZM9WJ/VmXOGX+uyue6Tbf0QY7nKuPiP+jAlvogEu25I02pyi
	mqyqYg8xdMl2vsZsb4aVxMHbGh65TQWdGE5/W9ZsCvYvETlKon42CAamcJzpRrAyenHXc5kS4t3
	FqFW9ElzEnHpifMtZZ/D7vrUdw2ZTPNSoWPmD2jCBhAxllSvVOwSN3XLFoOw6PE3AztAjJUdprp
	Sl/84hjmNvhxhvSe+AEezWaM4fQdmC6Ffrswscv51XHueH1+5TdSfs9KWwkyh8ktHzRmg/ZU5dJ
	QQQmNaWUZm/GBJ1Bw2iosmCUTdnGYq77nXGDnuLjW7ih5Qu5t/7v+u51
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr897381365e9.17.1796315134876;
        Thu, 03 Dec 2026 08:25:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f3e6sm87241495e9.7.2026.12.03.08.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 7/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 17:25:33 +0100
Message-ID: <20261203162533.2867249-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-247848@kernel.org>
References: 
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

> Can switching from an MCLK-matched rate to a PLL-derived rate leave the
> PLL powered off during pmdown_time?

Yes. v2 handles PLL_EN as nau8822 does: the PLL is turned off and its
frequencies are cleared when the system clock is set to 0 at the end of
a stream, as in commit 390cdd61a947, and nau8810_set_pll() turns it on
after programming it.

> Should nau8810_set_pll() clear NAU8810_PLL_EN_SFT before updating the
> PLL registers and restore it afterward if it was enabled?

v2 turns the PLL off while the registers are written and on afterwards,
as nau8822 does since commit aeca8a329502.

Mehmet
