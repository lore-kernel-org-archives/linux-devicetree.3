Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581476;
	b=YDANUuYyCKZwsjO70C4uFiW4Cu5IbsIA6VdWLZBpDklGaiaFygKuBDDhLBTOPYXv1VVn
	 qpSnNdTKhEv6CV5t8rMg/DEGyQYhwBTZWQdjRUNLM61nQLp4WdbkcqKziSKRRCKTQhX2z
	 F+fv2Cp195kUuAL0e+N+wcyDbthbBXj0Q1NTQOA+NixDbjOI+Us0hKO7n8X30VDpr8R+m
	 BLXwIWeeZ6KxIXSiDcesRwD1zzL7WtE+FQ/BuqjYa1Q3qsZt2vvXJYQktmizv5Mir8oJb
	 X3TteFQbkSHx4FTAdupGmdS46GPdR4jwh57M+MaQR4Z2LTxZRmuVZBXnDvw0rdmsKJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
	b=krZpPOy4/hopUm6eWM5wMTjYgNBo9HPndBg3W7AgGYb+GlmIe4ijTryPTYQABd/KfDLE
	 JrGsvsyARsjlc6/TevmpteJSeQjJ9CjBGpZVHmBKPE0vC95He1RZAEiGhTzFnN5WmDlja
	 BeS57yUSyZf7e2/8CgdwVEBGTvz5yB6/Oin6pPp/PUoZRR/fUNwv5zS6WvjRKZX14jkTu
	 GodbqSaGjYsU3PMrs7B5KJpPvnb21WVEEF4NVmTfMOrV/INlQmqIkt0dtQ5N9LdRCRjel
	 GNfs0fR5aznqzpYcalr6i2Xti8Z5ykUoqsZ2H/0o7VPQLR/wqOuymcqowNyeeyxEaFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8gjdCuq;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F8A606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F8A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8gjdCuq
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so2291914eec.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 10:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581475; x=1797186275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=y8gjdCuqN5OpCePIqxyRtFvuI5RzYWrgrC4hm6HSyXm/iphUu2eki1pkGAXg67Mns4
         lqYnAuzPxxrH/1EngJjPQ/tA7jy/lyaIK5N1NalYnkdPYrpMduGtFh6QozJj0QUyio9C
         l+v4a7kiM8lTJbL2bSjwT60pbHcC7Pq9NnYR/UAqOtp6WWaWoByP/t9tZZb+1JQoUoXM
         qvEdWbbwsRiuMLb06Djd7PCUvV3Vgv9aE1rIlFwUCo5HP3OKjqA128A2BDbNtOBzvR1h
         gX6twzT/qDwvp1yB1coCR7FYZeghKbVeal+DQE3lecfkCY/XIxDDhR0NYWLa4Xe2M/k0
         +wQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581475; x=1797186275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=yPflSGHYUQYcqIu+odtGoN326tMqRi7Rgbg8sun5pF74aYQD8RH7qGAt7VD9ftSkOR
         Xk8sEx+uxCROJQtYT6335Z5bg2uEMm1agDoBRufrT1nPr55dgjfpEMtiipjpwIw5nLZx
         NlFjewF16/17H9MkC8AVEHHi5zJygsZ3a77raJ/W/PBORoK2yAj2anDzAuA09lS0acgv
         RDF9MAEvkyfdrjOAaoTyt3ilvOQBMRqf4SqMS0LBig1KvWnnBhPGyBiCu1cPhxPeY5I3
         aia70vRlhyYrYtZcosBBhdxmOAVG9aI+SPyDksEQGw351bdYCpM6Q6NSVBGJ1X4ZMZen
         9h5g==
X-Forwarded-Encrypted: i=1; AL+hErGgX6Wbb1w5jaVT8R5+OYMfVRI15SFQy5xyiLk7QDDwfFmP0/6/4AatkWNM6fgjk3JQEhCBT/eTVta1@vger.kernel.org
X-Gm-Message-State: AB4q+uGI7sDXVBvuaickRQzRKS+42CE8/WJabJa9r+RMuV48LAySN47G
	RyZyoSL7FrxoMnA8tizahq/NhCosHZvn9I4TptU1Cn/sqb2Buw4oSGiC
X-Gm-Gg: AZFdTZemWHh3S2Ps6zVAPjrn10+7qK4HDsjJ3eynHY384JJuco4zO1LOUpktPVz2iON
	zzREdnCGjjWMMAePH9iBeUpFHxmTodKGDx9nTfEQSkinZduhzzBpf+r1g+FRQ7yb16x0D96l4Vj
	RSI/ZIjIyqurK96aGLPstxHS7J4TtnZOGcsIJ13E8mXFv6TBSROLHqgRIYvANo5PxazBUHwdq46
	nmkXCuiruqkaTLm/rCFij9HW3Ja+14npVDYxRJxZNvbcGfNf3v7zt/jZuIf0+PeXV6mXe8ft51f
	8Zv7tRrLVCZDcAopK0a7T28Wop6JFo6ly+NqMNojSX7k5ZCOYUswfEsJWFyG2U+2fQS9vsHOGkh
	OZaaHNvuHB0vkupYE01xDlotXa0xqH4xHl7/D4FrOjya6IgpfRztKfkSH1on5ZZU1bBZYvoHeLJ
	4iA8RgcXzl7Zk3z67k9ftfyuxlkUAoWpqVwIHuGWqDBHB2d6uPyssWiSIwIPeuACIRHXGbqbBGA
	0PX/qfCpG5z2HKtgAcKgbFrr/ak4/90sVw8U9gRjIYRfchJx/ZHeTCk6FdXnHihuWv1rBScuq7i
	5LE/A00B025dx+zYFaFThSFeugRpuF1eROTfBM5+4w6E7n4=
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr11233378eec.23.1796581474617;
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Sun,  6 Dec 2026 23:53:01 +0530
Message-ID: <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Describe the SCU and reserved DDR resources required by the AST2600
Secondary Service Processor. Keep the lab firmware layout and window
size policy out of the binding.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..abc9496f022e
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,35 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
+  system control unit controls the core and configures its DDR window.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. The DDR
+      base must be aligned to 1 MiB.
+
+required:
+  - compatible
+  - aspeed,scu
+  - memory-region
+
+additionalProperties: false
-- 
2.47.3

