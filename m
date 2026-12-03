Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311872;
	b=nlFhatpz82SIU0Iue87fKkMs/pQzrU9zs3mCSGoLoooO7ufnb7XfA23l7HZhTeuuQ+zN
	 wCRKzQBUIPL3Y8h0vkoocRsS8pnLSDg9d9fvjfpuesEqOs3CJ182O0CM5fMGt+HXZgwN/
	 BSWp0+1dprMNcuk5FT2XTLTUE4Y6ILxsHbWkU0xbEjSbMCw+ZN1siCHsqWYHkJ/JRx2Dw
	 IuGFW0ZkCNvyr8ftw2TI+ATyw4KZIYkNZnTaIsxP5WH3Vz2/RVGDLEp4tmhe00rcnfxAl
	 dO5oriHI5aoVeTjR9FslGNX0TlUlNjmt4OHG5RLkpypuZ0XOhQsZhFMr0kJatn1MGwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
	b=48jKpuU7nypI1YcOnA/LoBP/enPA8OkIe87VHRw96grPAu7OUo0Xeh35edM/4nAwvw3d
	 ReSA6QO10xjT7uOkgMBjTwNpiTlEQeGI8J5LzpHovZ19wg3JecWY7f93v4pJBXkc9k3/q
	 UiV4x8CUrlzScsgELZE8GzcGMbu++O6fd48XeCcmFI+n1Z8VonLv//L6SonmjwzW0iCVY
	 ghZVUc3wtR4YLJjxMKhslKUDkR6t3EvfGEpzMG68dPTFN/Kk4POV6woslo0RhYRQMMP32
	 Dks+CYPmZHTolvvAJ+5mdYVeCUtrKBAkxshFnn9Xv6Wydt76pmmCZJU3EzLvxQjnLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LFTpYeQ+;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931DB606A336
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 931DB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LFTpYeQ+
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso752120f8f.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311870; x=1796916670; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=LFTpYeQ+eNnTh/kd4mTncRzuekT5oCrt/3hO4CFcLNegd456Adin31o3DaRJYJ6ZBb
         /5rbhY7Tr7Tl7vDSVAyF16DVpQxQE2jENAai7Udko43Nqv/SMNKNJxuBrEklr772dZhr
         U9MNiwSjG8PFZCV/6cfkv0gjgbFWHwcq7NUgIc1urvOgPT6HnnUYNFBJUve6EGfKGcnF
         xllVGKcZAtvGR/pC25k4gl5mPSebJxwtGJbsNckcyNQ0eqYc7h84GTYBRJJSoaPAfz5E
         2VeluBzk6oPlKKPYxUK24Jj5CMBCaikdG5qylw8YKnxgcPI7rhs/zhZaFg6/Tvrveb+c
         wTbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311870; x=1796916670;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=SgWRl6zbJss7gqid+5ah0PCSbLj3gF01RfyLMXFhjkSK2eOP2A+tKQse/egpqz8K5Q
         M5YBV22blcSpxI+Mi/U7pbWldwghdUqkNmvaZgZAZkEoW0sXG4ClfEXLVAhcKjG5JGrs
         PcVYtePCihIyhgUF3zkSsmr5JUIJ7lhWfXxlgIlkRl4zFy91+u55SH4y9nR+gHIiYwwq
         h3aqiVBtGGWYoBtnXpo7Z/Q9nrpnVUsRaZLSeCIGc8AC4zRvcAmrl9gxwS1xC+feow0r
         eWzl0IpMSp1Pt+mWGKLuJ6de6HNe6nOxpXKrItawIRv/Lx23ETZmo3aposywkm6M20eJ
         BiZg==
X-Forwarded-Encrypted: i=1; AL+hErGq03RDELV1PiAvEetolZv5jHwQVPGlAn39QNWvWLaqqAJhDOclKJ4Be8C2ViWJEPHr1Ww+HJNrkpmd@vger.kernel.org
X-Gm-Message-State: APuU4Z9a3nz2M900MENZw9dYOA2diPkGz7ClIEuju3uH8ht2vz00/Ed3
	VxPTLXC/Ee1df1eYtlBB3iIyUzP5EWC0FRxV4AV1sYxCMTnRrDsk23BjYHlZyoGLkC4=
X-Gm-Gg: AZFdTZcEpV4ej7RyJBJzd80dteFpeJpk17n1J5OT8UBeoQjkTU1yHq8WK2rwpIc63k3
	XrEZpa8VJCcHDu4mdAVBCZfuMukjz0awgWzmlGCTpbl80nsyCvCm8qT9g4iuvyWe2KdAsCXcZ6P
	B67w1oGHc/VEUhLYTwMH0tiZNbdcU+vt/DzqQidwZYehed8XGM0eizqmSL55QJZzo3tZgrbADkI
	ap1vFdRn4Bx80BAQrvmy76bQIvR6ZIjzVyXC7FyaqzSmFRN+QXXRORjnUpRvQNNG1mbUjJebhBz
	d2NmWEpUAAMcCiI8/+cFopbfzZ9ZP2Dlol/BTT6QY9VSsQD0cVEWQT9W9Poi8i2IDIDQZEHAyQV
	FRmiL16KynAQO1eirkcOJ8BXlVDmeLQirCnnUykcX4NE/r3yjOiCNyaYx6wePx2KGWhQAAS9IoG
	BuBXKJRW5RUJ0b9+BnFojKt7KjDCg0tF8/A40nlzn93BFhkB+k9b/tdxrvzyp5lcLkzymtVBEaK
	QT/RbyTn3z/tm+DEGFBGeEVfQirsugaOhvlLCdeKkSo3DScgXArcvRLMLddYNNUnm+5bCQMFJuz
	fL2bRVZ34seFrSi8p3h0O7x3oCr8hItCeQ7SzGU6IXFVk05isA==
X-Received: by 2002:a05:6000:1446:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4cf4461487cmr5608940f8f.1.1796311870089;
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm97527832f8f.14.2026.12.03.07.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:09 -0800 (PST)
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
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.3442138496590879190.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=422; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=QoltHJlAZ6oI7PsJJGXKPstQD4D6TdGAHNVz5elaNNw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VY//ER7DnekLzhXpby7YvbW5ktt02bmzS9+06xQt
 bJQQX1eRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACaytprhf1Vc47+jq/xVP+zf
 ZLHsyLQ/053Ucm+Izanesl6PMbfnx19Ghv+93/WFH1aray+K5N2R8SrBurtZbNeMeVsOuS1/nnV
 pBTsA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP1 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.

Fix the description

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

