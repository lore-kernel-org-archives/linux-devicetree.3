Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331422;
	b=rLiBKtT0n8nmzVTD+PG0pj5fDaYwjfosiVzqhEH0KpnkgsVFTRTlhpLNPaIrN3e/0EqK
	 /OAHQh/DPHcp4s3oqOoUTpY6DjzpGM4uiFk7PUoXB9Vlk67ABn7dT20RGILR9B80mTxuB
	 YRhLpj4SwYqL0Pg4mwFXhMx6nqsxNVNNVnjgDyeWc161OagRZgOkfT1wrW6ZdP6F2YVeC
	 3ko9Llr0gU7QfB3ZhlFsOEC0lMWRZyjyf/3iQjs4j5ytrp97Gb9fr5oMGJL4X5GRTgoqG
	 RYgnuoc8UqivnqoBuPqohUBbD+lsCX4KWQjbtyVBiFVcjwYo473YRdJ2XpjouqW9M0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
	b=apkusNIExQppBDjj7lhIe0SyXLJxTnMEBdZVmFMkKJvYeQkaP18qzDTtDKBz9AQql93b
	 KKyCmjh0h0GmxV31XMPh+PkAFQ+xbBtMYKWM8lkd9dGbIlC5YX9qfWbUXCy/hPHyokkBP
	 oPlJ1G8iyyIKVSPs9vBQTF/Yhgo+6EiPyy4B66S213PPByqDKIy6cXU/gFuD4LCoXlvHh
	 mHIs614GTOWDqQ4shqvarUaSsL0uYbl38gsZnveR09wFj5WuLIcDeR8MyDOut5boXkZCU
	 VaRvOYzDDXbWGIkIEAlBN6woPQSAK5ZHkw7tJ4vvtWqxuwwq9troxISoF7Uv2GODXww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4pZR9ct;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0E7606A334
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0E7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4pZR9ct
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa5103so352626f8f.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331418; x=1797936218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
        b=r4pZR9ctdWJNkMqhwpUHJUr5DcE0XSRKvJ35bD98m/2GYfLZyjVJzPXuiSYzIZVt5A
         TUcr7XK6OnVQDACTYmm4WhNqgz46eSqfQYrTxeq1eBAGrvup+rpGrZlU2IO2tj96Ubyi
         Dl1OqCP0jUzQjEOWILlj+gN/X5O/IorEgcmX9Yi9z+dcjpIUZ+lX74s7b6xDIr2NQ0JB
         6FXmLaiI50gV/utc2WsH5iidhsaJzYtD3rCHsk+A0Fr2ucPtb0f8hJiIKnbrrpmgD9c3
         8gW0Y438CiPgGxCw6x69y9BjJCkz4ykrRHoQmaXqF8qqnQdumFlrMIZMYDxjcJxiQEzo
         fdaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331418; x=1797936218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
        b=K234uddmS2q4ZcuInZqTlQyJB3l1jc5OUN0/bVqw+DqhvKFB6J3G5tI8QLgV2OaLys
         Fe6y/+Zi2F3JKj6GM4lHZLFZtddc/Y3zXSE3NROMxDmx4NZ4Aizi7DjD2FQqPFtocwHo
         y7YD42RHHcJwgrt2B01yBYTATCdHzEovi9PNq3zjTNmPEIJJiusDJbtrpkc0JmzCcO6c
         4qe4V+rixLpgcYGYZR2qpvo6LQIGiABkwMFztkQQABr1nmq0wXF6KxW2hjRaVEzvzr0/
         5HxHOB5EXe76vQIdXr2ID0e1Ci5cFtDZUGjFentfpACBpKuArSxRFZLOqmKER7KTsdTB
         QCYg==
X-Forwarded-Encrypted: i=1; AL+hErE2G9MfWSlapc3L5emz4F7Td9wnQZtUOO0bVk6JW5Kwdsnut3wir+3lsv0IGzN3RgvMSIdINpwfH6Fo@vger.kernel.org
X-Gm-Message-State: AB4q+uEFXgl4u7mVMHXZlJKShExAOagg4ePJYnRUcwlIPiBjlJUFIyop
	SMH+gkxMeW4vByu5X7jkMWngnf7Kpt8adbpmMfRndMrIUOpMrSKhgs2S
X-Gm-Gg: AZFdTZdXKPLsxp+l2iEXX3oztmQ6q/CWD68yCUFG1kq4icbG3koOifP9wpamP1Weqd5
	1S1iraYXOgo4sVR+ArYedI0IbLbRYoXTSPDTNOmdkBUasBZ+NeI2vtz9MPX03YcQ1TcqFNvZA77
	Uct1vZjTYNz45W+HQsI0Z2c5aFxOQfPux5cVsIndaECcqs3GkKQE5mSKEqgYXAuxas2Z6nnTXhm
	qIdi3j3otY+3sDWXKuaCKvRhGUWKIKn2RuMZlztusb7A2Hv3m6nJH/9rmL6pXX3D0xbJdwULz7d
	VE9ceSWQYSjNem+M0J2Zrq8g6pifa+XSmipQYLck/iV9RGsxhD+F3lz0Ew43m0utkVj7Vpgz5ax
	LBdQYhvw4cIsmHOcMq3Q7dUd/B7mHik3HpFRBKiXCOPkI0Ynhsz/S/FwWESw0SsS1mY0/14t4C/
	nedsZaLtUO0vT/Qb5q8+Uk+Hlhk12sWhY5jPkxvqhZZwVSbhkaz6xgRbbPU0zz1dB5nVTjTHbe4
	cAHwJRIotcDX+a2FrQkOJm/sN1GdVYzxly4bCX3xSDOEibO2tQrXFXXDjCYESwFzdyxnGY+lWjT
	Ck41aGtpcGtxZBct55BoDLnMgtUrUMNkqNMLS+rBcUtzxL/1fVPNBeVNSXzGUwbJTSXjS57ZKYI
	=
X-Received: by 2002:a05:6000:420e:b0:4e8:9fe2:c825 with SMTP id ffacd0b85a97d-4e89fe2d036mr6357286f8f.37.1797331417872;
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:37 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 06/15] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
Date: Tue, 15 Dec 2026 11:43:23 +0100
Message-Id: <20261215104332.1959585-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

 RK3568

The RK3568 carries a single core of the same NVDLA-derived NPU IP as the
RK3588.  Add its compatible.

On RK3568 the NPU NOC bus-idle and power gating are controlled through the
system PMU rather than a dedicated register block, so add a rockchip,pmu
phandle to that syscon.  The RK3568 NPU has no dedicated SRAM rail, so
sram-supply is required only on RK3588.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..fac807db6 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -50,6 +51,13 @@ properties:
 
   npu-supply: true
 
+  rockchip,pmu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the PMU syscon.  On RK3568 the NPU's NOC bus-idle and
+      power gating are controlled through the PMU; this points to that
+      syscon so those registers can be reached.
+
   power-domains:
     maxItems: 1
 
@@ -75,7 +83,24 @@ required:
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
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3568-rknn-core
+    then:
+      required:
+        - rockchip,pmu
 
 additionalProperties: false
 
-- 
2.39.5

