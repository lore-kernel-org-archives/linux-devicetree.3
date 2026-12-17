Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466660;
	b=IN3RcHjfye5hm0qcoig7oPhr0qCYS/cdxa4n0auCjw8vvgEjDE0m6YxRy1r/cW0BuyMZ
	 fx4j7t3orTZg+62ipiutuLhFornLSK1w8+rVeQUC9l7ejUbc6wJ8JmcxV380nRDvihQGY
	 SMtKi9Qo3dZQi8X2pcPNL6YJaS3LUaF5udk3qoT9bxVG/vJy5qGqRKzd85C4+1dmrzSNI
	 MTM8Yhov28N3mN1d03dEZinOSPyoUd2twjbQSclmJo14irmbVUcIT5oYBHWI+AqlhHdRW
	 rgdxi2JGtH6hcQU01QuECGN8WM0q/hJ3W9hp1WuX14N5T6+YMibuKOq9FB5HYK7TKAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=Jan23ywj8mOGgKS8EWQU6rQ6IvGVuMHfu/BVhw57/JCcNzWbTH4KSsLck1IZkZpxCrWc
	 Fu0O+APsB1nFI/wcyxzWUmhAVRIXkHLN9UdlaleBWXOb1id+wMkCF5HfKsJwV2VbEz/V9
	 x7Pe1z3b+9HSCL42qWsZBa23opJukZhTLEXdmXQj1RWaL2tbjcoMhfG8w7dJyQWAaGIGA
	 o3AAN07Zf3tCuw9VMGTiZPPp5tUnleoHEneDG4X+Bdc4WGpyt0YFSRPCzMKdUMbwNkeZe
	 Athqh/gnCtAUwivOB82I2oOLswSVYASTTP1Vio4f4nECanNDJUHNnJ4zm3SsgCiPBiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMMie7E2;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EAC606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EAC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMMie7E2
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491846221ffso75085f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466658; x=1798071458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=RMMie7E2je4NOSSxtDOaaygKG4T0QTXU/7AjeR5dee5bSAVb3+bZrf0g7n+Gt4h2JC
         dFI9nSTRfuRwxxUjyKKiq/kWs8IcZ76ItRLrtJhseIe8qRnZPP7tueSFcoO8TlHsgkqg
         fHCDP3Hn550Sp3DRE5N6uB3Hs4ZCRijlCZ2EjPp5jnzxjMGPONzWJeGhaMqYynoR3DkM
         BM+P2nmBklckJH3J4ecxN0TyvVMx7DGbBXJt569hvi1O29h1+K2Dq5jqHy6dT9tBsQ7i
         Dqd2qSGVUdCDodXHTAwSjBEMbhKgCDMkSK+jc7pquiOiBxItJFilNMDhGx0jBKwxMXx+
         nfvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466658; x=1798071458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=I/a5YPvz5R14CZKPqzM7g27feuMoyip/whWvJzVXWmTqkDPmJA4liflmyHUxftRb7a
         Z6Z4luD+wSgPKlq47jVkfh/Y1EuIyaNAJWsLfeycScMWBQarYQvcLVClvrnUwE4+b1+2
         ILrzkqSZU8Degv7Gxv6RURi9YaZQfSJb8A7E3foY6mZr/gqiji8kBrkWszuxp24vVUG0
         sVLnoX4he/Nce5qfp9Cc/z0ZhwyXO/Qal863Vq4+SrmfPSF+Exj+NhFn7mXUW4BZndsf
         Odbp1BN+8XLSuKMjXgujPDJamlFBa+wUkFcEbZgtTLZyMsSHJ9GZ+zH0jy3RSpCfuwtO
         kVOg==
X-Forwarded-Encrypted: i=1; AL+hErFBjCerPkL0Kd64Y1Up1JcNlhj6r3MOZrXajYciFWhpR5PjnPv3eF/WF5OiXSRgTcPLDW5GpdlsivGo@vger.kernel.org
X-Gm-Message-State: AB4q+uE4WWkEsFhJJVSttTQeatj0eJ70pYsKRxvZ9lgq8XNclcXIenEF
	FtxgomTofP0/OmpI2RlSA0d+pBGcEXrMvjG3JgLUCH8rmEok+TUEjx8u
X-Gm-Gg: AZFdTZe/5lpZBbaeLHuwneNIlJxgGtIHEG80R23SmznbB7HgP0GQb2zoeqJ3Njcjqyn
	ONPHPJCH9l1b0Jq9z6DCCAACyurQE6zRjLc9rwXvMqT2XJFZyL5l4beQ5WiEpGOQZ0Uu00yQdKj
	uBAI6DOWOil0nVnyjzCEm1irU2E/IyAx5obgXJuaCkWfnqtrXHk0NPUKMx+qnhYBrrjzXDZO/Iw
	Iy4t58bnFs7eE1K6Ip2pvuwHaAQYIZ1auJIFYhlhCV0c160dB/e09aNNM7dbCopbIqpscQQi9Nq
	8oILULQWAdnbq/QQqzRBplrWOa9+x8JdwVyei74U7HOuhNwZHGJi794TSMi2dYZrVMh9rHbFEmr
	bHDQzaYQNkLv4GXOKtABBaQcG6Q6g46jRGNWzUI/RhwOEfpxKovuWUGEwh3vY0cvwzQEt9NIWmp
	HnjVBm3EYtx8VHG2z6xTU2K01chkaQ65fdgyx/Q3H38Rl/MHWUlVswg4m4zpqpGJhJzzVsPb8NI
	XlYwdi8KSh53koYAyXdo7uhZLp89XcF1Pxlnl1vUIObO0075LnuYPMrn8StG0NPH8dxJvKMq6CW
	XdX1t4vWRVSLjI01Xc6njlLi6MawG1I99axZjnZz7q555dGxN0YhLi/w3KgvWPWYfs5lO5I/SwJ
	UGgWpuIeXZq6Iyy2Hck93Lurd
X-Received: by 2002:a05:6000:607:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4ec1b30f013mr274876f8f.2.1797466657981;
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v8 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Thu, 17 Dec 2026 01:17:23 +0100
Message-Id: <20261217001735.3242899-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

