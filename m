Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695689;
	b=UhBt9fw9z6MkY0dvSan9L78Ojjoj1DMUviG5AHdiYP+5TrVlwvtzlVB7GYvlUjzBShD6
	 zEjlwsQLsq51KMNBEU5/G2Bt6+3yTzyjhH7JD8yUHiRK51hi2WCAC6jBtu2nWm/gDGuQf
	 b5TMafa64BaBMqP5RsDD8OidrCDePm/2gNtpjBJWy3qnJOeMkcbWghBNqgCFjYH+En5Ko
	 d4icOx37Rg3hsn8eS6A0VBvfKElBsGueEA0oCy1+uRkiLKuWMoxpcKIzboDWRDecUcOx2
	 69Ehocgw22rtUcKBqJkailpDNDlC7go3FuqH+bj7ytYNB0A7PHFJbsTALS8hEmEgEkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
	b=kKMbm/pmGgQhcZMu88iZOTS4j9AvN9+mE4Ie9IMmblewMHUclpOF1xezBFdW3gWEj0ww
	 YO1oPlxiBenK2+j+HS5KZCC7SX9COFnKQMIvntJeSpUefhcLkwGcTzArKcXfR40AtJ0k/
	 Tt+hTn3Mu+c4f07yv9w43glW3B8Q5j12DexFPXx6uMWI6r+FR8G7v1+W5NZLdnqXhCAOI
	 K1VGsvrItS+7oqYxvxG/5DfSfDXj0jarqnbki07xd7+v0SXWlqKrlAFnR5EtC9CiNKACg
	 PEq9h8TXSnS/PITlgZXOyC2zK4bBrBJ4fsUqKaACJN75boJLp+qtqecLyGSffmeiRWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VB76RRUx;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9447606A334
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9447606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VB76RRUx
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413997581so1468248a91.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695688; x=1798300488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
        b=VB76RRUxlTmWM3lWq8WkhJoVoEH3Nf/OBwqSg81GNSqt71i0tbqcKQ5gDl85muSql0
         eE9ROsRkWugxAphxR6P5PYbL9EzXlZlWiPreJ5DiKo1dg3JhYIn8XnpoDeuhjYE+m+iZ
         d9O8yoVErR1lyF7XRmLm9J1EKWCw6LzgKYzTXRCdLdEX2wkSE+yzwqcx9kRuNgVgOe7Z
         uRLulcYM9bN1TTDgvOclsNxRDZfnb5kNhn+coic5MeV+Hwj2uzhTfO0c/7yZL5BkPs4x
         VbeNuxv4b1itkxRifHGTgaT9L1OmkEENunc8Nmt3vwaodgrmPOh6UZsKyg4B+UkMQJet
         3L3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695688; x=1798300488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
        b=0ynIVpgHpSjxOv0/VBEEAgzFxvutGjdsKLIIQXC0cvyj3TvvaUZTR167qjiD+V2qzh
         cZFSMWpHaIvmHO1tgPYfho+edKbCxvGRGD9utHMCdgepY+Yw4zO4xka/my7GPy4YShXD
         9njlLLhvB7FdYSqmpRwkEScobHAjvGnNvHLGbwoiwtmzwtO6D4OYSTV0PrkWzo+Xptea
         Gjo6V0jdShExvgCNYxmRJ6TMw08woEpNLqelq7iE4TewrJ8d6NuxKX3k0UYHwcRT+a6j
         iq0cnetXxJiNNQ8n9qWKM4lrH8G6CQ17qM42RWsDCh72rr6mlVDIK88Jnk1du1gLLTSd
         26Tg==
X-Forwarded-Encrypted: i=1; AL+hErFDAz2OuWXIv8vGrayLjiHgWPE/US1hVaob+CEfBOHKIvbQLcLEppgoy677f0a7BuKOhaO63AJDV2bO@vger.kernel.org
X-Gm-Message-State: AB4q+uHRkWatnwOCQcjP6EMKHHkV1e5khcM+wBpOnthc5SDnnRHrcm0p
	D/nqq1nEu3IDwVp2837wycCSe/BCBxndydnO6o+aOZNU3csmluBftzYn
X-Gm-Gg: AZFdTZfrLcBAaW3YFL8dVS0Eo3pGtNbeK4ID2R5yKi6m/Q2BM9WNktVUnJgnerVdSnm
	zcCn9COnwFDsnHBZVowMlcP0h+lCSbz+VPBb79yisMHwmvkaErg0OyDrkK9oWVCz2o781ZkbEEX
	ONUEs0Qn44al1fTyvba3h7xD+dWT3IcZaGmBb2IpP0nct3iAYV59VhtB0FzJNTVB9KmpTlfPpl0
	yq45qYvr3g52amrzzL/JHBnh9CuHk3uc60yW9LO0jtcB6L6Qt34TiWODtfXzcr6hdIzMaDmFAVt
	5Jx57HxnElMZdOf/zDbbnuAXmBHVc62cO3KkVZW39r57E4AiAMYMPX4nDm9UfU9ZNqgH3UmclHh
	JBuYwvM3eJnX9pRsyC58raZfshukfvPC4ljKGbSIEcz64RRNUD2y8Mvhbm6wf6xxzZeDZFOuzT8
	JZ5li6Uu1PQ7/k5t+w6Q8LZ2GFgARJoQomu1PQnwF/BC2LdTmxTaqXZvmm35Yknpz9GJTjXZ9TT
	WTWTvkj/W9Q1wa6KtmHAFzlbqtbYf8RShLtqhLvCoLHve/hMljYG1Fy646DuTRn8tOxhGHvqrBd
	GcfLflxzUunFsL1WQbSITfCeyK2wpW1hrEP+QevDQan2iRVOzQPgB306GMgN
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr1457926a91.20.1797695688090;
        Sat, 19 Dec 2026 07:54:48 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:47 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/7] dt-bindings: arm: add Phytium PE2204 platforms
Date: Sat, 19 Dec 2026 23:54:01 +0800
Message-ID: <20261219155405.37268-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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
PE2204 platforms, starting with the Phytium Pi V3 single-board computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 000000000000..d2cbae8acf20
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
+              - phytium,pe2204-phytiumpi-v3
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.54.0 (Apple Git-157)

