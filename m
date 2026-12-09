Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812872;
	b=Sy7SqzuXdwVO68WThhzPBVsw07sk+su1MLqON3Wx3GjEo7qma+HHSdxjwZOJKkwaw1Sf
	 6NJojusSkU0dbe4qcjnVdAYgUUgD+H459oC9Z5C8NnTyHUjnMdxHow3FQzRCKwDwiTNRS
	 IFa0gC6oUQWeJbod/QXQW58in4CznwOGHIOraO0PtU6uy6lHDXPuvgWZqnvOpPxqo0dFM
	 /8zOfg1YHJtGU3SMzR1nrb1AQ4DPaYmzZjmGdaHHkqSxK1h28GvV3s4lMn+WBzyCqNd/d
	 fczy2xwoSV4Nv/yBk3moPd6EPCcVUi5dsvMwexxt1blFtQKKy7VDZ6Amdy5b43NE2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
	b=x6hD4CtiUprhN3wC+MduJP+jv+sYFtGbHEtT6SsR79Xvs6zWqMoateHSRFeJ6xpDQtfN
	 8b5oGakQdaCo/g/MxQx2A5qcpPIuCKkXqmOooZxv1A7s9Xu4TL64IZ2EZbh3D5mCn/318
	 WYeyrOh+iy8r/hXrNziyQ4690biTlLMxo17gVSMc7k/Jl92C/gDUaV/lMu5KU6FSZlzow
	 02WT+8BfKxR+wwidIA+TbZKuoBaMcb0egXEqG7MS3P2cdOoTCJEsJgcPZ3/nWFgmafYKl
	 V2VaLU0YRTVENMvWbxPUM4pK/DVtkYrodW3yzMDp6SPONJr04ADetHkYrf4ULflcciA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWwtAPP4;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2F2606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2F2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWwtAPP4
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1aefd1bf74aso562944c88.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812871; x=1797417671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=NWwtAPP4R9p1mkVrXU5/y0QomwcCPhCEq7k7cekeBSmmNfi7UuTvhc1AW+MepR7vF5
         BhXaDu/XEMoUg6YZqDigXv6mcwlXvCJeZ8/u3tpXnhSuQ+zO46w+WgJSYYcqwJXNVjml
         T1/6KX3D17R9cM40dfJgUrMNnZyZvmDdn1uKdVYw3yTtVenIga5IUxV/5g8hYxp1O3rK
         QMbYGIyQ4WY55A2WD9OyWaP4WsBTG+EYbAFuU9ZkWue9gYYj2A5+YSGQbAGF2i+3xHO/
         mIQCclB7zp6yljXR6WIgKISZN6NJFfX15ko4paeI4oAND/EC0GXM4hFXMvum1Ujm3sLA
         o0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812871; x=1797417671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z81jA77xPq1Ncv3zScLSgyUFv8GlhtvZ3vIi4d+LEMs=;
        b=Ws/SMR7R9p/UNN8G/WStbZ8kfUvofg+QDJ1qmQ9xSeqw37voe4ja9L2I8c5Vua+nJ0
         1tmJQwH9lrPzMXc75djBt7h+cXgbgl4njyuh2K846F0RhZH1FCaal5SGp278qpJbjqF7
         jewtmVNmrjxZr1UJsAbi9OB/Sf3KSq1qUDgktZJT66tZ+cEJDK+LrNtFYoLoD81xRu72
         xghHO2NlGH38hUxQ7FiqJydjEdwHp1yM9TsNlduJJDbhnz+YDnlGjDdvZ5FoVbVJMvkt
         kkYD+on1QjER6bXPqrOlStWMsLJ2dl1iHtIdJSasnKx/+XiaHJGAd8VVOIfLEgdAqA4C
         LPfw==
X-Forwarded-Encrypted: i=1; AL+hErEeZ8YreK74S5nBcSHwIcjIaSMRBWMZbPUubmP0sKtlFNcdxPDUvpCjjAyiN6FLW9XtU69EH9MwawBl@vger.kernel.org
X-Gm-Message-State: APuU4Z/W0mPZfTGjrYcjMKoCLDOuaDAkCj4l8JWj5zbpXp52K7IEmp1B
	WmzLqOld8BoiLoFJn0/vuCvZF441LBGoiEVV3q+IzUmLFahDNzC5RPE5
X-Gm-Gg: AZFdTZfG/1kg9i5HitBBXun4CtERxh0Sd84k3QHdk5Jp3G2Ag47tKaYs7rqTC1MoIb/
	A0Y15Cgk36Mhw+n0BKnNI7pfxh7OKQKCcit573S9vpSVUY6W1YuhbLGi+6Sn1HrAKDK5/6pJmaa
	JehkRZ3fF8EJmTHmPsZ8ZLkoiWWubgQFSel9IhRGtn+bSB3BhjMCdiRRgNNyjNoEuwuFnA15WiL
	osOpQnC5Uq7W2fvxODQmqk2tb1otwmbqWzLxNpgxduTWgyfCDdTk+Qar0QUfOPwGQphNlPofjWE
	4bNEXmSCEjDDnKHFGfSZAKDDiKwsU+SXcOSy87raIwufptcVM53E6qk/acm30ex/ZIjqJu1sDN9
	pSvg+cJ2KYRpCInbex7VQkZ3NbcYnPYSuTxLgsp9R/tw529ab44sWNiBGHz147QEZutCcTY9ALb
	TNzQ2mg+LBwg5AYMon7n6Da8s0OIEzOpkrVs7S8EV9JVXkiQNW9cJzuNDPJtOdZrrKPVQUNqI60
	dd6270An4eXfRJBiFUcQY4dlNbdgpy2z1ZTO6Giplx4RVrATvU/JUKlM6vRAO2XAuzRfCqMTtKF
	CO24cdfCyLst/m3l2wvlRWoOq0Tid0grhY97m5XOamezx3d/AqGJjS0bZrU3Wfl+IUJ6MXy7Zqt
	H67F9Rp5XYQCqy3PYWZdgo7uG7BQwdyw5dWQisBcUsxhM7QzBk8X+Bbw9H5u7moFVySt4
X-Received: by 2002:a05:701b:4246:10b0:1b4:4284:8258 with SMTP id a92af1059eb24-1b5f3840602mr4662696c88.15.1796812871434;
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:11 -0800 (PST)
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
Subject: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Wed,  9 Dec 2026 07:40:23 -0300
Message-ID: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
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

The Allwinner A733 USB 2.0 PHY uses the same configuration as the D1,
so add its compatible with the D1 fallback. The A733-specific
compatible lets the driver clear SIDDQ before releasing the PHY reset,
without changing the PHY configuration.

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
index 580c3296a18d..d9e4484c2a3b 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -23,6 +23,7 @@ properties:
           - enum:
               - allwinner,sun50i-a100-usb-phy
               - allwinner,sun55i-a523-usb-phy
+              - allwinner,sun60i-a733-usb-phy
           - const: allwinner,sun20i-d1-usb-phy
 
   reg:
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

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0

