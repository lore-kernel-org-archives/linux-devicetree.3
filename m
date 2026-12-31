Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706537;
	b=RQw1nVWuHiPhGhTRGdRhQs5dUMnr/5BQdv7jjjYPyYTZQRNdjgjIvp7dSV8HLVScpSI6
	 Fc8l/S/088BIRHilozD3ssOeAWjAekRJGLs/pySyK9X5C9/1VI3+XHX5kyQhyYJlIjV05
	 HVVnrlzhAO6fKLP+6HeTN46cIS5j588R/f/zh1nbnBnMQKDmsbekUcVi/UZxOjoi4D2hC
	 vL412oIzejthltOBveycBCyu1goCrU/WJoFY3XeFfvwHd9LeQ4k7h1nojnX6oUIOSt10k
	 9fvhEuUzxGa4Atr5n+3N+L4WfKvnEZX9uEnD9pnesWwYlDGNn0aDPBNOd1w+Dcg4Qxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9DSBSqLIXK3cSx9r1kkkjQN3ue+Cfhz5rZBF8DEVmXI=;
	b=QBwPMRnxGweMHu/zILSUXYSF1xNwwBRIy6pB3moxE9URToeYE2qByBc+kqtOeCrYj8Xk
	 rNqPxMMVgJb9BHBSQnRInzpB+oGzLbq44y/y/694LaJWCqaHIxAfCHoz2sc965FCgqQ8i
	 UMU15dlSeOAfya17fthRiAw6OEOsq/pZ/2S/znPG6kumcssKw1C2Gz6ghGmLgiZcpdCIy
	 CU72W2KLBS1ZedBNsMyHmCobslSGVuSafZFvUT9wEHeGLAzvXq2NBZdZe6JCQ4sf69va4
	 XZztVNfI2YMLyUXXQgEw4XnV18E0MjyMOs5xx+EovS8MV9gNXIFyWpXvRgioF52toQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ax65SGE;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17ECE606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17ECE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ax65SGE
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so44334315ad.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706536; x=1799311336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DSBSqLIXK3cSx9r1kkkjQN3ue+Cfhz5rZBF8DEVmXI=;
        b=0Ax65SGEeSI18JaXUR1VJAb2XwqjjyFFuD4Xyoel2+jrW7aUHVPLtQqSGuhOSZLniW
         FceqO2//uC+hYF5iYlAnn0aCKa0fHQkcFTsGh4V1N2ZNt2I5/VXwROGwrzWpuHW10mxR
         l4dBPdS1QQrYAwUBPyUo18BMiuOrsVEOq44aXsH0hZJQUj3SQSWP8TY4jvY31U2LXb9+
         0MvPArQPQD27DFo4QpIjt8UX7P6oK+xjoeH9kK6BvUIfbrpaCgJkeqt1LVUloYs+PSmC
         DBxUjMW1AZ6eWUu8eg/G2gYEH6t7kVBo73g6mnfdh88T7U0f+TGdnS5qAchcH57Yc98R
         3ykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706536; x=1799311336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DSBSqLIXK3cSx9r1kkkjQN3ue+Cfhz5rZBF8DEVmXI=;
        b=RSh8ZrYcDlHsJrmUob6s8M83+n4ZWW+n4+EgxdgDV052ZAKw/xjn+akUeNs8DIv0Ka
         Liwh2BQBP6Y1a2yob6Ol+LMdgVduBMygGh+NgEN58zCFnjBukHS1fbzhD8WQC5WLtWVL
         E0mpkYNAg6IBRIW6NjGVPrPxCHgVCq8n2TNuKW6/e8FKxjBRHFUNPUwnc8S5kneex5ZY
         qd0xeCURXLpogRhUzYXzJNgrgpEgJziuPLTxKOaFwzlq8vs5av6FjtiTlN4Ajeruqdm7
         KAlhMMgLvX+gIipQdrhYDr2NBsRN6f5ximly4hJF784YWic3DGsjW+RgfmunCFWsIA9a
         8i7A==
X-Forwarded-Encrypted: i=1; AL+hErHpmQ/br3gdt88st8Nbn8j7j41Eyp3iGFxc1xpvNXu9yh2bQsAnc65UcVH/6mDAD2/R80qgR8WN4act@vger.kernel.org
X-Gm-Message-State: AB4q+uFlKTzrWNQ51C7iLQlvQqddd9NCpPuZ0ttO5VOrXbGz2DJVWDsO
	axx0JJziW9LtDDdEwicUeEOdc+U4jjutEfpiyKbz5ErOR8E5HJrL4OPT
