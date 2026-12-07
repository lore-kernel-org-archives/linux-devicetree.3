Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647730;
	b=w5rtcd62cY7qXR67Xzswd5mJsmJUWLFqRZTOjh22B5yq9/RX0vZg3MsK3lybrxeaNnye
	 5+zIZDGq57nRJZ5y29OwrlRuQadgbVaAKptOiMLkEsNTEVKiy1u18Pz3kwTIwlzTGRTe0
	 8dakEg7o68REAGqxWhil9x+0rfJrwG/GF8IXtbEqLA++0RtNPFihcTj0/h/AW/Cn8qTCV
	 MD3pmAy8ny9465my1K/tMq8zHAIKF7fy3J2XHEZwwWfK+o2AjeBLi/UyXd+beIESOM6YZ
	 j5v6KfxFe5gHdw+UzTnsfYAptIOZOI8PzGjz7QYzjgrRT0vrRjTGaqMzn+152v/Qe7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
	b=SekChZF5IeoPn5+QCOD3DaPzdbTkFHn1D9zKySANatiLl1Ec/7+PnEcBN5RqAtI+5g4f
	 //cH6ln8aUe6xa9GK+qWMZItuoT+rmwfAiDnraeRSnQLuIDHfn/HbG0/o0y8ryuGpYW2W
	 7KcxPnjN6QppskBXATvUUhx7wFos+LwDUtlE6FbO0+/tdN3rc3nLnyppPlXj6dLweDmJd
	 Szz+97hMtB/xXZyg7hbLsT2NzFW9br//xM4E/QCTkhTCQH4/ewPbQmKG1Yh7A7oBaqwBo
	 Hh87z0IA2ZdIchqt3jcIODgsUYLYRJdiV/kKYf8wReZsBns+u0n+GPJMhutODugNmpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRjj+9ca;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A49606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A49606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRjj+9ca
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2090831b3a.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647729; x=1797252529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
        b=aRjj+9cabK9CLNiJdtg1YXF3E3jHdwYvMeyZ/9+B39HbWn0yafsnsP/UBG3AF0m6iF
         N9/6Q969vpueejWdbsW5JdyBN9GksXk8rwBTjJ6VkQiLVNo7vyWQiuPn1tWH2/CeXtqG
         IJu9vpbSJX3glFBp6iB2FA60m41fQqmnOqegZbwHdcF2OJAiT7OuSBf8AEIFNTeKASyN
         nCSfU2c5vOX6cNdyava6o7m4yHoYBd4iNkaRZwK3/ya19K8Wi+kfgPtmYI07p+XTJSNw
         YGfuVjvj0UwTBSERaOiXEufp4KFOhcswMibPiw8piU0FS8qjaHKhYC1IxB8yP+AhN7Dz
         9i9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647729; x=1797252529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
        b=A7XDvswlHq7H9ZdXUGFh/sWN09pngMJCPS8Knf/vMOHu0fXJ2Z1wHEhaFNLuHpUdLT
         Xj68PLGnkIUwia4TMY1Og8doHac2lJ9qlchGecgy6jzYi9dPBvpfroiBqWEoAY7Np6OA
         6YO48UsVqkNgcjonTjFDFp7yiQHDSUA6rflyq3E+oBJZX3oPHCd8lGbTro1OOC70VRbx
         809Zv9MuNHZt7KRGooHTCjI/+jOxwBC/gAENwnCgO73n+ZlqqfcM/+cT8q7bJIUkvKpm
         qL7y5dhpmplhMvYR6D4GdcaTKpUhmDVcWgUUxxxZcSB7zmq6h2FmqIS3+dGwNyv4r5kQ
         V2aQ==
X-Gm-Message-State: APuU4Z/nbJLK38EPcqu/84a+g01Kf+QRu2OOQ/JIU+79hkHaxtYBBLPD
	0+pbyk6IVod/BGfosIeCGU48Io4hLHluyJRDFe60JynD3N6z2DSGc4eB
X-Gm-Gg: AZFdTZf9bgUwHEWOzAzKoIPHIJS9sX0cWdFdJZzSg4GR+kleJpU3DOBJAlpVsKuOzDK
	l4TkgWaVfkm6DA69QonPSNRMawvpv9b4M0jkS8HrYleJsxINv+rNq5Xxehtmb0pJcDWM3SLN+Nm
	lihPW4xcvjiNWFKuBwtDm8wxggmY8qxivWiMxm3glg4lH/kb9iyLfWPx1iTjTqUJbfn9ClRhThL
	xjKAUXFeqcuMynMxuDgvzqxEN+KWo98yqVK3qWp4yOhEU1vl0EHCRXF8Lnl+JflATprtOSqhdyw
	gbdHIzAZ7ls0SID56hs8nWTurCGvbAQY1rANF5RLAqD6G8ID0SYL1rCyKWAzncBoZIrLXAt4Vi9
	hO3lke2318FYpXhp+GqNfDvy7qXfqGl+/hwlw1itJQlk/XiVtrmlr7LhxNQHBX/F9YQERT5pTIy
	BwgEUWK9rT6VLswNPgykVI8++3pDmrnc3HHMbKJhktT244+b/PLYYOrYkWJAmpa0tRDvqAnhR7m
	+yKj/NJGHdDKSJJ+hjy9AkP6ghz61IljgJTfocIQF1ba5qWNeaPvsILiiXHeC3RQ5Qc9Jq5q1oi
	K7t2EF8Cuh5ZFYdl4ajhOv4G5sWse3IIWNTzHmc=
X-Received: by 2002:a05:6a00:174b:b0:886:84b:3e92 with SMTP id d2e1a72fcca58-8de2e9bc391mr9997544b3a.56.1796647729506;
        Mon, 07 Dec 2026 04:48:49 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:49 -0800 (PST)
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
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Mon,  7 Dec 2026 20:48:36 +0800
Message-ID: <20261207124838.434594-2-jerrysteve1101@gmail.com>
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":
