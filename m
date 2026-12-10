Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933841;
	b=c8swjp2ycTANkezSe/vwl22i16o6bB8v7LA1JrVE+eJrnUc6TChmkhxVXE2DEXeSusSi
	 HcS/nFK5yoNrP/IhtkA0kbtaVcErOFscGiXZpBMR9M28kEUjfKRR0GLVgVu9Pr+74J//y
	 JAChx+X1335pgv//II6DxDTUPJYiGclQCaN81Xf00NvQj0QMwVIPQZ4fEw6065vt/mgbq
	 jcsvkubzte/A39XvRsNRuJqSPnvs9tKa92+k/Xp4dZaYqqEKP2zfs+IoDMdwoFlZbZZ3G
	 TuLMBBSN/nmv3qdWVMMvbn+Kmd4o7weRr387NVyQGSidTAz1+LHhtJpGMcqjleQBsQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
	b=Iqv8B8AHhUNlwzPLOarjNZpK0F99LRLY3Nl5JS6hCjm8aVMvcP2t4X/hu76oUuFywydd
	 PgJE0Idq7vzVk4IUGjdkpd45ONCRwCcudb1QnYDvViDz9toWDSYTAVB+ZwQAPZgUgdW7U
	 jYbQB39b6PzgxmDSKv82xgjjD1ZqrsSDeUps1s2+iMGKzZOWvhDJYOydeFcL5lpeh2kPI
	 vnyoXIA7smhOU+7ioVXvx9HJno5znzr6npVaz/7AYVQupFfq7krDZlrdhnS+9kZV4ek1+
	 3DT7plF2ZLsXx+Wv6nilNGDrbWBSaFMqsEASnxYeSVb90p5PIYW7bm8GkWl054juhHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4PfCMer;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63495606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63495606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4PfCMer
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so335356c88.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933841; x=1797538641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
        b=s4PfCMerKgRL7JnW0REndorcQx5QMAADWivophIOiUSR2Y6sP8XSXJXYVlJARbSMH/
         5xtdtW1aCAFNzTU6H9FPCeLKKUBXjTQRm8WD4BcbyVZ6GxlykfjxnSLfnqu8Yq1NFmdK
         E5exlGBvoK9n8+nIQubVIfDAH2/xPjazqu2Awo0KBfvuxK15KPOh4hjlfSOINrjpnE1m
         AJf+dNRQBLT2SF8qxbFQ0w8k4AJBLUsxhxJSHEM5ALIh1Yom6enHHc9kMilyUoxRmcKq
         +xOFYU3v3DxcBKV/hfjErtJFiUXB7wSws6VHtAf21NlQNNHZbySNtPemZlqWxyyjxXym
         C8RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933841; x=1797538641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
        b=kL8vp9iVJAmwistY201wKw142qceO4bod+fu/ktI/HWQ9qakljrtBSU0a8VbL2wBh4
         LM1zvAj64C5r4SeEQo76bfg6DCrrZOUVryH3CgJnAjEAomVQUYxM/vdter4vWFC6qxc9
         ToKRRLFg+S2ab2IcUe2BUgrahgEv7GVkB4P9nSYSIk2cffYzAa95q0wFiZ8VOCQy3vxC
         rUrYDQejgChM+GmAcXIvVy6HVGW98U/95JSgIJIWSy2yMJhd0QT4xIupKWu4IFjuKcLy
         G1WRFMtoQlSu2rL7XRKwcRCHK53AzV6nHbRcVR6Eqvy401EXtspACUxoSY6IOXU+uVEh
         b8lg==
X-Forwarded-Encrypted: i=1; AL+hErEdd19vOHOrft3ysOy7gzWS/DKAp2kCL7cEFC1wC9PYE6svm0wey7Ysb2JX04LQkFnsdY3vopkz2ep+@vger.kernel.org
X-Gm-Message-State: APuU4Z+GtvsTo8aAZiOLNZuByNwoVNVsCnuXxibgSQ/7bIOUYWGJgpFa
	/j3nBPoYsi/vj22Hf0n00W7iEqk52eyGLEtdHXkK+xeRgmnnqDKy5A8Y
X-Gm-Gg: AZFdTZfm3rsxCGJbO1By0VIbG1rmYjYolRKFvHyLg5k/JN+U81ldFX3YYhLxGKsQLZa
	WOuJw6lX0CKwHeXzivYGoY1qkJb5jB2EcSTa44EF/F5udQOE1zuvauJhAOSw0sLjFZ1i9vmBCKY
	PD6GNBFJq6eS8UbO0qoj201dXqAX0EVPrMOA60Ip7exD1OD8VWCUng2t3mTh50zcjIqrWFzKP/z
	Va1YSXL4GS++2TFJ0xIGIEzR84+rMHJ3i9SgrGXA4K/IJPyHeV0k6WEOyTc5BX4hdcN/GYT/aMZ
	dOlvBCEo0fAElG9h98jduBatuQHq7BFqLsMFy59dgOkX171wyBO+XxHlkmRTOdxy+oFJeqkfl1+
	BijFIr7xJ6Z8lXEDdptRz9u0LxWOo9GhQyKo1bTGAg9MhgCJYwEDh1rM8EmXP7b3DTcqexABK8x
	/51cwTUL7g/g81595kdGJEtejoYPudZUs3D9chPnBeGvik8xFGToK8LdBSKrd2EjTZhQtd9jSBw
	Lznn2L6BaxgRgdAZmJ9FAtUzscmXWUYADIy4eZg67vTDxiMkOWPjJsJUrnUvcc8IMKo8JlTA45K
	S2a6A49Bz8c2KwerIXYIiNr7SGE4/P9Q4tUikK7P5ISN8oZj802Zu9ovbxPiv1iPWUtByopii94
	uQYneW4u5L2wZVyk/RG0xZGBy1uzaRvGU6FtCldbLRJVVCFS6Fhd5x9wrrLeCE6bJ8evFrnS42+
	ECLg==
X-Received: by 2002:a05:701b:4504:20b0:185:33ab:4d55 with SMTP id a92af1059eb24-1b614dde91bmr514064c88.29.1796933840522;
        Thu, 10 Dec 2026 12:17:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:20 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Thu, 10 Dec 2026 12:16:46 -0800
Message-ID: <20261210201648.76083-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

Add IDs for two more clocks:

The second, high speed UART of AR934x, which is compatible with the
qca,ar9330-uart one, can run from a 100 MHz clock instead of the
reference clock.

AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
PCIe host controller nodes need to reference.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index 27e31452544d..57d966ae9722 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -11,5 +11,7 @@
 #define ATH79_CLK_AHB		2
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
+#define ATH79_CLK_UART1		5
+#define ATH79_CLK_PCIE		6
 
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