X-Gm-Gg: AZFdTZenevYIUcKbCn1cZTRXWKu6D9bb8FW8NbFFEx+y8+22mqI1SaEaJrLIG+WongA
	KBvDbTXVetZslj7LPJZArP1fMG16WteNE1Ildtqxe/Aoe6POh8bfw3zH9taadVDj+QLOs+U1irg
	EnlHQHuSep2NkZW6u955cM1HYwYna/BZW+VJduSwVMT/xl3qLejhVNstW+KLc0LslOeqvvaYBHT
	Rd9CX7oLq5o72K6EiWyf44VQD0Kt6+B79Zuwy4bjB61PspOzcGPLHiKXvh/oabUecH7spJohHZd
	f8MmdSZG6c1fVyCzCzIrkxNxxEPTEADLc75pFwB7D2MAV9LOP6B/48fMu/7SoTQ/EOEgjpd89Hx
	qCu6rJPy3U1GgsoBMvVNDZZmU1CkMNDoxEZjoapi27uMP+ZVv2jcI3rzNY0ZfaYGaMvBBWufAdq
	RaBjB6DhyvCPRwti00ljV4uMpkZtsXMpO1RXngCMx2oJioPzgx/17xHexNvqYPpm1pUsYeqPxNf
	0eo9vKONhVAIyh1ceagUo1Lbl1HYDXih94jr1u82ezdfO5SNYkULtyzoSmiw1OgHIB9Pki6H24d
	kpzMRR7YT70VUeLvDnTAjiGJbT0rpnD4Q3tWsNZOPwU0xH/ffTLqMcJcHaPFXTcw9SE=
X-Received: by 2002:a17:902:e549:b0:2f7:1c79:bc6e with SMTP id d9443c01a7336-2f7659eba86mr179247055ad.37.1798706536317;
        Thu, 31 Dec 2026 00:42:16 -0800 (PST)
Received: from SuWin11.localdomain ([171.248.118.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm216706415ad.35.2026.12.31.00.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:42:16 -0800 (PST)
From: Duc Viet Le <levietduc0712@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v1 1/2] dt-bindings: soc: renesas: Describe the MFIS write protection lock
Date: Thu, 31 Dec 2026 15:41:54 +0700
Message-Id: <20261231084155.39401-2-levietduc0712@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231084155.39401-1-levietduc0712@gmail.com>
References: <20261231084155.39401-1-levietduc0712@gmail.com>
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

The AP and real-time cores on R-Car V4H share a write authorization
register. Serializing updates requires all participants to agree on
one lock in the MFIS bank.

Describe that lock by its hardware index on the provider. Releasing
any MFIS lock also needs authorization. Advertising independent
locks to other consumers would allow them to change the selected
target while another core is writing a doorbell.

Keep the existing hardware lock provider binding when the platform
does not reserve a lock for this purpose.

ChatGPT and Codex were used as development assistants for technical
research, implementation refinement, and code review.

Signed-off-by: Duc Viet Le <levietduc0712@gmail.com>
---
 .../soc/renesas/renesas,r8a78000-mfis.yaml    | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml b/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml
index 72b9fa67d..5406ab814 100644
--- a/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml
+++ b/Documentation/devicetree/bindings/soc/renesas/renesas,r8a78000-mfis.yaml
@@ -59,7 +59,29 @@ properties:
       of the SoC. The second cell may specify flags as described in the file
       <dt-bindings/soc/renesas,r8a78000-mfis.h>.
 
+  renesas,write-protect-lock:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    maximum: 63
+    description:
+      Index of the MFIS hardware lock reserved by the platform for all
+      writes authorized through the same MFISWACNTR register. All writers
+      must use this lock, including when acknowledging a doorbell.
+      Releasing any lock in the bank also uses MFISWACNTR, so the bank
+      cannot provide independent locks to other clients in this mode.
+
 allOf:
+  - if:
+      required:
+        - renesas,write-protect-lock
+    then:
+      properties:
+        compatible:
+          const: renesas,r8a779g0-mfis
+        "#hwlock-cells": false
+    else:
+      required:
+        - "#hwlock-cells"
+
   - if:
       properties:
         compatible:
@@ -124,7 +146,6 @@ required:
   - reg-names
   - interrupts
   - interrupt-names
-  - "#hwlock-cells"
   - "#mbox-cells"
 
 additionalProperties: false
-- 
2.34.1

