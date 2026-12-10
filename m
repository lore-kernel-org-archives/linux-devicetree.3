Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909001;
	b=m0rIMfXI8uHbm7HtVtJcRRFUFtcaWfepi+Z61/HikjEtt4nle/GykZ6c4WKD+XsKAPF2
	 qHjCGPvzfHMaDDYRLLXACBFQ6LRXoAWwLSanG3JS28KvKvX2iHvZ+3pF2nHwdOT9QZy6I
	 +ZgJ7IuBdlKs0NgDXIoKYhDa4dk4mfz4adQEV3oPwO/RwO+/FqDuQ6124l2RqN4hJ+D6C
	 ERxCmcyrY/eQqFGqHdzZF7i/7zrwk6R+TnGxyjmwTG/XHCQGvQ9TLSNwJnx+2UDpYorxs
	 PDqSXYzC0GXV95KnHjaEVRwKwsCw09lCyBE5KADlSu+lPZdCINmKd0GVaZPiQhy/w/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dTbaVC3a1tOkX6gF4LLpfoWRh2M2lhiybwBJuAE8zO0=;
	b=XVFNmcf0iF1vjDrd2hdN+b6zywZqRno6AvGtQh04yws5ymxBRYVLISEADaskjBEBUhOC
	 9SDn35UOXRZzJMua1HK6o0LDibKA5tKFcYOhJtAvc7TORg3gLor/MaLAhMmdh6Oo/C3mb
	 09W9NHZjSIlWcknioh12WGDYWhYxQJERNMbiIBRy+pRfWk+AWhtamWAfu9Senq2VgvPu1
	 b1blgAC07DtHlJnY3s7lp0BHIDgVytFNFQjQmTT5ZqSL6XDFn9k2OptBl5FYtYo0OhrKJ
	 fBerLVhKIi9eGwtlZ+gT0UxtdKdkRlraEKb+u35YzUE5zqJE7ipHGSgGEBkZiFRwSmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xniq8Jh+;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3753606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3753606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xniq8Jh+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc20334795so5755815e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908999; x=1797513799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTbaVC3a1tOkX6gF4LLpfoWRh2M2lhiybwBJuAE8zO0=;
        b=xniq8Jh+kn3iAjcM+afGBrdILMPk/4lEHiJJklJX6IVRE6ZKgZIVvRP/lmej8CY9BK
         4eSicKnvy5xrlsjSxCHjUX09zP/BbhbLZiLMx956PDLLW8gXqN0uaxs6keJaIwWlxuVm
         AIobcc73uEte7DbqlJz4IcpZTHeFwHE5tg8QWxJOehQ8rEkoQZzYP2n9rFWykubHlWbR
         +vv4EqWYiXubOHdDfR2L3L+IKDOK/5ZGbztpojDvZswsYJ1oTPUuhypGrqeRb+9GWDRk
         vkZxFRzYXKRIkC36X4qJLfz45Bl9CXe0d/p/tq0INmLZhcOeGR6e5i6lZ/iV9DQMwVG3
         woLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908999; x=1797513799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTbaVC3a1tOkX6gF4LLpfoWRh2M2lhiybwBJuAE8zO0=;
        b=rfq8Zc/UMaLZvEE5MmyDVWGal/1CXpFTyx1m0XKam4PCNk6DxiQVSzA/MGAgrtYL3V
         p9lZPADB4o1pDM+RBsFgMRF3U2NEtWeZphDVpSEI1G9hpbCIzQ43ie8nduKHgLuEI0hH
         opNfuz/oLvvvFrqvkK3oqJHUyUHXIMQdNMj9O7+IlbhtywDy1aYVD2nX8VZHbw1dv7ra
         eIix2QkTJFaD0846LDnHUBhfflGFiF7XAFmJ0XVYT1pMDIcZjZjDSUY6g5jP/vaxx6QO
         1g4KWulJy4uJ1jFg33LjWBS0jsz1WEI8j47UdxPjiVEqm4sJL6vk9CkK/R7YaLjbc6qw
         eiXg==
