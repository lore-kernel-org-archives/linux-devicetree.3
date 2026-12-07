Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676141;
	b=qRrv6LIbmG4429Sz56V4T8/1SrUja0wsgfrAIUv+J9ut0Wvs+nYS5CBQm6wyd55O3x7p
	 MBHmpAe2RFTvikOUXWNG+XXgv5CrZrJ1rIvzag0hiO0MRNr1tZ+E841aYKujgLCFbbszb
	 MLwDrZ1759XTK50Th6mp0MfPFpdt0DQpa+wl7ejrVQfPpVDcslTEmBJLhlOpcV4fc1wcM
	 aiLlQdqZbSYdQmp9RfmkXJYVVJU/ZePqZbdTwxiGsNnO0M1Fhl4ipPk1JrNcr2Zm9DCtI
	 UyPkHKjPowOPqcTPEowjupAP/YbKJpyIrcRKQ+YwvoKBoEK2I/Js0UXdWB3HKvWcoqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
	b=k3EluezFTB/F2RP68Z923SWBFclhb8pIh1Tf2yetkIFlDrvOppUk6v/ITPfWwFFIsDZJ
	 q4ijNmYTJr1wbIll8000axQLdFgDJiG7dFA26qT41LWEkQZFd3kiMhnpqWeLxpIM6lI8Y
	 gUCk7uDVYDurZgYoesvZpTxAR5DBJySv340BIDdxEtqNpQ8Qhlxj9v3flLMEdGYaQs3yc
	 sUOQATXbT7O6Vv94VCcSQKGt8sK9Mzs+EydAwJWGcuR0gD+UU46DQv5MmVYCJjdt7iF7+
	 DkqmDOVn6T7f2SvlvsjU/Zc6bqet8nqNzB7FN/AIejXHtUi2cpTNO7HU35YwakJNgBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gDFm9WJ/";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994F9606A6A8
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994F9606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDFm9WJ/
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03eeda984so21582525ad.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676138; x=1797280938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=gDFm9WJ//4q82TXn0MWys5Wkdr9b2sa+uYdSlfCt70a0u4k/94AKnqKU97PCFRJeYg
         cwg2DzYzSsweUDDTnz2gjttoPJVCrkPfrjBaLG6F3bloG6rDrHXwHXUXTBP4gC6qARRp
         rqhI7qsv+pSX6tv8RqXFWe1h+gk55/uokcYOwfCcXjlgpFG3O2oRTpP4bqN9VP9us2bZ
         Dlt7+J24R6STWFuLSVkhs+N2QAMhtE65Cmg2LRw/FuOj9jtqNaVJzcjsKWbiTl2+4veC
         10Xu7mBqqKMhZ5ZNiTrqqCzpIPlGGC1tM0PcKnGIOGb4Zf6ElzjtwGOwSoBwa3MWZfpU
         0UEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676138; x=1797280938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=IPQF2PkHeZB9MM4h2AqX7TbPjJdt4b8r5m8Qxo1GKiZO//lan+1rdG7OUUR8P0Hc1J
         /TxzHtCVJLXC37Dt9lhMSSgy25FdhmFGh5gIFUDB7+3I0gKuVlc5l1eoZpwFD+YcSefC
         DNkWDysquzijCbNoCE38fwc4SXhXSI/nawHH+uKwI06PBMbeMTS6hwm/nJaDrF9Gd0Cm
         LBCmyKAocwoCJ0lgnkiADBIDWusyy/A9K42CWbuEwyU04yp3t5ZP3dX5qoTf4tEt92iC
         mLoQzfZZ9QmQZ9d+2DJtNOLQKD6uONeCDWVB0rUD3HzHibiHM6A9HWBJSloFDEGSaXmJ
         dceA==
X-Forwarded-Encrypted: i=1; AL+hErHaL65Sgok+UBgFGIKVxbPpfAUoiNti8+Gkqf341425BJo/CUgbe29xdfe7+AsiBIZF+PZhLtHYJ7qT@vger.kernel.org
X-Gm-Message-State: AB4q+uHVAKF4NOU5aSH8ag/5vESw0WhGm//AWdY2lVwkEajOwhjnFr5A
	EmfO6bbUh0xd/h8U77LIrErqojDT7OyZapx688AW+hZzV06ef8zqR6oL
X-Gm-Gg: AZFdTZeXtuGoAai3jqLDJAc/5czzSaBK0YbGzJqMI6c+SjYTv6pJuZoSuFbh4TJvCi0
	MycyUHfRLkS4TxJ2G3i4YG2COOpA1P92anGMdfD7r/SdaVAPOGazj9gc5kEv06YduTvJavy7mAX
	FcwO6cQVNMaYwGdZeJzHW5lzAHc8sNPkhWerpbDo2GLwpDBm7qt/KwTy6nQvHy7RJtA2+U4fhru
	uOTdOxml5and3/gynrMoUkRYYjoOSlCZ0u1uJETsuXng7WwkZnnbV0QuCRxMs4+NMD+irHbOgxL
	IIAuOavyUHWw0ixl5F7svjwgzqGJXNBJ5j+C5KtoQIZ4amvaqlVfw7XyUxzwaEIDz5WssDiAagf
	HW20i2UVMao1Q52GQv7Xhz1Qc4C+7Ic6mdLS+1gecP+gaursoZI4tKsPBbKbrtQduAprzBYi/i5
	wb7ox8YHM4u5sNGj97k0vdb59MXHK08SMGg7h2Ep6W6FDm1bEMTbtYva52zzW5F+hmFY1gT2RuK
	IRsO3+g6u6xv9NJyuumiPszLxSYSI/9et9g7tHcHQysx2hbcv6ftNKeKFtfT+Plcyxk+R7Wi65J
	GaQt8yrk3kSX2Xxw4nrXCz+ua/pT2piKsjwBNj3GdpjXZG1aSwvOo04NdDVxzpmqQz+V0vFe73u
	3j6xrslYQcqouvl6vU350kwT+yYQPUd6z8jiCTmSz14tTwi7dEj1eRcAc8TTW+NwAKIG0hDorTS
	GpEw==
X-Received: by 2002:a17:902:c403:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f1ba148da4mr111749065ad.9.1796676137928;
        Mon, 07 Dec 2026 12:42:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v5 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Mon,  7 Dec 2026 12:42:04 -0800
Message-ID: <20261207204207.55818-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

ATH79_CLK_END only counts the clocks for the driver. No device tree uses
it and it is not part of the ABI, and it would have to change whenever
a clock is added. Drop it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index eec8f399b9e6..27e31452544d 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -12,6 +12,4 @@
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
 
-#define ATH79_CLK_END		5
-
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

