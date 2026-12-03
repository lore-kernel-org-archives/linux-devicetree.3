Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311871;
	b=dI0IynCzyLEHhbMCnot9tanLLxizQVEGJ3mSsU94ShlmjFDPdU3XOK7ZqQf6+6Cm+kS+
	 ZcdcS2qQzctvA5M7t+Y684BM3+JjVmWPDdIGoPmPUa7DKN6KvT8ezMEE6ML6IO+4+yuZR
	 PYJzHLgwT3FVYP4X4D8SdJF2TSA27EFFEJJL2S+sDFKGGfXwEbb94LLEDNbTKqmxy2JSo
	 Xd+jVhhcJtnxrFCN3Tvvzz/lRFr7WzuF3pW1yhZSdGKyVFvBP+eg8rCLC86vfZCBJVPfs
	 QoJxfPiuRgQZHy5637F07PhglNjyGWVeyrfgl6MZtoVvgCcH8h6uNcOOiR4boaajIDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
	b=E31RyxT1+bNP4LRBbE9Vr6QQjebikeI+J1DpDcF0BGOFVq1IwtaiZu4yL33CzBmzm1Fq
	 VGHC4SV0BaLiuv1Oji+iAqYA+zuNgAAof/5i992PWygK786xlIPutGgvQGoaM3XwhiAHP
	 02Zw4meAg3OMAVyEGd9TO+8baZYjxEwP7oEFd4J53EQd/a7UGDM6de4BobjqZ1AHNItHw
	 l3sbFg921fR0o3tQsHfWj74+Ubjf9PDw/FpXhYLAENvrBjPtIn1DszAWaUi5lqnzHlXoF
	 +zt69Vi7HVXAmLC+w5i42jPtZKRzbccEMbwiFVEVMjvXnHXmTyCzvbWbApW6YgUBHHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=P002e9+s;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F6B606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F6B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=P002e9+s
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4aa5833c263so13774973f8f.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311869; x=1796916669; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
        b=P002e9+seK3kKdXpY/d35W6oXYu96F31zz3HnKwhfXgEW/AbNkj4S1pkRr9UydjTct
         F/bEgn5rdP8EKut6DDm4QSr8bys2Bnn/a/t3Uu0Ll3j5C1FE+9yQuN83dx1IxptQkeCq
         KVp+WNSP15c08y7k6QaGcMPldSfB0yUorXG0aE3uwhEkrO1DfNOO/o5uaMWEX+TxUQ3k
         9cUZasvrLG8qsb5ypSI7O1/AgQOf+ZP8sPUA9UIyX3B7l/jiu1kYN43Wa0VjUoNOGJKT
         9iHWbJARWTEYKFNJnoElAEJr8Wdo+wCXPGy+ZDK1PysSoMGvYY32AWKhnWiCLtWeByL4
         A3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311869; x=1796916669;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
        b=DpOvnI1SL1spw90InXwt3loIHogyFdfExb/N8thDrxzzRJmbobvWld6emXwuTKRQMA
         gG3Iv+ec4bgdWIQ01d/yvHwsPhTwHjvYor9wxHC7nkPO34e4KBVzIOfKdZina0OA2+9K
         Trw/xppPhr5NyGqtQd3SMYzhoKw2s6DDR+e8qhMPwpBgwSZraHzKvX8gM/OSHVVINOnk
         ip4pjUWE3tDyOSTNK0KiHS0ik8uFubQDk5vatc/OPo4n6BPXRWLSmHYmxliHlp356aPL
         8baMxg6z/aaCmpNUNXANhqfRVlCIX4KgZQJz7SbHZK6aKyflyOHhkdq5RGQbyLMb8pvP
         /ozA==
