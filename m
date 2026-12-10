Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916483;
	b=Cs7P+HnDHNVafd31BKRQ2QsfM/KJ8SHwKmlapC2l2h51nTdI02g8Ad8YsXWklsVg+kdu
	 fKBtcbM9ZXKHB4L63TSmB0faSVTQK7cQIXPD77tjRAqEuPYPrqTjPvE7+ClQr/jdgJCw+
	 YTMU7TkPSJ9m05GEyJgJlWgSFh/sPTPvBlygG4fT52yUxWfnYbTlDUMeVFAkLgQ2+jPqC
	 QiVaMH8CfKtl2zN4EKdYSsFzePu+y+QZj+8z10pGFdpc1mkla6rbjXHv9Wciv2myMfSsx
	 Hm2IPk9Y7eyFui6Jq+FQL30PGS2FgRcSGFCkjblsttqufItkkDlkqDvLUNMqKm849kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
	b=MLmVX69KtjsU8pmWLCw/oJ+lnZTSQaNOtUhCizaUtXSDCLy71XgqUHhx2yWOnKd4PxHE
	 xWNEWaPLdl5IhJywOB315j3sM62fvP5eQQXNruYjQwBtNo4fTUpbhTmxqv8QfdMuyDNLT
	 IYuYGQj8iFimYRURl5S2jeTtAakhcybh8n6f9VWPWBX9Oe23GPcj6bDM8Xbz1AxdAB/tI
	 8lWmAa9G4P/5s3CS1XTMR2TpBBV+aq206XGAU4dzMR+taiK6WM+YpmmB2fYaCqYa6RRGv
	 CGl4b9JnvmMvKRHUJ0rIEP8H6owfi8gTE1mF7X2FewfqVVVaVIk5faVAH5FSjsHWTkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xfceG/2g";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED19606A334
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED19606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfceG/2g
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f037bc348dso19226065ad.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916482; x=1797521282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=xfceG/2g3NGrjuz2RRoK6M1GVtTMGJRq0fR0R+YLCjeLFPzcf2ECu+A44/WAtM/6oJ
         onG18z3J3ZOQfhdjSY+zHUm/HZpS+1Fh8AUnnvChUxpZI9HbgvGBFqZ824waPy4rqknL
         LKV1SSZb7w+sEuUFVfXypjeki/0VSyphq2SOO6kobYkny4wDZjUGmu7bx5m64Ei+Fl8Y
         oy3b6dFeThTiYgq7Uu4JuR4b/MPz+U3M0GtdRC7A96BOMG4gl2UlT9z3Pelm0UP5LIgJ
         0GpH4lRF5bdjhPHYDHZBvdmzk/QuOZ8SJyBsa2Mcg/wq6VoquXVNbZgCU0qxeLratTfp
         AI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916482; x=1797521282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=fqWU9dDJGS9KnR+tDy/PdyiA+KIJV9J03niDLgizFBDWH9qbBNekSxRaBbo3WVSWuC
         bplzOadKZbDJL4pKhapoeRctrP7GUaK/jx+DRl/TMExOGOInYLEzO0fdm2rY5NPHBKPT
         +TEBZzPi6HQaRDNieG2SX5oMmbyYlRmiU5wZ/cvURGXJQmNYznY2DfeWmVWuwtAhp9Ru
         9D2YC4sGkZR1QrfBQhRH8+du3CGgAE9GIILJVsbNI6ILPa0bwic3vJAg3pXxeVvRMAJV
         S8Tql6SZM8MrDJ73jI30fBogEdW1BbzLuN4pOB7v/7L/yRRrqhUWI4mSaUALa2A+v0zG
         1mmg==
X-Forwarded-Encrypted: i=1; AL+hErEaJvUJFD9dENApNhDD42vvH5CRigrbinpOBf5hrbmjpqUYP7xh6e+ABDEYSH6E7nd1f4p1XwrPuQuO@vger.kernel.org
X-Gm-Message-State: AB4q+uFDXdPhWsq28pfebqMjhfGSpueVwQX4MTYfAfGp2oMd3Do7nAVM
	aSefo+me/qnbtT3Hu6UQBpJPnDofL+TL10yHfblQIZqHvjMLLbYSMGp5
X-Gm-Gg: AZFdTZeYUQZG04KxkvAZSUyF15HdVM1ZaZdTeArW3kB5V1UHS3d1lKMdsz02RX1KBRr
	8WOXiU2E41CHJ4GwisbspPXx4mVZzsI5Fn+Z8gT9mND/mROCUg7aZ1bZiqg5iaMoSrHljV2ljNv
	uA3X6r5O3kQYjE7yqUdUCrYIyuFPMAHrBeBhIPvr7EAGx7h4e+njuaRVfrBuYSvnpfh14ti9P85
	4BNhvyMCr4pELAlq2vm4m3cWYCbP+iyzZdNEoYWlw7/LAtqfRq8I+nERc9rKAgE4kNl1qeEl4L8
	jZIjKy41afKjUjl9hFThB58fr4hWQIbVH+6k5HFPrHL/KsJvLvRDibnNPM1kHJ6gwvvFYiLZyWn
	IgU76pXQV17yVIYg3LOoe5nO1ZPhom8NhVWq0VQ2fJISK0Gf7JSHwhMulc2vBhzPOkfozVSS9Sx
	TviyNM1mo9AqgEuzGDuCn4OfFVJ9PBhyuyMyD0v2bVg49qbn+h/pWAWJWJbLvFEmSzJ5F7NQq0f
	xmwDd1+zF+wI1rqoEbDL3F/XTFQO8YjrC6sLLtjtBhvqP2xRX/BuaLOzASqv3U1rlXF+mWe8kF2
	WlauLeXINSWOS8MeD7t+DB8=
X-Received: by 2002:a17:903:1aa8:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f42c56a545mr63596245ad.41.1796916482431;
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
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
Subject: [PATCH v4 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:25 +0800
Message-ID: <20261210152731.95070-4-idleassetsd@gmail.com>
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcdacf..49976c889f123 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.47.3

