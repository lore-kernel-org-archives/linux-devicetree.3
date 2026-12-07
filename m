Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676138;
	b=sRNTLeRcYIf3IRq1LVR3aOYgrf6zqKajGM/MVB8PBTPJLACoQEAmDq3edJ0pLqJS/0QB
	 mmXwwvjyiRK+Us3UtygGmmSFFy5eicl+vn8e3UAjfF8W8ZaMs4LmxGy13hTTew9zGuefv
	 67rrjb/rKKuQYmBXgNVqEuVhwvJZuK371Ni3LbN8PU7djB0cdoVRGHTVubRyYXON15eN/
	 bDev0eBuz/O7z6F/Bo49HWBmW7DhwxD1hUZkCrG0i3bShyX9BJo8DLihwu75Ri+7wG3Yd
	 /WKQu39uBOmQAJYGbm3QN4bTHVZcf23I55SkfZGXtKzHJuTVsHuf0/yp0Sn2JL6yxRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=OBC3tg1ymLwOADmtrx7M7iZrlg6TGQcyWEftnje+kYnZL6SaxahU/ChtBR686Pl5bMro
	 0qFHVvDMzfM/Q2aoxI7OyiS/73AxRcpz99uZ9pkMBTPXMCMtmOMh5amgReYOX4SUxMDu6
	 8zbkWe3t+uyl06BJO6zhaQ3pYRjcT8sS7ehAjrKxIj3koaIl087OBvejQa0bhoKlVqwYR
	 GDFdKHY7xfXTrVBz3KAhZmGiHF9guHiM74qq7qmxoogLAaaWNKBzWvkO5Pls72sSlkQTk
	 cl2L4WrUI9SIFYlHL9nzD/oZOAJQLjR96/unwJugcL8sHIQOvA8AKJi+DRmEm8TZJmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5VSLRl;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5FF606A6AB
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5FF606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5VSLRl
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0426a65e0so22068725ad.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676136; x=1797280936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=to5VSLRlSIYQcZVDGHT18oLwNvgF5vL2P7U3CtU89t8JK3V7jlaEY+254OZCkCaWp6
         96fydov7bnIszq5DtY94WBMH3VqdCpqhQvysrV9hbKMsqmgm0aIAS9jjJfoSsXGwIiYp
         2F1WvjoLv+M2/70z/fdZ2w2H28ymzG80IONfewv3nrnyQPLdfXckkj/3dJXM5XJbJKzT
         s8CUhUjUWNJbM8N5Pk2uVCUNspO0cev49kOKRDmf7NPun/MfE0N3UEryzfM6Ozo+zcZ2
         quNZ43d7K70xcUC96s+qhsI2ybfUtUbzBO6W1O+LELARaahFuSPPw5l2dmtyFr+cskiy
         1GiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676136; x=1797280936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=LDV+IwYxc7r/t7bVXn7/KcYxMoLPyRsyK4ovysQ1pQeRntBHycavBPj9vdCCj7pReQ
         k5NVjozBh5ujqMh/2YQJ/U1fJhbjdKoLrio+Nps87uWbhvFvHTrP6Z4FQJ3qh+8n2vrZ
         P2pyNuR97zNAsSqJ29J0r/lvRHWr8nBAG0yjSS86Lm+s7TxftKxDYELaIGRpQCsUWok6
         Wud6LaEqfhJPzEE8n6xaGcf6iV1IPj59B3uxbhiFEEG86UCx0nUAquqARyVoJ0QmSqme
         7eyeubzS0gFh/q76WRQdsNbOj0ImAgU6piONEDaG2QLaomKVYPOXgKr/nuZMlQLGrK6t
         83Zw==
X-Forwarded-Encrypted: i=1; AL+hErH0jTpzFuaomEQH0fVs6JOLen5lyUw6TG07AL5M5QU9nWM07D2xlKdm/lakr3SnzuxIiXrdueHu6FhQ@vger.kernel.org
X-Gm-Message-State: AB4q+uG0MaB1tRPaMuWLfkRwsyvdjU5MGDWAeJrpUTCjwx8k99qpoVhQ
	4SUpGZ+sPxcPuyoyPOd0zYDXCU7AJNXK1nn+lVkdggU02AbuKiqVAE/O
X-Gm-Gg: AZFdTZenuWfxeovK/FuvV7+9dxzKf4JJMnxmxBEbFyRz72tUuVrClG76RbywmQJMYSJ
	o3LXKfWEQOAxs5AydyST5CxMGRBzn78AewIN/Mi3yD1qkJ7fZ9aE1nKn4xIaYVwFGOcf1Mc458y
	GlYy3Soj/kSemcLHPn8vVJoS+JN7rbnHa9kDq7BpWn56FlPGMYI6absv5SY4xvfU1VgFYJxAXgU
	NIdglF14XgdyhwllvGJrrx5YK+qh12DcdYyZrwU2CHSOp6k/v9VO3Q/Iz9PsaF8+JOFqDH18Rh1
	MsUh5FMm0qzuyEo8WyVT0GMRmZsFwJ2r6r0BB+5lySAdfMcCRym2MPOLIkRctLNoc3fOnCsOEw2
	aM+DZQcYUNI1n5NMlVKAQoWTfC2iqyZxi/pfTgPQ6u26rHeNAhlI65Nsos93PCYo4IlP3hsdIOS
	3IRiVWdWyUbJzBdfw6vsWatfWnfzdnM6K1Br9ppaYZGEY3LMYjQclkaQ8l2duJWgUyxNfquSNDO
	N+63F/+NScSi9rR9BnVRrJmg9Zjwr3EjJIqAr9NO6oKgkbsM6cM/hxWJ1Rkek2PWT/D9Sop1SHW
	lIhqds2qixFHrlJzg+5lhzzFkXG2moLNpXdKSrcY3kME/EUQvi+Xa0T/9/dhlvxVQCN1VHMnUMc
	AdB2OHk/tI+yjw180w9/T+ss5JDHh6DD5RgeUCOF7YcWpjypu1eJIYuUo9H7wYr+4DrsP9CypeX
	KiGQ==
X-Received: by 2002:a17:902:d2cc:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f1ba12c05dmr102631055ad.35.1796676136412;
        Mon, 07 Dec 2026 12:42:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:15 -0800 (PST)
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
Subject: [PATCH v5 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Mon,  7 Dec 2026 12:42:03 -0800
Message-ID: <20261207204207.55818-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

