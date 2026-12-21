Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860725;
	b=sKRHU12600wKla8smFQW6vD+8u3JDP+EGnQWFxS+7v4T8oOG66hND1D2EL7xc+/H2qnv
	 Tsl8pkY4MjjEZxwDogbuOpYYXga0OBpll/8uqm7cosVwRLp8/hvh0niVE0YaerwZVm9oC
	 /Z3lBFP8H5R3yJnsBiDqfANFQBkJUcRsGkSiL2TndJnMKtCgdLmK1sHyyaC8wtpNDsQCY
	 b5D4LN0NyxTEtXBvZuCxwWJgAOAZ7YFQqDVnxcbMMsXuSNhcpSOhhMhL7mKXt4RTCl3Mn
	 OuYsYKAqTJtSht1fTsFjwQi8TZxAMKdeDyZ3YfXAgEglxzwGA6YoWym619fRPv+kEyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
	b=thtlgOTMFcJCOLJseS6IZe7dOH4gwv0Gh9HPz1wn/NahnB7fO6OOQVtTN28CzNB5wVQ/
	 Y+6i/Zl/j3l6AEHl1Z4TY85WmS544a8IBiBhCgTcJeWfC/id7jqiCbtD67OhPCiv+Pi80
	 KZob2LraLvYb648ycQ1M3BoZuiqEq7ayDua9fiY+PkLjTdBmI9seLCQP+8FEe0s8YzEY0
	 MoWG8D7qSljx88I55ajl7aBdiwr5WlS5iw9Llr/A7LByaHAB79bTxsFkqiaZ+GspinU65
	 46uRiFlvhh3sz0hhqLoF1ZlTlGixNnHK+QTHAOwJZwa56Prn1NWtxR1KFLpgE2pIVRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCHwC5PO;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EF1606A69D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EF1606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCHwC5PO
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ac0618b8fso1590120eec.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860725; x=1798465525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=gCHwC5POkqi6s6STWzt2X65FGTI7rn81zqbaRFh0qPCBs+i+a8CGVZxS77/dw+NISG
         /XSjMz3LZsjPlgPV3FWqJExeOG8xO3hia+dif81UDig007EY1PEWWuqXsZNvoehA7nSi
         vTekuERgJ8PXPF8N1wUSkygP8RWhlv1OwS9/BtAPqxf/NN0md1suZBpI0qXhjxcfX14E
         25culEP+VzSVW1bsTr2FS95i4L7+0FD0V4Cc2R72knQ9+SYRRl1PCRwwmv+tFmFbI51O
         2X3hI7wWI3AJEciU+O00ZjFnRV3H4Es2FgKc8ba6TSN2QcSDRqpKl8k2amMhxJ5puiOE
         G/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860725; x=1798465525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=ysfRMzBylqcv3f2gHGyz7nHW1ICT5bPpcLf/P0msxTxXCBuaK7nd4FbaNOteiDnFMr
         Oq7cUf/yGEDbmCN3LFxv83Xul5YD1ppV6UXYM9hihutRY2lH07wy8VtQ2FfVwRDp9HbB
         OeVyz6y7fs2vziz0L3JB7hselkjA17GwxGuzqfUo4fyfgfv6gZtp53s+JT/a9V9MHmUO
         Lb+UE0RaZhKV+ECAI/+vg4EJIAsRBkg6GuuGvFEuuE65IoIhJXrNFg0bBhaE70AEc4Ua
         OkbD1R9DCvY9Jo25ElTd+xPF7OfkGcQtVmfnYJTxJMdUtl/smW8n8IfoMaLy3ND+CB9b
         04DQ==
X-Forwarded-Encrypted: i=1; AL+hErExjUe4h9jApcDU9raTaZmwrnqROl9UI0qzWmSthVERgbubNlWm8DNaBfzogooTl59NYqcLOs7+kiSV@vger.kernel.org
X-Gm-Message-State: AB4q+uH17RMnoSsAdfrOtNd874m0L3wzwg8SunXhQSzKCA3d1rX1cM7P
	YuMuHck9jR7ZZ7PWeuzwVX9KUdNGBnhbSRvU0Ivj5Jrc9YM/5a8DxSZZ
X-Gm-Gg: AZFdTZeg2dAYtHc0+Gu/aEvz+Bk6TLC5CWqcpMitL3/ozMDAdjKTdJ6PEti9bSHRH4C
	p6080fJbHzrkPhyJ3dJQJil7568KiSYFy0REcCSRSJ5KYUL7fC22L2cGh+iYeQm0h8XTu7hwgER
	6JEX7RODx4d92nwW/5ItmhIxBgYdNwIBaD2L5qfASGpAZbrRqTAaw1ww4K9C4RtSLTuQ1MapIN5
	Xtf/e18qHVzNTRJhX0ikF2ogVy/psKRiYjGNfk908YTgjUoXn2AKCU7YJabevohjUgzCAaTV32Y
	KpmeGEvj9uE8BRdgPkVk/ENQgTtlhQWxCYRD+S4wkacsiUd9PuLeTUeKV+7YtVIPy4VPBahLhWS
	Hb88AWtVxkN6S5ZDDnoVifEukcP+IANlnlEiwdsL2CXNd7pSQN4o3FkZUABx6GJV6Y7DxHaEt78
	Ue2cxqwfry8SVwAiuaf41QPKYQq0F06JPMevUDC+5m8F/jB4ibcVaw9yAGdWu8oOo0wiXNb1MfJ
	6yVwEy8ho7GoTOLt7A5IW+csT7vpbsczTGyrswkGc8XsluYhnv8z5kqzwbXgPP4JAAfNAK3k2aN
	Gd8y0U17K6hdBUnig8ibg6LUsoWC8uyS82wTUOkRH0qKa0xyaOY1cf5HtJPuAp0=
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr10171968eec.30.1797860724509;
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 16/18] clk: mediatek: Fix MT8135 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:00 +0900
Message-ID: <20261221134402.3672780-17-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

Migrating the MT8135 apmixedsys clock driver to the common
probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing an out-of-bounds registration due to a missing
dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
index fe868417de48..2de7ed9b1510 100644
--- a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 
+#include "clk-gate.h"
 #include "clk-mtk.h"
 #include "clk-pll.h"
 
@@ -47,7 +48,13 @@ static const struct mtk_pll_data plls[] = {
 	PLL(CLK_APMIXED_VDECPLL, "vdecpll", 0x304, 0x31c, 0x80000000, 0, 21, 0x2b0, 6, 0x0, 0x308, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixed_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.1

