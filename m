Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700223;
	b=5Xal57XuXmnpPvjMiul3OyYj+N8NaQQrV077e8K8xOiapaeHoDrAINu0nKKrvopgSkNV
	 omb/XSvJSr/gto+XwviKhwX8f56tJA1KZ/EELX75SVkQnRVGpOUX3Gc+rRzOYBZJWY9bR
	 hog/QdC1kpvFWLiz9KHcUbEH3+tGFJjfZC1HmCV6BXhaSsbEdyaAY2rjuAE+AGjDOb9k4
	 vhLotGE/XT9YW3Q0aPQ6N3fruKkMbUYUgwJsIfRZa1MbAMWPeBE190VrrprqgYZkmhVzW
	 am/ir68aFInQVynMYJdkmjgG2v95hka1/YApyWLq/RIBwZPtTnC2hKBXfNNXjppp6Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
	b=3hm/F7J4w5MM+0DsgE0sHZ5OkxEzh9rd2214f49MOCLMVNkBeez6YnRkZnmKUMZmZD92
	 pmfYA+dUo0+ymP9Nb1e3eFx5uJjCNR6Yen9otUw48Nlla8ss8GBIgbZZx53i63JKtnkM8
	 nM/m/ffHCHIRmk34C7oZByMJSrIJJVGGiX1gtLYmO9sh8TpF+3Nzj1PiO/4q60wmt2LhK
	 wz7uQPwE5vc3G8MIgY/9XZeOh6t7ExsKM4ID0UX0nML7wvbbhigtbmqFNOxyPoz/W4Tv9
	 oiy/PhXhUUKCNeUGwOSgbThQNqlcaq/ooUVbqTaAaOlTDyHDCAJcNlCZ7kxIDjIivwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mEHMkZ9U;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000BB606A683
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 17:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 000BB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mEHMkZ9U
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso1668752f8f.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700221; x=1798305021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=mEHMkZ9UoUseg0xYetwu1Tj3Mkg1QsK9DPqrTjVbs9ZAiEapOd9ycM6nO1+9RcrltJ
         7LYW/hOMLfOWUqKy0xlyZ7Po3HVn5sqdDPSPrf1LkzNyJlU4HHbB48Qt3jIZ9FFwBG8e
         Mv0ARgMStGATazzA3COKimQ0sqWrnSQn9KM1FrXJ4t2L2AqZLjNRzy9yXTvQtoFmPPvk
         epgJvPkMUbK9V0dgGVN4GaS5cB83QNXouwP1D2qSvrKihh36T2eEl+IJ5tq9817/Mohe
         onHdEeJRmQAvOMl6owrf6cIWS+Gt8w2AF2Bj2VrzeRmqEB081bfe+wSwR1NcwZq+ttrr
         b+UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700221; x=1798305021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=iCBcX5rW3eDZp63HzPkDwKpPOYBj3ifQeeTNzL7+ndN5TfKVU6qbLZp6dVxQxakOET
         /2fDvS7pR3HPG+g/wA5hf7jtFirLbusQwBXflvVK980meKL1UwXYXdQLqe9fAEefLV5u
         66VK9kDI6YwOwWCFx2zhES+B4nSMuyHvhr6f/UP8xkU5eVZv8hTmWyWB8XYgLmIhxDjx
         AqFTyHAdRfAjy+D79diErnz3eRlVU3xCV6MQgYKSsH8dh4wuUJ2esx+aDHaqWp1RtrBf
         lXZRohqV8Ct8ZugBtcZfcvlv3FNwB1bSs+HCLlnvJBAg6rUiI7bJSDdE/tH3SB+VaQXQ
         zIMA==
X-Forwarded-Encrypted: i=1; AL+hErHErVdJMeCa23HovkcxXaNv0P8Ms74NdwF0E+PJrXaDpqR9+eBb0a1mgce4XpHSQAsi6QBLbXolrx9I@vger.kernel.org
X-Gm-Message-State: AB4q+uGjoykKjGZcGkAoBjL+YbzH5FoxRl4CQ8Aaft9WbjI4IxmKlLkR
	mSOjM8E403t/YV4IqBBmjfbvqGnZyLg5qnPy4mWsXBUOscDW+5c8YCQP
