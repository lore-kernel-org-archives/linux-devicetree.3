Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832100;
	b=xf6qOEKmLlaraVjB07HTanYce5r0soVowN1FPJa3/3LVjWprt81pwpVba1HJmw4Bm3ej
	 fi9yARsMHfVcVLhon89YPQBzWr0URMLKnC+9X2XYIzRd5W0pBcVkkioLTfJ/6x0WknLLV
	 xiBxZQDsSZaVYFF+Ek5l1NV9uVD4i/OEk5ECvRy/8wQfWXxNf+2pAXG7mGsLTym4QXDou
	 Zf4ZZOUPdmGU51ttqvhzSxW7oXHHvvalxbXGC4w+ytQv/a96Qq78IPAD7ZyJwk3wnPcL0
	 J+kdZ5a8P2OMU4OAQ9eknQnnbYFHS6m9r6qxeb0DdsKw/gQt1H123a4amjRlAMxzHlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
	b=5RyEnXKIb2iC7aKptqVoYm3sbmh/JkP9fLC13WyU2xc7O8vy4vPhD+x6T0RAOUf90giH
	 yLR2JjMSW7HhxM7Rz24OaXS7rrjIj280n4IKhWVDWD55t2J0ox7+bS0NmRVDKieJw0FiX
	 AKWfpTKsUujHEOCIPoOmsQ5sNeH92E2U1RrelNC8dRb7aL4/B0+yy7i0cylfmA3LAjr1p
	 0WkX/gSCUSwK/eI4J8BxMux+yeY+ky1J3uFRyJuXhUOOneQPhc59r77N4GbfTgppOmqnT
	 2SFOa+TVWuAhvc5bgNoozihgsjZmLekRpETv+jT6KT7RoXSCeSO5pvt0ALAGGXsnNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHitAK6N;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867DD606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 867DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHitAK6N
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso1582348eec.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832100; x=1797436900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=xHitAK6N00GYPn3t60WKrZwniuTRJEug4LMvzOcKYTzKO96E/TtopRNWcbkgv2UNsc
         fhCSHUaTKj20JnuD/hdF9+LuKwcPtk1m31BEa36je6CrrRtK9tBCGcRsWHMPHzEi1Air
         AGCOi0GCYaFHhgJ3IxRKGGGDr7HL1RRCJSWLMB6JdC7tQAnJ7U1kBvKkvvIKhupXpuXW
         fNXaX8+7NA09Qp3U/NhE30O0ezKqsy0QWGXc3Hr/xaVZNoFJr671PrSg2g8sCVAQJJZq
         eXR3jrPbP3rMjww0/9/ZH5nFgiEHVUAl/53Cgbcv1MhsGEK6qfQA5W9NFNqoSgnLFVf4
         3Dnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832100; x=1797436900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=eteIUnV1VTELOSKiBAnKYEOp9v7uU8R+vsvrioxYnq0UbOy7SkKBHE10HEHA4UyVQ0
         S0a92dy7ABEZEGVe0VdHHAK/ixhPs7ILUgUS1dH1FTbO1A1jq/GAeSiJQBDdGahffTcy
         5nL/Z+8ftxDjYN+biNRR48kU4FHRSa1h/fgtw4KB5Dl0p2go9EEr1K71BKQB6AR8pjyY
         /ylmZM2Y2Yw0rxDGveLm/To3QZAE2hIyPANQvNr3T50foL0Wihm3OSTba2YRPkKTe++9
         mtUAtp085NMGLKohcNq+qipFqVs/aj6gE2XQtrSku8zqvaPL41riJcLwtLXndc4nghPQ
         oazA==
X-Forwarded-Encrypted: i=1; AL+hErE1mzWDSqhAJfaQqwC91EeFFXUn4G2FE8C4PDD+k+g4YwbhyYGQ4Naisot7+PHQAXQplfB4OUw7bYgN@vger.kernel.org
X-Gm-Message-State: AB4q+uGfJV2VXwrcbHA+XZUIaebUm3MXyWInAF3HqExSxLQpiA6zTOPY
	XhJA5Ycav232ALdr/mJVHBduOtdBP98JieW4qFVkngNjRtLmWgfq5gEE
X-Gm-Gg: AZFdTZev7QCluQH+wsfK1Jqb4ohOdInVE8HkEkRRce9aQYaMsHRJJZvMI7pf7P2k+Bg
	zWn5+ZOg8tskSxS3xD/hapv5SgVjUMTcJMGbivmAIkWz/NP89IqGV+Z34TkOJ0cJBZqVlr6Zzq4
	11xQ2dZzBfo8GXA1wJaH8zAAdTPsYhF2vb5zgjSZ+Y0/M9Sv+Xaa4yLNKPkvPqKmNuENyu8AFFb
	TqsEodTazMHbgi87Wri0UV7JEuS99orrFWtZa2yS/JnOfOZ77XnESB9UYFBGN8Ok66ceyOXsU21
	fJOk2z0eisb9Dl+GPZ+gPc6WCK0yoKsjaOcOWPSsyXZdyUwHj/TaLN5+PW5IMim6EoKQH3YUS7v
	ZiYQwjMcLqRtImlJaQ3ExCK02qwLSu9QV1NhZmYiWTYWiCs5+vxYm8V4HTaC8hn8S//WrrNfnAG
	kbHHDWRFlRaiSvQhAEFqC2x6poYzBEnOkidgb8ofEKl6lLqUZBCpwaqgyGIRwHtLx2/El8YdWpw
	TvHaeOI3DVbwkGyt/9moFg7YDpFS4tT4JXny9Tj3nEf2hKFq+2TnarUYFta7suRT0GtGLBcqlN4
	yyRKLjrAOhhOWV8KEafXBpfFWsZSM2EdF97T+q8xgRF+XK60Z7kzZA==
X-Received: by 2002:a05:7300:b905:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389bc3af106mr4091136eec.27.1796832099366;
        Wed, 09 Dec 2026 08:01:39 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm8797867eec.19.2026.12.09.08.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:01:38 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Thu, 10 Dec 2026 01:55:43 +1000
Message-ID: <20261209160128.2491709-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-256412@kernel.org>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-2-gilroyscott1970@gmail.com> <sashiko-outbox-256412@kernel.org>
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

> [Severity: Low]
> Should this schema require memory-region-names when memory-region has
> more than one entry?

Agreed. The driver only takes the firmware region by index; the WLAN
regions and the DMA pool are looked up by name, so a multi-region node
without names would validate but the pool would be silently skipped.

v2 adds:

  if:
    properties:
      memory-region:
        minItems: 2
        maxItems: 6
  then:
    required:
      - memory-region-names

maxItems is spelled out because dtschema otherwise fills in
maxItems = minItems and the condition only matches exactly two entries.
A firmware-only node without names stays valid. No in-tree DTS uses the
NPU node yet, and the example already carries the names.
