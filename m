Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871005;
	b=1CE1Gdvn0D0KY08ZQvbmnIB10gaV+N+GDc1fmkLncKmvGH+xWgMrH7Jr0ukbi1n47sOL
	 B3i4zLmeQdK6kQk7Fgm1qxdNNdNCitXQt34AKD9JOUMIGCeLbaszKsAta3umqYVyHY6q1
	 7soVwl93d3OH+2b0adbRQyvKQUWgLD9L+KlAuK82W6vLMdyzrCh80t2CwisxsPpMr1WyZ
	 HkKut5Kf1HTAot2dy0gCtAQKu5KbpAOGx/lyMLk5rN5hz7iRARI71HqUuLiZuXpuoWpy6
	 CV1BhSdThGWBWqvTERdZ4+8ZU89vGjmDpFiEgwDj8bSjF27md+ehWp6dbI6yMBF70aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lHGmTRU4bH8hGLS4R8yAh5HsFNrHxdc3sq68DPWQJgM=;
	b=x3xHL72uJJUD0wcZa3uAcSxdxJY4/tSzpOBMJpvwsy4afb30frn2XzFvqnzvocmPNOLl
	 ofpwFZW4SIhu5GZRvXeO02d0t0rqmxmGdyUOsstyCkObH8mhiCseeZI56kpAZMIV1OPUl
	 ZJdTIFKEuxxbh9CjHBdIRAFgocY0yvEGjfNNCmGoSIWmTkDqzXW5V8ttLp/TjLRLAx8/S
	 BGbsrEKmIt8gHuR9zfboA/LrjYEa+dnxUWMUInrBjILKvS25IL2ug2sOKP5juPQ+e44vt
	 GG4ESAwBehLCc9eu0qd5hLmwV+9df3o85rJ0bysNGSFtkCzBItZHyECjG7lmE3VPRFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOMMibmj;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B4C606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B4C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOMMibmj
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2723317f8f.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871003; x=1798475803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lHGmTRU4bH8hGLS4R8yAh5HsFNrHxdc3sq68DPWQJgM=;
        b=KOMMibmjRPc3G+Rsn6gPkxNMei5AAU7uNSCBa2WH/NnTzVNz0n8E0dshZo3Ot+3TdG
         l26gTtjiXqdGG55ySvXttv/pgqhQJBSv1oyzfMk9FTz/LIhLo+bxQVlqo5V0GFZzQAXE
         UCn48CY0P2ozuim4HhgIocg4VcFg7xVAuOJHyAr90ZKWIZjiMmxPEAWbQePUn8+Mnvfa
         wlN3Ux6Iqc1P1yElJDGuF+LEOCaNSuqXuMA/TluTTqBByFoJnTT5gt8Xyzosy5yXt8Lj
         Vc8e7oe8s+ytFLeHh1o6DGYfCm61c2KpUWYMcKEc/vzdp7iYD9k8enZv/15n7kBuxlwp
         5zRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871003; x=1798475803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHGmTRU4bH8hGLS4R8yAh5HsFNrHxdc3sq68DPWQJgM=;
        b=F3ZaIXcadnEoqkVMLzLYK5oPItVnZlqxYcmHXOi0id7vIuSBe3wSuJqZ+noZboazE0
         rKiZ/bD1xkfiNO0V+ldE3YPP2o31w1lt0L8Ts6TBVhy52oJg3/+pXSRzLXmjDvPvYuk+
         hYsNDJD8yolNTQmrfDgU1F26zYvbcvdgbFW7Wb29CCQCp0F8mtwWFzzbP2vepQQ1dStf
         8lkS/eUdtD2M1rkRXr8HMMwRG6HzfquvnFQ58kOuoW7sd5qPKr+pURNgVO8zmdeomHiz
         NUfc8IzjPxI+CCdP2Dh/cfllsN+Er47EukLgu7FPSJdDHNhaJ+1SscEiH9ZdyCKOPs7Q
         on/g==
X-Forwarded-Encrypted: i=1; AL+hErEKAxzRJ1fQ1xEVcdrkSNpn8iVrGLRpuvzkLI28g1uCwrGdDXtKcz5LD3X/VYiBnyizVumbAgXBAZG4@vger.kernel.org
X-Gm-Message-State: AB4q+uEdW2XkCY12K7RMpebW5EOAJbJZrC8GHUZbfooI6Ffu92+iFqdn
	P4nzmK5SaBDPOFfjFW4YfMblyUMly7MpCccHyegHuJLxbPywJuwbVb65
