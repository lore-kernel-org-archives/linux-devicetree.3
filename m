Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627398;
	b=A3C4pwmN6xs9oQUHW15mticzMOIXeg9YIOTCKKQ+gxvwovgHykdYjZ1yC2ltR5zNYS08
	 xJKGSWI4327d/M2Hn5a1eIVOdlqQHt3xmgD02AuyYVDaaCtYlHu/9p9I1Y0B9FVnbpErM
	 SzDwpsQZrXWhf2ga72hEAX6JvMpLsfCxyEnCTv5NRWV5f7gc1saHtHeLtq6OkO+I++6yP
	 uWAHCVbSgkOsVYIaOgc7wmh7yvB75jd84653W1pA/zymS+4Sl2xjuCymU66if1IgdwF/x
	 CcpbqJgG1N/o4vn38vSgecVs7qF846MyYV/Sj8ZDpuhdAi4R4oMo0UXnq2zM26MdHwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FfTNBOZ+kZGkQcPOzFt26Rr5ZTMXYteTTRqTbRo1nB4=;
	b=XZLlbJVrfUduCgWFzbKnSCws0DmdlkjLRU1Et8pbiVdC8yJc0iy/wohwbg50LWI+Ql8i
	 dxRSC+DxEVYOLiAp70fnmBj1xIVJOtT7ru4b6ri0+D3CfCffW+aqWCOHoQg5XoHs36MxI
	 2fuVzB6yCxITgE1Dq6NJSD0Y6S9N5KvFXRKb/ECSVDOQtk7v+0d4AgAjJmhmCu1uL17QB
	 Uear+aMlcUMjNOGLO8/n/Yqv1ttKQDy+yCUFCJFr0eAL4i4I1377Y1XaNGrq3iiiM8hiq
	 DFOeAKXW2vHWGhtd2F8f/w8DwSONxc9jqc3uwsJBnu2GwcLXsWHgY4BvWRf1wZRXCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fVDat3jd;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE43606A689
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE43606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fVDat3jd
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559930c761so900145266b.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627396; x=1799232196; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FfTNBOZ+kZGkQcPOzFt26Rr5ZTMXYteTTRqTbRo1nB4=;
        b=fVDat3jd/sxfAUomFcPrI+OllOKj7cPYHQzRX6InZ2K4UfFqkmOGoJCiFsi5K8t299
         RUNJ9xzZjYduBMicDD3hgNjE5lkw75y6A6yqLBrPKNPT+mqE2EzlViklS3JMCKSogLXp
         bKgEcal5tQ8E4kHH29T4AJrp9gsSBOXMyiZa/W+93A6NRbM9mrQeKPgugN9pPuTfQOy1
         /omFxpKgu/yFdkmqJ+hFNaQjBJiLlmGQgtcO6Nj0LCNbndVl2pVQdVUxs585yUTwBpaR
         LBLx3F0Y4IhPiVlX+J18BgcUiyc4WIm06hO3qZNx5qt0oJwRSwhLTOaBi0HJxAwzXwRI
         D46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627396; x=1799232196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FfTNBOZ+kZGkQcPOzFt26Rr5ZTMXYteTTRqTbRo1nB4=;
        b=sSd2Lo2z6ZpCiCir4T7bEzzfO4sOvPlaS13ckseY4PQeUMeIAzO6DZeo/BSUoAfiMT
         EraYhkVqk26JKbhp86GWUlYs/4LXqmBEJXW1K0YOR3SYVQgEypAtljk6Jdo7ZRIb2FCg
         heo29Y2i29GMZyLex/HbsJGqD7Swn95hV5S6TpEgwhuyfABaEo7O5vnwPcB/1B4haG+W
         xuPukV2RD2yEk554Cau1ox+LvcFV1g8HhNwEkOjN6KLpPlGVz8yhHvbfzMyXWEDXYx/b
         mK+m9lcsQAzLx0OxA8qJEpfKZOEC2wSym0t4dh4btOi7V/1EoZwOBre2X5lQdHtVw4Vv
         rdSw==
X-Forwarded-Encrypted: i=1; AL+hErGCIEXDpta/PyZHU0VumU8QqKBZNpIsyKhVZLKzBN3iaVwcoVFqmctQQgvI06LivFypMX9u4s1oQ9sa@vger.kernel.org
X-Gm-Message-State: AB4q+uHIINRFwHbNLBJ9Sktc7cR02fuy5/RrpgbUam3Go5HCoGjHCSP4
	K9E88h0jNl/82PoVOycQwwrDS4OM9OhZn6NH8lAs6uKHCINwPdCvm5uYel7n8SVbzSw=
X-Gm-Gg: AZFdTZe+/t5b1V5lw4fyEG3aGWJS6SNbL9gLLREeRnqOFU4Xrd4ph3PI+1BgyDCXYdF
	RI73sa16Gezhmxlxdif20ncVLCdUcIa73jFcMptsYRpHGGlAhZ8gnJ6gVchhiT0lTEa6aEVjcQW
	AdXuuJm5YwmFHfI5jOaHRyoG2yjL9Q+NSOn9J9DGYTeNvL/Jk2arVe3QoBFiGPnDEZRKPQwOdUn
	Hp7m5Vv1A3oe2vXZjrItwfAALfh6NXmX4dZ87P4lFGUecFE7/MU9KEELLIPtGVcE5OQ2OwIO1VY
	h4iSJZSVDSM8CxJODNLt+Wb54P9qcsy0JBLaGzxEffH1sGdfwwGioOx6Ma6oQrGys+LZs8Cz+nX
	3rZk3hZj5VgytCNMFmoSQr7QtupmoRJau3HAaCyHeSVs/Se4ikaGyCHFPRZiG+FLwakBSCLzPh4
	UfB6dG1YJXfcmXkrHm6HiqyvxsSY9JFIJcj0FNh9z4Jf8OtFH7UVDtwTIvzjZCjyXqJ/FmyR7jm
	bvBo4WATN+Ny+qV80FJxsKFdVhU6GH7m/n6lYUM3DPi8loHXcUYbsSUVXuDiOLKnSakT3/MCYvf
	k04I4z/YzUZqtuyACYlCR+30W245NV7TayUxnYeY/WKUmbWEC3oiYIL92tfdUGmSviOvMyIobiI
	h2G69pShzcx/QmwaKDhyCISLiiZ+5YOc8m72K6c0hQvcIzxxZ5iRYmCpFEsMi