X-Gm-Gg: AZFdTZdYCRPmCHF5RXwF4dMyrfRd8EC9K1TjB85oUs6TS3BqKrwCdI9kc2x2F00sH4u
	RENRNXhd39R77CkcgWnwML2zGLcr78+lIebudUGVu6OYWJbHKrdSXV9UPYFvVpzvR+ZQuID+YC5
	v/77mXGy+vOTScBw5fU23FRv/wKRHGKhHXJNuzWdMDHa5vNO6nhA2F1A+5oXoH33a2X8DbA6Yep
	t3ExGZ3u4hNjAzMTbWaAIuKrB0ES42/35+eqgL4V0Tzwmq0hMXdb7iIMTT2KGAzl+YjjoQgtUd5
	y6oqmEo8y01TnZ+UHk1qjsK31c2SSuJ4yp5AlDQEtfFt73WhBau+F5rtgm3jHEzkfBBJ8knlEYq
	/sCoeMSMZGggILbEILv6kOuYCZh9lhKH9PyUZCZVhRLE02qchwmXTBQiT3q5FUgr/LEawSegh5C
	F/v4uR6EWluOAufuFj/ur56j62Gb45OxmLC8XLW2n86sTO1mbC/zihqEbMbNQ979+5h7wt5/c6H
	yZdgrQh8kpFZFpkNU8h/gmHxemEbLpaWRFKuv/mxnZn1NOhPcK0zZ9debB3IWFuapbCpYtosM+H
	CcqjRUq9mOZCPP+s32ltUnnIRRnwsbIJBDXmI++nisupY/UEomp6O6d/TwuKWxcus1WmZoaz
X-Received: by 2002:a5d:59c2:0:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4eee4158328mr3762326f8f.31.1797700221322;
        Sat, 19 Dec 2026 09:10:21 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:20 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 19 Dec 2026 18:10:14 +0100
Message-ID: <20261219171015.1332043-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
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

The cpux clock of the T113 Cortex-A7 cores runs from PLL_CPUX, but
nothing moves it off the PLL while the PLL changes rate. Only the
RISC-V clock of the D1 has a mux notifier.

The T113 user manual (3.3.4.1, "Configuring the Frequency of
PLL_CPUX") gives these steps to change PLL_CPUX:
1. Switch the CPU clock to PLL_PERI(1X).
2. Change N and P.
3. Write the Lock Enable bit (29) to 0, then to 1.
4. Wait for the Lock bit (28).
5. Switch the CPU clock back to PLL_CPUX.

Add the same notifiers as the other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

No device tree has a CPU OPP table for the T113 yet, so cpufreq never
changes PLL_CPUX today. This is needed before one is added.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
index e83d4fd40240f..a69eaaba6c3b2 100644
--- a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
+++ b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
@@ -1342,6 +1342,19 @@ static struct ccu_mux_nb sun20i_d1_riscv_nb = {
 	.bypass_index   = 4, /* index of pll-periph0 */
 };
 
+static struct ccu_mux_nb sun20i_d1_cpux_nb = {
+	.common		= &cpux_clk.common,
+	.cm		= &cpux_clk.mux,
+	.delay_us	= 1, /* manual doesn't really say */
+	.bypass_index	= 4, /* PLL_PERI(1X), as recommended by manual */
+};
+
+static struct ccu_pll_nb sun20i_d1_pll_cpux_nb = {
+	.common		= &pll_cpux_clk.common,
+	.enable		= BIT(29), /* LOCK_ENABLE */
+	.lock		= BIT(28),
+};
+
 static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 {
 	void __iomem *reg;
@@ -1389,7 +1402,15 @@ static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	/* Reparent CPU during PLL CPUX rate changes */
+	/*
+	 * Re-lock PLL CPUX after any rate changes. Must be registered before
+	 * the mux notifiers, so the CPUs go back to a locked PLL.
+	 */
+	ccu_pll_notifier_register(&sun20i_d1_pll_cpux_nb);
+
+	/* Reparent the CPUs during PLL CPUX rate changes */
+	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
+				  &sun20i_d1_cpux_nb);
 	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
 				  &sun20i_d1_riscv_nb);
 
-- 
2.53.0

