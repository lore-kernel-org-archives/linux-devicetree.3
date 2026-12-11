Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028771;
	b=q4nh1JC3KicJioyr7cuE/4w3KPwODRdQtCb7nL/Nj3d6tPQqKDlnESgBSlAqi8hqckKV
	 njgadjwSJ36x/jXwgnoiQji2u9R3/kVelWSWhloTuwvrC8rX6W2r8svAQu20m/YOFwv+/
	 jjyk+a6d0ULrAoMGWouTguyMvnCo+7UTlbSxhMtqGuZ5DAkgv5c5ufmv1n9tCCBi7oqWg
	 H6FM37cCt7AscWwnu+niWJsh83zx2EDCfrbtTn+CXWlAQ5sgAsFXbunfhA66kUSmH8ECh
	 1/IvgoJA2n2qP3USN+Nitymk0boqMp4MZQ31SzvPA5Hv1hPUdiKx8rFWuKIkyu75X4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
	b=gZra1YkTuWk28qp0Tn3s6Ye+xShG8jRELa6p9FfPVnmRdQCcr/MMqk9NzR/0QxaraVrK
	 X9q7+hmLJZ5WtYhm7Famx/JruyypLgHxeyiMRUFBbBMrAbfOjpMr0q0wK+GVeAV70KhSV
	 DU4qFhqJs8sYv4Nq4B12k9/MJgThndnU8uU0wLRDdzIAGKsOlE+ciA2Hvun/faqDlqSaf
	 hNPoztjv0acban8s2bIHUtQmMgCWuWbbZKT85q0M33jsAR0UfKRa9n0Ej35crv6Qx4nKi
	 C+JuKDPQNX3alCffGK9LWmpGXwrhJnLtYFLX3o3h4Fn3TQOvjlK6NHV3f7DKjpJx9uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRQyKHoB;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48310606A338
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48310606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRQyKHoB
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cded697ba49so636576a12.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028771; x=1797633571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
        b=BRQyKHoBOLvgBcvOMZRuZF8bPsKHeI0Ixp+3TG/3vZ+iARbDlhKJmnd79RG1ql+WER
         ZeTHlootKUKW7cjCTxs6ciNdQsE1Ms09reXmxjJZIfwezQHAiLII/vUZaD0/b0AXqMiK
         O5MQsCmjYkzTc5h7fq5Hv/Gq1A9RVDQVFIYpLW03vd8gyE8Vn8At8PkveItNPmKS/mIq
         Zx3K43pVUmcWVazTY0ZUL1hYT6k+hblI+xrmF0cowmzqupG20amhykJNrtgpCnmpbkk/
         Qako06Mbmu/qKS9c3+7fW86CCeblkKKAB8gKmz1hbAQNlXUoP5XnZxq37njax8j7BKmt
         hzjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028771; x=1797633571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
        b=EjrC5bREEODAY6fUoTt3RwnaJtx31jZbAdeWql+OkbJc7qE9YGEVhrwLhgua4rAqEi
         SY7erhXRexl51jHFLNe2nChSzVWVByq0rcgkTjnUcynRN/CsvIN8NVXQYYJYn96MVp4K
         attLkZHKRb6OgiyqoeISV0dBMe9EOCz9g75vmNnijCWpTnC9MuY9HOf0HxJ657pQJnB/
         9u6CB9hKUoYEmrEz5NvYG0HNQSBC+PzM5Yfpu5GERri8cfOdPhEbw+4cbGqHGXAl6LRC
         M6uWifclioLEQCENOYdnMTWMTKFwpdcr+43osaQF3TcnWQY5Ju8IJzlUIk85lLw+Yc/e
         kZqA==
X-Forwarded-Encrypted: i=1; AL+hErH1Uec2vVweTaaDED89hPan/k7EmVEb7cx4ToThg61aT7qZ84QyiV4enq11lwFx0qq8Xt4AoUptzI0r@vger.kernel.org
X-Gm-Message-State: AB4q+uG2lO71m1SKupLDb1JJPfXEAU6sCfzarnSYMZS/CrOG6RoCQGL7
	mEV2qcmqZRcr/8Szh14xB+YwDlObDWBQ/buKkxeiRo560urpG6DveV4s
X-Gm-Gg: AZFdTZdIcHyOFEp3LZ24TPpsdx66hE5yDMiHNTE08HGy443owLJfh9MK1WkSzh4bS2D
	3Icis6DX+WfkRlvTebCfx2BBNoRF6mD9JrCVjpXJZnrVsbh30F8d5VLQbSjuVzUx0CJm358e0JQ
	PFTBl+szl96Dm9QF5sQgK3BC6rqsiVBE5L89I2Hkv7JzYoH5+oq+QowmcPhM0hohOr0/gd0lIK4
	U4wkVtwyqfj+CymCQCTtrQJe8xXQUBiP3OGAAyIuLEduGp73URPPa5YkyLyb93UbobURHnnzGQG
	FZRzna3Pvqd9OKW9b4X/m/QFfanycM7SPFwyz8x/3UI0aBRhus7r8u1hB8tvaxTsA0/UIQLyc/Z
	1CSeWfUXZel2veDZmyO5hY6vhX3zFITAns9DnTPT7hw4th2jP3pgrA0OwwMljZgJLBBtVzNLCQ1
	Xk4HfvAeBdbL6Ygm7j5bUgcHA+5uwq9SU1maNT3S3jf55+u9ZpwGXg8hctE3WhY+2X5MvJtpYBK
	wEXjLr49jStAU+QV3N5t7ppi6Jr8wTqjASzdN6xtiSeYfBbvhU8AQHHKHXX46nvmXusXiFNvIgp
	AbehtWPWh7uQDKYy7uXtEwktim/2RKtaHQhZ9M7IOz42XI7fb3pythiO5EMZmyjS6ioy6PurUXs
	Xmg==
X-Received: by 2002:a17:90b:2fc3:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b8e0759aaemr31866a91.67.1797028770622;
        Fri, 11 Dec 2026 14:39:30 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:30 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 4/4] MAINTAINERS: Add HiSilicon STB drivers entry
Date: Sat, 12 Dec 2026 06:38:47 +0800
Message-ID: <20261211223853.1543818-5-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

Add a MAINTAINERS entry for the HiSilicon STB platform drivers, covering
the histb-wdt watchdog driver and the existing histb-rng hardware RNG
driver.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..65967c098ad2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12188,6 +12188,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/mfd/hisilicon,hi6421-spmi-pmic.yaml
 F:	drivers/mfd/hi6421-spmi-pmic.c
 
+HISILICON STB DRIVERS
+M:	David Yang <mmyangfl@gmail.com>
+S:	Maintained
+W:	https://github.com/histb-mainline
+F:	Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
+F:	drivers/char/hw_random/histb-rng.c
+F:	drivers/watchdog/histb_wdt.c
+
 HISILICON TRUE RANDOM NUMBER GENERATOR V2 SUPPORT
 M:	Weili Qian <qianweili@huawei.com>
 S:	Maintained
-- 
2.53.0

