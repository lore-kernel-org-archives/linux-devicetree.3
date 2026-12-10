Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916516;
	b=CXzpP/osC7wUrtdJCqbfNNAU2IBIZzONSbCezcYVoWnwa51jWpFD268p3gCsrhjBYW6k
	 6ch5fh4uXNdYinivdVA6iqK4kIZvb2wbLFmATN76ie1rEIL7Wu1msmOqwMwcK2P2YDk3Z
	 yf78vVKM0iw9X7p3IhN9OEUhQzBlzwNHdtwrbpf42P6EGD1cgDhNC1AXWiV3Sz9t50PbG
	 wd14kgx7HQHD1ppvGL+bZDUEn7OjAv+kAkYm9OyrAqb2Ks+ki/ioBuOM/e9Kc9A3OfJaZ
	 ktrYBtqfTlecV5cIP0y8jvMHPf3Kbi/G2+8Cv9vdiA3lpI+LVt0l+gTrm9w//CdVTxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
	b=UHj6KofnYa0hol5HKBwwS7/J1aO6uwd+cb59/sfH1MIJP4VXg9uvtwjMieNkA3vMrr9U
	 p/9EuBJmBRgi4Ff8nF0/3o2AsRWuX87QpITjsIfNP3tOjoljtWJr6tq+gy71NI7NrnOLI
	 zqn1ozRGi8kbTNXBhhTiynfVRiLKzrhaG9jiKLxicAjqhiK1uHtbA19Wh6FnwyHnqTijM
	 OkwSvgr8jtHGL9Lq2LvLcF5XNGZ/bvw17cVQdM5lRABr4gutSEyKF5C5COej2iyeSmm7v
	 XWENIpylUmgK0pnu6v3RmHjdjSdu4K2kTbx0tHq18fvIoY1qm/iVb/DWRtywPgJM2NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlZnCm1w;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35933606A330
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35933606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlZnCm1w
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f045b921caso5208325ad.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916515; x=1797521315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=MlZnCm1wyb6Rvr4orVZI5ZT2cGtZ+UNfHUgnP9Uo2nw02pxp1MYsIBUDUSIogwkWOi
         VwsuSh86l3iIrpPKyVerk4hYXzZ0ejlS0r+OYkRCBaAiK5AjorD4MkZfBIt7InUtoxhs
         R1mgiOfwzeT4bYtPIXuPHZCaUn7PZO+RYB4qKUGAK53FnK9bxJfBQ1yRew9YwsR9ct0a
         6PhAbFT3MBlRIeKt9Ko8qpUz5QBWeV48g/AO6DwTwovAjKZ7VxpV6fCFgK6CuEi7o7SI
         vsFoiEERs8qjuZdzDzanFEMxbFRB9UQkVPXcVGz1NfUSfvncOLlCCKS+qCKJ1OmuWxF7
         nvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916515; x=1797521315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=D6troB3EDSVEwpbEEVjKBHKR0p1UrBYxSrUIwvFPA/EQcAV0H+pb2FNUfWncHGhMxF
         9cK+ttninKuqvEzJ3P1XZ/gugYF9FkINDHhlm85l82DlKX4nj6dShKQdWlFDTLKt53IK
         ypCDUQ8vM8DBxQBkdfXojphdPGWQzGyv9VtRm9xcE790tHw2zeyxwpQQsy7L0vIs/DEI
         1IDJ3kqyur9O1DV6iMn19fUdobvsSf5tHQYuviU03iSE9g3cx8Gu6AUVxTDx+1okpe1y
         oBDg4/fEUvkceOxCXcSjIBDsmxh+a2odStIzkrJOq1HlA0j8U5uAwuNZ2CFqpFdWfKuw
         9cYA==
X-Forwarded-Encrypted: i=1; AL+hErFNl09+lcUtulotggVbFAPEmjwpHY62bGjjve50bd2A/rzJ+/kJbmnPAHQo9hGru96H2F2JHJ0+prgY@vger.kernel.org
X-Gm-Message-State: AB4q+uErG4YROjyXRcAHV4hvSbSAujjxPsg9ktzEdAXBMcDHrQfpWW97
	uwI03opLC78lRw14R4QdtEcmDEVi3+wff6tVVBKuxUvvU2WcdTZ2IJQF
X-Gm-Gg: AZFdTZcK7Q376DpD+HKlda9OaXvYjkNiu9ggaAhjRph5ZnB+8XWjsJ3ggwE58FtYYmu
	zIDLnYhKE2dO4f0YtyMofDQBDnW+UxwrYmumypl/ku2QTCZVWlLEa/SbVGS71X5UuHMcOLxRKJx
	mXKEdpO7VtgXGEXewb70pbR8QQQphuFSSyADlBGB3QR1yatuU77oG7q0Xfq+aSmvpGJshH+OJAd
	lrfhTntSVX+VaCAFYlE9zJUBLx8rig9MWdFYA3OasFeW7+txvzvzpKGfL8KPm8k/2EiDWwFw7R5
	XKeKsPQ6p4Jd1stFPLgoR4c5vpxwdVCNcNudDdxZpA/+qr+O6OX9RrBKTcqZ8b0C9vafZ3c4YlZ
	61Zwhx46x9l/uLto+JV8/BXSQ8cgTNShjc54EcCK64mMfbX6M5EYjNprWR31yHjhf15QaZUPtC1
	WGvSPcZJlsw+xZ+3KSqyihl+JqMX7KAjpw8fKrKMarwDq4ilWVxgaix1StWQnl5PDbyfhBpJ0qk
	6I7vrTS1tgOOr9o7R15PG/+lWR1C38NABGIx0V1GXWqClsMyb1ssoVYlxQgksfOmA6aQxvdgGOf
	0kslrRU5B3KZ+zA0z2b+Bsoa
X-Received: by 2002:a17:902:e547:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f42c595ebfmr63772395ad.51.1796916515570;
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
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
Subject: [PATCH v4 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Thu, 10 Dec 2026 23:27:30 +0800
Message-ID: <20261210152731.95070-9-idleassetsd@gmail.com>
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21c..704713ad96457 100644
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
2.47.3

