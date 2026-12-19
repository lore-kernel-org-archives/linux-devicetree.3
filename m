Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695954;
	b=rinjLIv1v2+/s88QE6uA5RkE3wbTspOuWAA4MY5djEFPY+fUHAFBpTuax6/JiyKLNMvz
	 kJW3Wv+DC8d7zD4WYt9k4UCYl+gYknGyU+hiIiWh2LoW9wtGn4ivZCZgCFQa6+T01Zq6J
	 rVSaC/RsLmFizZH1o0Lm99/gRZmZfCaa0ZB8xPHHVL8/zldmL8YUIlKatRtDYDomEOPgK
	 dZ+6IYCtAnIMQgGH6OawK09OT6TUvYSMAJKiEsio4Rcj5jp+NnkrGXvF7C+LlbAZuwA5R
	 xOmCYIDA00EI89eAHnCs0IY+VjCoh54Ne0hr/frhCG5ryiw0+DmdAaU4WU5TH7qInJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
	b=uK5qLB6ZUZVSBVTybMW6TygsbrkqzxHzzmbt+aHFaCr8G5HdUQBPre+5CExC81XGSwlW
	 0TINpuQi/5t3abiTu2evsAa2wIJ4Z5BA/mKf+8Mnyjz3nWy8slBfsqMBTm7k+Bnn3/MEZ
	 pqqmKFflhs/SWCi0UsVp7Jj7OaGsxPt+jK2xN0GeKykYzQOR94reJOznrOSclStxQYmL7
	 PAKFnKV6oTp0OJHvuzOY6k5PCfIum6USwus/KmOHrLHkRtbfRDLqdxPanr29Us17/CUkB
	 XKD8LoZR/nq996qFDExNJ1p7nxay+2YXzOFWn5NJ6mMDzlWRkTYBa1x25+A7lYlgX2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2nSDoQN;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1B2606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2nSDoQN
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c302ec1dso110203a91.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695953; x=1798300753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
        b=p2nSDoQN7VULfCe+m0FdkW2Yu9tDBO7+wNzPgan0px4Gd1cp8n5FOOC11HJz224tZr
         9yGvN5QFST6M6MNvCr9OxFE4wJBml4+DXEr6b5TYb8bl1rpMsUx+AN2pnpFQS6LVWDtQ
         xWohNzoBZ0GHCn2vQwkBl9JBHOtH2R/0bQFEqjhsc6rmaNITqKsaNlr37rnnM4Lu8gZn
         blLlWKiSorvTj2qBzCvTaFEP3bGhVjxYgjrUdA8dp4w7e8rCyrd6NoP7ngELb17s6+p3
         xKnX8y5t7u3Uxl2FOTQJ/N/tkTEiB1ygvGdqcD1Gp/fOPxsdISLKvUDy0uLysVfEKAcE
         zeTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695953; x=1798300753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
        b=wgXwnQrhSR5rA5EBADyVTiMu1qTheTC6I1RvHJyHZmKDMoIKkJ83GlJFfhoK/TrBkS
         nRWf6RzuJh8bhqR71ozU6Xw1JYW0P3rdMjjhTir2SjInNq59e6RNDct0bRt4mKr/MNtB
         fhVd1mRTxHR8/mjVPkRuFGzNBPD1VHSfdN1J5WL5SjeKwwj38drQzUUb1m6BSrWGTTVE
         tqaCZBaqJ++h49HtrF9M81296JOmiOUEp46ezdo5T8mSx5aeKO24NW74FbdC5eL3v6xS
         scJAKh79Rz4VXg8a8+qanwmuzpC5qCrJVSwjdOVhqQqP5Aw9dB9XYyflDFEacgLPn4mV
         T/aA==
X-Forwarded-Encrypted: i=1; AL+hErHKqSzhYgqMORZqjRv1D/oijJ+c70tpBuz/5Z0TDuhfegfK5yfkyomNtlVUOyULrbqe1Mx21br3kcpY@vger.kernel.org
X-Gm-Message-State: AB4q+uFGjYr/DTn8lLJVU6/jH25DXip30fgyhqscg4hcQbVD+HYq7340
	6M/SUpECv3QybnUEVC6P/BEuqcj3t6RHBnoK1PmhdVdulqY0/D1rbLp1
X-Gm-Gg: AZFdTZevDwUgwNFzTiHdtZ+aAcxKpjGgv9/+PwCtZ5rrwm0fzgCELg1sblfxW/JxKEq
	zy4LZ0rdb7jSxyhtjVpGP47f8/wKbEsq9SCmaXpjT86OpVznW65hm0mg72wMXfaHqVyJ7Tgy2ab
	ezu1gt0HgMVCTxHeFx/9xCkbP2jSPB5RipATAngO2WDkycsmwIiDRFoGu2s0/TVUpJ+xFAYrie8
	4s404u31LiijdGNpYnfncxf1gY+2GU2P7JyZP3lEeLDEhXNe4NzXZMFHNWPjfoOnCAECIrUHj5r
	oNwLSMQq7tgV95uJF6oYU9dVjY/B9yApiV52HTXGk0ADzIrT4EeToYUue/clbOMwC96/E/u8kFY
	XLdNpnrtWEYMpzer6Zrh2oxcQBZbiY23fPVx4P+D8tFYxBVr4CiDMMBNE6XiLSwZ5Fv7df+yVG1
	alNych855m40qAppGI70PJo9nP90de3DfpFZwfT9pbKcGAjESEwY5eAvlfwLON/m+yV2A14TNDC
	vJ5Xj2JfjpvRcmeW879xfFhNjY2GYeVus7TOQ34ENYBqktodWTZPc53X3BecZKire2eUOmOHqvW
	a6FpwbFwykLvI+ntm1+535rQL6+R8lUK0mNrG9ngXu9F
X-Received: by 2002:a17:90b:5650:b0:3b9:75e6:b9ef with SMTP id 98e67ed59e1d1-3b9b68fe816mr1747461a91.19.1797695953516;
        Sat, 19 Dec 2026 07:59:13 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08dd528sm3816566a91.14.2026.12.19.07.59.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:59:13 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 7/7] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Sat, 19 Dec 2026 23:59:04 +0800
Message-ID: <20261219155904.38646-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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
index 38fdab4554c6..04a94916036e 100644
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
2.54.0 (Apple Git-157)

