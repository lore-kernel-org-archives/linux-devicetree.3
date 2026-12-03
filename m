Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289879;
	b=Ez5IDkRfVdn2spM0o1/kYWJcKNtXLlrz/3sTDCOne+WrhmFw/yVa1vmvGuLvdoMx5Zzm
	 iaif4JSRgYKjKJXFlCOuWYl05IVUipVMmbS6ZTnUVZsDHxjyvAy2CKY9hAlEGD9+bkNVV
	 4Xq2+JLBh2BN9J6pse/DrsPMStlWjT6wjKDH6l5KSk3wSKUuuyx6GQrRWuqosmZ+I4Mzn
	 CFUclvLJ4K1f5zJABUmU6LmeGT0ygkqRqP+QlCUqtHPHF+YHhxbMJwsDBIXR561IshvEF
	 iwmKBHlJA8AT4Ki2x0Zka1UmuPzRVuhijsV8/OapzVuEfi+IHu9u0sbzokqFvRuAWIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
	b=Fm/86mp4BR8zKBbpKz2MAhur7GZEAtL8IaSQcmlRaASUyuIUnBAgoLcCV0ZaHoqmm0IO
	 y4qoNPMknn0x8sRTDVKf+kP6r2uZBuqQC1YihNCvxGah1lxfV2oJpOgq4gTjF/leQbmWg
	 vcYB/NmUwvp+erSctuyq3JFcMIjzDbIn7DfqlgO3tk2PjfcfrQcWcanagti8MilFkHN0i
	 24xwihenP6WWk7D3bjrKXQH9YElhPnqpQ8gpvdNHaPZysa12eAPql10VlEUVj2JbLIW2n
	 pgbW14zME4VtlHGIbMVdR4kmPtEAZITuEOhSiFOgpIS0YknwrQqHz8IWp88t7hsKaKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dGkSorXP;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE1C606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE1C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dGkSorXP
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5188e17487so1301921066b.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 01:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796289876; x=1796894676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=dGkSorXPDNHzitzd/39xHg2Uhdi21nd4HfPPlFXDk/I4ZyNk6G1z73rugK+WUjQt3D
         ikRc5WzCRoeYfHrYYvmtD0uUh9Mo7kE7WxbowvLWbudeyXS8ivl3yFmAQAaxBDhmvmLt
         XUQk/hxAH2r93o1uQ81FZAkwwX77xxLQ6ilOkyxzNylWWD+CGZygmqarSbvuv5+g5PL1
         I9lvZ3tPyLSwKr9rdkPgVBMGte9sdRKu/6YAMvPivjm/9FaSl4/Nd7RMdGEGPKl/JP3D
         VJXc+PwgpunEjhxG8mM7PPYuKx/6zMAoRJHYD3cIPDDc4gSPHEGlPKd6n72Tsq2xRXIM
         FtKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289876; x=1796894676;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=JpQWDDcHARtj6kEFVOC9MpNO7OaQPh5FaGmSaCRP9FsIuqlC228lyimWv0bA1g0Gcg
         2MkAkD/d5lfMpHX3UfrVF6ODPlK6bYIGHKCZQNNMJv6Yc4BRzoe1khhrrvFDOPaxtMKH
         5JIhckLDQnmDa7SydslbdyYoRWStDFB9i+UE/11/EHAB3BcVPow6PBlzY0D7ONNlYq4y
         pQipmlXKuLWHzudvlb9OqwYlNdelEW1/NqUvu9XKg6ty8e380z87Sx/9OVqECQWPwOCX
         xEmRcW6Cn+1TP4rdgwCcgNS7jzwdSoiQ3aKrGe8h1A19LqbVEyTrZntW9Lf/P0rWuy/Y
         VSjg==
X-Forwarded-Encrypted: i=1; AL+hErGXcK9UEPV0vT0qLSvp/NocNLbRw95cNp1hKlw/9LpExtEO7gNpjYaHdrjZzGipe76LKgANG9wAAHcg@vger.kernel.org
X-Gm-Message-State: APuU4Z9U/8ixY9VvSvFE09LKh3laVj/Gz+zjqZyH/JaMkrrG4i3b9fVU
	mWBF4K+MBYYcq+5arQbT5099w9dR3ofwYodtup3pVu3u5Cm26IBLV1c+etOe6GTb8j4=
X-Gm-Gg: AZFdTZdax9OWpoI8UQ1HKrtfc/Qkp7lvH9YXXbm4KfG9setEPAO5YaYjaxE6K66FGcM
	TBivcIK+OQ71eZT9+3wNcTeJMcPw8rIPL3BdOK7YFfGKqRzf7mIQm1ivkw/Tjmvhz4EjvF4X8xN
	cLr1brRxJ5pEW4oLSAg7KWqpWQsZvZX7IPTv8GlxDE9LdKctjmwnbXjFwggKo63+2AR72zUGfKx
	df/WwYbtGay5XePYS4cO10Eq6EotZioxG1VVZFNIPJ2CwBRxw96eUOiu/MaYBiHcPttWNR5Om2I
	ZVX0KaZHLqtzqZXHVPDQqopfk789ittpqlT23RgMXIdm30EnVsME8p3rzEHS2iwhxKl1UZfLnaj
	RSsjtgyJVjUaoaW+Cmt7G9l9ijqk33Km2xwcDK4tz+DDFNIAziUO69qXlZriYTlMHyD/qNRBnpY
	hEKBGwdh9HrOXCIR53U1ie2RiLhSofoYKYghkaXr3VVhnslzOEnrUK822xVgMwmumfGfYozWmw8
	1rlM+RZ4ydcEH3G7pllONGhz6XxT5NwYoodH1yHrnQ7ffNjxngQlG+8Yf980pIad1ECcO+vOKLi
	Yfkr8cYULfX+9RnWX4onnguXl1szylLVyNMgKdi98P83QaSX
X-Received: by 2002:a17:907:d8f:b0:c52:4f3a:bb15 with SMTP id a640c23a62f3a-c524f3abf8emr60257366b.19.1796289876676;
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5248eebe17sm53033666b.74.2026.12.03.01.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Jiebing Chen <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 jian.xu@amlogic.com, shuai.li@amlogic.com, zhe.wang@amlogic.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
Subject: Re: [PATCH v9 0/2] Add Amlogic S4 audio clock controller support.
Message-Id: <179628987325.3767986.4052177753363299532.b4-ty@b4>
Date: Thu, 03 Dec 2026 10:24:33 +0100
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=303; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=AKNfx16hXc5eXnomkHvLi7OtoqRNCeu7/aeXLmGLoLQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCpsGZVaqTLnDvffFgvT2ralUhB8PCu0+vOZnE3t/WO
 S3/j9H9jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwk243hf4lHdfFdU38Nk9yn
 1zoKNws93sIhWKpucyo0Ja34X0WNNCPD5t9/T3AZfHzClbf1nrAZ97kDV3yqxYyvL9F3exAlXXG
 SHQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-amlogic), thanks!

[1/2] clk: meson: axg_audio: add S4 support
      https://git.kernel.org/clk/linux/c/3b9e50f9b381
[2/2] dt-bindings: clock: meson: Add audio power domain for S4 soc
      https://git.kernel.org/clk/linux/c/1012408f2833

Best regards,
--
Jerome

