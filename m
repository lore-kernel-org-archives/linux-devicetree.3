Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310784;
	b=H+xt/8cYr8EB78SrQ0fFA4u9uDQ8jucNSuSNJ9YgotDuxHuoMD9CrKfQR/4tq73wh7Qa
	 utNMEYT+7Pd1XGvqFmq0JBfzZ5b32L8pMuYjyXorAOYt9bvkAJb16Pva6Pj4zMFuXMByO
	 5zqS+JlTzGy/jFgy46cU2UlhuMQyUwWYFVgDqL7VQtWFSWZzVFvAZy6gCmfMvcSmmFX3c
	 TJT2f0XRpWzV1XljK7cOLEmjl4Rr3dQUu1IjMJYhs7BK8Ir0rPqdR2oMUvGfaYKjL1ap9
	 Dcqgxk4gmbI2jZ5K+r509LvQQpK2+M0c/n7pZ/c5U3DNzIjxCUKO2I07Pc3anyQT1KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310784;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 X-Hop-Count:X-CMS-RootMailID:References;
	bh=GKvX/wlZIElV3EvQUX0GV5D2RbOfas/eSKX627uzsgg=;
	b=3szsYxikbR8LjTaSqNL5Hke/Td+O7hWHrQVKcMSxDb1SGm75shPUD+a3a03enuzpyewL
	 hpW1qfOEFQkdCCZYgEBBcdrrNLK6GAJwOYAqwJ0YXtB1D052DFOw3+bthWaxxWShZMTU3
	 29pEHJ+HgXby85/uVNyZT+D2njnpFQ4VzGK3BPepQjZWtRso+cKY0jfOI4T+fRfGxQhAz
	 bodiVcrEcOIuVeY+F+QCgI8ArdHrbH3LPifn2ztJNISRIz+3kppEJtvtTazef0/mko20T
	 KRKTMq8Jl53JMlMG9FRFDUJSrHfrVBWukpggY8lfbvag//LpPznOekvc1/6FurfIh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rJuKDpDh;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE91606A33D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE91606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rJuKDpDh
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261203151302epoutp0449f81f595259413a862d0f4d48a4529c~txyO6lsY63242832428epoutp04h
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:13:02 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261203151302epoutp0449f81f595259413a862d0f4d48a4529c~txyO6lsY63242832428epoutp04h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310782;
	bh=GKvX/wlZIElV3EvQUX0GV5D2RbOfas/eSKX627uzsgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rJuKDpDhAfWEJZjJzdvTO+O0ryBEDHmH2uevqsDOZloiZg5rdKyiWsRE+B+jCS5Sa
	 K6Bj1XJPCbfrXvDChFhLafB01+Vv0c9uNnWJFEtW7SjhnqWsZtwea5IW+btug5ufSr
	 aQbp+cNzWXIRF5nRMrzbWw3PnNZhd+vg3JozzsJE=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261203151302epcas5p200a09dc86c40e0178581bdce44c251f2~txyOciIge0659206592epcas5p2g;
	Thu,  3 Dec 2026 15:13:02 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jgJ660m5Pz3hhT7; Thu,  3 Dec
	2026 15:13:02 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261203145319epcas5p3ed60b864c3b73421c79dec17243e9a87~txhBBt3w20583205832epcas5p3m;
	Thu,  3 Dec 2026 14:53:19 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145316epsmtip1cca5f2d3df57399460a93648b812c5db~txg_jyRO83228332283epsmtip1T;
	Thu,  3 Dec 2026 14:53:16 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 03/14] dt-bindings: clock: exynos8855: add hsi clock
 definitions
Date: Thu,  3 Dec 2026 20:40:35 +0530
Message-Id: <360067785.01796310782080.JavaMail.epsvc@epcpadp2new>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145319epcas5p3ed60b864c3b73421c79dec17243e9a87
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261203145319epcas5p3ed60b864c3b73421c79dec17243e9a87
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145319epcas5p3ed60b864c3b73421c79dec17243e9a87@epcas5p3.samsung.com>

Add device tree clock binding definitions for CMU_HSI

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 .../clock/samsung,exynos8855-clock.yaml       | 21 +++++++++++++++++++
 .../dt-bindings/clock/samsung,exynos8855.h    | 18 ++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
index 53fc8040e173..21928235d131 100644
--- a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
+++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
@@ -28,6 +28,7 @@ description: |
 properties:
   compatible:
     enum:
+      - samsung,exynos8855-cmu-hsi
       - samsung,exynos8855-cmu-peric
       - samsung,exynos8855-cmu-peris
       - samsung,exynos8855-cmu-top
@@ -52,6 +53,26 @@ properties:
       Phandle to system registers interface.
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-hsi
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (76.8 MHz)
+            - description: CMU_HSI NOC clock (from CMU_TOP)
+            - description: CMU_HSI UFS_EMBD clock (from CMU_TOP)
+
+        clock-names:
+          items:
+            - const: oscclk
+            - const: bus
+            - const: ufs_embd
+
   - if:
       properties:
         compatible:
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
index 2a86a2883445..164d93de4654 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -353,4 +353,22 @@
 #define CLK_GOUT_PERIS_SPC_PERIS_IPCLKPORT_PCLK  15
 #define CLK_GOUT_PERIS_TMU_IPCLKPORT_PCLK        16
 
+/* CMU_HSI */
+#define CLK_MOUT_HSI_NOC_USER              1
+#define CLK_MOUT_HSI_UFS_EMBD_USER         2
+#define CLK_GOUT_HSI_CMU_HSI_PCLK          3
+#define CLK_GOUT_HSI_SYSREG_HSI_PCLK       4
+#define CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI     5
+#define CLK_GOUT_HSI_D_TZPC_HSI_IPCLKPORT_PCLK   6
+#define CLK_GOUT_HSI_ECU_HSI_IPCLKPORT_PCLK      7
+#define CLK_GOUT_HSI_GPIO_HSI_UFS_IPCLKPORT_PCLK 8
+#define CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_ACLK   9
+#define CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_PCLK   10
+#define CLK_GOUT_HSI_S2MPU_S0_HSI_IPCLKPORT_CLK  11
+#define CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK 12
+#define CLK_GOUT_HSI_S2PC_HSI_IPCLKPORT_PCLK     13
+#define CLK_GOUT_HSI_SPC_HSI_IPCLKPORT_PCLK      14
+#define CLK_GOUT_HSI_UFS_EMBD_IPCLKPORT_I_FMP_CLK 15
+#define CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI       16
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1


