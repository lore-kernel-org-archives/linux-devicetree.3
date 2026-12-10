Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916522;
	b=op8l34THxkAsWlWvtdgwH8eD66k6USB5/ep9UjGrwS1J2k1qX7G9tytfCpS4+FVgi1Se
	 Fdve3/xYAdknUgJIuSawWvvxA/ryGg8U8DPq2/07FmvroXMxB20qdgKCCu14ByfXJHWSB
	 G+lQLLtpz6nRZjaFnXVzWe/8BIEOYx21VL0gMrg/wye+BmAu8aD5Ivwzc+fevD+lexD3p
	 uDxnonJrh4z33uqzsSccW1N700Rff24SsUapwrPcS0Yo15nRlA8uENDf2lLir3cVnVWDH
	 OZ2EMS7qZfyKJCuZtMDqYIdCt5DvGXMu+li7efEUKvvyZnjjMZCPWmOds608itFS/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
	b=GQsEHM7f7EOW3H26pFHE4QivwjvbQr5fwaSzn1dDqllqBN5aauqmF43+61qS5gkAidFv
	 zf5QW0Bc+ui1ANF2KE1vWhbdSzETe4wJIroMkA2mLS7zrLU43b9bIAT5oRLvOqrlDoohq
	 xNxaK5UjH33ptv8x2ANIKFfR45dCNhMCB6AgwhNJk2IV8FTLuoElEUrpreiBN1A1R61nL
	 uuajVoL4bbvPzPbDsq1kCeHMxdiLJv2J3TUlWq/bcjDL79Pu0tj6kD85hSqf+GrMqL5Bv
	 YDqX9k59bN4MZ1IlNKE2sJxeAh1HOItaeUVVSKdDl9CKYbO79LSP2lxun2PSujPBbkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pLe1/dvh";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3D5606A32E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3D5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLe1/dvh
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f07a960666so20252755ad.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916522; x=1797521322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=pLe1/dvhNB7CzrhtbucbuqbrhqYFKdAMM2HU/LRDAWCmAm+RYddQ/e2QvkYZvatJhE
         H1woTEySM9sFmAedYcaJSN1zg9xkhJ9O6Jgv93cKiwpQU6EUCW/EUOptNAWExn3QUcPR
         3sT792uo/rKsO19KseZlT1kUxRS0iK5Xm9WVCLOK7J3KjffrfMjOzioBGzRLyuv3m1yp
         3HRkK1HQE5kj/l41PDcS1nhQ3KANdd9lc8KDdhU+FPJgKIaScKi773WCoCtPgJwqePkB
         JtnDEou3VJan3Co9x/8TfDV2S7baeLpmorMOTtZA6Af00A1FEaFzsr35+LnubyfpKyFL
         fGRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916522; x=1797521322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=FKnyEOhJXU9c8kOIWymmVZG7Yva/QeFVeht/vDpG9LYiQZi4/uRv+ykd16mle8ZNJ1
         D67zz+959n7+6d6IW5l+1nvgNFFRMQAJz6r+eaq0Bk/S2Vc9PP4mHgu/PPtFo09H01TJ
         ofJpBHdJOAH6rfJWEHqlXsAySErdngp78QYu3Fc+AOh4GRpy0Ne7F8NEMzE0LL6/YK+W
         WEqG/MM3yyAQMXmsM3JsrcEXectXM/u72UEET60bIn4Y9Cv8I4jYgjPulBKy/gNWN9hZ
         rtcUh1G7bBZcxmK8Y8lTiKAt48ok8egmL3OSwdZsusfBb4xK21sWZtKdMY9ZlGZ3WBCF
         jcvA==
X-Forwarded-Encrypted: i=1; AL+hErF31CBuXenS7N0igodTDCVzVkoPW7cdgaO3Fs6GYvHTQHDv1vsQkUgUmDEB3rzfVgJjxczWeKdUftD3@vger.kernel.org
X-Gm-Message-State: AB4q+uHAa08w0oOflRCJ6KSN+S+M37UGP3YinqJEWUyES5liID9bGpxk
	/XlsoCaLCf8ecPZxwN5MobtuvpZA5M/M+jCIVasB0j8HErzZW4RwkEN1
X-Gm-Gg: AZFdTZdhKyUyrQq3i2J7mlWI2te16Z/JKm34gpyHi4iFQBzDGZEqysuMOsP3GgRVVcG
	iwIszJSPc7Ir/Sw/S6eXIKE5m37KZ7SncozAPFSvM7hbxqnRVlz01EcNrD+xLbxfoEEKl04wPD1
	Ad4vq1fKnJ0/Vmju3XAVYc/XE7+dEl24NdJj+/G65B+WR3L+H9EZNNbcvnl2m6Y+a/5gbd7gIqb
	KiPKLCV0/ApV5kQkxvsNbHtINJOkeSjM3PToyGdAQZfAV8188L1b6H4TcL02a83ujyBqSt2+zIC
	I4GGPwswu04kHsRoBHNJOGC0Ip8cPD2qqaTNoJvM4cL1oRsYQBU51FqsabfV3G1N+GYbWs9Bjgm
	3R5qSiJEMtr0fyBKmjKdhoZvo8BKA6BabSJtdQi4BjVXL9hIRFoaDGJ7nLCAKGlVl++b0C3xOEl
	FrQtQnKrP364oFLewUIYWDsAOW7ro6O0PwjM1xyfjEco2DokXQhA4A6AnTHQw7ZhJ9XjiAGrFFF
	GuvmMQ2T9DVNpwg1z7RcWgYw5/zvklVLqZ4WB1xDO9yvQFluc65VDjbZ2gSlfubOULf2/V/hN6/
	f5RKGUpMJCYRJaGBMlfoHEE=
X-Received: by 2002:a17:902:f647:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f42c40d3fdmr61959985ad.28.1796916521641;
        Thu, 10 Dec 2026 07:28:41 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:40 -0800 (PST)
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
Subject: [PATCH v4 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Thu, 10 Dec 2026 23:27:31 +0800
Message-ID: <20261210152731.95070-10-idleassetsd@gmail.com>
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..50d7d9c04ed53 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.47.3

