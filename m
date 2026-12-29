Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551104;
	b=wg6mm5ZHiA4+jK5zHUJRaXYbUPjKb8K1MNT/8I3QWpoxJRS5VvSDJn1vHZRoakFiaq4Z
	 LDAIeVb3ggUVJ9uLXZI9UM9lMIXfQpmhSvZqyEBXd/Ctm4O7UnJVqdqF34cW1+s0B1Kqo
	 o7/lco36L20f9muIk32f/rdvQ7O5goE219ZdICiLG8s05aKhNTEMhDPUx4WjHn30Um/iL
	 1Y0/OTmQgoiSic5pFNKyxLjso1LxAY0Ezkh7lTN1Z65xW+k9vMMlhHa0YCt1LKDLM1BXf
	 nHX7Uz1OdA60CxLBEohmjMFwE1NNuNHtDs52a/di3B3hPQ/UieA9t8WhIBiWAL7J28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
	b=ZLbx8NpWj53ECGbM89xs1k6+43GblH7wdGFeS+fAcBmfeeTwTTwQFb3emSAqm6fQKyeS
	 BBCYo484Y99RBKlhQPe4qFblexApvKEMOm+UW7RsldKi3xy1bDzY1jPWtvM571LAvOYui
	 Vwna6Bf5uJfOk1j0w0Y5ZGUQIrZ9dVvOP/GxqcMNvbUAWeUf9iH+INiAdgN8a32WfZa7+
	 eko7MjP7D92BXcHdb4Waap5FpiHaPaReG4DddD92xf1qdqZ3zScZtQnU3ZfzhzhqLIGeZ
	 /fx42HZ4Yzb8DLpw156PxOx9AmSHe7WU56ISyE6eH8/1mbm5XyLWBcnI91QdukYdG/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hE6bAssU;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D01F606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D01F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hE6bAssU
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so3961089f8f.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798551102; x=1799155902; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
        b=hE6bAssUrt2jfqCY/xafq+g+bi/pcWLlZ7e0+liesJSYYKdfTAuBSuNJlZLI+vSBdy
         W0QfrATKDxdssYywRLB/9JWkD42qKRRj6MGCRsBqO1K3xuS8FW1f1Saoj+3PoIyNJ3oK
         oMfFEw/F5VAlEWVwalDi4/5BrrT+pEdVPg0DqhPrmVMLY5gARe2CQa48qyRsINP5gZVQ
         /60GC5R/BZaNZWfi9h7EL2E+e4W7ZU7UUZkwLvRJ2pUncisi/0OsAQpCgI6y6IHpQxUS
         0ikYThZ+zyouf/sb03B4EoAXnBeJmYudKfx68k+JWq+mT+YDCRztq3UYCSzQFTzju2mP
         GYww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551102; x=1799155902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
        b=bA2dmim6ASuqUURyBbkssERJE0XmH2r+/U8HisdIhvbRMBzqal5hppS0VTksd/blr8
         pvS9nQXVCBpan7r1zPbO/TEmzPHtfeVgbPl6BJX2A1A2Zj1MWknF0dEufRdfF5E1562g
         TewjI3NyyRlhflvtfu+1wy4Yi9j3h4EYoCa5PJxpuEraG+341/55SIslhqqM3FNv+67k
         BEoXjdYlyYOXMIFxKqh/Yy0v+uVzfXGgZxtgLCzPsc3zEhd4qwnQ+dblj5njQCpCs1t5
         BtF+WxHheJMq6qETYkAsd5oUUAjSbJ1BMo9yN861OIwdBfpR/4qs/D/1XaxGBWwgRmuL
         fGNw==
X-Forwarded-Encrypted: i=1; AL+hErEcaH1znq6WJcLxcAQ2imWoOERdJv2CjqsWCTKJmGHAPY4qXC6orkLzVk0FWVSbAkddrUP7oKsLOf8K@vger.kernel.org
X-Gm-Message-State: AB4q+uEEyi345ePBnBfnd43+jHy1SUcnXx4hO6kHZyES3Y6Pt/507iRq
	lyj5ruCAazBCEbGIOvNOIDggmMAIcfMqPGhHkNV/JR/s7RPoXLv/QuregmkUSkj7kTc=
X-Gm-Gg: AZFdTZc3S6zUm2AY//yMmkXtToRvji/Zozy/V3OtnGujFKUdL9fXs5ZOQspDTalMrVg
	mfU6laP23uKxGjsOm78UY+Gg4lgdq+js21fGhMhWL1U+F4ATh/OsoLjo+WEUzlzKZimcdoJVOdn
	plJTpP+glmN6QgP7EZHHSm2lnHeX9ctp63sYSYraqwoLTdVj5IDQmg6A1NE1OxNv/O1DI7KmKtd
	4wCQT9AzWMr6n7Az+GuTPntir5JzbaduuJYHXgjXGwompHs0A8qjezuAGyConC7MLzVwGIIdFhk
	gIqqXi67K6cv1Jd0Z9BD0LBNpnVyAAmFXB0QEYBvISzwK3kwsdFLM9DB+gzy7vVt4bGwVZ0WsSW
	mODGA7645w+w+Cw+ZoK+u6LoMgKe1g++syeKmBk2EnGqBkroeC3aZZPBFmEJFmfQjSyNaSOcdct
	x369Gko/Gp2nUvFigOrW7lVhcRPW3HlE2+oqlQSjp2wjNFEs+KEd+3IhU/7qeS708xDP/AfukpS
	5NP8FN3M6dumGDN/KXywUgascKYYCzdzqZiGJ85qyXotm8drdWLwy7bVJvQqNaiuS7SZ9rz0ZW3
	Tt9KDA8QfQ0q/XfNKknzSojXltKnyVbN6PNGs4LQdBje4+nmYeugq3usioLvJ4wkvYf0GjZYDVZ
	X2JpHvjWnimBfxv02Ug9iaQxao9qSo8Fso1FaOPLtDcj4cT6+A43AHnj+RA==
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr348692855e9.29.1798551102042;
        Tue, 29 Dec 2026 05:31:42 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm840441995e9.13.2026.12.29.05.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:31:41 -0800 (PST)
Date: Tue, 29 Dec 2026 14:31:40 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
Message-ID: <azOxKofVyLIcSo4v@macbook.tail959722.ts.net>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
 <sashiko-outbox-291459@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-291459@kernel.org>

On Tue, Dec 29, 2026 at 11:52:41 +0100, sashiko-bot@kernel.org wrote:

...
> [Severity: Medium]
> Should amlogic,s7-toddr require the amlogic,axg-toddr fallback compatible?

Sashiko is right in a way here because the AXG settings can't drive the
S7 TODDR. I added it as a fallback because the AXG sound card uses it to
find the capture FIFOs (as it already does for G12A and SM1 though).

Unless someone objects in v2 I will make amlogic,s7-toddr standalone and
match it directly in axg-card.c.

Ciao,

--
Carlo Caione
