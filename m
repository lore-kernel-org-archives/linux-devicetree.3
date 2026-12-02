Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216910;
	b=xo9n7JzZ05sQw0Ql6o7/F9aBMSXJJ8Y2sfv12oAOm8TSMK0TAdPijjYeq3Zp7/LGX87u
	 ruQZIaTq4bLMiuepMjQ4OUZA788mx3Jxz9h1sJbaUqjPF2/gQXc0rja2T2R0ccwzJ2myv
	 t3xww/PTURLgoUv4tTXCEpGKIDT1wAsM5dfxTgdjAFVJuLfnSGZSazVg8tQUd2VhKQvB/
	 nHuoVA0xKKpMllpxNnOTJeoKwzs/xuWJSEEhrgKne2Y3OvHnpTlhXAvJDT9hzNXlgvL6L
	 /IBo8YyGxq2UDfDipy1LRTiX2gFVezub4vAA9J6ggglotKKS1igS97FOOCfg6wfYWzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
	b=ctk9rLlMEBIW7Fm/Wuy13uLUbb0Z5QZhv7HAbIYFy4aKIwKEZt32xhMKcz0lCxIrkWta
	 ctDTAi76+mr5UsTlX3kit9fRdFxGBILpaHuuB3gq51d7aPK1LPxWLEiRAZ/QLBSJcCfTL
	 35qjGMOG79kco68B+xLMZUIf4Zhf1+5Lqof8b4mCbqdyWB9zGHZhFIF7xi6+pN2nhH9dB
	 B5OYD2cdwX51alxz/xQF5xrQm9eWyDhyiz3gkTQ1XZe5FoLKToFkHGJHw7bLTT2P/egG8
	 NwxogWs/XNnS4NY7mueqZ35dHJa2HgiEdUmIObW0a/wBD6zkeS8r22dPU2gcQF4CkMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaQkUbKO;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E31606A334
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E31606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaQkUbKO
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f14dd53363so11526325ad.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216909; x=1796821709; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
        b=VaQkUbKOiGMuHKa7fMmVIXBnS6dVE5dZz/6dq9VvAsUQawZAdibpkWutepQWvfRoFQ
         +hGC28tPwJwM3M1ocgPwS7/PodmNexTE71dsb91qgJIP88ltQtV+k6mKOnN7y2q9bsq2
         rpxi6u3BifsvqPwj/wAGFjAPW2BW2AnLSTOBFQJ2ScTgGC3JtP2Sv8uxkCsQC/fBAhHy
         oufBUjZxKdJ2NnZhnJU35FcbwfD2Z4i3UfY96xDHNrcBGh2mtt11o/MmNfCQy+az2xA+
         qqnZakt9nFsqXO1nPoilyp4PuVeCYvan/v1Y3m1+FbcZwXenWrvPGd7YQbXYAXjmY2bR
         OUNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216909; x=1796821709;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cgf6v3P3sgaB8PIW3avy2Hwl3KA3oKFHkUz9h3yGV3E=;
        b=sRdVXASH6VRiHzJZrLn1MEp/cf3Bl65I3h51I35+XyphNfVl8RJX6xjxM7XChO7cRu
         qnuA+2rJJ7sCH13W8WMGjTjI6MBdGfiBByjqjOEKIQWRd3RnPnJVEURmCTZ+mOvarZqy
         eHjjHgVwE5GMkRQoDrh9F5VAYqN9tQHai89m6N22YC5oDCR4wyYv2JPF/0A/UL5E/U3z
         UvvlCkForPjnFiGYwa35RYX+kWOupXi6QkagXhzIwiYXmkfeAsFg+KHMirlneg5itr3q
         jes6XTEQqPwTSSlzF34s7qlxyMLTBue/5WaxG00UCkqH0GxWagvbB7yuCzuxKT4ewAoQ
         5iaQ==
X-Forwarded-Encrypted: i=1; AL+hErHaNyO+bHtKWme64mBc456zqJxHKIMWp/AxpCFb58jvexu8wWeqdsWGz7V+vpCisJpf6NVKGabmohLW@vger.kernel.org
X-Gm-Message-State: APuU4Z/m2axLmD2BNKYdjcP8WgtG81G1Fa/Mhsor+7RJ0tQ50HHFeoaD
	YLONh6Q3uNxgdORPH8cSlRiVahFo7m9sZOsxd8XNgnQVD39mazn35hp/
X-Gm-Gg: AZFdTZfoWdomrKB+bSzlzorToiWi8xcptkl1jq9jIGBLr++ezeUPkscX92M/huZ0V2y
	dApF8+JMJwJRZD3HmUn2uY5uNy4cSrPxWg0A0/JnBQqwuBe0J+cF53/fp6eZ17TsjWtUqCI/mn0
	sYbXhKH4WghIEH2jUwPLzfnxC7+M1k5ZK5U6dWuss5N+Q4cJJZrSjqFwyH+lxzY6/EycFsLCxdm
	CyhQwKToOz0ttk5caFhwEgjBLvuzOASup/0quJYEr0XGXJjafjAXghIa8u/CmhKREGE2tOWEW0/
	esREVbGMIGW/Y5L7vmIviAabl4Z/HDgsCmhdTbsOGmM96JU4fVAGUa/cC/puAjSFxhoAP94ybg3
	f3zW+Ptwu169GP642iLVWb2cUho822fJYCzia6MrUiWuiWxqXOqLjQV17TAF/Kg3OpqCC2EhdyU
	+KTeW1VgFLRC3xC2+ECwXf2NzsU3btZiT4CPYC90Ru9GevaJHdpLbIXPyXiSKgjzfYUNCXFKgHD
	3eh1jCB3rh2CCc1IuForytUl5CYjZ8GlFh11e4bALEYGIBu9RUn2NlUu9knBT4Rlv9FytK+5Jb4
	zIUIHAiWVQ7xSNErsSWCBnVYxFcm0ylyUqs=
X-Received: by 2002:a17:903:38c8:b0:2ef:f555:6312 with SMTP id d9443c01a7336-2f03f20362bmr481784695ad.58.1796216908958;
        Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0742996aesm169976705ad.11.2026.12.02.05.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:08:28 -0800 (PST)
Date: Wed, 02 Dec 2026 21:08:21 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 13/16] riscv: dts: spacemit: k3: add display nodes
Message-ID: <a6ed335e-dc19-4503-916b-e0e02b5120c4@gmail.com>
In-Reply-To: <sashiko-outbox-239604@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-13-ce6cf7988202@gmail.com>
 <sashiko-outbox-239604@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 29 Nov 2026 12:48:08 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: High]
> Do the clock-names "edp0_pll_pxclk" and "edp1_pll_pxclk" match what the K3
> APMU clock driver looks up for the eDP pixel clock mux parents?

[...]
> Because syscon_apmu does not have a clock named "external_clk", the clock
> core cannot resolve the PHY PLL parent for edp0_pxclk or edp1_pxclk, and
> spacemit_dp_probe() -> clk_set_parent(dp->pxclk, dp->pll_clk) will fail
> with -EINVAL when edp0 or dp1 is enabled.

Not a bug: the names match the clock patch that Jerome Brunet applied
to clk-spacemit (see the cover letter). drm-misc-next does not have it
yet.

Cody
