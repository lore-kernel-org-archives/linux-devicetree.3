Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346017;
	b=Mpf1fGU8BJKU6eG5Z491FQe+c2rg6na9xZhoA0VqtovcnNvus8+mUff1mflQ634mO6v+
	 ykVwp9zUQEfmFquOCriyM1oe7YQjWwbaiMCgheHU8wRmM8mKd8BR9mBNZEfshuntNN4XA
	 lKE7344plkEqzM0ctdEgVzzwmzb2sRrLI2oAdS65/pyCTONg1tthnToiuHG797b6b7zyg
	 PzCYHgAXzZEwSNDwbbZpRAi7WQEUr7i6YZ04iIPODMjlykBJzMfwPsiJSUvCroYVNVzT9
	 02wfVFuJN0NtOYem9omNNw6HF6aDQe9uRJlDkOXilCf4elt61q66bsO3V5yGaC2+5Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
	b=RiowpzxLzvZEpdKCs5XkUkCrHwMR+pwAyU17HeV5XIrgrEND67V6pdyMWaGvUSesHPNf
	 zhBTsA6s9tkPgM11yB2UuO4n9aa8kkuCLZfkXUNCwATGAl7O1BEIEhPM7nOk0s5JKEz0Z
	 CJi69Woul7MyLV6xP72fMuHqXQ0ThGJGQ5Q0K0ZVFj79oWhFlx101rXyqY0Ap7bH5M5Og
	 W10e42sGpExfPqSKnP4mDWsOHDoeKbeIpUH7a5MLEvAQeU63S/i9M9zOL4PGwcSxDgC8U
	 YnoBvuCSv8DsjNIbukUOk9KQw4GLxyARcuruOzJsL8TnxklkGGCGLIi3Q3DobQBdR9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XZiva/C0";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2198E606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 01:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2198E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZiva/C0
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05bc71e01so3105295ad.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 17:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346016; x=1796950816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=XZiva/C0pHbIDwDe/XyY/ryP57FxzDroBylaTo16JW3tg1HkAxxYJ4fK7V50vWooAC
         O5zc2enWJKEx3PuLuEw+Olhu5F2uQ9GYI4342Zxpx4WBlpF7fdXiOFkUIQBYVhHeqzoD
         pbvP+ZZxLxgYzjaZ1sF7e1+sGmkUy+AM898lcnn2dTImtyK7fCKTUd42aPJqX5KBTJuB
         diyqw2L+7mnbsz7qUVxwylGi09gcM9eN0ZcLdpwM0P8/uamA6PGlbF+p8Dc+YU/gZjgv
         vADLjKLgIqP9d1T6/3IIymzPUZpW61IT0CSEOeHZeesH9xu56gI2XC9riW3GiIVKSamZ
         n1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346016; x=1796950816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=j+6hIpn6G63d4JZtry8ngHunsZPlahS9zHKelnY172QFiuqylPjzlKluCSUpPbSw/z
         iCObq/yBXuX+u0bKMEdZJOUE7a/odUypgjcW/10I6xAyQFWrcuW8A0bwB2BXOW+pIMRN
         flMEEQzie2IuGp2tAiTP3BhW32delDgqO9oP7I0Z7aG5kePoRgQUPLSAwg1C79sVG/yk
         feBYq4crbREfPKPIYhdsL+hskaEX64ZEMtu/LvSYGegZS/vroULuubbYACAxqX2xULV7
         FEkn8JOFfFryOmjLfjM88Kd8Arw4q5Izqu1LnP1PXImeeEaIU5NDSadztsWQhfPjUiGZ
         ufKg==
X-Forwarded-Encrypted: i=1; AL+hErGH8kloYTwAEojm2KZMP7sU7kp9k1qCk0rFDiM3UhyJsWRVAdO11g1ZKi7EBKloyvI7n0XyLjhFPZ61@vger.kernel.org
X-Gm-Message-State: APuU4Z/BeiaJJu/AJh3MLBWI+gFeYCka9RlGSDqUtNLaFW/iFexPCvw3
	Kjt/MbHW8oRVJXo/BzsntbyimxXhtKx+YXaMze168z7Hijig8V93Tvp+
X-Gm-Gg: AZFdTZf4f8LrGoCaW2WIfVj/u+EatNoBLILHj09k7798ctPGZO1lrk5FtwqkCs+lVyp
	t2X1DGojTVN0V2b5i32UXKMWRH4ouWWrHdiFvXhiFfrq2e6cXnhgTNXR5loCh5UKifEacdXW+6s
	O+HBnc6HeVsJlW/GHGzRVXUD8/XDi1iN7s3Qqtx/iqnFWAdI6gjEC/qCHrl7+qz4pReVOV/liCb
	YTJSHrVAjFTJYdcCyoBZS9qV+DBwBV25ugJ+UaXQKPmDDExNOzQev5+X8qSrjg2FWO3v8pQ89lE
	Sg4f1vrqOUsP3Xy1cs7NTvLErRU9Jhayi1TkET4oY70kRiCtJoSYHv/bagLqeJ5ISYNoMBK1Soi
	AIm3GMiw31sERTGUSDZZ2p0bz8EZaUDBaUNIBSc6HZe3YhFFG2qFNCsIrOGawZFrs8rGLyPz7qj
	CExqAm5DcLJ+MlQkrBGXHxDAK85010bw3fjsC+2f7QhccnBGMhDXYgvGLDJSIKqIOjVh2nxdGxY
	al3jKfgadYVmjLfy99zUiPJokRp9jXl6txOqfZU3ZEC9iUjZwAaw6IMM6jxvWhIlCQM/thIx87u
	78cOz5ej3+ZXG/MMaX9LAPz65oKYf7S6oa5HjSLMFOkXPdOjIg/cUdNX2Xw=
X-Received: by 2002:a17:903:234f:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f1ba142861mr3146165ad.10.1796346016311;
        Thu, 03 Dec 2026 17:00:16 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:15 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Fri,  4 Dec 2026 08:59:04 +0800
Message-ID: <20261204005905.29740-9-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b..704713ad96 100644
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

