Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175629;
	b=KKer9lhRtj6DhnYwPWWa51kfvNX3uoco+vi05kb0XlQY7NoIWp0QzU5exJftSntb6rBF
	 tmjdPm4wS45VRSX5yf1vTLbFtdafQB/bqZFsgfP+g73BhVn94mLzPbn9ePMW+TsqLlsDf
	 YNRa7+OclQIOXglmdnpaJ/ngCQ7N3QuwDPglldhqSnjZ/GCRvtTvPXfISdQdVE4ncp9FK
	 OMOXzmli2w1Wrvi8JKhxfSl9CUbUowwmVuFS7r9wVO9Nm58lPiri8hvp4USFVT4iyl61v
	 nL0zO2AFV8PfmiStavfZQYWUbsGM9v+cN6YrmDi9+wGtgNwZeWc6gxi11ixs7l2214Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
	b=FiCJ03uA5aGUH51vL/vXbwgp90YQ5eQI3jZcIesIXTf7JV63iS3OnsvH7/N8rcFEU9PT
	 NV+B2rybDJx3050iOq3KArCOKGlQB2H20pv0JTK4sSTsx7rAjohYf05DZ9/LTDksK0QMD
	 0vUZZdgh20nRmHDD2i9IqKpuMFsVw4MFsKArUX0j4oXCQZ0AEHpKkbJP72QLEwa0diFJO
	 eecJ8IlwgQq3Av0dQrXwX1YhuRP8qv7wI9b5wkLpE1DJhyCzLohjI+VdS6gZCH3TJJfaz
	 Go8X5AWBjdQjJAs34a7HON9SkEZ7ZkiLrO6zqPM7XE3ZxwX6cC6+60/y/NkUH0BXqGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSsQ76Mx;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B2A606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 01:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B2A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSsQ76Mx
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b439e37813so6646901a91.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175628; x=1796780428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
        b=JSsQ76Mxcyp3h400ImdRn6KHt5SfC0TQQ5MAClLQIOfqUzoncGkUGLgr0o8qI6pcDu
         MtrcnUAKlMJG8bAoZcZRriIh2tDeOZIjfGXlVe0v/jxYJxW4oBbEQd+t5IadedAbZYSP
         Wb5nYGY0pjNsBD906HmBwzwO0OdNOmR6B6pQfQGhIkbr3NyMQ6tZ6u5trJDS0ydTsVnM
         GCVvwzYL37VmNtgeJ3kqaKX3Ml7mMqPpkrccAYkr8WTOkqgENMS4WudwIky9OFZTciaU
         3uylc5AAKDmbM2FdSZTgrzjeCW11FzNTUZs8SpGnhp5oX4moVRp1iyyGwMHwySDa6xVc
         p62w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175628; x=1796780428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
        b=Gsegm/AYWrixdLv/VmXu75KxgWSueJMR4LaAOaLTr3Xg7WvvkXrOqNaw4ZINYJxkOw
         qvMUwK+0MaMOcTSaHYC3wu9B4mbIirDRWHd0P6v54Czx3yo3ybAdKb7spkeCMtY7VaIl
         b2670Kl9MFIthefuzLYdK9rTvlLo15IJpaZebHlhmBMVjxcaqBUAUzs1+/nK0cBARnRI
         yts5x+dlU9QGKb9p+AgG0huG2cDo2qSmHDjCEz4Hb/1mkalHZiDOjUM6O3smtPwQgTwL
         KKvwjNOLIdGrQg4dEMT4azBCRyEl0YeJ8X3xKLX4f3rU2zWMfBr2p+nQ3tNb+32SiXEp
         HHUg==
X-Forwarded-Encrypted: i=1; AL+hErGpU+InLVumvJNzFGb3HAxmbNppgqwn5thJ1s8qtCT0gMf5GnSg+v7lf6V7grUH9KX0Kph7Z5tieDKN@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mdtl/f21871rIN3huhgQEtyn9KxrDudSpKB5LJ5RVck9IVz0v
	ybHD9uibtVG/h5V1zrzq6aAx4KxdlIgnLwl3yok0RsWQ5pYqZWD6/97H
X-Gm-Gg: AZFdTZeFwlGqrIFz3IdnQlQMhRVOwk7MxuWKOunDUm1jBW8C2KVbEZWr+qvVUFXf4MS
	ovCVaDNmaz+wXP8EURQqi/ZaE4Dn5QTYNscIvlDx5K4yWuOnecV5JOkoHygIYaVT2MtoHHXWa8C
	WOab7qvnYlqrO+07JrW/Uc4WLqmGgAd12gfRwKySoh4CMnT0JFMSAFqWMET2PnrQewInzYCkURy
	jm8jLQzuNDHJmr/YK7XrmObyLDk+VlvCwdTWn8S7oE3vhhbNThHI0LYUYhmjs2Obgt3NMG6Zjad
	SYcu14iyVvlgMiRjtlb7c1y+l2V44zXt6QqZ8pisD9W4gH+I8fwjptasQdZKKyIMRY7IY/lquiO
	4Gh4/o3ulEWC1d7/2+F84q0jTAdTcwX6DhYNrbbBh7rFcxpdPShowDijDa+VOMUX+1TaELizfPs
	8aYcSctsHUtLkfHOAdYYbhj0wDyImLfy1kC8cvUogDAMEmdYK4xmrQGs3kqAYD9iL+JnnS6QclC
	MpR9dbzrq0sr7QVUHV/OsWQpiPb27D/WgaSiodN4B7v3ErPq3MMvgXzNMQgrKB4uJOHhncq4ZBl
	jacSBaj/sH0iZCHMbb021tdSuFuIy4iO8xMhHIQyZZzCpfdHWFjQoBXnwDKsuZSsAsYsIxW4Kj4
	OyBV0BVGheIFRpaEklA==
X-Received: by 2002:a17:90b:4983:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b41caeb091mr36508463a91.43.1796175627976;
        Tue, 01 Dec 2026 17:40:27 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm44652325a91.14.2026.12.01.17.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:40:27 -0800 (PST)
From: Joey Lu <a0987203069@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Joey Lu <yclu4@nuvoton.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Lu <a0987203069@gmail.com>
Subject: [PATCH v10 3/4] phy: nuvoton: phy-ma35d1-usb2: remove unused linux/io.h include
Date: Wed,  2 Dec 2026 09:40:00 +0800
Message-ID: <20261202014001.424366-4-a0987203069@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202014001.424366-1-a0987203069@gmail.com>
References: <20261202014001.424366-1-a0987203069@gmail.com>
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

This driver never performs direct MMIO access (no readl()/writel()/
ioremap()/__iomem); all register access goes through regmap via
syscon_regmap_lookup_by_phandle(). linux/io.h has therefore been
unused since the driver was first added.

Signed-off-by: Joey Lu <a0987203069@gmail.com>
---
 drivers/phy/nuvoton/phy-ma35d1-usb2.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/phy/nuvoton/phy-ma35d1-usb2.c b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
index 9a459b700ed48..0b9976fb15c17 100644
--- a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
+++ b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
@@ -5,7 +5,6 @@
 #include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
-#include <linux/io.h>
 #include <linux/kernel.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
-- 
2.43.0

