Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772199;
	b=eg26IEK0wFLn51s0ExplZJQCXYVHt9Fmr7f6u12svHzRGqjjR1RkDVr4e2Kn4KUNlG85
	 95sDKoehfV2SaZZwEBy16VlIxJV9tXkIAYNmjYHsk5Zn4OeGbWkcvWJvjAibuOSwErfct
	 E/WK91MZCzbvbONh4tx6/BstDF/vxsP5zu6Tso/nvA1s3HSg12sKDLFtVSjGF4N+b4iBC
	 uBKfbHdNeW+K/NOSfQ6fWIVO1M8EWtIotgVg74aBABTWSSGQV2dqelqeiaQlV3ZNABxaz
	 UNaq+aPIcJx/AbJvKz/sBR9VTcrNgWOWTa7lyb1ODJD97toZfh/pc6pdXCEH1Yij9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=oB++eijkV6vY5k0oAeBeMFi0sqk/K/DW6hg6WLNBRhB5qqqcYWp/vK2il+ZYMzBF7PGz
	 y9ZS1D8AOAJAu1BVm7+qFQPLYqcyw7lDhh7rzZ/zU4XVCjXmSsyHW9rDUmjO75uSVHQZ+
	 OPeSs95UG+Qnio9KfKF+OPN2mp9Xa3XfHN+OErMD9iKf6BdFbJmLPQKCZdaMpr+DHYrPc
	 9KMfMFZCflVRwYrl/Z45sxp0IBW5yrItSxgOkK4NklfvhpdP4WP7mcZ/kSYDDdpp30ovI
	 EJkkssE0Cja44Zuo9avWySUJZniiXLu16gQFwYdn0kpA7jP4azOBmvm8Tl7t19N7E7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rKtMWX/8";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A91606A69A
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A91606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKtMWX/8
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so119187b3a.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 15:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772198; x=1797376998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=rKtMWX/86dxY0I9Cjm9DD8ufSFK4HtKP/Yih4GQCfvwM6s6ywYXK+qhxv05GJsZ0Y7
         V6R6HiIgWWjDjJtwla7BELeLT5IJzVEFh5MFanT/AY2dAPxDOmojR6a53cE7BmG+nzyI
         SL6LizKQw6jSaOmi0zNHc9JvEXkkaH85qkaiGswev6kYF+OefnuTnFKHWS/0hJhKgulm
         pvWB7ClDnAc75dDHNGOPpdsqMDKX74prOeBU/pzmbmD9k8nj1dAtbLg76XwFFJ2K3SQi
         j8G78nH5VMEdBPY7fn9xrCWd4YCOZ5w4Zj3LaScEMH9gxFJZNOHz/U07/pYNNvvzzzrc
         iDEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772198; x=1797376998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=i4FvSWejHZ7VIRlFYm/oxR7uWodFhKzmempw811CpWJqf4Z2wq8d8f69ydYuy5nKeV
         50Da6E2BDjv105rmuXXtasavHoCpTX+TQA3etiWvEo9l7vR2b2yQhpRkwvLkCutNABTz
         KMJauGpcmmUCCPKyMIgKariOKpj5nY8h0DuzJIYwsaT1bFkt3cxMA8V1dpgmeQx6spDj
         RyDm44hpqEtNmcM/xFxzLgshKfCx1GqVY0WiaxcX4dtJ8o+p4QwkYiZpTZe8QV1qC8L3
         N2/ri2AOZULYSu9+hbK29DfJm7GD/ayZlIr6/8JtXNZm9EkTkUK/2Lkv8f8rGAgI1goi
         6HvA==
X-Forwarded-Encrypted: i=1; AL+hErFi04jmwZKWdSAXk+IspbOxzONH3HUVCOT8nhIpgpCYxu+iSD4d/wvu+hIgmlED7vFUl8EQ/DllFrmH@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Ssv7Lz/iAzTU2CBQwrgcDLBaJ1iSi6/2iTkMZH5MoHPZzxD7
	gJJocx1ORn6UxvRgo2GjkuLAyOz+ZdIsNin4GeMNap9CMhSfG/z7iO4o
X-Gm-Gg: AZFdTZd5oUREIoE5GiEKM5NcTcmcxG9lSEe/QOP9UDDL9ha1qIVFCwJ/reSLlAsrOLK
	bXf28cbQLw5RtFvpT6hSLvJKHoDd2iuiqNdLWubZjguN0Bi/5UmDnuhN6JmuNIoASdDRGMo7wLd
	6VzFjIELmscJGtWtofyiCAWblLsLPqPPLghEpYJoqkLmF1IJBmM2S57WA3PlM/nvJNOyVORnde0
	0QLJ1/HrbUvYo3jGe3nFx/yVVjwrKiSSVML6hA0LBTSfSYLX3RIXmhcioExeyBWiCxFZJsGdsLE
	lJUN/+SeLkvqsM5HkyVjXO8VQX+1M2YD/dQrLpji4d9F8rZUi4g1a5GMRhGG5QJS7koiPJtRWKV
	s0+2fJFaAOe/4eXR6JenSXsORO7YEAaS7NJHfOB69eY4+5sHpVBsyfDcUAzSFpRzYNIfpKl1ZPe
	zCkXCS2o8b7BtLq13GmZzAkeXvGm6+ILKiTFm4piDzszNgWuKAQL4Ge7bOzHiWE3HFvqMmTFwnp
	PB8xtmO23eQzIfVUE7Wyp0C+eyXRWJcn9BiFR3JSyvMCL7LEFV6dsuIjTukadiK+Hf1yVzBpESZ
	PyWo1XfksMQhT1G/rEy3Uo19ulhODp8NIby0gio0WskZ3IqIJ6MPrL0N3Tzwh42YOqIx/ECum/q
	HcabdwCsmd/2MbaQyR/HSVjelgudiD8SuHwhVWtiu103/x0F/zvwk66WygMSSe0Q9oNmN6F+Na+
	zGE4I=
X-Received: by 2002:a05:6a00:2e86:b0:89d:ec58:ce47 with SMTP id d2e1a72fcca58-8e50088fb48mr1139533b3a.55.1796772198048;
        Tue, 08 Dec 2026 15:23:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:17 -0800 (PST)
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
Subject: [PATCH v6 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Tue,  8 Dec 2026 15:23:05 -0800
Message-ID: <20261208232309.156415-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

