Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977545;
	b=lJfkJSApMc6VEfb+ERdDglZOGzG7RQ/y2whPb6IhcCSa1MnBUOxP1g8dBPeFK0Mbn/b3
	 a2fXStDNys1OhXqqPt+nm6ta4b2rQQcAweF7GQm8iSwOtZGgMm47ayUpcVJ10kqWf0eSP
	 C0TL27ziVIK1XPivhPSSD0kn+j9vGsKtVAe4o57wLapaQuHJ47xrcRMnNzFpGb+jgEQXM
	 ZSS3U8QRzIrOsWFs4rMRMY0Ie651stfA1qBnB8Oclml7GFYKheKkecmKlG1B5LWGSSw2/
	 vkkvDorM6+VwkkQFyhSD8ITfk1V53bynk04u3/W/La5buKnmus85yirS6/t0utJgxVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
	b=i489tY6HGlu5adG+b2Qwc1f94E65l4lcysPcvyk0UNu5zROMk7fGmi6me2QKX+fQvc+X
	 iPAWRXreMJ86PgBEVBKM1uzOb7VlHdlC8rhhKRqN0PfPSnA1HAqou7wGR1kVXwpp69+Em
	 vcY3E2t+m5Jmm26CQ4LCMI586WnP5SjZPT1545210XVAcgCJwtwCBz1wZ8ujnJPHFywNe
	 3Vg22jF4+i1VfsbKAvHKeEbT2a/ImCtbqOMdcdJKSOHhg1cMisMj2uATJwHCTZrnn+SAh
	 201TVVgGzUTX/qI25gKu1wjZJEQpXfxxln0fC9b26teFO5vObCkEiWgqI4Lq/JAUT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CSWuJLKr;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55B4606A33B
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 22:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55B4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CSWuJLKr
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c598e30a5a8so189443266b.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977543; x=1798582343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
        b=CSWuJLKrQk+oJwYKSvHxLoE9uhwfU1LKKS4wLwtD8bsum3InMT7fiieKTjD8dBsm1I
         EqrW0/tKq0RXoUIl0WBve65amCNEGp5CYvDqiTwL1U8kRpI0cOEizYS3eXG4+RSBwRVf
         t9rC/ZVk8a0JdTS7hRJB7PJjmTuUzqVt71gGdt7wfeFNc/AFPlsOdyI2nh9Ty3+5ZrTJ
         05mPMsWn0RbJ/nyNlU0NUYSfVqqUeZS0qtwNdbf/xNA3SSRIU9NRJJ2usTL6izAYeDxG
         /AYoG5huwEUI8ElvwwBoeF9+nol8m2nDuy7WrATCy6j3ovLD8FUIu9CXH3cx5Bp2KpuQ
         iBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977543; x=1798582343;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
        b=1/cWIl9lbqU2svg4Sf9e6gyMjM5YgPBjwvE8zvAcuOkXkp0Ra7Y4VNj6y/gwQ7AB3S
         pXCktyQi/hUWQ0nJ/b2DwvE+H2ym+H0Tm1Arcrex+EHNGmowqVNzO0arxPpAr90bpLXw
         OmuDgRd8qNT4+a5pyGgOHVgkbY/bGBxcHDJCCPzXfkM4DExaCu+fxMuNfHOQErLFijh4
         TZ+lpetXYq1v2uD1qfIHVkQHjsUY9svbj49rPnbxaFNNG2q1PWTtxcL3EdrKYCrFGCPM
         0RARo246PuaokKETTazQYqzNF0jbItjtKYNTPl2Zg5DMbTbTJ2vUZ3hSpBeUfpMWwfrx
         /sOQ==
X-Forwarded-Encrypted: i=1; AL+hErGCz1YW0GUKuxh2yg0jpZHcBO3T4QXvOHktpLcWiEZAPMA5DpYELfg/wvFMvsuIRR5BslWBaerhecT5@vger.kernel.org
X-Gm-Message-State: AB4q+uHuaVpGbggr9siN7DZkgpsMPO8gXDA8l/pjB+8xwEb0cWGIYWFb
	CCOW+BA84TLuVc7tqxB3meUxl6gDf3K0e39q0otK4t0V2k73KyJ6MUMslWozYz9zPg==
X-Gm-Gg: AZFdTZfO+ZRsDE3DdfMupzYeSNML97DqT3ueCGxCd2mvE97fE3i3H6L6f/HlRF/+kom
	NjxElQbqE72c0Azw6trvG0jnAoAkOx2NVFL4sUO/bA2nBk/JSLYcjz3Vx40HR4tKno6znCMVVLX
	pUe2rnQMNF0BJriqt253/cF1ngw+Qv/xmODLZyjtNIoPEw+GMynK2aJ3nwF2/ZePpTvd6bleiVU
	4PdnAnqPgpSuQY4NOGwR1OVpehkYshluR9Nh1V0WxqT0fG4SCiKAIEeRzUVfzvJQhno6M7EIuvq
	c3oZKLFMQqqSPDG/8vqRCzbwCIDRvjaRR9RFE3MMnVELgK1HWYgc+V1u7g5/FntYcbXoZLR98pQ
	aLxLMek3F4Mc5f4hynBkgNxnZSQuqlLmsydltmZF5k37HC57KD68oaTv3vgmhz8Fra+WedmdO6U
	42d380+VVb8UlEUxqQJeFp/tu3FIBAg1iFYKL9SWyu7DJPZ65FPrcApNJHHaOPYC7j28vxn0XSI
	e25ehJ+dtrGoVYbrO7DnX16P2rV/im9zSMa/L5lYgZAyRSLI6aS/mxTkcsdrVcEsNfAw41b+WqR
	qXt1UyCVyRbYADiuIP8QcsMf8tuKo4Wr95KdH14xoIuiR60SwZ+r5TzAPBv8zwPRc7lrzeMJ7Ne
	RobYGL0y7guKMbHcLKPjdkB3gtk1Z3L1+sPdnjnWdMsm8PEa7ZQrsZJXe6JJIQseJlveTc3ttPX
	CBlR45vxrQzeoy2ufc9Sv6sRrKvepSdiXl3vEM4CDRVJ4KMnnHMVuwziKanVoCvh5RdEE+E62wj
	ZaXF20FUYjWOLM4zEneeaTDqeAOEkksgJVVftNBv47w1gHzPfQDiFG+tp/cqfDIw96vl5uVLdDs
	pqorMO1TPrUw75kQI+B8CUWg0jcKyVI=
X-Received: by 2002:a17:907:3f8d:b0:c55:d76e:92be with SMTP id a640c23a62f3a-c59ea807713mr233614066b.19.1797977543249;
        Tue, 22 Dec 2026 14:12:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f593dsm280877166b.43.2026.12.22.14.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:12:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robimarko@gmail.com,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 2/2] wifi: ath11k: support calibration data from NVMEM
Date: Tue, 22 Dec 2026 23:12:21 +0100
Message-ID: <20261222221221.3299031-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-3-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de> <20261222212954.1594349-3-julius@bairaktaris.de>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 22:29:54 +0100, Julius Bairaktaris wrote:
> +	if (cell_len > ab->hw_params.fw.board_size) {

Please skip this version. Sashiko is right on all four points. On targets
with a fixed board data address the calibration data starts at cal_offset,
so this limit lets a cell above 128 KiB run past the mapping. The limit for
calibration files has the same bug today, and v2 fixes that first.

v2 also reads the cell once in probe, where a provider that is not ready
can defer it. A firmware restart then uses the same buffer, and an empty
cell falls back to the file.

Julius
