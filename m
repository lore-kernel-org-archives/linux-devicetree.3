Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636777;
	b=wYyqFd8c6E2dMxeowTur48gQxnNwqlusJWJEFnLPj6NZeKdgJRUTFExJ8LZT+mmEcrzq
	 60a+aCJRPAGaMRt/hqFXxK+AzIPm+cyTQ2aqXUhCUTRLLIWi6J4XP8D6kwfNzvxLTGzEe
	 a47rzbrLmcaaKe8v2FXf4VOava9IlVA/nIG7rnb1tkRrC2spmqv6kA8YyWlZv/Hfyz2nN
	 Ikpsmr4lcNDjiIHIkp3IuOK7fF7mJyeblelKxxaQIdd5t6v3lcOlniAEv7KtWoA1dXMSV
	 yNqyuuYP8Hq4T2yGHRQx2eLfZpbx9Gpcxcb9RZurS4enLEZx2fdO6utf7IEExBskorg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
	b=oI8W4mQbwExX7pRWZFAqECzai8nV6uuc2IZ8aVowd1byPgRmx0ZxxfGfFCLm0zn6yFeE
	 DhF98/z6CEE7ZkTeQo2OsrWRTZ6NUgHKtfEjhFovJDtVU2f134/8PHpfN/NZHFuEm0km7
	 Mw9wDrCCG865TGJ65oDwuJHYnPmBUwspPN3OG+10TbUexaZGrdJWjXpBQoRzMLp1yooeT
	 iVFWd8MHelCcTRtLfMtV0BDKG/15WTSThXqCyycTY3Bup854NJA04jAdQxq36b93xjLpS
	 22PBygKrS4Hk35oPv5VVoO2A6QgdnXHAH0nz28C1qwGDbIsBUmCmU5B9KY/VB8Z7tAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNi1dfeF;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7172E606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 13:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7172E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QNi1dfeF
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efdb556955so3819963f8f.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 05:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636776; x=1799241576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
        b=QNi1dfeFWkajr78rIXnTenphV7dIJ5nxTb/hCGF5cjVoPVZNyDeY/cIfW+7MSctZ01
         jvMepoGa2Hej6VzCVk31mlBtAZmQbVuYeKvEDGHhOWyTT+Y9ySIAEPMazKgrlcvEko0m
         /nmBVQ+Xs45LOO5ix+nQJ41zPe133D+igSeEeUKQU0vHs9HGH4wJVugpMWQP4a5pZf7g
         sTVskpFb1QnAO+UQH24qQw4f0vcZuL9bcHuAAgpknukl0P7kmVS3QHlKL6UNMt2H8MrI
         Rd+rMwPd9wqg5DDH/Zh2icWFP8lhiHCx4fyfBbCLAVI5w8yH1wIN2yyIwR2YnSmzHrCG
         DCjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636776; x=1799241576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
        b=WLagCq/AEOlsSjFMdH8q6eaWT8OTRzsSYjrJtsOZip7lYFs5BjzlfE4xseZbHdIQgH
         6jZozAvRndV68Pa5nn/osH0L1vxwxV9kL7YCl9D/yD1s22jbgRvp0Q3e095Plm5RO5wx
         xNPnAdhONtUa0E7I2JQSmi5OX8QqI7mBr3w6Po+jqn9TdjlcFcK5Yn9nTvgtpcBNqB7T
         SyMBxWSZvOqEpPfTI5DxGUigNohvj+uTX9STAN6OihDej3873mlD3SU/02c8Ah5gwK2t
         wMSGeZJjwLR4QgqllIihxTVSYZG26+N9YPZu5L8B+887cy0pm0IXPcSlyVwb/cyR1xHL
         4QEQ==
X-Forwarded-Encrypted: i=1; AL+hErHdftfFHTbL8SbC1JrdCUjut1V0cQGtOfOVXvzQP9MNfP/E/H62wYH4d4DRmJpwk3C2KF0+hRC7AerE@vger.kernel.org
X-Gm-Message-State: AB4q+uHLmsjOfwvR8f9XfuGoa4Ho5dgXVSjjHYmSm/l1YeP9sj7mVcuJ
	bZ+FPKbjQc63z5LXxkAW8NKBpv31Cxh3qQQxJYW2O0wEKzcobeDWnYw9
X-Gm-Gg: AZFdTZeb636CL2MPqIj0nj6Q95eku6u3DWohnQovJ2xfDXVHaq4R+EWI9xniBCSYQhK
	FMpR9qHMuWVAGLgMKzjRVYael4D2qYUlL9OPqX1ZTXY2D6l7MUk4n9XCl3h2wZo0OIpu56c1sbS
	J3JK41QglblR2Q321kNE0an40Wqnbaputh0Ar55xtlv5edkdhfEeEJ0FES4z6EU2EBcoaewvAvw
	nrSuo1JAkWh20sdrtTd2s64NYm6gUW2rm9CiXq2urQLpElUwficgopGQk8QLHLVqQL20bROtRvY
	mR2Q5IqoqVhpjyK+QxfCWzSUjdAfbC6IgVm8D+1od+ooHSBcT7j9B+3b0nCqtUDmB1xCOYKJ75a
	B/oqYh6K26h5n60+oMy3WlorYLZM6qt/1aOUH3hIFt6GSrQkou0oQmWm8Qgt3coZX5E6rojXbX2
	OxTe9b7IyahGZ9vgJ/UvesSnRbS6RqrR87rWs7KiraCvHw03VMUw2gZh+Exs8+AsuUX2dbj5HS8
	6UMyb4FckzUQFMXR47r+FSQVDqTIXacQVH/boWPEXVe/Jsvqv7Yr3trtVqETNAcgKBtBL7aPQhd
	AVqI7ym+e07jlgkcWYBqFUKpNsRN+r3UJ6Hs2fJ/lTcq/+vmvZrJ4paaAL40B7WDRKXd4EdDkRu
	tGBzpmscSXZhN
X-Received: by 2002:a5d:5f92:0:b0:4f1:6d66:1e53 with SMTP id ffacd0b85a97d-4f16d661f83mr13647968f8f.42.1798636775467;
        Wed, 30 Dec 2026 05:19:35 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm46532709f8f.35.2026.12.30.05.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:34 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: amlogic: khadas-vim3: add SPI NOR flash overlay
Date: Wed, 30 Dec 2026 14:19:30 +0100
Message-ID: <20261230131930.430874-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124111333.33734-1-jnieto.alaber@gmail.com>
References: <20261103164730.160593-1-jnieto.alaber@gmail.com> <20261124111333.33734-1-jnieto.alaber@gmail.com>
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

Hi Neil, Kevin,

This v2 has Neil's Reviewed-by from Nov 24, but I don't see it in
amlogic-arm64-dt-for-v7.5 (up to 49db8ad2807a) nor in linux-next.
Did it miss the queue? Is there still a chance to include it for v7.5,
or should it be queued for v7.6?

Thanks,
Jose
