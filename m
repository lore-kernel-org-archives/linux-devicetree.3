Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315102;
	b=cxLMbSkmYhRWzOU0ws+uWrJPBUle0t7zWGPIjBiMYv7Kj6dMpbvDyDTZ8CBySNTv33q5
	 1mmQLf2PZpK+rLyTnQNdsrKxLIfjcNpr/J1VdUMeON59+R3Drboc/EZsd8P0O79yQAiHQ
	 M+NzjhrT2oXEtsJwfHzmYSwiyQvAyPOGrZPDVn0Yn424mchE6nZQ8xQlzB50zgD9keMRs
	 +tJmlpDK9b2rkY+U44rimGdB+56gtIJ7Eas+ggYAsvyhSd7WZuQgvGXMB6zfxiYNbvxd5
	 RKfA5ZVfxcbuMFjK5Y4E9VE3Lim9OIZfg9w5CfKxPMYs5aIKbrNgQP6TDhKMWkdFTUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
	b=12QwFos5qHUFbS3xFgPAVQp8yyCzE3ZeWY6Ocvn4L8sl5Gcy+EShJPM9Z/IM2tvu50tM
	 6vJh+EfksZgsSpv2er1paZA7yG8ddXf2BA/+yWtQxLJsnItOjfrF7LM6eWKGNHV+FMeyf
	 VIktF8EUMxdEvDAB2RwP+9a6/+9cQuc41Qa97E+l6LeklvYo6aDCCZe3R5cdCC8ltarJV
	 RbB0H4pl7nXlsmCpA4D0b00N6CgJJPnfN23ZeIZQS8VvqSqWOhlgNj4Ijgq0wkAEGSUCm
	 xvYq/+TVcibTifbLXfzFu0rtvLAKV2Uy2MMsauUF+4ydlb7VHDpW9uLarZ4AOl7RfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZsghw4o;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C88606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZsghw4o
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5eadef147ffso11122740e0c.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315101; x=1796919901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
        b=pZsghw4o4oQ+/kkYobODXtoMzwLwUlTR7Gg00I4Rx5eMhfYr8EHzELqukwRGd0MAA/
         dA7AmAvqAQYeVCgKe7bdjMpfRrwVeBiFKxbplFlFEJ2x5oTFi5NQWnPPt5X6dC5AiBVz
         1b+gKnpaj5qkccQNn/y+2qcsC/qhLp4QZUjU8aLXy0rQTFlWr57rPGT3r9IjxamUzQeK
         CoGOp0TejRqO/0oqUHrh9sxAQCS37bq3yDAaHQ83k33h5muWLU4RHGCjW96ycZcGbD7j
         ef22gqz89K0bTHeTBdwcgaMkaWOrgM5EdXBRG1W9MYqtpa9D/KZ5SPXDPAUyYZDXAppG
         8IQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315101; x=1796919901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
        b=yaE9XHtCY6MtiBRHtBaXA2Gi1iVUUIgiO+G4OWMynGVh4ij+sgmPh9WR/U9f8BqxOu
         yFZCpmhkkMHxQ0dKFiugdE8st51x7CnGOwHRJ7GKBF2r6i8atMnHNeztX6kyBouj8zrS
         dj1X0uT2WZs/NnFeYKQAyenYZLBfpSJu8HZm7Mq+r7NFfZQZ+0Y8n/umbgbK6jBWb01C
         PBUmCb4UiUIhzO1N1AyEU3fRrGjppq1naiaugs+lEK8nEAHqEcqjafCZz+F9Tarrvur2
         H3H8PDoq0K69SFKgWBzarOKy0PDvqm5oGcV/83yy66kX1gPcUXOPU7YAtDgOXDD7KANg
         yBMg==
X-Forwarded-Encrypted: i=1; AL+hErHe+cbTEH9231KFX8PSxA5J91uScmgCcUmQDkkUJZu5FRIANaNIKENL+WX1dp/1nnLZ9W4vkbDBIX6s@vger.kernel.org
X-Gm-Message-State: APuU4Z9LvI47nUxKro12BJncIwFNx6O9RDLSMbUVirIpF1CflZ1WmnXD
	ewN0xS2oR+j8dO/on9Zf7DwlKGwZEIMnBTinRd4CW1mNIkZWwdwg15bf
X-Gm-Gg: AZFdTZd/mFazfbpCiAucMFx+/j/O3GHp/7k0mMbaZc13UNXe1o/khjtqHuat1AD8Tnt
	4tjqGKQjRT3BhQnVDEmHfao5xiXmkUtpbjP8IXaso6tb1Aeuv3L+8kpLfnUXCwBkr1O0DelGS5I
	BPCuUyo9POrpn0eIt8lqtxdNebbLD8GDxSjUm5mAVxXCdiLJDkVUdd3SXrkJVAeSuOkdKwxzkM+
	3DrQRAUzg4Dc63Sq+nNnWn8FNmxwf8o/cd0vYx38qNNFN4TPLT+owCcK59c5JFMNl+yqftFPXf4
	rdw+xboNYWhSatzRFtRGfmmLcROf+hhYF+BvKGn+4fMnPCZphe3XdYonsYtXZ2X0hfLIHx3kUlT
	3tRYVT7GJhFXKQf/6bg9V6IXmHYtHihpZ09QoLoiU+gJqvdsk3G9cN81D6UQFS0G1Xjz97lkfdi
	VjWdV2w3KjPUZ9UxuiOlcdT0aKHrStD6fywZRdjuozqoSnyk9ahKM+i20dlxxGbm0ut90ELjW35
	m6pn/wrIcXlgGqPREtF4K2bDO84a5FEO43O0TlfG1W8YCDsSPXkdfjCdChfKnRbl3Rgm5agcFVC
	YbVZLFe5Nq4HK+KlI3dv2vyN/72cQ5LUdti+YcxGlsKhY2H2ruaTLB3SQShtBQXgKL9yw3D9/EJ
	f5Ql2
X-Received: by 2002:a05:6122:d9e:b0:5f0:1733:a93e with SMTP id 71dfb90a1353d-5f01733b1d3mr1046910e0c.23.1796315101372;
        Thu, 03 Dec 2026 08:25:01 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10287193e0c.10.2026.12.03.08.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:01 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v7 1/5] dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
Date: Thu,  3 Dec 2026 11:24:58 -0500
Message-ID: <20261203-a733-cubie-a7s-dt-v7-1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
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

The Radxa Cubie A7A, A7S and A7Z are single board computers based on
the Allwinner A733 SoC.

Add their board compatibles to the Allwinner platform binding.

Link: https://lore.kernel.org/r/20261111134919.90264-2-vinicius.eduardo.pedrosa@gmail.com
Co-developed-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
---
Changes in v7:
- Use one items list with an enum for the three boards, as requested.
- Rewrite the commit message without the vendor link and add Andre's
  Reviewed-by, which was conditional on that.

 Documentation/devicetree/bindings/arm/sunxi.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 7da84e2de748..cd97a0886dee 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -857,6 +857,14 @@ properties:
           - const: radxa,cubie-a5e
           - const: allwinner,sun55i-a527
 
+      - description: Radxa Cubie A7A, A7S and A7Z
+        items:
+          - enum:
+              - radxa,cubie-a7a
+              - radxa,cubie-a7s
+              - radxa,cubie-a7z
+          - const: allwinner,sun60i-a733
+
       - description: Remix Mini PC
         items:
           - const: jide,remix-mini-pc
-- 
2.53.0

