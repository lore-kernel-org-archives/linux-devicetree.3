Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268035;
	b=uD+h3PitiU8QplYUCysgIPFRIh52CbKxVHmf1ssJ884fgTE9u3Vd/K7iebVxbe/SaZOh
	 xx/WD0TYpDPA7SifMnxMAS3E3/3eRqLE4IgbQ5tp7nhv8Ag4yEd11yHLubrQFXjqcTh5U
	 2fU/v29S4RpEKGZYeZw4lTurvyYX3MynXwhajzTcnhl6knufvpuRtUL7fDdnlCOtnMiWp
	 y0X0uCoSahn6SpJa+nyHt22epiCd/mFAa+hgfIrC0xSssVUluVjBri7SRk3qV9vt543sV
	 a4grMD44ex7D+QpqyBqP7JIT9JYxIy6W4D7GiAtfaA1Hnc0jg2GS9KYRgjJ/n+e+8AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
	b=PQwJXmG5b5QWdWItedWJR8/iibyq6Zh6dVXdE+Wh2tS1Kemd/hl5VrPFLq+4PAJ8ZJHU
	 wkSohBCeDxwLHxaWkGy1V3PJaoq7oZCn1rUWiiWO80JnM2TTH1JhP9mADd3NniISaYLM5
	 IpAtmP3N6e0ONA+bt8G7V+ZT/OPCZpYlCyK8k0+qgV+UrdZgTOMTPHdSACebeZbEhOghK
	 RoQ83aR7zI6FdWhz5mSM8HMtDGZ95wVtxtp0aINZBj/5Ly0wLxDD1tB+IAETKpmbLav7m
	 WvK44S7IKMlq9jiMB7vBI/EmX86TK/l1egnLhZFaIcpkufrNgG7KXSah2L/AzWRe4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZUFuvAZG;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B006606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B006606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZUFuvAZG
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde827b7b95so5099397a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 19:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796268034; x=1796872834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
        b=ZUFuvAZG6Oj0gZyQMd0WDgyVCymYeTWhXZCe4p/wrocNl++6EWcaySIUXalVuNUcCo
         hVMuhJn3m+gQQNM9gRsmK6mJcNtNFSpbJI5bhnQEUqw800QtNhccNJWruo3MnZUS38HW
         LCufJanva6CUhLueSYVtuZB9ocY1y1OnutKdVUkxpeRHyxF2D9PhyIN6SbhXABWJoIus
         YrDcxAk6xJOVdzv4Y+lR7ZXM4qdAzd3XqvDn2Lh6ickTK2h6qkSWYrOOtyqvSMhzjeWM
         LlePbJp+5Hmo5deb9HsWsF2uyjDI789PkFYRNVC6dNAGxXRNZ4be2EDS+vewpCqPcD4K
         FTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268034; x=1796872834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
        b=cqTINhvkkDeTCcAyL9/Y31ud8ToFxETEkbrBcYCIRTHsDTPaSl+nnPfEd0QJ55aKA9
         xRpx+XdVCqlYExFd0rVnNQ/QjHV0aEhfTi6gzpt04Snf0fV8lmZnOhacLYJdyMSOTxmD
         zI44+2EiY+zBZL5jmPdBM6fvXPcAvEFUaBnZxrr/UIKAYOpdr5AxzsFvTzeysWMqWphx
         5axry0Njsj5vMS3VXGzX+tXH0M2fWoFJpA22Mn4ChLjDiXCFb3bd3r6OtPpIV3TPzQUd
         j8Tc3ceH0bw2pXhjFcHWm8OhcBUxSaiqM+IasLg8ucwXrwMajkY0AZ4oZrsUkFv0RZ+x
         Rq8A==
X-Forwarded-Encrypted: i=1; AL+hErFD2WJs5/SwW+EwfZBXRdEmlOyZwKuQU2wxHqoAMqzOJDUSV9J/5RXDt8jy8Dxcz61XzklZb2tQ9v39@vger.kernel.org
X-Gm-Message-State: APuU4Z/6aUGCRUF2XjnL7Ng0o11Plt4yRNRVZ958YYqgco2egN95rfUh
	Ifv89/BXGZY94ilu1Q3/ZXO6BqoI575Nn7XW/fJBOPSxl4FO588KrEusWQyP1Dg6WA==
X-Gm-Gg: AZFdTZeks9RKPUIsivbKba/3eBET1MKzrS+islnBIlg/vHosphyMJxt7gjwIANPRRnG
	et8mY9WMM/+nO4GRoW4bbK1mfNVoliz7uxe/ziy2U8GIm58KyZmVPooxcV1GlbioVINAW/fHAG4
	+grICTEXN+6gDQjKjCVgs6Qz2MbaMRFlgep7pyr4RS1Cb1yD9z4SPdZ7gJVevvzLEESOSecju+c
	8KlRgKmRN+1LoRQpASof20QmLnR3u/FHvfKKMg+3Qb1VdEMkJbxSVnDalX7KpPjYuDC8k+3sQZu
	sbCQwBQTrSZDgSSaQ/Bqe4YxQ9gr67FeC8hxFUpbExFFxhG71V0gwHUyo0/9EKVYgvIXQ95i/BM
	K27VK74ow6yywSxfVFnoyvXZST0uVwBz6cr/yTP39lja1Cr/JreuRGP9fiU3q1ERuMkstrtnQWm
	6Qztd1c9CfQAoqBFZl6WyFkFJ74m/HfDJmYVqIwyYQ7MtHQ0VFSSluPW2Uy3ZXZ6uBliWBcZWUf
	Npg4Fp50/O4DKoq9bJk9K8k0mbKBtum69o99TM+l6l+DVC5/Of3nj3xE4Q2wpHQvxBnAb2TPTDB
	JVfRKt37ozPm7pqTblyssAYe7G8vsQA1p+tF0+Dz69LPAJ94wQE0ercYcXHxcjiphttQdtzOnQk
	0X/+rz9ck4rHHZUTI6lo=
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr41213722a91.39.1796268034224;
        Wed, 02 Dec 2026 19:20:34 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b457a58d04sm29141298a91.0.2026.12.02.19.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:20:33 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	s-vadapalli@ti.com,
	rogerq@kernel.org,
	bigeasy@linutronix.de,
	martin.kaistra@linutronix.de,
	vadim.fedorenko@linux.dev,
	r-sharma3@ti.com,
	robertcnelson@gmail.com,
	horms@kernel.org,
	nm@ti.com,
	vigneshr@ti.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v3 2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
Date: Thu,  3 Dec 2026 10:20:26 +0700
Message-ID: <20261203032026.3938698-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179626594448.3146.5046422925015545198@kernel.org>
References: <11860c23c6bf9e54dfb10715615641aab8415ee1.1796179313.git.jjc@jclark.com> <179626594448.3146.5046422925015545198@kernel.org>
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
> Should this have a Fixes: tag? The EVENT_POP write with no wait after it
> in am65_cpts_fifo_pop_event() has not changed since the driver was added:

I omitted the Fixes: tag because I haven't seen the failure. This patch
is just to make the driver follow the TRM's procedure.

James
