Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408708;
	b=xtX8/YmWoFsjQgaiQ2jqCJOJ/v3PqomFkvlyXyMV6sefAI+Wl26EI9ASx8waXcR5ltx/
	 YRlDPppPYDspCrYv4wFb7f8kf/YPpqfZp+D1V1Zj9irEhwv8mAaqgxt4MS9EUPQoRwHs2
	 AEkuI+VlUb4jtjmhLLMWTBhTjWnAAMk8gQtPcz63+g/D84INDZ4Vj1MFw8JLWNkbSAVst
	 gfJbB6vkNHvNTQ5mu0UpInzPA0OY/nvnhtYKU1UW9lOUYkUZL+8lUfxJAE163fVDLWZqX
	 KNYelYuP7T0gNUJsflfxPqTsntBA25ZyKzgoR3JeEZWlxU6S4/IJQXxd6Kyoll0jWGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
	b=fG8iZeVyOaYUL0Zt0XBR173uRtVzehwJAA9txGD7Cdg/nixTzzdG/Rt9qK9+V2wUGFzZ
	 IC++fOKxaCy5dUI5N2dGd1ZtQifn/5JUULJtwwcKaYoItYNVU9PI9S9XFxKA0kD5sGHrO
	 JnHgzYW8l59vtAifE3wmwjf714bBAFVNBRfY9zOk8WwoUFkX40muA+Af4E0oT+0BH+YZL
	 6ArLk1CTUA37zwbmt0IeafWexa6QzGPFqcITPDUEK1vD0z1m7rzUSJ8pL3CW3YU3zk+JF
	 dc2j4Yiw2ppZF/cvvmmJXGSwrRev4YgvG2DZFJA/PsySmrnUT35hmIXZZlxwNDde2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODWU9NWl;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A3A606A33D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A3A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODWU9NWl
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a9be758734so1039370f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408706; x=1798013506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
        b=ODWU9NWlRe8W+WSKtiA/a4a8LSI9geordQSR956m42qSG8m8Ul4K41E/Wctz+IJ/nx
         K9Lak74t/+Egs0yIsgv8ACSxBw3GHLVV03YzHo8K5tR3IU3Uay6CFuX0RDpY4sTgwLFz
         zqf5r7VihjLX2quF03z9iln0cMrZ+FG7ljU2t2wh4ss/qZx6XwBZgDmex7x69Qcz/p+e
         s/SgRUkFPaPOfrMR/13nOAEiVaau2/KcqW/tHxvEARJ/hRicM8j/61YxX0ZCUfcBpjzb
         X2GmrkNVIjNp7+qX2PRqN0ONP8KKAIfxqeivR2JC+urPvzpVUuVzB+Fm4UQFMPKXoJF/
         d32g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408706; x=1798013506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
        b=zQ+yQmKx80+6bEquXZaDKMcWy11VSVnBsC/s5mrAybiZr403Y0bTD+43boFx7m3vRq
         3wgiNIkUvCIjP+Ix7/PJsel5I/GiZAM5xGWArAeDU3JxmtYz8YW9MtY8hvy13igDQ++s
         qwv8JNC1qBN30TRRa9KR4irn4RgpBZj3uNPnQcncO14YbU5jWlcxGS7iDb67sb2eM9As
         mBFb6jM6TpGa8BOfZf+1QXMCc/Z3b3UB8/3wiZ3OhJtEKH52k81XNzqDuDrAe+fYJWC6
         8Uydr+WT06j7HFvl3jeKtbM1q7wrIezkhGgBdvuMQ5RI7afShiREZH/Jk0PSfWIxZmE4
         I/6A==
X-Forwarded-Encrypted: i=1; AL+hErEO2GNKfuy3DO5ueY488eTPseJTAiiEWGLXEE9snT0DEQp6maROSV123mAaLcgCbR7oZNC7efrQ9QwV@vger.kernel.org
X-Gm-Message-State: AB4q+uFKDk0Cuhg3eHxST9OqetFTqnfiXP46AwLFQlyLHx/bwa4Sivuw
	BMnHrau1NzupELTivD0Wot4Ih0bJa1ayUX4xVK5rc5vZti076Bq8ix6G
X-Gm-Gg: AZFdTZdpuUfTxt9uZYdOu/HqRycdchPXJbHDOaaAVGY/Yz34tZ/JwNGb5rPbiDC7Z4r
	JLpMa3VwWReAKB4dMoYkv1GVuN8Of+C0zri1o06xUawdzqbIwJUye4OpN3FbtSICjTUIx/FvGqJ
	UPkoLK9CYvsF3poKej1SusJghXmwrYObpMBmZaPiiTekJNsduWkoDUrn2gCMisoO8w8NHMjnW6b
	KIqoQ009i1ejtBbqtTVy7z0nPz68HNFIZmVHeFaKwps9w4FNKuuYJ8JxV3a+DKVpydPwyhvWEth
	ze+QNUnx2j0n2TCUzK2LSvBM/QMQulLHZgr2tIp1YXFbNpT0Q5871+PzEbG3loxtrdNx+ZBE0kO
	0VScLvIQQArkhojk0KB021Rrae8lfNZhd0o6Nc2OPp9hjfkNb7PmM1dA9M2tx7I9+d3qS+Hp15G
	5Q+eKZWbz+OqWgkCyDRsCHwKbBn/b311jAECex7nL1Yv1X0ba3x9hOwoht++srR57GmYDYWUi2b
	nsKlfqmDVbKHIokG6RQTsch3uzwdhGOwy16Zn35anw5lg1uA3sai+quSA68umPHzK9G7AyxR53e
	DbbynEBw5Kax4JNkHAwQGJsO8reOU24RdMMGY3WgsBdS4qdqaufLK4afpn8DRgwSBXkjCQH2gbi
	7Yv7suHsQBWT/f1/YNnW0
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3149408f8f.13.1797408706186;
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 09:11:31 +0100
Message-Id: <20261216081143.2332759-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..a0207b76a 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,25 @@ required:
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
+      not:
+        required:
+          - sram-supply
 
 additionalProperties: false
 
-- 
2.39.5

