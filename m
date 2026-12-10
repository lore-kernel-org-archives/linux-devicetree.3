Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933839;
	b=f2YXFsAOHnl1DqHMdTnkv8Tqzd2U75+sOf1TePJXyKAGql9LijdEWA4MMUXLaQasmp49
	 n/PtESwqYFjWuqJiIohJjfP9erdbFzVAGzkBgshsF7CjQyA9W3b6hruqdv3ot5JfLz8QN
	 Iell9g787MJM6y2RedKuAV8zTogarCoW0x7DEEaaHsJXWeT1lSnEzRBsKeTv07BQZrr2G
	 1F2VxeqLRNxZyWaIcJuD6XVEJHpRTW74CXJiVpX/TUzslpVNN9O6VZ8D1H1EBTw4yGo2b
	 ta+mf/Fdlx5JQzaysUr/wnstWdl29JpQTCh67kLpGJpnaGzoYIVYcooQzeMUwCD2GTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=kqGEDlfKlgBqpSOMyh/jzW1OxnjDdRSgNOL5SsyW1CpWx6Gl+zdxTmDzjz8iOxwYKuZ8
	 QoBXomOg1D5xMdcAFHfQpucBcwbOBqo7dOI9r0cex90JAt25udC5/fOXru9Geu3OTRWFX
	 AXqi9CJVWjKcXqFBTQcx5lls9Rh14jIZ6dGboRVyeuFD0oinQf1TOduy6fiCYspH9i6kM
	 TOW3gljUn0YaDpIIc2z8DkhDwmK1/GRwP1ziG8e4Jqhybzfwmoqif6OpADe+V7YGzlRua
	 8rDIU2SIcADXVWrQFdadtpieLwNLmCUNP3qss/XmF+R7ek6+g7goZdLOerSJ/FXvPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdDL53pT;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF45606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdDL53pT
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso371704c88.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933838; x=1797538638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=WdDL53pTEOrxjMH50I+kFnpQhGcsxKT4ZpEseK73NSaBd5bg1dN8FJeiyaxvTgQ54n
         KsLAVjmPbohaw1v3J4itDuezHQUvogOkVwg33upkd/sxxsyurCVlT3fZ8l+VxO3C0I6b
         NuJus3I3voISf92/q4A3iWkWgMGVn3HiqE2Zr/mB8Nc2b3MZb+UXk4YcRW4LdF/q7mJk
         m629E7FcA/VRbV4hR3NH6ebBvC9NBYoGboo/HSGS4LzdKqAdQMAQlPY7yx1BJ4l1DiQY
         6WtuBkuzf2Lju2lf9AXvE0QSI4Y8M0mh40upyXWOhfj6x7/rgz/HIoNZr0KBpFts08Id
         ZP6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933838; x=1797538638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=hfZMOpDNXJqm0CFVHBq9ELl6wC4OC6P+NK5Xykm+u0ZCaQl/mC73V/WPOS7gbvivc5
         0kmrR5hoLpO8H6zAcAUAe9dn7mqEs6tqqDIeSY4lxmFpJE4xePeZ6nDhcyT+61MhGZmi
         kVDK2TBHmE9bLoqNig+UZA7jFhAljzt059EbC6aErtFd++Fl9k4FbUM/xa5xx8b4oLEl
         Tv9nHegeIXtDzuF+dXRGjU+KmfxH0azPnHJ/j47LRbI7KD+8Q+nPg7JZXKDDKLF1IApW
         b/8zSu38uzuCi/KQ+TZo6EkFxakPkO8p6nw2p0/l/7mCeTtSVctQ4TMY4ngLujyXgJp+
         VvFg==
X-Forwarded-Encrypted: i=1; AL+hErEcPXci4CcFxBmhi3vZdQ0Z48lGsZDzSnzpayG1xfxmiQe/kHC05qepzbrcWi5wq/LzN44KN6LbAQlk@vger.kernel.org
X-Gm-Message-State: APuU4Z8/r7lxESSNJlP/MZ27Gkovqc5FSIFmffzL+aVPoXHkjFjP334K
	M5bCHBh7JTzdeAdKZ502+lzxBwuw3o07dK8ic2j5MhmZnbuml7tH/Bmg
X-Gm-Gg: AZFdTZfj+e8tJO03RWEdqmaofKYjUz97nsm8Dla7xwE5YRfaVmhRMEgJiqziD9DnxCS
	+dEkIel6V2s75Sh0JyviT4Wh6B4HvtZGxrD3X5GrNWdj9VHpZX2D8uEzO+8VB04ZQK96ZAe9nu1
	fSE6wBByncmMF5meW8kBWYuRpvHMvjcsHGgOO7QYZ6cJVGAO4ToAzpx00hwnZDKhubAd9EotA8S
	3kZVYQZAZr+SmheaCD29aojjVO9Hz7fHE209JIvinmaNNZ5CQFoYsYSFkTD9x/KkBZZTRfoL4fA
	IR8Rloi9pqyITqXcxW1cQ3mazgsgvX41E+YGiO49PapmO/B7HhGmD0CrqZuwh6v51SlUwb27U3C
	gD4gmAK3id2Pej5XSCYxk8GgB1Mr7UPwTPCE2d0FXJ26jnH4WKL6fMrm183NUdfbyPnvnKMceDJ
	G+oPlFm8TsV3DerlcPca1J6JnJHGvVlVrl9OtSuLaKlJx88mFxsxpAkqis1AsH8bW4i4OVwsVGy
	0Yqxngq5Xa2Q9dvqSC5t5WBroPfy76UPGusLmB/IRLWq73mt8iOiYQR3P7aM5yxrhgNHZbhhoqY
	GeryOLVZKxBcOO2IbsiM2Mmo8tm2WVkrCOCYLjpdWUzJ/7sM3fMzxWfx2ENwZpzzCXxAbIcSoU5
	Sr9VsDIBYaWaxUHGLpovREicUDu8XgRgTxY5ffpZJJFrmu0474HVbMRV6Gkh5cqTNGiq06WTSQ/
	vbagY=
X-Received: by 2002:a05:7022:ec4:b0:1ac:91b6:8dfd with SMTP id a92af1059eb24-1b614df3eefmr784097c88.31.1796933837819;
        Thu, 10 Dec 2026 12:17:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:17 -0800 (PST)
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
	devicetree@vger.kernel.org
Subject: [PATCH v7 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Thu, 10 Dec 2026 12:16:44 -0800
Message-ID: <20261210201648.76083-4-rosenp@gmail.com>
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

ATH79_CLK_END counts the clocks in the dt-bindings header, which means
it has to change whenever a clock is added, but it is not part of the
ABI. Size the clock table from the IDs that the clock code uses
instead, so the define can be dropped from the header.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index d72e4e4dff97..5c366965831e 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -25,13 +25,15 @@
 #include <asm/mach-ath79/ar71xx_regs.h>
 #include "common.h"
 
-static struct clk *clks[ATH79_CLK_END];
+#define ATH79_CLK_NUM	(ATH79_CLK_MDIO + 1)
+
+static struct clk *clks[ATH79_CLK_NUM];
 static struct clk_onecell_data clk_data = {
 	.clks = clks,
 	.clk_num = ARRAY_SIZE(clks),
 };
 
-static const char * const clk_names[ATH79_CLK_END] = {
+static const char * const clk_names[ATH79_CLK_NUM] = {
 	[ATH79_CLK_CPU] = "cpu",
 	[ATH79_CLK_DDR] = "ddr",
 	[ATH79_CLK_AHB] = "ahb",
-- 
2.56.1

