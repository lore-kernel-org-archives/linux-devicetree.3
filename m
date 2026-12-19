Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695693;
	b=cOFRvQn0+VjG5ednCKz3ieInCIH83FNwh9jCPiY1s6PjbIdDYiO9g2y53WkTH9j64vjg
	 AtMhSmbICtu5HQovfugGTOjkd82Hy0dz7CMo8f2KoMwPqiaJ94tmew3sHp3eS6Mkqhv0S
	 FQ5egPmgB4/lJD/bwWI3vE0KISNvGbXgyuZPfMvfWTrijuaUAthho849orYQQuyYXvhWs
	 sr47n5XvkQmPiiLTzEHr2oYr1OafH8FX/1nX418Unf1o577uc0TnB/n4KEKn73LjEavAD
	 72XqYi7pigzgmHmnE5/TVYouhldaOvNHQSfneuxabMM/s2zvfAtNzXSm5R8txopSLVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
	b=Bg/BSBFrxqOHesgzejHgM4VAVNVQ7dOdr2KA27UPOrtU/wiGpiUZx6+8dr+zl8RTC9DO
	 nxzf9srGpT4MmF5sLseBSMuh+WfTg+lpuaGmVeqoXEPMan2qFhI30M5WuEuwHYQ30NRuF
	 fNbrnKI+MUnd2pbrFlHZqKFNfI54P7u0kdrHq55Nf192qTbZbY/dIBBfTaRQ2dxh+3WWK
	 XH+8lPH/wPa3TCfE5la1wEznK3eCWcZ025HB09OHnWjZMmZWDVRDGtauuetfJSqxjYuNF
	 S8Ohi/xW238Y5a8jgOdSIn8eCHjmOblIZSpivFZhi7cNBcTRcYaCjju46oytZL8+CwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="voUM//mO";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51148606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51148606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voUM//mO
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1257691a12.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695693; x=1798300493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
        b=voUM//mOXE2bOeXwfo/+fIYUINX3tbb6Ph4rZN0gooH7SvFs/9CWCL1zJIUKuoPJ0/
         iqT68oljt5DiGPNX1LCQJCuA/xqnGe9LiNQqOFr4o0mVr81Fm4j4bm2JIdKeYvzTNdSc
         FvvtvfJADO2AF/Au0vp7W17yQqx+3hfB/lPY4b0EgAnrgiPEbChPnQMh+h3cFZJ3JSZY
         t3WMmftVZbOoQQ4wylV4FXNrHGuU3dDO58loOhKKixd/oXvhTmeomzMsuW7tZ5w/C2U8
         nOzq43zH2tco6aZfuTmAQHf1I2P7QeVezVyqfcKJnGAuJNfPmbw3KxNAXpzA7eAaS+0H
         JqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695693; x=1798300493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
        b=phgP2j35VPaIXD5ZM7XilIBUKabX5cqxCFWpjTz3K+1v9n6MqOi2uQv1Ej2TGETPOw
         UNh3kAqPEvqNW7TTiSKBFGLA9OJ23OJHF9beifd/dxlpsBHzg06Lsu5n+87sahICzwak
         WDvrO12OSSgg0EkLLn/lnE8YAdIEub6rbzijeaMnehR2d2meHPTfzgK363eBNfSb9ZWT
         90euNMizyLa1cKfHE8i6tdbYouagS6CUv1zWAyVqOlEj9JU2Q2qT3pkh91B808Za6+oV
         UGdL29gWaqIjIekMsm2Nb9JNtSm5wh52bXmEnbFPqXhsWdbM03pdohLnFRY/HGuLoJUI
         z+Kw==
X-Forwarded-Encrypted: i=1; AL+hErF3x1SgjHx5yPAK41foqp5S0QlYxnnc+RjpNy0KGDpBztmJ//uA/gEA1NP6842yk10MiIzoHcNjsfwC@vger.kernel.org
X-Gm-Message-State: AB4q+uFbrWwGwyJjFxy7ZhSYAmH2Nv/0iVfuov7j3mqxy1EPmGqqWaxY
	0ZMDrzru6HVdREOOxx3tQP3bq2KxLUUQ6bm1lCK6BONs+hEOOLlP/hzn
X-Gm-Gg: AZFdTZc8Y+c9gnh4y/894a8GfPTeQ3TcKckOb7Z74zdxYeJmOlhBWKEbUvpGO4OsV4r
	SHkvqMuzB6lNF3mHSE1jn0j7oM7dh9VjA43jmnzXwtTDwei9HeVqCXuKGGtlDdB6QhzglI0sQ+i
	N1xZQyqBEuA9jnm4/z2TMhHEX/mSEqNMJdmGHNBxYXcYWWXRiSafkDi/XyT1GD6udzk3INA2sUM
	L7Hg2Bcto7kde8IHUPOfGfY+LqRRx/pHdudwmdsLSuGWKV6gv8+IwdvrJVHWPHPSwmXbKQYU0m5
	jUai/LtRhw1+7KBwT24tbppwNZFMwB+k1stW1OhaFz2+SMNT2MYhWaqpGtwK4WCwDv/3TyFm61T
	QygzYkCugYSezX3+s7rc60o76Ld70en9kWfYm4FWDnoxCdKzGFxF8u+IWhbxADWCefbswyiu7en
	MzMv+2WYjFIsoTccoobx5GVAf2F2HPoyXfdCcWU1EYkbRTkzxkIYQUggEtYFhJOXEVcYbwSlki6
	QMWmxGF+iYLfnbc4RJcD6E3ypI0PjiZTuspFxCcOqCyjJLS3c6HHsJwzvywRpGCqNFBvP81WgL5
	R5J+Jzp+qNX4fzCzyMWZbDIP5R2Ms+K8lBlJfAYrSufERvQDAsdIY8MRWXMN2O8P3HIvjNntEkM
	fmgSy
X-Received: by 2002:a17:90a:e184:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b9b43502f3mr1544235a91.63.1797695692701;
        Sat, 19 Dec 2026 07:54:52 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:52 -0800 (PST)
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
Subject: [PATCH v5 4/7] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Sat, 19 Dec 2026 23:54:02 +0800
Message-ID: <20261219155405.37268-5-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index c52dc955df5f..db16fe9e67a2 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -332,6 +332,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.54.0 (Apple Git-157)