X-Forwarded-Encrypted: i=1; AL+hErEqs0bzwm72yz88hPJ3X4qd5aAkkwwv7fj3eyX8pqtzxeN/kqR2qVxET2jaxz9MV3XeGLsE0NQcMnBR@vger.kernel.org
X-Gm-Message-State: APuU4Z+cz0/yATlRtZE41bGrk33d76qLHp23nOwklgsLdExS51/mjIPH
	0arbYzREJvixouCUTQtYOyKcrRqij6MCkBy7T5q28weJX+bYLlP5723gpT5rm1ML
X-Gm-Gg: AZFdTZdQl0HTJzw6FLx93Bq+rt7sHa7WWaMr2m1rnfEjqQCPDPgsv7F/qLXb8hO6lYj
	xuFRzShSR6h5yetjnQ0gHnkIjqUAz31JOitnYvDumQxr/jfDFnvYcXTbIZapP43+5RX6SyDVteg
	ew2DkMEK8LaIdXQ2kmCVKVQRdfrQ+P03s8eVG/G/Wpsctp8D8y4rl7AEr5mZ3CnbsbvgkKoUp3n
	gRcd9edmPf8im4aGxA7+9CP3wihRj+WwDlPszwUFKBjL26khfGdxgxFiFo5FrTj1dpRsbIX34Yt
	Odt26hvHYyzsB2x5FPxK2tDNeB4aOaJfX7gC1v27KUJbojwggEVAYRwYPRt8CG1tdZJB71R4h4Y
	p7OMNpbbK/HnspLE6Fik+lsM6hzuaBJdGTBvzfQo3EwkzwTOKPghpTsBlKANCJ44vz9LTtxXcyH
	A666tLFMtCiBF971LDQJ5QJcC9EQfxGNN8Bc3JmjLBArdMC9awJZErvGUn7Eg7nhhBLDafhPQA3
	3e8tRWji3O/z5TNwAvMahgLBVZ2PhMBiBirSeGtoJkCTPhiEcP7ZSNoBkOWIkpCNC2HLxs1kcym
	JiRt53ZedDk6X3pdJCwYAVCbJB7qSvWsSD2L
X-Received: by 2002:a05:600c:8285:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bc0ed2277cmr116843505e9.13.1796908998992;
        Thu, 10 Dec 2026 05:23:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:18 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 0/3] ASoC: nau8810: PLL fixes on top of the MCLK series
Date: Thu, 10 Dec 2026 14:23:14 +0100
Message-ID: <20261210132317.3605139-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

I did not send v2 of the MCLK series in time, so v1 is now in for-7.5
[1]. These patches bring the v2 changes on top of it. The PLL is now
turned on when it is programmed and off when the system clock goes to
zero, as in nau8822. This fixes the MCLK-to-PLL switch that Sashiko
found in 7/7 [2]. The binding example gets the usual property order.

Tested on an AM62 board with the same code on 6.12: MCLK to PLL and PLL
to MCLK within pmdown_time, same-rate streams, playback and capture.

[1] https://lore.kernel.org/linux-sound/179685795975.65207.16241233831612629975.b4-ty@b4/
[2] https://lore.kernel.org/linux-sound/sashiko-outbox-247848@kernel.org/

Mehmet Fide (3):
  ASoC: nau8810: Turn the PLL on when it is programmed
  ASoC: nau8810: Turn the PLL off when freq_out is zero
  ASoC: dt-bindings: nau8810: List compatible and reg first in the
    example

 .../devicetree/bindings/sound/nuvoton,nau8810.yaml          | 2 +-
 sound/soc/codecs/nau8810.c                                  | 6 ++++++
 sound/soc/codecs/nau8810.h                                  | 1 +
 3 files changed, 8 insertions(+), 1 deletion(-)


base-commit: d0bf481efb6c67452f89f0cf9db9f2c011aa269d
-- 
2.56.0

