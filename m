Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647734;
	b=kRC9Xq385+q8Ji5VJxOUdPX84YyKE0eKDNKCcIsNiVzqW18VmL9ZdM95+Y5wfm+0ND+q
	 J9ktWcubv69fnZEOPxvBde1k+ZXCjXPKSpSOd31LHLtIrGB+Oq1G7IdyAxwAAJORIX58O
	 ZgSlEpYX53bgzbQb/2Ch2AzK5i/jvS0gSNodKKKEmY5/Q14MooFPUTKy7EfNVhjZHDF0B
	 mAhrsVRrXyb7fZVJM2HtFxg6N9rxpgtzjGodyT66AbYWBP+KS3Kbl0dCD33NRObtZwZ+t
	 EXcMndhk9mIeSAMIZUERcqiFuG4u0IFdMnSTT/3PpajFXei8rSt4khe+5a6EwOizxfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
	b=MhwAhUPfJCIWgRd6BxJFWYNbo3o7vgNnDVXWDm22JdutNNUzYHGF3+YMT2r0GXsmFn7M
	 GGsOv1UAW+UoNKYQZszd8Xe3Tmgw4QJHMepqqCaktFCJXmbnSSPJF02Ij7yYYg3viaCTg
	 5iFHK/8IPv6UaGU6TI1PFj89tvY8diVnzdZOs/hVX136Dw6PmYUnaIFHR9d5o/B85kSND
	 mgNxl7KKzoNy1ryeqfSuzOTXddmZNVBBNnH3CW4lEz4X54qvXGBEuH7EOjK6eWWfAB16T
	 5BziQR5xwa4USDqCPu8PweuXl8xZN2tTD+hOso+RGM1FnWQfWjQ1pCLYraAF9e7PXag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiiMsUJd;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE3F606A696
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE3F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiiMsUJd
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1711507a91.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647733; x=1797252533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=hiiMsUJdbcWC+Opg7rvdm0st5M2jkeu5UC/UT1PbUascLS9IMO4ivG1+Idg1hBZ/yZ
         0XNkgKjIZWRalBUmXqRqHxu4q2r919lt3NgUqXqC1H7NGLUtF5sOS3MZV6rayhYGLK/t
         mwyc7ol89Mm1FclI/UcAl80wEKs1u/J/KgJnyo78HEiIWPt2IHsBIMVAH3fL8vpX+kg0
         aGJ+0veAWuT5jWlKQoYoEhpJxRSwmmzABtwEVFZ0RMdzs22nI71+Fdc8gB03A4lzH8/V
         2OENZs78yy3eswNnjBTlYQmA5LueOS6bkWz2pYFflAHuEIe8VbI9Pg6ztIdAilFy01LG
         nxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647733; x=1797252533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=QCGDPYLwJjx44bublF0YJUFaeMjqTVTXyczpKboRVABX93qVgQidzyA9nYj6xyRImF
         5/r4C0UhZy328D2zPzt62ZU5TTAIsVrTq6Y6F7oAeRWKSqrtoX6gTy5DXKSSSfqoEM4j
         5ScadErlTTT/LEm6ARtWEMMsslKvPqTSVxA65TI+oDXDoLPCF+TnYZSNik3HNhOp3R88
         HcWDxYXYjWu+XCFbCE3yo5ZgxmF1GKtPR9fiTiM3niU5/2inBrRB6zN2X2yz2c+FV4Np
         XB62Xv+RfuD+2FXsP3mCTa4IlpxsNXu3JbouScPy2j2Jwh6hanrmpJjgmpvd4ogeR3ti
         H6Ag==
X-Gm-Message-State: AB4q+uHlSRY7TtETyHDwpNhTC5btRIjUsfaiYDQasIS5uC0sIaz5cTZA
	eXXED2IURpj9ys6nWQPcx6mHxbwk9Z/eoOo5IyA7H4jdAi4KSLCY3qjE
X-Gm-Gg: AZFdTZfTThVPTeJ3ZWtmjMJsd0mOE7isA3MHoCWayYuEDSQyF6GOkLCoZUPoLJos0Y9
	C8kr9oP2XJ5R4yi8Dcmrd4ro23bEyZspEVHwvbewN2lFbmQfChklV65i4FKYwEeA5qlEfeZ/BAf
	UX4odznZhgYFLINGn0gffVLHFEsXGEAS4UEztz7mtxUFJ/ZJ8lZRJQBqR8HV3EC32tItRjiz5U8
	GlFTIYjKBUfpeN6DwuihYGgDm3l5JIf43v4LLhqI5AJupYjppJikNL85uNmhEuAab7KwCBkxC5r
	pUeXJnoach0e39dn1fTn48zxJfGIwU+Tk9Y/7kM+hNcuzhv8ZOM0snu3XwTVtI5SpQTdDEBN4aE
	FaR8YXAatQ/Y/h39+bqeqd1IPwDHxHNj2Ei/pr8KA8murZyVbLaasRu7P/l4l8MX5Q9ECU8TKjV
	27aLKhgvPcTpuZssEQQ6agL+Q6r3WdRzrck9sxlqQtfzffRES187pgDjtmfX+LpeaGElvA2QDW2
	D6UibFnpPY6hTmdBylMJ5l9kKGQgxVPqGm6/B5RqJeItStf0H7KFiH3ZhcNBB7fENL+6P8EEr1N
	r3OE6A9SrDbP1FPQhSWoX+vP6CepxSwZPl7kLDU=
X-Received: by 2002:a17:90b:1d09:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3b5e06c5da5mr10175228a91.67.1796647733033;
        Mon, 07 Dec 2026 04:48:53 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:52 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Mon,  7 Dec 2026 20:48:37 +0800
Message-ID: <20261207124838.434594-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207124838.434594-1-jerrysteve1101@gmail.com>
References: <20261207124838.434594-1-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
