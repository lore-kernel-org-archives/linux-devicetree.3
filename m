Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375648;
	b=CeLfRfp4nuZ39ysA7e49zrjyoz8pKATPQ7ZcmRj4BlXv2AXEYzW1L/ZeFI65GPL5tlfu
	 XK8GgrJomZlbv0IUSasoq7thaG19+6LeaALZqsWL4NvS4S56rxbuRfdKk+bD1OHiEGOcT
	 1XYp+OKsGYsgM61ubap15Y0wpeC7E4KcrDxaL2Q2ZKDITtmqMNASwZgTPnE7PR0//6gdm
	 L8Rwx48O5jlTjMDN2Xo75s51Rc0gyujr4tiiZ7i/cKUKZ9xBSRpXpGUchrguMzxr/XHIw
	 4SXUEA5/H2uV8PyBVU3fyNtLwXIvzdFLEJ4TThtOGSBI8YMODlNlD7OYfwiLeOrw1rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375648;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=;
	b=Bp6RKlTvoPQQb8o/o3zIzuZs4xHcEjNPIy6i+vG+vTcTKm3dffnefrKpw9i/rCYY6v38
	 SVr9M8NwdtIEeYswj1J/lyC25RMWO3u1RbJZZUIXHIUVbAPWC2aE2LEONomdwlZPZJXgH
	 Cwq1p+4Lmvzhvpq38slOdYPbHHuVTu9KKcoVDlehvAAlurMHNWRTQpObWB3MveEOEc7sw
	 2ka4CEg+I8wIIwTajq+KzVrCVkM1/xrfPi3jHX17zUTWCOoDxJPHxI+58prLg99hI8aGH
	 bduo0Vc0mCKbnzxe1ByWDLl5FZ3mKZMX0/5+66FQVc3Hjc0IdZ7Vc0mPJ1H+pZMP0WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA817606A688
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA817606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so11989145e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375646; x=1797980446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=;
        b=gs/lmnnAaFRnI9Yr39xjqZVSdzrhy0+Fdu5P03aZxbqL78pUf4+Ge/kF2v8s+0DAzr
         KB5iX5J7fWAWbI/7ZjwLhiU7xrciENuNiklA7rShkQq1B1TeRadm3qiSAmu5pxi9fxi8
         G3eLcSOmHH3Xt4KzUaRxNrKgqgx/ttsFl+9SzLLuQD3wFfO2PhXrrQPhq21gSEE9onr6
         c5wlWs2Y7ieYwrLxIy4windjqyECdMwWCQeTi6U0EK7S/J8DmCKIT+epyYsFLnyGjC9l
         41PU7wggLYsVoAbhQ2fEHj7FSBa0V6Sqi7uCIx6/3vtA6SIL0qar31WHkAgP5a4c3QjW
         DkqQ==
X-Forwarded-Encrypted: i=1; AL+hErEvwfh9P3VTZ4Q92ugsQvo2WybXToD6xCfPamkfKujJTmwy2WujRPM5VO/FiG2fyprysz60gQ2JK2n+@vger.kernel.org
X-Gm-Message-State: AB4q+uFR58Gv7TGMGHhRQnFYQ8wuS1Xc6jNlbZIKyPk4QlpkcJZ0heUE
	VNQjZcvaIDQFHaZsziChnYig3YSaqc2N+1mJ9MJSTQTsh7tvh1ZiVvcH
X-Gm-Gg: AZFdTZfCAH+FRi2ke0jPB5jw6odsmxIROXW31ZgESABE36H52GLZH6acDG7IO5oCa3N
	d9dkFr+O/xsigC8Oe60bLidYbfXWUmoE7cSqk61dHLtHXeVyQzDYL3+fSOoQMVyNHCw+b3sSVsh
	CgwsqmsaNMbUfb8iHet/8n6eREBVIrKvha9qSwxrvsgGqXt5GoryvV6Z85bjdWjF1jWH7GCPN7k
	PxrHdXELqNV5YmcjuJ6sq1kbve4YMRHuRRNJD1kZzGErgpWQ8BYgc+pGMO6Dome5AVb5SbsSUex
	lk202R+FFoQI1eYBsxRhC8BYMbmfO1v9ocQPb8htw5nmqsOg/Fk5jt8NfWEcOnnePt026PajhLX
	+kg+Y+WWc191ecumOcC+yWGi6kPgegIxsVOtO+7RBK9jjpRteKMuJFUdamBlwrDqZxIm39TGl+o
	M9+hxb538ASZa83GFhBiu440mxV80lutEdOxmpVCGcFktQAWPcCRiRd1UzT6YTrG2T/IAOuj5jV
	wYis+z05yeqSqppCM9qprejjvko1jh4b7e2OwkTAKZGpXCFNpQmxAgfsQFEYvbKXJ5LopMa9zfz
	bcngAntqN5sOZO2R53sT8OHpElegHwJFJBmUAeuSUtpqpV8Eu4Mf5D1Czm5eAk1LWIVwlYiYmIG
	ainp875tLjbnYKDuuvsUObdSdhw==
X-Received: by 2002:a05:600c:3496:b0:4bd:8c0a:316c with SMTP id 5b1f17b1804b1-4bd936aa38cmr7370055e9.7.1797375646306;
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:34 +0000
Message-ID: <20261215230037.460215-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

On T7 the memory controller blocks DMA from the PCIe controller,
except into one region that the secure firmware opens for it. All
device DMA must be bounced through that region, so a T7 node needs a
restricted DMA pool in memory-region.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
index d67cb7a850a3..7565371cb83d 100644
--- a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
@@ -15,6 +15,17 @@ description:
 allOf:
   - $ref: /schemas/pci/pci-host-bridge.yaml#
   - $ref: /schemas/pci/snps,dw-pcie-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-pcie
+    then:
+      required:
+        - memory-region
+    else:
+      properties:
+        memory-region: false
 
 # We need a select here so we don't match all nodes with 'snps,dw-pcie'
 select:
@@ -24,6 +35,7 @@ select:
         enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
   required:
     - compatible
 
@@ -33,6 +45,7 @@ properties:
       - enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
       - const: snps,dw-pcie
 
   reg:
@@ -84,6 +97,12 @@ properties:
   power-domains:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      restricted-dma-pool region that all device DMA is bounced through. The
+      memory controller blocks PCIe DMA everywhere else.
+
 required:
   - compatible
   - reg
-- 
2.56.1

