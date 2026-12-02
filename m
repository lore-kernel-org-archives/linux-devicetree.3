Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179400;
	b=ll345jVtxu05DDXrqPaQ9wjrvRr7K5fWF/2pE1pWQKgLtGHPKN4/OvGkvxIKMS3KM6gQ
	 5Uw4vnYTVtzsPQltbx5n5SvIMB12i/8UYl72BjUbTIio+mfZsRfE8JnGznPamr4xDDorq
	 GZZcVOgeGAvPolqTbv/o1G5VEvQlRMwvHqM62H72RIIZXw5A9gMwc5Dc/bgULqDVeeNgB
	 UTDmSRVuaCtt1nryxAeotBCPZhE7v9TKKVHQmJ/8up/We9jlNyi7wtYlQ0WrarlAJzK4x
	 837OqOgbWi0jf1x3+Vs2jbUgGyfiK+wKGABq3ni6KG77V75uds0fffbKc83FIx/gYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
	b=z2nY6SUZBKWv+Uv/vOhZ6zIzC70NS/i/XMlD2PB5iHiWtL2IfdYHhNxjS/JVaP4G/DrO
	 ylt7EwadUlaFi8CsLhGPY3/gzvPWUOS/3Rl1Y2lWwE+2FGG/d3u2QHng9TSI3mC7iRBYE
	 leQIpvFnx24Qr7fkq7aDm1QoDU+MfxY1jyM0/pacfHOJ3cwgn5aUmYYF5YhXtRJ4I6Fnm
	 gJ54d00ZDVSo8z6OlA1OHuFDwhzdfM7Op4whlOQztzWHjftnK6p7OVI/+q+vxLQFOhQl6
	 22NAsnZHXEylfJUaqM8EIItNHqXclENjBkoxLCgR2ieMuYP0O3flMAzXUl02O5UxMsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T1020fD1;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CA8606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 02:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CA8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T1020fD1
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386d1859e1cso6391275eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 18:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796179399; x=1796784199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
        b=T1020fD1OgiwzqfsggrV42WpTRV37kz38SFJOT0BcsmAQ+7aKye/mB5wj/WDkYUe+Y
         YfYDPO9X41GkfSKyQ6rYjncJFq4SuMGxvrwigxLa3cxkJCBr6+N2DqwCajyzQs6Disxf
         r3OenNicsdEcQ9WOgO8LcuF5f4A/MnezWjOEAnoky2AOE1fMuNbqNAkmov7f867G5V81
         y0E9LM+BxTD5LWt4ny/Ywjx+/wT410yakQfRiSpMJQCOL76SyzHC2atA0RzzVAw4haDT
         z6WyGothJcWwH5iowG7WYXAtLHY63z3+S1VaJLyMJr3fK1pBqhd+9/8xAhYWq7nS4HDE
         vlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179399; x=1796784199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIMKdAo1VVD3UTco4FsuADsJTnAFZ3LOrXc1IhcZAIc=;
        b=j8gteGr5rbO1zkaq249cFJyOInxBWJ3m5lqxji9LcknuIn3wVJ31s9bSrkILg9PBP5
         hZGJFoWU+4Sal55osipEPQqSCr62tUmHg9tDscppgOnyVlciu3I6SK8gt43t0nPGiloo
         gk+4MkLJQsDcDfg1VBgcKSEjG/+zuUvEtMHBHEGkUgH5L4YVO6oeFwFdFoQE7FsLodS4
         SXlmEwrv0DmyzHLyki9tzLqZDV8kBBnk7Jr5ppDuHubql/fB6qe2V2Dua4UYLm8H1jmP
         9XiwMw/xmHgb5qG/wwe6iPeB5mi5i2OE1N1tk58NvH1uPvNhgqhl5BIMGmy9DDzsuSYF
         pjuA==
X-Forwarded-Encrypted: i=1; AL+hErFjRWONZ3aSh6PtvaTAf2KO4ffSCYJH1w3UCw2rpQMdLqFdR7hbn54caTbqYj7KQvoKI8zeqUMtZo/Y@vger.kernel.org
X-Gm-Message-State: APuU4Z+/q67kDCnBOTG0tKxbSj/f+VYyPJdZaaWMs1B3klEd64GFyix/
	KTtSliRIsc6qo5ngq+VWxR8kKi+LyA8YrMZnPnAhkcFhE7IYEXCpSwT++ZKP6Q84mw==
