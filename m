Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808392;
	b=yFRAGPJGPWNcgAtb08rhQpjAmOk8McI5VQo08hjGI4RAhJsJQiVPva3rdOS+aVIOcVS5
	 RwQgX7/RKscRfGq6HCn1mqOVYIQogvCXwfou9pbIQ8T0xBQN4iRKdx5lVIhEJ9nZZvwkB
	 z3l8KniUW+2Z0tudLJBtSXxFAyolREerTxCRR7YDbDiMj54lGlTjuNs6lHq7Zxm4hAYyu
	 CmgCfSyq3q0bUWO13iiTl87jVhs3zZ4Tp2mkgFQ3SClJ+6gnBNxRGAaBjBTWxgeOCrmxk
	 dWIUBQ++aNwwokHrGwEGnDozKXF17Q/KxLNLz5Xk9S+MzYiG7pwgPiSu7G1B5f42NrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=JrNxMcfXhK0G4XPbYuSQ/m80pt+AQN1uOG6NNFBQY5LZXwiG2QWAYC5LWApMKIrtfbLM
	 kXi8lPRC8Itbv1c7lw8+k3snKIZR8gjMd7VBag3hYGWVo+IYMgE1MPG/PF/6SVyPcj1Ec
	 7nN9OkEZaFLNoRBUDVFH+EmYQ4vR3ahD7FzCPdpPZ2FN/c0s9ns3FzKWqzTTcd5Jkw1E0
	 j5vD4Fn3hCEcKCb36HcrYAhRs1E2he9o/LKOO03gKAW1cwaJqIiJgKlGHlNy7f6b9ZqgK
	 TLYRt2CY3VY5U+qr9azBER1npkYNgY7bV2+4149EMnKhNbqVh3ekb431GtPTSnRbmgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG3rEK+Q;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DB4606A335
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DB4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG3rEK+Q
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1333142f8f.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808391; x=1798413191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=qG3rEK+QKX6YewfFdR3hB1Pcd+V7Vkjs1zqL4v3PFZWsl7FuPIW+/zceY7hP0BP/Pb
         BoqgGgr+kNQukaulu+gOx4UyxpbS3g9s0ah2p4zWNlsVDNrQIjSCY74ulBa/mn7jzMlk
         0TFRNvbxAkfMhpBgnrUq0SnlCL1CCXIVxpZ2kbHlAazbQMpQqNXWFFiMHPivxmTaTXml
         lnsJaDgTOx8P0KaqIDiP8tq2duuDQPHnMuoTiyS2ko8UqGyXlgdeJz9IaIHJVcfsYO/w
         tgfKo0tncUVxBGsXKXIFbAr6Oejqtp31N0HPuH/ymfdoybWITnFk/QD0nh7E8XwIqghx
         xFuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808391; x=1798413191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=2qdAwb1k6I4r3iDWa90okR4aIK3pI9iYYNSpEDONnA4MWqftipfILUmQ2at+7nI1Jp
         93USxaYrfKi2sbCRKlUebI4cxkWVb3/L8bnj2J5WJ+WvXPWbfABMejQ+oemq1K/7lvkz
         bCntIL6SLWpoi9hkFvUQiE1xkrFI1u5SQzVW29th/0ljIQZfPZm2JHDmUV+48NIq79GV
         aZVMcvzhKhP+LLrvW52wvH+lWlW8nxwSCyA1ni8T573OqmnEflbcdLOLDkYJiaFg0sPh
         EBHd1PJNUvyUOVxpwlkEBdZ2I0AH79A5i5dYbE+RYtqd7Fmv5+VHxsjEBJYoo2rK3MB5
         4crw==
X-Forwarded-Encrypted: i=1; AL+hErFzNhPwPJY5AWYhIoTHvhOdCMrMk+IGQK8bGjIV6TyzFXtGXTGc/uIdWJyKez5gh3n94ylOu4w5xXM0@vger.kernel.org
X-Gm-Message-State: AB4q+uHYgDaa4aK3KMAlvxjuOlXdhQg3VlXL/WK8B9ErIOWyoTOVzx60
	Nj+LrpJwLNIYY2cUsfcpyI9f64Ez14ruOP+zVrgEqdKH6vFWtL3+TGQS
X-Gm-Gg: AZFdTZdG1CFwQ1BFNYngz8HmlU1YZ48aapUG2qoOtzcFcaVYmKcnZzA2sy4lPsimobd
	yrbB3A730lAehsv9R4rhK2OXQadCSKXFoEkME6kZbn7onUnYTW0KwW3aK5mKoiCJ7+hAB9BUOG8
	c3VFS8db2KMeKKujbIznMU/tLN1A4KqLVK5K9WtQ4jZ9eMReRORP3k2TZbNE21xd9i+G/oE2eiq
	hGLKPW6rkV+v3TG+Kqc8TOkl1VrAEmRZxkhafbaZANUwlyDczG4sbQ3EbD7KvOIDPCYzNKBQBvy
	EWqj4mmElkEHzYdJF1BaL2SVID9Hkx7mqRP15v72Xo0PSXs+oCyfsoGX39pR2/6UCk8miVHofWE
	4q103mCMXQfe21o+iZJwaptmOhQ7Ob7NzTGHIqQl2INCIchEosfy9D6wkDlh4pMVxJuSC76Ennc
	qG1XEFvtKJNRgsNmtyom//lbpWpGyvE3zFQ0zGCbt+03Ha9VRk5X1klgp1aQvm1OwivQvwAWriM
	3yyWxYX7pDi+xzoNzxH1cSZrA/HsBzgGXe7oFhrLt9+WtJe+vdxw7l61rvp2fARngmYlLuKqw8q
	GGxdA6t7c9GUJOzTHdT+ttelX9O0MpmD0u0WfA6P0HAEIA2aB8CThX7YGDZ3Sn85L7TwBnIdFjx
	v3dWKmulpuMN7Fyh7JVpqSHiWDCI3B92k0VMwfdJSU7YMcA==
X-Received: by 2002:a05:6000:4519:10b0:4ef:83b3:fc0f with SMTP id ffacd0b85a97d-4ef83b401e6mr4271165f8f.47.1797808390545;
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:10 -0800 (PST)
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
Subject: [PATCH v9 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 00:12:56 +0100
Message-Id: <20261220231308.40951-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