X-Forwarded-Encrypted: i=1; AL+hErHZZFrBkEDdvlCqo1fcPyUKBWXTQyza7y4xybHZGGkQ+KPYuMyMjqnV71CsTbO35SYRy1+qn+J7sAi9@vger.kernel.org
X-Gm-Message-State: APuU4Z/d8pe7GKx4gzPx6DXeVKFQ6/7DWmCxXmF8mzCdNBB1cvPJ5j8G
	wk6iYfD4DTexW+Vye0vstOZJSho4Cra9gfEl8jwQF+ikS5Kp+RG+J/NNWnpt9Rj/Ulo=
X-Gm-Gg: AZFdTZcW7qHov5l2Ny/Npo4pdwgeUTyneSrk/VSmQq2rHFebl9l5SzxNgNzL5PLCKRA
	6snbrkrvypB7drzwOmqGpVjL1hhLU8/Lhamupk/babsZp0kxOLmDZxDKjqE8lNBRR+u3FGyKE6e
	eA9VtoFB55c/WeNE7XIqa+7qum9TLAeOnK7E7OC5jm9iC70XqrZmapzid8lOozWu6LzyzK0Z20v
	J7MuT0bTVkx9M+8sLuzz9oiOKRy2mwR0f1Hsg0Z4nrk4ODRyJaoaNCihNJhrO1hvJQh6Vwa2J2X
	4JUT+D1JuEjwENrYf1VIjSZNc2vyzM5aVhCFjjMvPnTn0M+AiazGvKAaELWp/TystKS7Ed4OZ/m
	i/7utCiV7edkOH41V3uzzSRlkPYdvbEfNeYHlYfB8Zd4FbZsXejhyLaZ/tqutR3LdUqaJgGCQwN
	V07kzBIjk0l3mwhUgkzLrW+rfdRsAqERbPnRYg2YfxecWHN05YAagSVWgVZQxynMy+pdHGMIJhu
	brpx00vlMqpfIoMgiXluF+qin3yPZ3S7B+gUP2+YIsjWyG9DUIGkKouLZlLej5SBqkXDa120dz+
	jaYxmwkbywFzwLvgAevo6YVZqZ7j+RgD6mYA4stHe9pUpTz8bAl844WT7afaD7Ooez7Q9g==
X-Received: by 2002:a05:600c:4689:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbd8f021b1mr96518265e9.26.1796311868581;
        Thu, 03 Dec 2026 07:31:08 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm91009205e9.14.2026.12.03.07.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:07 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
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
In-Reply-To: <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186462.3767986.11395022103142864090.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1281; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4pQBtQyrL4Ien+n4DVVIisDdPXpMKyLpo8BuATMSa0U=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZ9VqZGxWVafj16G2/OOdUZMqVUr2JLrHCPhm7qh
 j06G490lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCJKbxn+yn7kmytZ2/Cw25lJ
 sLC4vHL7h0sbdu5d8IBl4+JHt1v2yDP8r814ceKz2iQtq+qeA7IsqQdW7d4VcKnhUqhu5q/1P/d
 z8QMA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> When a divider register reads zero, divider_recalc_rate() currently
> emits a warning (unless CLK_DIVIDER_ALLOW_ZERO is set) and returns
> the parent rate.
> 
> This behaviour assumes a zero divisor acts as a pass-through, which
> does not apply to all hardware. Some dividers, for example PLL
> pre-dividers on Amlogic SoCs, come out of reset with a zero value
> that does not produce a usable clock. Returning the parent rate
> hides this fault behind an incorrect, plausible value.
> 
> CLK_DIVIDER_ALLOW_ZERO only suppresses the warning while still
> reporting the parent rate, so it cannot represent this hardware
> behaviour.
> 
> Add CLK_DIVIDER_INVALID_ZERO for dividers where a zero divisor value
> is invalid. When this flag is set, recalc_rate() returns 0, making
> the faulty state visible to the clock framework rather than hiding it
> as a pass-through.
> 
> Return -EINVAL when the decoded divisor is zero in
> divider_ro_determine_rate, rather than dividing by zero or reporting
> a rate which does not exist.
>

Suggested-by: Jerome Brunet <jbrunet@baylibre.com>
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

Brian, could you let us know what you think about this ?

-- 
Jerome