X-Gm-Gg: AZFdTZcQjOJ1yREVO3eDYP19kxYaWtxKyYzLmAU4f2vfl9GaHQrHqhF4rnCxEpUDnZh
	hJAmcsVYNgZsSD9LtEtzY4mUUE1S8lQwM0oZHjdjbVWIfmj6OWlQG9vkTYS+6+mrHCTqf1Rssgt
	qVIU8rAWF3+gO9TpvY6poeNoIXYMSYDLd+hsPey67fjomnT1S0vDo+AHpPHbYOBuQwyOLmUsetH
	L8m1tAgKh0ZUzaH7BKxVm8bs0NMXzPZCDQM6p3Qni2gm/kwr7F74snr2yJnMt7hwG9qnEzQApme
	mIgcbAK44s/XaTuT2CJkBgHOS37VlJMqotwiwNAYfTpfk1La3dCSaJIqclczDdrOs0s3Qr559lN
	0jciPbdYHNvUOaNub8D0MqWPdBKRKn1SwFUhtlJt6EFb7iByRU48uTdzK1HRGEQX4Nip7t4N14w
	Gd6IPTbe1obfXpISakZIg/OFPXB7VNeruNvIhk4x71+I9YrI6XF2pUe1jrAcYZpnLnYOayv2ann
	rAneEWdpUksg6Y3gzUT2o7ZbB72UPoGiAcMnYBB/Ck2fxmxYyWo0UCG94cu36+GSbPhKRcMe2Yv
	GWfxx6ZnlPQ2GbM5G+HudwFbsvAiypHIpcd+Ets+QQgBlGCY/VRM2Mk9aBhBIohRRfzLqAc8RhB
	2l2vwbs0MIhDvBrtAvg==
X-Received: by 2002:a05:7300:7b26:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-3856f25f8f2mr42512170eec.3.1796179398799;
        Tue, 01 Dec 2026 18:43:18 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm100925531eec.8.2026.12.01.18.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Rahul Sharma <r-sharma3@ti.com>,
	Robert Nelson <robertcnelson@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v3 2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
Date: Wed,  2 Dec 2026 09:42:57 +0700
Message-ID: <11860c23c6bf9e54dfb10715615641aab8415ee1.1796179313.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796179313.git.jjc@jclark.com>
References: <cover.1796179313.git.jjc@jclark.com>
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

The TRM's procedure for reading the CPTS event FIFO says that after a
write to EVENT_POP, TS_PEND is not valid until four CPTS_RFT_CLK periods
plus four CPPI_ICLK periods have passed. am65_cpts_fifo_pop_event() does
not wait, so the next read of TS_PEND in __am65_cpts_fifo_read() can
come before it is valid.

After each pop, read a register so that the pop has reached the CPTS,
then wait 100 ns, which is enough for clocks of 80 MHz or more. This
adds about 300 ns per event, with cpts->lock held.

Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/net/ethernet/ti/am65-cpts.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/ti/am65-cpts.c b/drivers/net/ethernet/ti/am65-cpts.c
index 3ce3b2245efb..d5c0a6a07965 100644
--- a/drivers/net/ethernet/ti/am65-cpts.c
+++ b/drivers/net/ethernet/ti/am65-cpts.c
@@ -7,6 +7,7 @@
 
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
+#include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/if_vlan.h>
 #include <linux/interrupt.h>
@@ -285,6 +286,14 @@ static bool am65_cpts_fifo_pop_event(struct am65_cpts *cpts,
 		event->event2 = am65_cpts_read32(cpts, event_2);
 		event->timestamp |= (u64)am65_cpts_read32(cpts, event_3) << 32;
 		am65_cpts_write32(cpts, AM65_CPTS_EVENT_POP, event_pop);
+		/*
+		 * TS_PEND is valid only once four CPTS_RFT_CLK periods plus
+		 * four CPPI_ICLK periods have passed since a pop. Read a
+		 * register so that the pop has reached the CPTS, then wait.
+		 * 100 ns is enough for clocks of 80 MHz or more.
+		 */
+		am65_cpts_read32(cpts, intstat_raw);
+		ndelay(100);
 		return false;
 	}
 	return true;
-- 
2.56.1

