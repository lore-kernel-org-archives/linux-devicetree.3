Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057897;
	b=yymhN5dt+qi7JGX4Ikf6eim1x2TWGMZeuSURt+nWC4Uri0U+Z3BpenJdJFzWIvlQFktx
	 A4vYm40THz2g9o/93Awtnm7w8LvleTwi9SZRkdsBvY2mPLliFhWcGfX4UReJdl7mzSYa6
	 MQShbATd6L6+FMsmfRJAmEsbNg9qd8CzU4DwkOVMDMsyIql4f2TqOoisJT3yft8nUP3lx
	 hS6uRai9EIloQbRdZtal82eTD08QVCHdGTVar3nCVF2YceuBp/ORfCJW7fpXW3wSEJBk2
	 +aMp/a29K+k4bse/X3FuzCR4fWc3OzHjrKpKdMEAEU14SH7WlwRrWOpHIbohwPBXmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
	b=0okNtCZBhzyo8rIthrqAlO+GR/BSQYfr6cD9OqbMql/d8xd11ZKPBkyFvxoKoELgkwFA
	 U3MNQp4eZL1R106qKpXMwgKeSzwCuKOfeROrclTSu/Fb0Z4a9UqBx+S3t5qJFqUSLwBsN
	 D0dllBfzSwRu6XLFbYHWl9UgSjf6JgJrTHlXIeIgnNtl8ob4H0FFWzFni37bVH7n/WvCW
	 s8ppx0u1BI9KURf7fmyVLG2cQnOWe3S7o2OrGSxxHeWBcUYaD1ovA/dbwBKNOJs3xhckf
	 gomj9jKY/OHjcLkgwEHbVD/ppvXpxpqAMkvPDekNpeGpQET6383gMtpD8dIOcQUYCVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yle6MR42;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FFB60A260C
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 20:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95FFB60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yle6MR42
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso21685785e9.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057895; x=1798662695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
        b=yle6MR42ZPCNfQ3djw2GTimH0RnKnJohK16vfjsKqnbLseVHiq7P9fyEzx3Pe+NvPv
         12xmd6RgdXy3a+G0k3WhgQBrHcaYjvjZF2JeZnrypDIt8vtOqMcbWo2qVI6NycOFTEuK
         7/lzBXlie7ZaqYoy3t6OyIPi0jd0dqp/+hlxYnYsgQ1ZfPSdemgAbhkEak+rsJ6glQMA
         brMg18WGxqzHaLXa7Z1AGN/cemufz00FZJyxeowPWbvTQjJRQne6nGHRrLL+Auvna1Ry
         iTiul3JtcdMlrNXpjQO3u617t791b5FP03SumXoPJB1BWyZhKlMZCJLUEwbmbXEv+QUM
         Td2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057895; x=1798662695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
        b=PxtGoI8MR+CMSGewPYpN5RPhqraWZVFtu8mjMwX0HFAOUKbaGBsVufsmovhKUwBZKb
         Bv0YMrZhZPsd9S9apo8+xzYzn6MH/VKgPYmweSFgSAV96zJlsQ9fN0Ni1p/T5C8+XDyE
         s8p0XfYPI/htc5az6MB99knFJH7X6/o/DhZKw3RdvHwf0V+YY0IgkptEq/KUiJ3qXKxL
         lVwJ+U/NXe7dvjbOmQMksVUUpYLGlS5pYJ9IBvPuGP2dubCF0BletexKnrq86BdIiwP1
         U9JGpOZvR1/M9DjA7w+mpzHLvDAeZ+kne52EPTDfrmlhztrmbiDAU3bVR1iCwUo4B9Pg
         KKfA==
X-Forwarded-Encrypted: i=1; AL+hErGIbndJCCSD2OX8UesNw0tpDd9fBAOfwbG4F65LBcQRg10tCiYePkxwkpIrcxrMUiRFgDtfbCuMEzGb@vger.kernel.org
X-Gm-Message-State: AB4q+uG80nwbP/+4RBv8ya7O4Syo7jEtFaKKvJSH+YG1o4sDNUxUuLCO
	+KPyA62/EGb7MxMRE3RraYUdrhJvsGkDugbfvaE7XpS556Jc9Wm3BWLc
X-Gm-Gg: AZFdTZeHt5ibqWYD7ccilTOvVxaFPQPh4PwIkAEUS6r93gHH53asFYeZdZKsPMxfjpl
	A5MnGUntb28EiJNYP1MLCdzk0m/bEs0rBQ1TlGakV0O6ygu7JMGLLLDBG5v/wE3RbJt3xW24EvK
	1UnpIfw60j8DhpEhEBPHYx/mUv+bONshTa8BUVG8re6hP1i7GvjMxeZYqjr1mTDWsEUf0Z+QjvJ
	NkQJkZGSfLn9HCD72vMk+/Xqh3Ez1VWECeKeXCX0UzNaVXIzpwVC6/dG1yDCqtHb8VWT2xi7Evw
	WEAq3a/DM+w94SToll/k4S3bDWQuKaZ4ZRI+bbFIgysJtfNtCc5l9w5uf6JTo/USS85jOQYbPL5
	BuyO3SqKUElGI6+G6HQLpSos1n4snJPMBkePKNYf6fbv0Pl8iAqpxbDRgtPkIF3F0xcZZT4TRSQ
	YkIbTnZOqgQvKCvbULrMSWJXo8OKKT6ZrlLt5VWLAVZR74pveDwBx8DamhLydRuPUTu2wHWOkK+
	Wtk9R/x7H7vxP00ktB8DIO5bwUxaHA89ZWJF9JFRsE4Cei+/Yb606qAMlyPTi7JeqIPCcBS9CLJ
	n0QM8VYjsL/IMMoCVxfEDQXjFbm/wm35+sqCPVyhkRanZo3YFJGtJQ0Ah1TJeGiMw3y8Vy+KTt8
	zn/hIIwW0P/TXPj7IkUCYR80Id9uyv8eNmtzvyyabyud0U/fbRKY5einpVV+bptgWAOgHBgcQdp
	L2e4aF5PkUff7EHsSuxMvXWH9L2vzH7NlD7fqU2Hkq7obxAqUszuDzsT4=
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdcf8c0d29mr113512235e9.16.1798057894906;
        Wed, 23 Dec 2026 12:31:34 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:34 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v3 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Wed, 23 Dec 2026 21:29:56 +0100
Message-ID: <20261223203117.1652562-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Add the QFPROM cells for the CPU speed bin and APSS CPRv4 calibration,
including the ring oscillator selections, initial voltages, target
quotients, quotient offsets and fusing revision.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..1771130f9d5e 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249,0 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248,4 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248,0 {
+				reg = <0x248 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249,4 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238,6 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238,0 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c,7 {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c,0 {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

