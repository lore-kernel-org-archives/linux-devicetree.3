Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901985;
	b=UaHhe+cfOBceWJcUcqWxXG56S7EF5EvjypqARzxj1tu0l4sS73lLj55/zzEprTlv8yw/
	 b1scYO7oiYi4T29GUDn0H8J9hPvdzcrPUUcuWegk5UKHCH+Qn4b0j5TpewPzRvhAYrcE6
	 RO4IntTM5JuTxnSnBc13CmrnSFaNadjXWg0sICk5X5KMqiH0cmfqC4TA4fktVT4AowGug
	 9/ayNHigkAgLz6zSMnqErMC8WYuAQtSaoMeem11hqyL1mHp843sO4HFq44FVzB50z6Qnk
	 //ZYPO/yb5DnPJ1KL6GNj8SZRDi0j82hMjR97VD4xTb8mRh/mFqMtsdYmCWfRSMTEsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
	b=FiPhhE6d8Deem9KYu4mcAVcP8PjTcHz4XXOkE4c8XWYHFjLFMqfN+IAE0BxtMzFkMg99
	 kD0r7FDrR5fQmxQBXHsNqzL0Nlz2/KTGzzZ+NL8Ocxn5KaZwuP234k2FBD9MhQd9Q+2Kd
	 jKzMwNSNYxE5KFYjnyob0xTr+ZVU2rjJFP2ryxPUu5XJTrrfTpnnsU7+Mr+JIZUNs5nWL
	 rnTBEp19dFfRaHyQaPgV+2aMrg54MPzYMvoDCAz7T7forKsRH2D+q2KEq4QO0LFsKdDYx
	 hYPtN9p+P6JTsRz6zKOvfUFvCjAW1G8pZMHbcWCm/g3xQByYMcJ8BiF5/EX1RWIH8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPLaqV2q;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D79606A6BA
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D79606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPLaqV2q
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso607322eec.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901983; x=1797506783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=vPLaqV2qFodr0fKm6AiDN6wT3ByZnx5dnW14uswl8kcHfi2i5ykBJ6BRJ3iaXG96Tx
         bnfZ8aTHoJsU0jrVFVtk0Po/IVA0fs5K+HaynMnlmd8z07lXmNsyMinBP3hNOgW0fnB7
         kY2T7vbDfxBBlbBjSpYnbbCsdGWuUjs37DIOIMjqu2x+jXfYJqXUPmEYaLMDhUcM9zBT
         HfCfZ6w/duBmIJ9N6voM81JYZG0Mxn9EWuM1U00supR2yiGGJ/64Hd3dTInbpxjTAf3S
         y5ciCt6s174FEhTiOvIhsRzaXIJYoGSBiZHCookOug+sZX/P2HDx/UdSJriFaEDkMdkn
         EoDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901983; x=1797506783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=I9k77j4SVo+6Sd5ECVi2wLShP4RYZCBD1TDDYDxaJ6sCRPMH7SP/eEPpzZEc/COKcA
         ofQDCc++hJdGgWjzyjHDiGGpYcYqdZw2/km/TnEvAYUi1gaOANjFLOf7U7VEZwSPY2PO
         3yD9+BIXg2/zLKi1nNy7gRKCJD7KqpMspYKsPYkMopa1HIsypXpNnhLdkwDQg5V5E2G6
         ikjx8dFS7PjxuT4Dk92rwZN/texdItc6Rqb1PWhB/lE6I/aqCsPxdvknAaZV8QoArpqu
         +4HXJObJWveuSG6Yx+vfhXsycCn375VIEjBveVfOjp/pkSiacytP2h9lcnJ1VRwwiDS5
         1N6w==
X-Forwarded-Encrypted: i=1; AL+hErGoBltNNPMWoj3ahzmL8iyql15sLeko1KVRUS4HrtsicGZ2CDV3jDV1zOVh8i6VLCKRfxfqZJ0Dxqt0@vger.kernel.org
X-Gm-Message-State: AB4q+uGzTGsqb+5S3X0+Len5ROChBowTKt5/mDfXLJZHmhgYBiQ70595
	iX8Ievyj9xysEk1qzECBXfHL9iPe3L5mlGhqG1YuMQFwI7Rck+aXCfia
X-Gm-Gg: AZFdTZfB12RJRhPM2vbq/pOWu5uDBREJnS0gOwZJCvErY7a4riKX+U0PBMH8YqVOVAk
	3/GumOfKKNk4Hxxi+Rj9RpBv6z1aoDN12ZySpzhL8tkF+/o58nZuvMOhw1kfRoFFyUYj8268OtE
	TVfalUrwItRAjt+uROYUU2YUnW95DtHWpDT3CnruAzzj9JLxbtgWNxxiPsx/byixyabVKhsXufG
	MeZGvEzfWDGjBmmEamNPByh53u6yRiKjLiJCH0xmBckZ70M5HhxSH6vjbdrX0j2VNredf5K2cxg
	/tNiShB7+aJAU5iKEQrxYqDhzD2eMQpPRDeNSAoyM/CLCTUoBlT88XZ1wVe6gXTJBnryk5byvHK
	knPB7OLf+Dxa339eu6ZBe1qvMKwa7le0oby2/G6Ga/YD9ce219t0tAHncdOI4AI5hkmaoW1i/pz
	UW49Fbj7STulsuhv3CPvc9gFSSP5fib5D36yYy43E1vWYagpfNVX+DvSlks0wUaF8zxhuOv4OhM
	EC7sW+OuCSQQaeLzVlNLP+BLlm7k8FrnsAks/KlZRLeYriMkMiWHjzR0x/9zTwyM50LTJ13rgqR
	gxjN8GkJbWEToOH0t+8rRD84ZvCPHwaoCXzNAWpApqw0Ynk7X66iq2iWiswgjQHF1qHMK7NtEf9
	G4+My/fBjwrw+TWRfjjUg0PxRUXGjVOo79Ik471SrpE3zEpLQ
X-Received: by 2002:a05:7301:1623:b0:387:422c:fe14 with SMTP id 5a478bee46e88-389bc5ec474mr6093456eec.40.1796901983516;
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:25:55 -0300
Message-ID: <20261210112557.36960-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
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

The Allwinner A733 USB 2.0 PHY shares the register layout of the D1
PHY, but intermittent USB1 enumeration failures were observed on a
Cubie A7Z with the D1 SIDDQ/reset ordering. The A733 also requires
the OTG bus gate to be enabled for PHY0 register accesses.

Use an A733-specific compatible without a D1 fallback.

The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
block. With the OTG bus gate off they read as zero and writes are
dropped. Add that gate as a third, "bus" clock, required on the A733.
The other SoCs keep their two clocks.

Co-developed-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
index 580c3296a18d..fcc0c15451ac 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - allwinner,sun20i-d1-usb-phy
           - allwinner,sun50i-a64-usb-phy
+          - allwinner,sun60i-a733-usb-phy
       - items:
           - enum:
               - allwinner,sun50i-a100-usb-phy
@@ -38,14 +39,18 @@ properties:
       - const: pmu1
 
   clocks:
+    minItems: 2
     items:
       - description: USB OTG PHY bus clock
       - description: USB Host 0 PHY bus clock
+      - description: USB OTG register bus clock, gating the PHY control registers
 
   clock-names:
+    minItems: 2
     items:
       - const: usb0_phy
       - const: usb1_phy
+      - const: bus
 
   resets:
     items:
@@ -84,6 +89,25 @@ required:
   - resets
   - reset-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-usb-phy
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:
-- 
2.43.0