X-Gm-Gg: AZFdTZd53WerAQkKzj22BImTIDDOlRUOAkecfQwG9G/ET751nUAyrfy7mMVyEIif/Ao
	8W1QspB1Ilhrpq2qwanvRGNUcUQnneI6afibc5dG32+PI9pveGzi0fRgt0yHcsI8lz/1Vn6umTQ
	ObXnIqZDX688257ZHa7Q0T1xeAr13cb3OeIPxsk08v4xE/1FaM9QL8C0WJrDJCsMuHf8mnqAIlx
	HuiLwP/SaezAgieI9yZQo66ytE9CakLwSD7FpZTLsTsMmZ4qjkUkD8WZ6BahU2kTYVh2YoQ6Qfq
	rv4qSmhYBPDDkngxbPZ4nUQvAktHQ4KGEYLJ43xz8EhmshqjYZbiWI0mgOsjxl/K7tyJzh/kn+z
	LER/XgOu/jWJ4m3oh1PL2ubmNtHQM2QVHYKq6CFlG/qJc6bfWrQBqcoyrx8CZIq3HXonVl1vQJC
	BvClPkZKy9y9QZyI35xXlgBBl+FuT9UrmgePmS4quZHhZMXdGj+k0giHXcRXgAJHxJMaNIuf4mr
	rd12lU/YF8j2ruIcFWP+o9yxowThUJZlZDaN+EOx3l/1ACVn2/n6PBGr2LJLQ7N951j2QXH5a/8
	4TOLBhlOYLRZrWmjjK0hNAX1ES0+ZXxraeqng5YIUTvXKGRjkTshyXIJDeb0DAllvVEOuQVk1nl
	ly+Z5y7FabtIc00M/aH53rquzItcXZuyVdUmHT075TOIUkHLDBAaT1X/n2wk=
X-Received: by 2002:a05:6000:4510:b0:48f:bb92:c5a7 with SMTP id ffacd0b85a97d-4eee103c632mr9220216f8f.9.1797871002552;
        Mon, 21 Dec 2026 08:36:42 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:496d:f2a2:f82:e7fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm18892975f8f.40.2026.12.21.08.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:36:42 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH] dt-bindings: thermal: marvell,dove-thermal: Convert to DT schema
Date: Mon, 21 Dec 2026 18:38:57 +0200
Message-ID: <20261221163857.15774-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Convert the Marvell Dove thermal sensor binding from txt to
DT schema.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 .../bindings/thermal/dove-thermal.txt         | 18 ----------
 .../thermal/marvell,dove-thermal.yaml         | 34 +++++++++++++++++++
 2 files changed, 34 insertions(+), 18 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/thermal/dove-thermal.txt
 create mode 100644 Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/dove-thermal.txt b/Documentation/devicetree/bindings/thermal/dove-thermal.txt
deleted file mode 100644
index 6f474677d472..000000000000
--- a/Documentation/devicetree/bindings/thermal/dove-thermal.txt
+++ /dev/null
@@ -1,18 +0,0 @@
-* Dove Thermal
-
-This driver is for Dove SoCs which contain a thermal sensor.
-
-Required properties:
-- compatible : "marvell,dove-thermal"
-- reg : Address range of the thermal registers
-
-The reg properties should contain two ranges. The first is for the
-three Thermal Manager registers, while the second range contains the
-Thermal Diode Control Registers.
-
-Example:
-
-	thermal@10078 {
-		compatible = "marvell,dove-thermal";
-		reg = <0xd001c 0x0c>, <0xd005c 0x08>;
-	};
diff --git a/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml b/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml
new file mode 100644
index 000000000000..cefb698bcfa5
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml
@@ -0,0 +1,34 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/marvell,dove-thermal.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Marvell Dove Thermal sensor
+
+maintainers:
+  - Lorena Tanase <tanaselorena3@gmail.com>
+
+description: Thermal sensor found in Marvell Dove SoCs.
+
+properties:
+  compatible:
+    const: marvell,dove-thermal
+
+  reg:
+    items:
+      - description: Thermal Manager Registers
+      - description: Thermal Diode Control Registers
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    thermal@d001c {
+      compatible = "marvell,dove-thermal";
+      reg = <0xd001c 0x0c>, <0xd005c 0x08>;
+    };
-- 
2.43.0

