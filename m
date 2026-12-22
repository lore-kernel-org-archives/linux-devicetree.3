Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942838;
	b=xPxu3mdvwyq30E2Z5kNKP6icvUUPk/gzaKwR7dN79THQ9Mpso63gib+ZYKZHj3SvtuBp
	 szuNjvBWNCIhvKJtGsv58FxRBn0ICB3BXVgHCJzbA/V8xTzWcmh+lCaApokZ1Kdi5MaGL
	 c3UO4SXj4FUi5Re6IPu+2zyFE0saXka5q5+yxEDuqY16tLGv+LbcQogJdI71Wq9msdZes
	 rgDh4rWMaoQln1Tv4Ljy/KqXzaPVVrxMCenT6wyg7GdGAWegZn7mUdSppPUDTp5dT/s0t
	 7V9BvE7UBQqXT0l8XVL/KedZk8QCwMnRbHUoMiGWYkah5/I2/S2wSWpBN881vKGG3Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=uoFnUunMnnf5SLeRbMJVz85gfUbut05ssOdKE6sTU+Hm6XbNxsWPY1/3tks4HR1ryW+D
	 S/3wDKOjJzgUX24AxUhWVlke0WIP1AqRtb6Zq0wMuqzDTu3JP2MRDH7nh//Mc64Fhfgqk
	 XkO4s9CjgvPCJuDhIySjt3Jy37CEjbU5k1BJZnAa+RB3qT4rOPdHIF8GRnLLFRe5vSlUW
	 FXKf6JGWnxdPWgv3Gp4CNFLnNcaM3XQnQ2rfe2Z7bJJOggZmCJu9Ga7No0Xor+t6btjs5
	 /v/aJDIcOaeZ2WzVVIuw7A0SVqZxxkR5OUMeYRxEamNMr+0jzztbrG5htTW0bNEugmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0eXowtR;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B739060A2639
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B739060A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0eXowtR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so6003895e9.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942836; x=1798547636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=W0eXowtRYuMkztzx8wt0HJOFV5V5n5vDvf1cMmMmGG1cqNAZmSvlBRlg7aGcm2zBjy
         zX5NWMbAq5CUZCobAPx0lQWzl9fjF+itUFdYH+EzoCp54+zH0cHiWstQU8qW0ArQ5Kd5
         SvtqGNypPCT6BToVF4U/UWM4tk5nh+np1EV7QO9atSUdkIxqRgGIYYZU8PPqJ6xiKSSI
         RAIQGUnEv69fjVsLAtuy/5UV/cIv5fqcpBaDDzDO1u5rBwVVCy6tUV2Oi7Y6ZnXT3YAZ
         D5EhHj2nXlcut9RvxqDLE84nwQv3iokbOIpV4rpsgJ8cQOPuaP6lJmxJCMUD6krG3X2B
         UIVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942836; x=1798547636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=idzyhgdNb8aGGYGWpCOyz8eT7whLA3t6A/3lBCCYj8+xYfl6jqecfqJg/Z1l6uB8Rc
         OSxK5AFbC6KD4mQrnx+tJi3Hsfxt97N0IhgCsKRz+tV44yTBzj/xaVPfuzXePuJBA8L7
         JndPgNbKzb+fSFeXjwmwHfCXDnc8fAJ1WVa4q7b/qYt6jQRHl1R1cwEW5qp7cj0RcTDP
         2qoG7Ig21p3/v6QFr8Pnm1y/rH1Dkj5lb1/PW/Rdtc0QnmaGOVgTbx4YT5PXnrXZQaky
         uETkCpoJIlVgR3a3hdVY+O+Sq5MBIR7NckR64DsCUePxYjcNDFuJ2rJFLK3qiSGm5BB7
         UysQ==
X-Forwarded-Encrypted: i=1; AL+hErGU9B93BSj/nIWV+ExcdIemb/Q/5EmACnCOWKGZmjSnP1KAIjyh7YFYNrdNel9bcZW28f5r2gNJBvvF@vger.kernel.org
X-Gm-Message-State: AB4q+uH7NqVcZkZbKIlcEIyUNLkDMy2qyvsABSbDO/pQAhGtOsvKyKE0
	NmeADy+iTNG9mrYGn32B7HKFRqDRxAaNKpQAQm6en8NvHYLnhVIA8rx1
X-Gm-Gg: AZFdTZdk7Gjpuw9ED7Yxa2jlTEBy06LwFDVLmzskCEZO1O+MHFPsidzM29kouCrBJkx
	GU6V7gsl9kYEnezvPBYlwsu66KtV56+ICEX9+/9k1TtYbXo/KG+itqTIfL/9SVQ/Lo4RcQ6F0Nh
	13/Z9h4srL8EVVcuBXRkf77/1cE6fPJa1sBiU7TElIeJhJEEsgVvk/5TPmdxp+O5ggyGk7Iw+Ct
	H5OljWirrx+0ir/GwR0i9YYjsPdWyAnMTNi9/xRWk0Z5QjuFpZEUILO2VmuFJT3BfJL7Yv/UvvH
	g7w6Uz0T+OiKWJIghChz+HUpYGTWdmucn60EcKEqrtxTpHiVA3op4JXsyxJop8GcfYLzrFYeQyM
	x4+lIXq4Rf8+BPOX/W3i/9zWjpaFbms4f/uJN61eU1ZC61bbVQljRxwZMpxvOXb6Ahc//ZlJyHK
	AObC3EldMBp7KPTDbvcD6vBta5iTqrK6RIByoKdLwcG/hZihMKwe1GbRYLMAzrnPltwZ52FKcRX
	JbwpUyOCBIJqlMEeJZ3vgyNmw60/gbzhV+cTOc17VEXmc/tJHrkvZVTonRcoHHXlswwmaE1eYqK
	IdsdAVCIMpbqxwv8sX0nrmoBUdNVZ5Tek8BH+ELdBjGsoBb3qH+02ijg+IHQln1WepPHpplwbLo
	7z2+3S3R6yxROV0LRtFgV
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr39524495e9.24.1797942836067;
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:55 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v12 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Tue, 22 Dec 2026 13:33:50 +0100
Message-Id: <20261222123354.89289-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