X-Received: by 2002:a17:906:4788:b0:c52:7251:15ed with SMTP id a640c23a62f3a-c59ea8278d2mr1650026166b.32.1798627395507;
        Wed, 30 Dec 2026 02:43:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:06 +0000
Subject: [PATCH v2 01/15] scsi: ufs: dt-bindings: allow multiple interrupts
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-1-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.15.2

ufs-common.yaml caps interrupts at maxItems: 1, which rejects UFS 4.0
controllers that wire dedicated per-queue MCQ completion interrupt lines
in addition to the main UFSHCI interrupt.

Relax interrupts in ufs-common.yaml to minItems: 1 and maxItems: 33
(one main UFSHCI interrupt plus up to 32 MCQ interrupt aggregation group
lines, matching the 5-bit CQxCFG.IAG field). Add explicit interrupts:
maxItems: 1 constraints to the existing UFS bindings that relied on
ufs-common.yaml so their validation remains unchanged.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Cc: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Cc: Ajay Neeli <ajay.neeli@amd.com>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Orson Zhai <orsonzhai@gmail.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Jan Kotas <jank@cadence.com>
Cc: Li Wei <liwei213@huawei.com>
Cc: Peter Wang <peter.wang@mediatek.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Zhe Wang <zhe.wang1@unisoc.com>
Cc: Avri Altman <avri.altman@sandisk.com>
Cc: linux-rockchip@lists.infradead.org
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
---
 Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml       | 3 +++
 Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml            | 3 +++
 Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml         | 3 +++
 Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml          | 3 +++
 Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml       | 3 +++
 Documentation/devicetree/bindings/ufs/renesas,ufs.yaml           | 3 +++
 Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml | 3 +++
 Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml    | 3 +++
 Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml      | 3 +++
 Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml      | 3 +++
 Documentation/devicetree/bindings/ufs/ufs-common.yaml            | 6 +++++-
 11 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
index 655cd7fa287a..194cc47d7e7b 100644
--- a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
@@ -31,6 +31,9 @@ properties:
       - const: core
       - const: ref
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml b/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
index 835e17269d2d..df46b109c87a 100644
--- a/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
@@ -43,6 +43,9 @@ properties:
       - const: phy_clk
       - const: ref_clk
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml b/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
index 4432bfa0cbc7..77d710354bb9 100644
--- a/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
@@ -48,6 +48,9 @@ properties:
       - description: UFS register address space
       - description: UFS SYS CTRL register address space
 
+  interrupts:
+    maxItems: 1
+
   resets:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml b/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
index 15c347f5e660..5c7d89bbdb05 100644
--- a/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
@@ -31,6 +31,9 @@ properties:
   reg:
     maxItems: 1
 
+  interrupts:
+    maxItems: 1
+
   vcc-supply: true
 
   mediatek,ufs-disable-mcq:
diff --git a/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml b/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
index 962dffcd28b4..18bc6867b9f7 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
@@ -29,6 +29,9 @@ properties:
       - const: ufs-ddr
       - const: cpu-ufs
 
+  interrupts:
+    maxItems: 1
+
   iommus:
     minItems: 1
     maxItems: 2
diff --git a/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml b/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
index ac11ac7d1d12..e46e5d08ec1a 100644
--- a/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
@@ -27,6 +27,9 @@ properties:
       - const: fck
       - const: ref_clk
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml b/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
index e738153a309c..469781b5e29b 100644
--- a/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
@@ -37,6 +37,9 @@ properties:
       - const: pclk_mphy
       - const: ref_out
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
index 710ce493f3b6..38af8b34c676 100644
--- a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
@@ -56,6 +56,9 @@ properties:
       - const: pclk
       - const: sysreg
 
+  interrupts:
+    maxItems: 1
+
   phys:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml b/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
index 671a70d95138..56191543a26f 100644
--- a/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
+++ b/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
@@ -34,6 +34,9 @@ properties:
   reg:
     maxItems: 1
 
+  interrupts:
+    maxItems: 1
+
 required:
   - compatible
   - reg
diff --git a/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml b/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
index 36a8ae77949f..7c8fe763c65f 100644
--- a/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
@@ -28,6 +28,9 @@ properties:
       - const: cfg_eb
       - const: core
 
+  interrupts:
+    maxItems: 1
+
   resets:
     maxItems: 2
 
diff --git a/Documentation/devicetree/bindings/ufs/ufs-common.yaml b/Documentation/devicetree/bindings/ufs/ufs-common.yaml
index cc32e1189d50..c8713640e86e 100644
--- a/Documentation/devicetree/bindings/ufs/ufs-common.yaml
+++ b/Documentation/devicetree/bindings/ufs/ufs-common.yaml
@@ -41,7 +41,11 @@ properties:
     type: object
 
   interrupts:
-    maxItems: 1
+    description:
+      Main UFSHCI interrupt line, optionally followed by per-queue MCQ
+      completion interrupts.
+    minItems: 1
+    maxItems: 33
 
   lanes-per-direction:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.98.0.rc2.307.g244b56dba8-goog

