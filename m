Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345986;
	b=K97h8LhgYo87IlrcZOmQ6oNrmdDcEmwpVUBsK6yRq4C9/0YAHLGil8LEVjivhLjGNc/4
	 XZvl/XmRmVPkra49zirJVx/2ewnRoizijK4WSbGjdxik1MbAx0yRK3Gx19nmdPLs99zhs
	 4+DbgMfI/rM6XStJrpjrshVL3Er+qRY0Czg273VgpZ0V6BJ9X/26VbRgLZxGb2TBlDI0x
	 mFwVPlcD+/Funfo0oRjizh7cFnvZtwhNvEWO+5ZocmLlqiuGIza52ocLw/s7uLaAqhufm
	 r1oL3NIQFtjiLJJA4qrx18cPok0Y5clLXDbpoI642kmsvjGxlV+G0yElYnnu2EAWPaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
	b=PBLPgzZFaRTDj2VWASi8JHH+KAMZXlUGlws9Thjamv/BHL/0P3du8/ffDk/j/uoO+0q0
	 /72p3Wk52GcnUKeKwI4rWBVOkIUasNsH9+BctqpBSeI5ntxKMyhGizenedBF0rv/Np0Um
	 XtNGzlBGBY0+iTikIltCG+xW4u/G7JM3O/e1gg0w3yaMpuVreyz+Aj2MwxyJr+XmX6PDJ
	 L66p4nBydMNd9yrR7k8yuoQJuFFtHzaNvrMOYbxRHQzm/Sd5HolnIjFGGqntqAtGauK3O
	 nwDMP+VjBzgv3wFnPzdV9myxDbTxBr3Th+BI9mp/GT7aDsE77GJM8h+J/7EsAKCOyCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPp0Qk8S;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27841606A682
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 00:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27841606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPp0Qk8S
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so236438a12.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 16:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345985; x=1796950785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=iPp0Qk8SjqU56dsUZEqX4OZVyOoY2rbXb7pzAEbyjwwEKf1pm6h1JrI6LL4P2Xf2OK
         229VnNH0EHXKeM0bH6MpAcR0pKe7/64HDKe6TKe9bkJaRCoAcTHSC0hGhZ+gGpek1bV7
         96dGpHj+yLmgyHGpUOoF3iAjkaM0B6m47tJE+kk3N8qCBk0JqKnySFTthEO309JjY6Ek
         jSdA2iMZfosJ51uZY6N6BBSmEz5Sw+il9xIomHsyw77ErhNv5v8wLNdhT1UaAj6ZkOaM
         AG9wLh7upLoszfkSIiRAZFDNyOQCpNM2YpJ+2KtVs8luD79NN6t/Dbj00nmCana5O3wm
         iMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345985; x=1796950785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=vt4Hn15v1Y72gaCLEer8/pPb7EwxZLg8KyqmyIb2WYafiX83AvrR3+VFOQlISKLZdc
         GM6iPzhpaISzJfz2MSMsRf7PziQzITWAQCqGQ9w0lya5fTe10cka1QM2NqGy2yF8DN9E
         tqZYYbIW1/zFnr+vz9Pso5nn41TkGBis1hfwT8ouypQTHqPFYDmrEEGRoi2a3MoQB+W3
         UVjfLiRzGBCWJVzlwxKvgHn72sDmpcq5EqcLR99kHfbzylEVbn5gMG3OCVy0Glek4zYo
         cSKPTUOum7G0AgdNqPiquEZSGKLaOSiaKlLKMcETb95gg6juU3ItbnTSjxIZ4WtWzQcn
         oakA==
X-Forwarded-Encrypted: i=1; AL+hErE/oOGZPiUByQjFVBvCzRxQ4UZlNlWP9svXDJPrxMCSKJ5hFzl4ByVlX8gRzkF0wv6qd/4n3Mt9sU/X@vger.kernel.org
X-Gm-Message-State: APuU4Z/veQGv/tJPr2+Vc+WVy9xYzDWUZzJgDYIgLhavRdRhrZz9UZ1H
	pD5G5E7p1jaCDFIKPOvHZaKfDismaaVCgg6JEPh5VkReR8gXNvveeoEm
X-Gm-Gg: AZFdTZeS57klvO5MvMcpwoZprnZSqRxPD3wGjMCLH8D3R3qKrOdzRzywlzndcS00bx6
	4ninC/brbykGfiyDyLWzupzs5KMTBNXGnac/U0O0COgEffGlQeVVr50ctbqDF1UaoUAARP/vYbB
	XPaY7E4jLQwe8RmIHVWnQHhxUUFhTQNorep/rOqUI+jzJzHSeTF2Milgi46t+ylPFICM8k5WtFG
	sPi11llLfPfxkh/QyzvuyRZpDvrJcFYMyCNARUnVbFSRdm5aeY5HXvvlcbbVvrE6M2q3qDYay/T
	CWNz3UmCugnphnmZ4Dc/udBjDkicVBcOjIPbZt48nPJFP1WfniamfVOx4ZTkMmJZJojLIUm5h0Y
	55LYN97i3cv/9eLKQWdM5kuGUBCDv2MDGbWui57uiyaiM/I5y76u75NEIKhxBx99Anck0nSUMxa
	qQ6XbuWG1eCM37ZCReQToEZ6QVdtIVGU4bcHmH0UPnVIwYJE5qvv98Jcv9XqigyE6fpBeh1LOck
	4vbSbvFVCY1Za9W9UbVLK2Yoa0DJn+dVQtpIGr3qIEODaOvdUN4+leZMKzk3lLOQx53izfsM2BK
	7VZlV0WDVWkULDqDUyYYu7LPrFrDe/NBry9JvQ==
X-Received: by 2002:a17:903:2a8b:b0:2f1:9d4e:15ec with SMTP id d9443c01a7336-2f1ba139cddmr2751035ad.41.1796345985381;
        Thu, 03 Dec 2026 16:59:45 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:44 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Fri,  4 Dec 2026 08:59:00 +0800
Message-ID: <20261204005905.29740-5-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000..a66b9b52c5
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/phytium.yaml
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/phytium.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Phytium Platforms
+
+maintainers:
+  - Harry Bit <idleassetsd@gmail.com>
+
+properties:
+  $nodename:
+    const: "/"
+  compatible:
+    oneOf:
+      - description: Phytium PE2204 based boards
+        items:
+          - enum:
+              - phytium,pe2204-phytiumpi-v2
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.47.3

