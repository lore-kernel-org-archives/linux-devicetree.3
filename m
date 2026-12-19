Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695708;
	b=ezJnJCOd+EBipQlyAWXoYHeqMGEIzBWQj4gnsE+WbLTfpPrahtCLrzJMgNu6GO5qfoPR
	 2L691pf+doJsIvNuNBV+dCd/60KXCkIwZA2leB/sc3uEgurfNjk6nNwwcZ1YkNm4Pllv5
	 DymwxXL8lGAMxgAbHygbZ6DoQLRQ5pGeJXNNI0lBtsf6VeExRRIVt+kFjkStT/UapR51m
	 cqP8hGwUNeq94jD0UFX8TGDYZ/XLMX5eh5KUIcmVy9cePrDD7PCeY5pYM7iBimil5Ud1O
	 68zuB0E5WnT3jTqQhoRCRFH5+P0KpX6ds7h6z5dqOLIzoUdNzsJRQfeayXdHYzUeDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
	b=v0WqX2ZMA137xLDiuTD4Nsz+oA8BN91x2sd7/HAQP0FPggzADQJ9+E8Rj7xXyyCeFW4L
	 d0M5X3hgZimyR/vymSR2guz0CegbZBr5weuzavCg8SrhdtDQH/yzUkH99h2Uyd/Ko0DU+
	 5g++B4DwgMwPMqcB4Cqex1oa/ix5gmewJqXh2/kVNI4EXCgV3sAgzrcok4vV5oeKLCKGI
	 VRX8HsCXtys+D0hu75YYB0azI7qLaSewY/QsEA+j4TxbdKv4p2obX+lqkk0Ho1qY/muBQ
	 EI9RD8On7HTQlXFlOFeRkPDAM1hWNs5cUBuIs9Rx5d5KSgCTUeVqTL0I8gHd6fxnMiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KESbHGdH;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEEB606A33B
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEEB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KESbHGdH
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1870348a12.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695707; x=1798300507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
        b=KESbHGdHDueOT1pSOHgdZqfZe0QnXbkc8BE5dMEhQh5FIO+fkqYCwL4iXq5DD7r6Yb
         jiXllpnYWMDfWZe04FLvNRoBnDpSvX63qdIxdrEm0nf6aXNl0wV6M6JoC7cFEY2S9ST3
         3tYbIbiTVbKn4LrfzeAc3YRvjOcwHH6wVGwLuO+Tp96wTWp8BDMeBTr+U50hRly/fvRL
         mHJQStXb8uS8FN05/kaoG7c2SrXRllkwmdfGqP/QCoU7jNv0T/8vdoyCYHZcngLx1hbd
         ZWOJLgfZaTCA/4Ce4LNezIGZG/fot7qDpWjG+rxA6JotJL9P597nla9a13U4NdH/UjJr
         4rIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695707; x=1798300507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
        b=wYGT23ze5L9Yoq6hVupSidPbOol9MlRWn6aCDPWR17AOgflrHMSu+p+lB0xY7guPoS
         1Iv3uqE30oTlrSKhZX6sTIxCPxDSZokXA8aFAt1GHLJPbw5bp7flp/tT0DvyBCotJfeZ
         juV0tVidU0tvHecemmCNXjRRBwrDc/A04J3nMJjbsMc54MsK0jAC1wo34IN/l9cb7Cgw
         nK1o2oRilb1+csxjno06NEPww3TxZNrl4/b82JwRLqDUmOuiIaZ5ZTBOHB/Z7oKKdNEQ
         O9Ivk99MMgAjPcUWXHzN2flFYxXM2t5tS308J82L0cCD3BKq4DRyC0+iE8g/ShX+C5bT
         SqHg==
X-Forwarded-Encrypted: i=1; AL+hErFjBJmCEereesBZHscco3J3wWg2QtV74MXPeRBCo8Cr+REGulpiXRyxQ9Z8DEtYUUW/XmUR4b5+JH5P@vger.kernel.org
X-Gm-Message-State: AB4q+uF/8BLRrbcnziiUv2ur3GM+vZkXnXp3eIs59+PgbUoq0pD5mQbQ
	dhuxZEIltmAvKe62NtjFb/iT3eHBWTppSde/vtJZiGr385gRkFmAzu6G
X-Gm-Gg: AZFdTZdIDuLTNR7iIRQG6FMBiQGuV+czu1uUfcZ1gVk/BpWKq2uhlbfR3aRVIAnGgNA
	jB0TkcToovhgCLCwOg4K3dOxLxE0JSm0pa9e7LaKcstPBHBip6oSzpZOmtQBcaBeHZJlVZshI8o
	biMXmNwuknGKw28yppZIvdeDavuwKfh8DnHfv2AgJGD/m1czMDg9ZTMaeRtrJ61y0U4t5kzC299
	GkQQ0J/WuZDfglXbzh0Ly3gH5fwrKMNFCZthKfR5t+LTPnj7AVPcGmg2qIdjkiKFXEQI6OANjF9
	nDMn1lcSyA3ynGexiMxSO1Yn5aBOjscP+60rFY90ZhuYlAzvIdMYTsB+Xlqso7xdBJRRZiFPuZW
	qjVG+5SP69QkFreYAekGKuyeTN7quUodzckzxZuBwQC9PpP4pne5mbeS5iLBQji5IJqaZNU9LfD
	eFsbSH6d2xj4P6EIeL+NACMVEQYIam4E0n/4YHAZ10jBJL0rLouvLVeVQNAimS8D5rmVv6XyB00
	MvPl+SfS7qriHyT46nk4D3eh4O6ypho3yVms1h+i+hER+lI22gQYDBqnKCREbZDN3Qyj026Dims
	0heuZR8m02s0XoSecviJ/joaudZORQGWhAIMwpVczHMS32Qax+n5fKKq/O4=
X-Received: by 2002:a17:90b:4fc6:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3b9c2798d6emr1095463a91.50.1797695707142;
        Sat, 19 Dec 2026 07:55:07 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:55:06 -0800 (PST)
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
Subject: [PATCH v5 6/7] arm64: defconfig: enable ARCH_PHYTIUM
Date: Sat, 19 Dec 2026 23:54:04 +0800
Message-ID: <20261219155405.37268-7-idleassetsd@gmail.com>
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..704713ad9645 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.54.0 (Apple Git-157)

