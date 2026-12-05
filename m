Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472920;
	b=Su7eL8JzaLhaw0Xv/hkBkzIMLrFqyqgC/XIsjyA71i4iVR1Qc5khQO9zqViIzzA7YDSC
	 khQx3T35b4h7r/Fo1ZiRBigJtcbyBhBSUZ//EFG1yitRUBxFcD0KbvlKJMsy1+DRKCBfe
	 AouNCZ+OHQljrRMKJT2SJIFbuOli7CF72NIpYyMZEhy8GRIT4vP1pDH0fJuLmybNx8LxA
	 mlwJyVyHZMF6HOacCD4TZ08CeRIPXVNW2oK6Rzh9duEpcWabGnOqCE0kHXeC9Xyti3Rae
	 eInVChf7jYmGj1dwTGHzY8PgkJoM4f3hWfmnAQuBSzDAyzzaD8254jnCBVHXZIa5jrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
	b=HThnWjyLH76TslM0GMfQL4BITTKcwrAjoqGXTRQ1XnwF8pwYD2se0MrFT999gqitz4aj
	 i1TJR3bJqcFWXz3XuCFWey5JCWG13xfb2d/fLeFyso9YLub96+LljPkXbE1uZxx1BhItY
	 6soe5hoC1FTD59pC+zAHbxw+ZyfwUIbRdk02ae5D5ivLRakTx4AnGYJqPXCz8bekICEGw
	 dfaR6Jx66agIP+K77lKUtyUjSklFjNMDhNI7jdwTYC0+iqcRq9x5PTL5M2Quz5VSE8lZZ
	 lmo6m1zo3wrI2tFfuDFG2TZ5fCwb7Q+79nOo0xLU+SDCBLxKUHIVXqByBan0mkEYzbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxvHWHvW;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0D1606A32F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 12:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0D1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxvHWHvW
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so317858a12.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 04:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472919; x=1797077719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=GxvHWHvWx06xz9FmeWHA2cbcz1aTKK8Zd443TSKw9dY0Ecq7TPr5gf1ikgbzQqvwGl
         BRicgTjH0wzXtuDRaPzxpeeZPmXKxc7lXmioJ5IjjTsveCOgtggTOdYBN6aX3i1CIxNm
         h/JSsCg9EeJRK95h3Cr2xMxpk5V/gbiceuizBdiID0eVnwc8YpPPqzhxXpTGLm5rbfkD
         45+8wLtX6JIbLgCLD1aFMSAz9l0OJHyBL94/QFlpS1bJaK9Kw9lYbgXHSTATgI7pGuzh
         LJtvsXg+xpldmXod+jUkzf0p/RrK+HtMDvjyuky50OFEfKWjXz4qsVbXFNNRVAIXMBwm
         uaWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472919; x=1797077719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=saoAUUQpHLp+SCffssH7s5XmY+AeM9OWdZEDD47sKUg=;
        b=PVTdx7CqRjYgWx3CuzV2oICqMBAgQ8EXZD74Mlw2Yt3VetQ0Pc2rp7zzN7u8fvNrAW
         W0eXGRpb3zJ9uWCqEiFMVN4pHXhqQP7NaZBWeFAOETH0H3ddDVDi9U4po/LcvJJWlFC1
         Bk65PVdS/j3FYM3QjoxGQSgR/t57JNPr8neFWG/Xr9SKZC2ANQa91dJOVLZzn9Gplf3O
         mEo0HuqAqIGuEQ5PEnw+32qnrJXhr4SctdRPRSBMwqtpgfLd8UkpikLaIo4AhBBnLeUR
         if/G1UF7KbJvsyIq6TeECuSU9Zv1bA26azPMs+Xfd2obxWHoaQc7cN6gApf3BUB1c5Is
         GmlQ==
X-Gm-Message-State: APuU4Z+5SeISVaWr+h6hC81+A+YQGDsgdG9aIpqQAX82XSTxIov2a78u
	YnMgRyywkROyiF2uZhN+DvBVddrFb/s9qxwxY3cZg6KBHROH4t36nh+s
X-Gm-Gg: AZFdTZdPVxN21HXXtZK1EgRrzSvcN64lr/7E5SdiBQlexlXJby8BBGoc0IPo6IAde70
	ZskzZUb6ZZgIB2mTNjXFN6aFq6K7Ic2Lyzqoi9VVsTJclU70pdxwA0eIBDha0aJe9BpF2JNxpEO
	9libFTnQk26wDq22pJF6YjTo+8RXpZIwnMcMlEh+DOD70FpM+QQHaYfnFfgYyyjGz3IEBfgcUn7
	Kte/1txllwPnZV7U3F0NOCHOVKemqBUn+BiLl+hKgMQ2MkfrWGCRFSFEul6TTp7lWLDJpEe6h4P
	76Fshone7v5L/4lE+I7D07ToF704xFxofbBPgc4ZEKUHDAsABD9EXyl037myb27UCo+lJutK1Aw
	fnNMDhwq4CECySQC9KyXhUAoS31wOM4+BIYuj/hQfz4M4KriPr4KLYLXjCickqKHW/i33XRrSLC
	5AYxVZ6010ldMSq6I8yFs8uZdfVN8vGwc3Adj7+VEQQ6RtCMwQbiUPcYVVMGlhyzEVyvaiYbYTQ
	3nAS4quPp922m/taHp7XVTenk9hOmFkdfDqGLiNgbNEWI2XSynC/11x15Z8lMYcTc/YBNM5srrc
	7SbBiqxKPfG+MGDTcv3P8RQxku1jkOdircmcYGA=
X-Received: by 2002:a05:6a20:a12b:b0:3fb:b38:38ad with SMTP id adf61e73a8af0-41561938e95mr4684013637.30.1796472919102;
        Sat, 05 Dec 2026 04:15:19 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:18 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sat,  5 Dec 2026 20:15:05 +0800
Message-ID: <20261205121507.52434-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205121507.52434-1-jerrysteve1101@gmail.com>
References: <20261205121507.52434-1-jerrysteve1101@gmail.com>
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":
