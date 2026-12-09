Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826029;
	b=TkSSz3De3130sgC87OOX/JQlWXlsceeTX146cVFRYB9xpMaxJ/s4Uuz+Vr0iPL1jXOp8
	 eBQlP4/D2iPcuaqV2rGukjlxZ1CejN8GmsRBHjxjX1TBYQ78cDCm9Ftl/DUUqsII/poOp
	 zRf3ZUYRIfLUGFzmxdNIwPGwa6Dq3ZHIK4bymUj6k5aWvJf2Oxnx/1EpXR0D1rMUu5jnn
	 4acGpTSiCnSbz2tN0YowAxow7Lt+QxU+pU55HoIteDSIxs0V91O4WfBmRwVwDCQHTQE+5
	 A/kI6GN7OFI1FUFaAmGHZhA3f6vCWlr+jmvRG97/fkyvnSS5zH5plVH6S/O5GZa61uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
	b=zj4eRwod4Ts8rVyT1H/9B4QhSBfIZFkRv/qzCpob1CXjgOLoDjaIshUMw6WOTv1TGVIY
	 SLNtslNH5Si4AE0ulv9DDioTWWyJJ7ix3DTu2+SFmlaVwEuhGKS4KTe2Y/cPNaqNcrt74
	 odu0TjHYFxMMs1iCb6q8jECJRLC5J/LhfG0xPitJblMp8Ki0b6KJIFjX1lgvQpym3czte
	 yORBGlE9mznW9cuyn8PZ02sUe+M4F7FVbFB0ATq+AeFg+ZF6KvPoTRSMHYfLLJhav0BqY
	 /yAE3BUMVEg5LNz82gp/L6lN8gnb3+MsOpXKzIdZTRmpmf1bZ+3wPstVaw7CPY6WMkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+DpH5Nd;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDD3606A68A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDD3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+DpH5Nd
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so972088a91.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826029; x=1797430829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=H+DpH5NdAPkqPIcS390NDwT1GO7oOjv+CcvNF96XkkEqCngEHPZ0yXlI9TecEv2Cym
         96kpfDEVgCxu9PPmVvwNLOBrL09by6l8DGZHpmOCWb6o81rwMqGqBjxGLLorDA2p7Pmq
         unGttGBitlj3JFaPkBGew6voiNDwGgCPAjh3RVKevCwEOLfvnf7X+9WkMn2B0KjQ/sQf
         S6I2I4E7TKhZTS3DKj6V2r7FIPNQ9pQ7wXCfJ+RJAApTaoPmwgbf8b51XPaRtZvbo/fJ
         zK5QzvN+slZA1Zq4AW/9JU5XdjkWj+vh7QJmvQGsP4zTBUY/3qvO4zetky0W6a6Doeqt
         cycg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826029; x=1797430829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=HJ95OiqlIDGTlFzSgpicOrrDKUdj9Y1mzWF+esJhj5yTKcSTsbrOBvS9xWsSZSEJdS
         dr8Zn2E9mMm5CW2FqrKXFesAielTgz5q8K3xaeUs58awlSpVtQzmt4ynR/trRZntA9bL
         QpCh0gCgruDh5Sax95T27jUYMrIbTNYUermlz0ahRDQMM1ptm+vIdnw4+cOehjsNrEE3
         MLD0lNyp25ofo51Hgh5cB6cK9eIwLyJGhr/BHyFudvNAXErwdAyBGzoHMGM2HBhaFCoV
         VSv9cLRuNH1AiHrY9YKu/4/lkmdsV4c08jVKAWvmK6qQYdazt8kzREwk50Ded9BggqS8
         gJ0A==
X-Gm-Message-State: AB4q+uFFUmOJbxmZxtwfi3z8Q02Rj2CU7a102Q2tvAErsTZmcSYKJHuq
	JmsN5grrGkhznel2WUMoQ3lYVP5N71AYUcff8vYmM2FwLkmBvouS6HWo
X-Gm-Gg: AZFdTZfYJOrBdVYvXB4RT7jMIsliy/1gdfsmulncUTtduvKmIfl0RNrpGk+kwHAl8jO
	U3Yl8HCY0iar86LLdKNlHvElqrjaZEZHqnvID+M9A+LOcJrC6wGQKhIysDnC5JNaah2Z5gdniIx
	GI9ruVhEvmKOhww4IgasjFWlwWITn+fUn6u4Dg1POwc0dOUna51J5VyNUTdbvNyPMYt3QchURP/
	/d5evpOeG4vQ5XJ9tEgBO4B1iWFWcNvM+tRREdyz2QEbDBvWlxt5tOtM+xHWQ9O9zKEpDFpma4t
	Ylfm7McAWVJ5H3jTj8w/incf6qTPjlW+kRgVBsrMYpDsqLN26X2UXDwJkzbsUQkdxS/YXWvSSCG
	vfl8Q5fjYj0lYxCVH0QrvK6QJDuNcf94OZjewNqciekeYW6vD5F9nBiNI3GIPLpe3ZpwBPEFzB+
	G3orwo+MF6jNO6difWpJnSqtoDQQzrgK/KUoOf24MqJRSDp9Kgky2G8PEQgYBFGp1rgemNjkC9X
	bKu2rluJE3TwwBT9BSvZHKGQGheiMFipuLZBhcxvEuxZaN+TJAZOG4g76RaYaU0iPOqBQvuGaPO
	+SOHZMw2FumqQECHv2rDt0Kya57FhdUIorCiLu3yuMUmPwvteK1w0gpFlj508EG8SYCEDs3HIcA
	=
X-Received: by 2002:a17:90b:3848:b0:3b5:35eb:5ea8 with SMTP id 98e67ed59e1d1-3b86f3494cbmr2231475a91.24.1796826027959;
        Wed, 09 Dec 2026 06:20:27 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:27 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Wed,  9 Dec 2026 22:20:13 +0800
Message-ID: <20261209142015.722249-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142015.722249-1-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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
