Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346025;
	b=NMr1tbJq9eShfPgiTeHQUP9dgQa9oh+a+ONzBQoL97hg+buFM5hvmZylT3YNa33IFoMy
	 rKMjOvwfz5JQ2HLtAspUrhTBCAR5O9G7eNtbF/0sNlbKYrfA8HWaU+oYsLa67ntmLaxVg
	 Ou/Kv+QaEVNDhvWxCyKs/6pt1iOH9ld99Kqyg4jwZFgpUQhPo34hoRxnNJYFEIMRRkkaC
	 YJeTfLklDmL6BQBR7r3XbghiHAU0XQlgfl3JEqSNjjNxczSYggoqHu9FDM5TxnjCmnF7m
	 IC10NiTs0h3Vr9Amh59YACegmXyFXlyuHFl1ow9mNIadhk0E+T1UCPVwvPkWO5mLOyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
	b=KGs3ho+aX5hHdV8r/hXygwexkUnzM2tLIbL48BuZiVOAgLguM/mY+Ietoebvqj7KaRfu
	 T/mR35BQnvUa6E2zW7J1UW489cfUJrzWk8YVIXJVhxhzr5cq/phw1/Yuc1SP0DVi7MChL
	 jByTMQxivVkjHW2k9NnUrd3eQft5l2wH2Zw6zbBHuPaSnFDDIc2FHrXi1yR10jO0YMGMB
	 r2xkoMuHuYlVGWY8+dLhz3NHnx3/MnjHJgD8URUFe6zLxMYSLQDqpxRba9iWqqfZIw2J+
	 bo6Yfs6F465bUdbM4wZs89b+fbufR0+pqlNYnTp8Tn9dwuoGpOxhmNW+lPA6C5MVGCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r9/KzUvA";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EA7606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 01:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12EA7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9/KzUvA
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f046b0adc0so3301535ad.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 17:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346024; x=1796950824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=r9/KzUvAXPFfuEhgdln0KZTa19SAuLCQDhb7aH3rNh55XL8Ph16tmRaTKSJWT1b+me
         6jTXRn8mXhDTipiBAwigc0cHDlRfmm4lyKp91OgBM2nxdUDIdF1ksEgegqqzTFj/QP+X
         E9xUG1COBcL0LAlPDtxAZThB1qBw6fF3MZpxSPQ1DGbD59oGQ8V4Ne5CEKCdHuRQWoLr
         gnP0x89jcS3ifBH/bva8iFIMwRQXCHV5q0fBT2rOfgsLLIyYXF4lLbVeNleCX5vWNDmw
         MPEmhDj/aeHE5eB7kX6ELK0Bav15Z4cMMglo45bSuZVwaQizRLxu8X66sLouUBz+gyKk
         NW5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346024; x=1796950824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=SevBaKNsJ8PA7Nde5yUUYt62vkDokiIgFMaQbdtvH6rIPfI/4nY00mDysbNI/dLaCw
         hpCkGPyffVLKAM8E3F8Kk2gUR21nASjHPTkQPp3JbFfnOvVWopWq/IVU9MU3BpkOx+Ky
         GwNYQoCHBFcxq+wZMBvHWSDgI4ldC0C3U1cTLdlSVgaZd/4oN+R1rNeZQNOC6fTdhj8E
         sdyaGynLGO8kyial70ivLs/1ABrvj9H8KZfjCr7BGr1oLUk9dqGX1aMU28Qn/mtJ1lgx
         YOeL2iSgUY8q3BU4N6K8g8Eda6vP4eXyUTGsYViCGZ4DBDJsLiQedDexVfrvp5Ux2qhH
         9zVA==
X-Forwarded-Encrypted: i=1; AL+hErHqIGPjxD7b/AgAqkfWFnFzBhLYe7FbnGHtFeVP4vwjiz1O0iob+nvDB6S98m9ryIRRDb3/8U7FGK0Y@vger.kernel.org
X-Gm-Message-State: APuU4Z+OtxDlgWDga4maz5ivnehkHNxyIfeeAH1U1spkAH7yiOyz+JxP
	eHqF/jv7oIQtHamHPNSmtG79TtYb542hzEdAGYkoz9aR4I5iVKQS70qM
X-Gm-Gg: AZFdTZdXp9h8VOn9+RSjc1QkA4kqfX8ZynoUZ4x0dr4YsR9xw1nfMiIqLhzwXyI9ENn
	Gk3U4XWIg7Vt4W1eIXR8WJ7G/AUpTeNSZIeBSGzZiCXLBfYVKy9T4NyzKa7qqwm23D5liVV9Hee
	mXkiJX1px+gk/HdM3tei1JnmtuXhbQGoIuGbP5BcaKREPaR0TXoQzwqxYovTFW/hqIhgbxhAZWs
	OOWuRGfcMqeDr9DzuN/dMxOCbb02wt2nNCAMpvnn75ubbG0y7imMfen8SY2cpI5bL6IwLHq3XXT
	KCS3kYTbZM29RyUzD/+sZj5DIM5QqgJIA0ytJ1ZPKJ1PY/FjwoQ8efUoCaPFOxiyqxPUArZ+ejT
	57t4ZRlYarWJZQBl4ZzLxMH0aT1T0kohcu0RxEA9t3ilLLGaxENXcm2eyEkUon9GwcVtgaUq8M9
	+J0LVLmqMjP9W66oleSHdh3qR5ZdZs9LhxzM8LCXAZm8TsovCA6b/kVWebfPalO0H3dr4UkOi5E
	CXveUOt/jzA3l56v5GTc3q6ApWWT+QWh4kU59DzKuKdiOghuPMBShSoSuLnqNRCdq65OZkcu5rv
	/uq5+sKTRHLiyfQKdxfFDNHe319kzarsUVqt9Ysdoy9877xkPE+ktkFTMdk=
X-Received: by 2002:a17:902:e845:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f1ba1f0437mr2793715ad.41.1796346024231;
        Thu, 03 Dec 2026 17:00:24 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:23 -0800 (PST)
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
Subject: [PATCH v3 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Fri,  4 Dec 2026 08:59:05 +0800
Message-ID: <20261204005905.29740-10-idleassetsd@gmail.com>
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c..33765e001c 100644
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

