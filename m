Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375646;
	b=igIISDtbVFO6xohylddfpNDepbqEBQyORqu+hV3Dt6YMKLgahVsMp44wi6H3Fh3qlsLI
	 l3ZAJS2mP/fxL2mw+nS+GUk02HWWmYVdKAxkn+22Zoiw3zFFGZi6IILtwL5FO6wDrLaWJ
	 J+h4CNEb64WJUsAjnEj833caam+GaIs2aPPzfcr8/Ar+FZLIV8rCqvrIqRvX33eGYpVDa
	 xN14RAC3gG2iGXuUiM+vf/iuvaJw+u/sACMq4n8UNMkRj5sxBPuY34fsUaVar1WtAV0+7
	 240iF1yJ1RaAPS7oLW6re+pynP4K05OTTVR3ymY/tYrMn2y+Y5B/G8L3BFtKsw5Qglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375646;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=;
	b=Ma7QF2AMKjk7V38iQ6qnRYh59FNglDnLUBL+rVMjfkjpfj1qXtlJwExmPpFBnofgslbw
	 PRh3mQdVPGsTnUIJhmb40erj2uVYFSG2Tu2skJ8ooKlcITXp8chXRYwQA8cUHppzTBC5T
	 GCHZxL//htj0PeH1R8q9wFDruqAMRBgFWmP77yPI9z05L6zHXJ+scTTSCAPbetqegjpSf
	 d6ej1E0VcgDG/q6hyUqHNo2cj4IK54O2hA7yHdxH+aYrQg2SJOOUsKBIC2xarQJoo9RiH
	 UU2G4f/a3ZnC6hdRTgMj2nQ0jo0QJ/jhJp/giNYoejFLHun03bCmsVU98+JTwv0gfCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96FB606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so13167575e9.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375644; x=1797980444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=;
        b=aeQxUKLBiYVxiE9ileTzqfvUNoTbQ4ul11vHY5zcBKg/8w/c+9AugdxnOR01IWp0Na
         ejyFEz1PYVzberDs9qALEOQJK5axKQK1s20YAKBAhUK7glApBPAikZRYP88KeUIUleAN
         lsVE0SR3GGppa9ks9Ck3u/CBu5bHJcFe3rtruTknF85GNbPO5FoMNdVwOapj6Gy2tF/L
         AJYUt9ClrRt8LUgvjEZq4X+U+iR17wgDsWypLmsxveyqqi5ndCt8UC+8+1ubv8oVjtTl
         KRxEu08d0sN4f5SSSIhmd+f3FxiMguN8A//WWzl8KDfAuRmJ/LhF35FUs8LhuYoGsHPk
         C+sQ==
X-Forwarded-Encrypted: i=1; AL+hErHPibdZ3nBlCHZi/WX/pbU8hnAP0kCCQ+dhD+k3mjhY6Z8IrDil4bJjtWt0Oe88toYEGJrenJQ2Lohh@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Vb14hpPVMgvJ+R6SQM3ahunAicWnzDVJExv//yJjsv/Yoxk2
	D2Tg9cMl3iPGmYiXQgh7q1+jx6YJLcT4DkN+P2EkoQz1kba2NatCl9It
X-Gm-Gg: AZFdTZfOc28zc2voPYsSXEgD14M1TVgLOtMtthtY6uVpLpC6I5g7q5UU95zKuVAByCw
	Iz+kJ8mMGUJGp+OgDCbsn2Rf3HkWVTzFVmUuDJcNq7brOBFLT96mdAGDeHaLikEQzLZspTSETRX
	vJIg/JEZek/rE5PFWMGZzQiw9JV3Ru1yhIcyrKG6jaKrwbPWznGJ0BlQQ9Zoz0WhbpnACKkIJNZ
	To4eh/Jyy6LLgdQCb9k1RyptF8WmnvQ7EZWrBRSkMs/vgtSsT1i2c2DcnF0Hr86YrkR1m9aW196
	nLvGRigHxowmZdnYFdwHCrDfMVZAQBF60c2fm9Nyje9wpWwWngL0bKjaq2XaTrD5l9WGY0hnntV
	lFrGAI1tpzSaXctsWb/SGf0TxSnTmZARCtZlNU+NnrUkKeCvtjyg8wP55IrJNOj+CGqerjd35+E
	bqN+CSQvS3ccnKS2h2ZdVldF0oPpExxMak6hhBGsE2OWqDyadhGmXZLT4AapsbUFKBavTtJ3DpY
	fYtp57Ob89VGMVCViHK98A+Pqd5u6II8SNY2qVRBZ+Gaju7YUui+okL3HG6BFDQQLOhWf9k1Qum
	6iFCpE1uRj3MYyS9RBVIa8JEw4waWHwyYJJcg1GH1ajSByqkXGVWX8lVKUvU8hQq2IOAFExkDt0
	Drwgwm4XL13627OrZ240WPn2p+iHoG10tCsi0mvwPWxcLbg==
X-Received: by 2002:a05:600d:3:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bd936b9fcbmr6082225e9.22.1797375644322;
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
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
Subject: [PATCH 2/7] dt-bindings: phy: amlogic,meson-axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:32 +0000
Message-ID: <20261215230037.460215-3-tanure@linux.com>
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

The T7 PCIe PHY has the same registers as the AXG one, but T7 has no
separate analog PHY in front of it, so it has nothing to put in phys.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
index 40fbf8ac3271..5a06b8fa8c15 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
@@ -11,7 +11,9 @@ maintainers:
 
 properties:
   compatible:
-    const: amlogic,axg-pcie-phy
+    enum:
+      - amlogic,axg-pcie-phy
+      - amlogic,t7-pcie-phy
 
   reg:
     maxItems: 1
@@ -31,11 +33,24 @@ properties:
 required:
   - compatible
   - reg
-  - phys
-  - phy-names
   - resets
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,axg-pcie-phy
+    then:
+      required:
+        - phys
+        - phy-names
+    else:
+      properties:
+        phys: false
+        phy-names: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

