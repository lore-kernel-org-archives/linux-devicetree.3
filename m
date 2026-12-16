Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429507;
	b=dVnHj3cwFDiNxja5tWuEoaIz37SLDJ2huOzZ3ckiaHi2K4nNXKydsEirM+dZRL7cCYUE
	 0fjO2VMOWcGIqQK2QTmZNFNQVDTXnYpp6y5x374nxPhRjDiuZnZaLYoI8wqOivgpmZAjb
	 DMWJPeClz18TjBk+y2nn/Cd/kOSP2LchS4U9joiQna/9msGRBjZh7fhvuCT00PPiHM3Pr
	 GZloTyrtirsfrbaA2YyiiuUWrAsf9GErDzNUckl75zz3UlVA9USbpzXxBdkpGCo3QdXnQ
	 +DkpqbEPWa9FJpDP2ALu4BxQmkABcRsv2bdFaQxkWhaBr89tcdfNM5LO0MYOcsy3Eew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
	b=FCFZpFA6xbPlfvuRh6hygXwJllXbsu4Le3BEq356UVIbusLgKjgcYMKzQs2Oi3vVtzX6
	 ZdnZyBkc8F3HMytDTm2hOmaI3lhjmPqgGtBU3X6oRmMn5hVerk9j3HrP6Dgj4SwXl9lG1
	 gzRfhAi56GEG145Q/n2rcvKUqxg1E2uNe1De46jBUr1o3K9EyG+OMqR1auo20L61RZzXH
	 Kqr/GdWDqclLxJhTORyCvDbj1cMqgbWGNeACgnm0MKHSXwm2FUxkhru95G5gPWqrYy82T
	 5yynGHvyyjGBMHDHNUsYUuQG8d7AArOAGBOve9ffigwBsAkeNuJk6lvEAYb+kxJlotw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOWzk6Wm;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AB3606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AB3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOWzk6Wm
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so2839385eec.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429506; x=1798034306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=xOWzk6WmHwpGCDZDRfEj4lXV1DREtjsX5MnKub6DIZpJewiss/q+2fKAh9j++764Zg
         BBhWlM7/lgYFATJYYvG67AGl06xhLflABKDIviJOqZ7+p+7PJjXG6N5fjFffx3BLWNth
         Ff9jy4vq25zOQ3oNFu7C9DCUuNCG9f2KblS78HKtTmMJh9QwGZ/kCVgL76tlxq+u6hSV
         FNVejHb/ibZ+WukDjqy+r3U9yQgojJzG4wLRk87cYOtMeDeH4PFxKrZSjcZfo32oVFFi
         gay48xJdJK8L+tGLy/tZDESWv/7JKxLd+S2JjZs9eyqXF7vInehLY+GiidFFzgqXLVDW
         vFSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429506; x=1798034306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=I6/t1CnFG7A7GkO3174SWAcjwIObHLUrnrcRTnciuxPsWg9zE+rT6ou53bFloB/McR
         d+XLUjPe103hm2CJX7E5BoOqGrW7f6mv3WKtY301qlGCR/asP6lliFHbgQP/pS20w2tv
         ucc9kuMUVUomT6NVKm4pCTXwQpdwOurFgAkn6r6F63MY9/3BWdRQuBeVsMip7PNChK2g
         bXvHpMLVEx76xyBNjrzQGYsvIHFLtbpn0Drg8Quc6S0PgIGN16ClSfD0eG+HlgcHx516
         EX2x0TKzHd/uExcMqZmCJiMjMAKJv4Ku4bq9z5HVVfcXxMJll0h8q/r6fiwQzSHRA5GF
         H4qQ==
X-Forwarded-Encrypted: i=1; AL+hErFsNvwpAZky29b8mf4CdksLRreRu90zk8IozHrfh/lu5Rk4ca6XR54C9rycJ0p79+6Cf1sYmKM7L9h1@vger.kernel.org
X-Gm-Message-State: AB4q+uG9zd7NHb1af2k4WWneASO+Pto2CjGrwUq4odoqZLFrmkZuiE99
	sjFJM5tlJXjaT/OQrDr9clhKc/kMpOTIz5VnY1I6G/JVXTY9CTFrBq45
X-Gm-Gg: AZFdTZeh17P3dmmweSqriyNJfkeIp8En5/EjkGsjg+27ASQRzEfwIsXO4QKv+MClqPN
	ihmMuSjfNBCH0KD+JK0E/L2cLMBST56hOmvwsy/PKxWUTDTekYUgKt6dYymd5y9DcnWenroXrqX
	CtMAWZ02m25IQJXYlm6gwU6XO3ZQT4+1FvNajSITyMtSzSnLYTFhIJGfJ0G9WJoNLFQhQkteAAE
	rwUzDmY5vLwTNPyXr+f7ePDaCfRMlQd6znU7iof827lDWqQ+LrLCvoXAJh/Qe2HLWDsiwo9WHG+
	fWcKL3Q+Vyms+18nV+rp2x24pb2V5AbF1EemcyxqbnfzRDT2dpllPiLVaDP8nFOiKtq91Egcb66
	CVt2JJBD7yg73g+nCNdkUS20hbgQPe5EpjqwbhrGODF71it7Wc3Fmvqe8LG00bZJ0OBxvZfiYXV
	D/Qkq1P9n9KtjY92QcV4xq1Hr9bpCZDrkT80CWdhNXK32aDffgXpn5yNak7PeZMK6FpVAxwSzS0
	lBa0+8asJQulzzdDAYRTL/nffnFCo22UlySZ6sKcBq18gszPTZ856dUzJH7kqZBb5cevJ0er6ZR
	O+4/OQF7DCJNaHGSQhXlUP7trFoUPoziLbl3WZ9ahxq50i736RT6xtEIsvBp189Dz+R8V6S7p9R
	wcB8pgi0cT3o+lXzPBl2o
X-Received: by 2002:a05:7301:fa06:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38a5734c272mr2805557eec.1.1797429505635;
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Date: Wed, 16 Dec 2026 13:57:54 +0000
Message-ID: <20261216135757.2179563-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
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

GEDU Tech (https://www.nanocode.cn) of Shanghai makes the YourLand
CodeBook, a laptop built around the Rockchip RK3588. YourLand is its
brand.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319..aacef48553 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1981,6 +1981,8 @@ patternProperties:
     description: YSH & ATIL
   "^yones-toptech,.*":
     description: Yones Toptech Co., Ltd.
+  "^yourland,.*":
+    description: GEDU Tech (YourLand)
   "^youyeetoo,.*":
     description: Hong Kong Cybodev Tech Limited (youyeetoo)
   "^ys,.*":
-- 
2.47.3

