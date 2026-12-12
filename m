Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071467;
	b=s/eU9GgEkamPfVmBPKmf0OCMKlJSBUXMV0s+zO6oyM1RnDlGvKHxAWSYJbsdQyeox+Ir
	 tOVFxdRC+FeAa8jFUdWkHUGFUuqt/GoD4Av78q+WNj4dLba7xFzu7HDY5nMha9SIet70n
	 pXJgm+64cWCwWu9Z5XIO/VidZYbsVXri0yGbKfa9ygWfNQ+Mjp827ku6muZ9uO1stXo/0
	 OUb+1hvP/zxo/gJ0o7ZEkMCkvZYPc9CRZqhNdIuXz4mRKMa4ir+lJu7YLqSa2wQSKf4Vs
	 s1UNNIAUucQ0exaP2qEcBD3b04OVEtvQPsbQtASPjFkMRjvvAWf0sqzRtSaELE+4ehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071467;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
	b=BEHZ/yipaLZDiYKjRjWuifYAUhcuLhG1/KDivTAOAL95d4WnIR+JcCmQBTJPwKxFgia2
	 DCvHZhPohCLTSd3+yBf/t/5Gs6YKFY/Il6CMj23ysIGhpXddw2oTeVuCY344c6EvLA3+v
	 KNEczX73G8DqaES3+api4TOyGMljl1/SrPFe5fV4K/ylQxe1bnEIWWPDnO04Gd3OiqgLA
	 Rzl4g63cDbc5p8yHMjZUQoG/aP0DDkiHsLhFzkg/GYIT9YTmncRL6hsy7ig8Vag3ySn4s
	 x1zYwl0A019FGX8rqqZyPhibt039RIiS/TqErkE+uHq2Xo7qHFxax+qS54XeI9Ede4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6959E606A339
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6959E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso10393645e9.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:31:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071466; x=1797676266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=alr26EFt4dy8hvrVdKjLxb6i3uk9urOf9JyAbd5jnx2DL61jdA5jyzd6IaxZtfrsTN
         6TqdZfRha9nm4qG9M68AW21k2LQyZuhUElBpvuAwml4noq/F0zuRDrNQQCRpRsufw9XM
         yxDA5vAPBCIXXegG4svikuutftJr57cjcjHTdU0K1muFknkLPoG0k7ryqzfSfx0PNCy3
         VuHY/M3VVMzTRGgnBa8qLHbG+eYCG74zMVw9jY93NLbrWcw523eBT2AtR4hi0DEukLoW
         YZ5c293aBFfetJLsBWgqBPgkNmRZFHFrm+SHc9sg1MRZVmdh+5o7m7mns35H9dBnT/YG
         kaZw==
X-Forwarded-Encrypted: i=1; AL+hErHgtiFN1HycE05Q7bQ0mKFGTjdhuMg67NLf2/Kcjl616NqAc1C2MX9vy90ECWvvary7N9D2L54s3vHL@vger.kernel.org
X-Gm-Message-State: APuU4Z8TEt271UgY+DT9JTYmt84HDIiI76wh+l1ZEEtulycnpvHQ1kgm
	8rjmSsQh3DWGTIeDdkRxJD8hfzDuPJrLvqRlzGLB9Jf24S7u7hdQy6oJ
X-Gm-Gg: AZFdTZe9//pgZw8IoJfw484sfpMXXqTvU5i1I1w3rMhmaMRBDOPdNAkZSC5hA2dF9Ph
	LN1TfnstQIu5MElxwWrM55hQBmT0ersKlvr6L5jsHU0iNlHxGekNyRxPBpBx0QNwNvlJLHIdZCR
	FHL1M9Frub+DfvyiMbbvvkblOWFXHpgwamT6LeeVmP4co5dde5fyxF1qEbPaZtDr0aeyexTZzKK
	YucbyfKq/OwT9zbMi7ddqm5mA3epm/McHJiNLYlVCdinq9NcDKnj1D/WHx84au5DsfUxKl7UqlN
	8toxTVivdo+5QY80c2V8A6/Ca6Rdws3Fhx+zno7nW9NSESxZlMZstcdHwdXBszh6Az11koRoc6M
	GW9D6igEpCqpljA+mB7JeVA3YhyakKJvwKJPRQxYSiSpav865H6YNT0QKwiPwGbvM1JECYn7OxA
	FC0eNLxy/pahw0mBzCN6x5OUqHAozVPu0kFo0PP0a0TcQ+efAyJRBS3hSzzAWh7C61mIEA6wFiG
	fkMerNya5/OVt1wiC63KNFL7RjTiGCP1+ysgmbBW1qIVpUaxegBKYyTIiRQsktCikVuCX/0KAPE
	QwEByEk+db5MtR3xg7/gYC5kJkNThogLu7Q0iTbZG+rtYIO/3Gl01WSM0d+dXVWa7rfFtHILKEO
	NQmoYIyy8AQ5DDsAHX25cQMej
X-Received: by 2002:a05:600c:4e8f:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bc34ce126amr23453745e9.4.1797071465827;
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/9] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:53 +0000
Message-ID: <20261212103055.170862-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
described, so its USB ports cannot run at SuperSpeed.

The T7 PHY needs different settings, so it needs its own compatible. It
also has a second reset, for its register interface. Its USB 3 lane is
tuned through USB control registers outside the PHY range, so it takes
them as a second register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
index 1a5a12adb72b..63ac68fe0efe 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
@@ -14,9 +14,13 @@ properties:
   compatible:
     enum:
       - amlogic,g12a-usb3-pcie-phy
+      - amlogic,t7-usb3-pcie-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: USB control registers
 
   clocks:
     maxItems: 1
@@ -26,11 +30,16 @@ properties:
       - const: ref_clk
 
   resets:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY reset
+      - description: PHY register interface reset
 
   reset-names:
+    minItems: 1
     items:
       - const: phy
+      - const: apb
 
   "#phy-cells":
     const: 1
@@ -49,6 +58,29 @@ required:
   - reset-names
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb3-pcie-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
@@ -62,3 +94,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <1>;
     };
+  - |
+    phy@62000 {
+          compatible = "amlogic,t7-usb3-pcie-phy";
+          reg = <0x62000 0x2000>, <0x3a080 0x20>;
+          clocks = <&ref_clk>;
+          clock-names = "ref_clk";
+          resets = <&phy_reset>, <&apb_reset>;
+          reset-names = "phy", "apb";
+          #phy-cells = <1>;
+    };
-- 
2.56.1

