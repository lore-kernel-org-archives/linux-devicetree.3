Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916476;
	b=HyaffPCnmmsMx3YK1cw/8yDZkwXl3Q/DMmsG/qEsVF5xa2NTEZO/WgHmjHYO2EovMb3l
	 2AkPHPRZO11mCTe2qw6CjzLFDf5N+BKwUeM6msD2RBxghP+SvL5C4Ey9+a1arPv6yx0KB
	 UBZaqHKZ5xnaStFQjN35J8BvEGXYMYe515hc1ftGqn/tN+qrnjIfZ1ChTMiXnlsbiyodL
	 BdUCn36uRf46nCylh4oiVYBzVmqI4SI3Gx6glNipnn8Z4tpdmdtK50hD25qiwTzLVzSDt
	 sx4tKFkNYYvLa+7McnL4djQpLE4tK7Z0w5vsYERcUd1z+sI4IpxomAGn0u3jqtOZ9Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
	b=F3cBleV4dibtMuD2khRbI+MYIjv5fNJVywt3dy2RBQ5hHHgDvaVgeuPmud1du4vEvQuU
	 2+IF7M/Og9z/LX8PvgKP2X9Jq3WLPzGKtmVkAlVG2aeVPggdcmffnZgiwPcHYvOvP1i50
	 uiyw+QaKgJu/z9FGIYsn7EJ6OkI5QgBQwKrLJCuZP77dEzPLgehZSwWs9kIsRHj7Y1LOO
	 mxRKq5ZuVNHmlhp9U3bZ2WYu/tlXyDDw34tTDq4uHG8Zs9LzCpLb7CGRR7jo6DVfCnzVC
	 SL5qEzjFjRlIHhqn+sf26khjU84bc+QZi9awjzNiDyhNTfDwIWLoCYehbSf12OTSlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kMe5yE/x";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856CD606A33B
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856CD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMe5yE/x
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03920c477so17361725ad.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916476; x=1797521276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=kMe5yE/xzWVRoDw6R8euNZGtN/Nb+nYNrQ+qDOTXw50cNHGdjv8Bu8Mic6GBEmyBD5
         OaxzfdGZPiDlUM84xIKWbNiEvkgNMB9Jd7kHrz0M3sOG8azeY7Gi1j8TeYOnxx6yH7BZ
         zezbUPIFPPvZDMN8uRbaAc99kaYsRy9HRceU/de4U7lNzrhSKnsyugjWXqWrkCjaLWtp
         Cf5fP2exYOlOYEfenrycsdV0O0JFluleqgJdCSs8X4zlIgZuEPmnFdn3PoTErWTObR3A
         cSnE/Gtx0IrubBmoWZtTnDpZGe2a7yqDV7MlVSbH2MfI26YoLVFifMSchzZJo7aG2ZcO
         qgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916476; x=1797521276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=kk3w7ckukrmDZ6m7DCzrYK+5QV6++z9ieResynxPpeUUzeriXcQ3OREqULCjfJnY9z
         DO3N5czpgG3u4EQil0gZkbNClAoKQkAWxOZnvkYhWVbykeneXN/XQNre9GDKaeFihxoV
         SB3/qyUKtxnJj0WqA3vIA9Jr7k2g3jjkl4Bb7LF2mMcl32Pan+3C16o5jvGBgLL73yNN
         an5f0s2X5KgLJgC7ymJzJZvycObARlthhGm4tFPTORJG9Edc0LfndC9UBdDLFE9jZWF8
         CiFpYJ9F/2WIwB4KWzfyR5CXjZQHoLDKA5ubsqYs2akoawRnCWPxhUqA2TVLbeitzljm
         r0Mw==
X-Forwarded-Encrypted: i=1; AL+hErEH3xyFiirpDGbuqhaH0t44joBDiOWonlS97DDGwvhTNOb2ZIr4fRZX0vVEkxlS3zWzQoLKUrTkxjja@vger.kernel.org
X-Gm-Message-State: AB4q+uE9o6P379OSf46eCxgKCXu7RgoL5Y8MW81PDzMaFUr7WYGeGIbW
	OhpmVvphM8h7UK7avQvSx1SHnvqV8fNCNhtW9NJHa0in4YjgFiYxufPJ
X-Gm-Gg: AZFdTZc5QBQKSq4Sc+z9WsmeFUOtBwGVlkYDWaETOAE69zBjKuTYIcb/hRWEvgSbYe7
	2F0ATx20AwW4JvE7sJRppVNEQFmSpIGLx+ncHpMdwMFSJwfPpbobwh/wrdUzo00myF+b73CIinG
	ugiG/13GT54CPYyLBOzIZg9rVtF7ED2jI9uluJH2QFyHEwes8PrCecl1LkToZmjjJSSPKM98BcT
	+goEl12uqzsAZNTA7JDFtHpar9/LTPjZB8YrdYgnom+tRMlAfeUZqzQ4oHxA3dw5flm4vo3gHE9
	CZgNjXXQdk6AENKiLtqA5HE9Z31a1RpC59l0fIkYoJPvrXyXq/+M7ndlApBkuUsEPnfEMi3F/q7
	ts6AFK1u0hSNQsGfzyfxNv21IeGV8HpndeChxvhjTbPD4K7gMj2CEU0Bg+z8G2snDaRb2mWon6O
	GiqI2+zqamhFqk+Iv/6M30+ul/DFr951psUaDvAwTwvqhoWBULJsP52TAdN/KOXEJz0U1/B1AO9
	piU4oym47JvgbQNAP7jW89YdGmvBw4uMwrZn1fTW2KzBmMV6WeQTJfeEj2lx7nEo+q399GKGS8F
	9Y9CyIWJ2sRuxEWwdflbo9U=
X-Received: by 2002:a17:902:e5c4:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f42c42aad8mr70175385ad.41.1796916475809;
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:24 +0800
Message-ID: <20261210152731.95070-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd9..658da1fdc4ff3 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.47.3

