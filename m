Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274807;
	b=srwxKi7T7ekzKvjofYS42zXnbRIQ7c6Fz1FoHkhoGd5i1ynvl/WiGVEhHVaz1O74+Vem
	 8zgocDPRd3PL7MHl1KZQwF3kC6ZXRc5A0/0rCr8bQqd7AcffrIkI6Zsy9c4qmoz7Qjf1Z
	 x6cUlfwI1z5Fkmbx8XgUk2/nvKZZc4T2fFCSRAvm94aYLcgJA/YBLep5fU14IcERVUYwh
	 WGK8nHQpg9bLq5c7Y/ItPrNDLQDeMke8U8QMBlhfKFgMDMR4ms99A3JLgji3IOAloEEEV
	 3i0O9skcI50NQFXThdILFxytCI4j5NKVESFbGKnwV3Vh9/x0ZOo2TCr2Q2a4BGJgoYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
	b=ly9AvR7uXX/r1klBwYgO1oMTtU6DnPTaz8C+gxmErHYuqvA8rkEETpleJ8iBaSMorADQ
	 St4pGoPLJ9JUXF2AU7LecG/i2EhK0sRv81e5to56UvT4x5KO8vrwWArCqyIJDFfGUwFDk
	 OqFrIE/9b0DQ1PF1avNR5Psw9XqdvRlEq6IzlyX4VyPcRuYy5sOGYbwOojPKZW20Bk88S
	 kc6xKbmGja65el/dlPe/sNs2si61D76ayXahPxQqSKgfYTo+Mg+yZySQ9atDBBTz0rIiH
	 R06nLzf+vEvl3NMyKe6HdCJPP2DHMeS59Ut2CveInetaAvzaLsByAjeqL3or3zFnOjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wt9tEL30;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61346606A334
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61346606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wt9tEL30
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2619101f8f.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274805; x=1798879605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=wt9tEL30Gdyk1M6qb/USUSmwSZPopjeYwjVR9bCeY4ouv5WqF7o06MRYNSjA4Cg8Au
         ZoA1Xf4tWkTY5df6kD+TxCt+ZSZMx2mbYKp1+mEKyeHarNyIZtj8EzXrkI8gCRO7RNPA
         ShDTS2v1KytrFcsvoE8+dzTN23mv0KY4w7uPB63O/uY9R34E5ai+1HwA3PK0Vj6/gOTF
         MTqYMhZ1aU0OE49hnylfWy8sNlerWjN06Dv0zCdohkBq3weXZ41S3Zo2d/EL7GBK+sae
         /s3xHUIYVdHWPft1AcB1xNC3QmSNHSQ9dvw8GtwqXqDMfcpmPsFRMv0/sjNMsJzUzzho
         +8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274805; x=1798879605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=kjwBt8kDhyiFICyv5NUp7YKAtavMNCNX3vtrgVNaYPx0VMwJbCyrAjY94+ubNSrt3O
         ZKGEnFdBRV6EHq+1N6loD1gfZCIC153lW8JqNczd39S6pxrove3IbXnrfIJpIr/Pq74V
         DOClB/x4pKMyr7rX0cqjiFSMnen0aKr/0AfH/eOwNfd5wANwlhTJt4dNxxeSwyf3PEkc
         c9PVtdGz2cZ3jeFP5TlDP2k3/M7QEDkrHy8b9s8XWmon4F94hC2F/MFF1WeWwoAjacHP
         TWH2pYIJE6sltrnIegavWQpiVjKB/suIqzibh7MYIKEFVlljt7AJQ1nQ9HhKTZ3IVRAy
         fZ0Q==
X-Forwarded-Encrypted: i=1; AL+hErEkDV29/Rt76DGDg+hkqQ0ZgyFIrpeVMj9wadeqMFWp5NOCGkrx7WfPVX7AwRj1KGvIPzk4oATId/OG@vger.kernel.org
X-Gm-Message-State: AB4q+uHd9cHCXHNnFX/bZ9sfHkQXRa0H/+42WUrCaIIiTnebTBkNgh9P
	A10l7NxTKiBddPbhuMo+oeCGk4ekf2TfKNI/Fu6U+CxqTlOu6Us+BJ8Y
X-Gm-Gg: AZFdTZe7KVmgaOX06n76mshUXLVd0kajOOyfvUWTDF6FpzKihIHHaF1CHlR9vlszoP6
	dI2InL/r8BIp9v8HnLZc+PB95QZuVZkqty4xEMHXz6Ge7m+IQN84smU94dFzZwr1nGc9Vt+/XTR
	bkjkgeLjeyQNo4Gv3wIB6QuxV/axCkWn422GHTNK69ouedvR/4h9AE1CWEbwYo0dB8achphxA5n
	mf6yiHAQlmiXv4a7jr4T11xrJD3H+Q56Fyv5jItJ6SmiYSR2XXQbxjn4QqSh/Z510388LGY+cfj
	uE9YhKJw9Y0ovXQoOo0+N8nA/9tOEYI9r7ajBddal1dT3vDcatfMqRIe9H4N7HqCDEeo9qlA7Kv
	j2d4w7rOmn7Ya6uiUdColl6pJA24aBtEUzX7qnpewNb9sorCYNQ2pdJyUdpof6/YtjAp7yCFWab
	YFNCh/CeexXBzBABEehkm661UtxVgoP2kflUQCw6yfR7dUh7MmogIxniiKUdSNNsUzFJJStF2jK
	sRYc1rEx3FTTqFGgi6dfhcnBZbxo41Ow213hapG6iBqc7lcNy+IjNWT2FcB4/EDH4WzkSRSR9Hc
	bepDWN62n0dN34OQyL20nuUY21stsbz9uFMpr7UMqQQznAmN/1akBgcF0II+SblWz3UAo2BpGe0
	Ou4xMCnVlb0ZeJZXjPg==
X-Received: by 2002:a05:6000:288f:b0:4f1:3e1b:1d67 with SMTP id ffacd0b85a97d-4f13e1b1ed5mr19333189f8f.21.1798274804679;
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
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
Subject: [PATCH v3 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 26 Dec 2026 09:46:38 +0100
Message-ID: <20261226084639.784618-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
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

Add the same notifiers as most other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

The D1 and D1s already change PLL_CPUX today: their CPU OPP table
drives the RISC-V clock, a child of this PLL. The driver waits for the
Lock bit there, but skips step 3. The PLL notifier adds it.

The T113 has no CPU OPP table yet. It needs both notifiers before one
is added.

Fixes: 35b97bb94111 ("clk: sunxi-ng: Add support for the D1 SoC clocks")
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

