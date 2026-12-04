Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345974;
	b=lrtfqTAFBIczk/4xwEk18cCHbOQNOa1OIk8EfuLPdRdO3VNknohaGqVe/CgO4lK1xNSN
	 jeIrhZHHnd1LMCANunhOj2RbV2y5LZ9Q9Lxu/dawTcvrUQqJEF9vknqLhX5T0KsDmwv7I
	 PbvYrnosMAnnAXRieu0uZMatmFYK+fCnAe3RUAgRNRD+deoq7gls32vmzyxnCEruzKBmQ
	 6uuXs/XACmbKDnZpO4tNL3ZhLvo416ca6bJ9cwaG7mPsDGNLkKCiiybtRe+4rgA0T4pc0
	 WtVZ1/J9w59CfYBY09XlalIdEe3Vau7ihZFWJvSSu+vfhsFTikk5VAb67vzxJgGTimg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
	b=n8Qj7ZMrJPM742vvN5yJzZIOnKGtDjML4Jndp08291ZGVavnoMkJyPdJZAPPU3od+LeJ
	 Ty7qY33iZc1eUKAuapV1vDbmsiWXNQ3CgUBAQ8hGtanfpE8oLP/leiPVDWIzOlCach3rA
	 vPI64LG5MbCou93WFHcs/L6u4vPvCjbhl0Zua3rmHzbxzNzLXb00YuD3srBo6zFmukpVs
	 z2RbMKvxc9glQ8ycVyjpqy4pltnTM8baisXC5NENbiC6O5iVPpjvWdMNlRNvJmbhQ8jDM
	 bIfzPNMTB9R+ZjYgvnfF2tDpbxB7D0MvYQ2qP/YdTpuZd4++tVFy6Pr18IDU2Utpfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCli3Fo6;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6388E606A334
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 00:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6388E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCli3Fo6
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1030706a91.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 16:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345974; x=1796950774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=iCli3Fo6J7RQnRYFDzo0mI4z8LsUKA7ooVrVMMKld+z6mBgvsEfKm3IKtt+glNj9dt
         6hL3+ldiK2sWHQkNdFPsRMAa245XBh6JIJL1lUHUYhlZKFAEqw1GmDsPFIqLkgEdvv70
         0QBkrZOT/r3B1k97jtqE4HjXVLljtI4yJbsRWAnM+hlcoOD6OiG87aZkm2HKVP25v2M5
         wzzAxUkMXIC+o9NAX32hz6Ucd0JdNiU5VjLUsL4iatCOS6X1RzhcpPPVngxbIon++pbL
         kCEbAmBeeh5BdalJ5imVDnsjjeAvoghdqwBYQ9WhCbpaIW82cTjrcKCRmf8PxZaG9GFi
         k//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345974; x=1796950774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=tYwekiNg43KuGAMsK2S1aZDpzMACrmvUz8sbQJvLY5aw95sZI2AIuxEUrkOnNAl1sJ
         4P5jwLW22qCVvKjAA40NM/uQl4KPfvUPd5qmrqvID1psO55lS0mYZtypmcjUgo6DJmm/
         vAtcH6t1z8n4hG/ZbYGn9vuyvN/CK+CTlLePoQAgJKnz7FDXWmDzNbTDezf4au3lmh4t
         v66aKIrnE2CUfJG/+E0JKC7NhV6rCCLHgvalJ8h0rVTNIn+9hm6qUbphZ+6JYiETabxO
         RV7AVVL7iSuChdZXxPv7xbDazxnlAgFgV85sMJv76VmEsMxSVu36Uzf/MO6UcujRyAMV
         6u+w==
X-Forwarded-Encrypted: i=1; AL+hErFZFwHZTSTFC8H+TkdYwzOvzP445LifLWCbJuyJUBrNms2jDxTmw7ShtlhaYixeFg37pTQsWmHzuXN2@vger.kernel.org
X-Gm-Message-State: APuU4Z8IKn8SySFcSwAMak3Zh/qBL2guOFl7NP+zZA1jYRJn8OpIkyZI
	7R6ItxDgXJ8++4pnQi+VxejGzqv4Hov0l/RUh/u1BFOmfKk1Jbxlu4wG
X-Gm-Gg: AZFdTZccoKR4R0teW+dbtfYo2pP67rG5vghFQe7nnhcI18DQgk28R6hHaR49wAJIk7j
	GIGw+b9LMCkhmVoiojQR9rdk5Ic9QvF/d4WhUATXONG5N2Nj9yoBdiTeeppQLPD491NEkJh9jVU
	W11TbUiZkSxF+S1NZtCZU8fpG49oTyQ9o0rstoJkDvWFg4tiXQIeySBLAHJSEd2vzOkYLgBx+wS
	TylY2MJTfUZ0GkQI0rrPVxXUSIrUht9THJj0knFVfebDdDfEQLnUFoAazM7V39xiiovCrmIKVGC
	HpZ9YOWswDiuOegrqWVeaZVxE0BVk4Va9VOdzzvpQ6URyGE1IT05A3SuHyWTDDsB5fmi8oBMgGe
	Uy4oBsDdrQOZIJlex2I+iGZAMd+AfDk9FiIdzbnWChBY2lsZhB23NnCibVA6751ZPqQ3vVdTd1N
	BeTpa4qaMzAGnyE4O0eEDWaMVi11LB8ud/Avi1enoQ7NKxuzHdDCaGqo5EspZAmNFxhQRGA/h4z
	23LjvYczEknTz800Ao4qACXjBJJ/xPe1nMmwSbR1E6sVySHpmuHlKr27u//vVM5H+Q1Ks/vKkOj
	qVwE/sUV57TzypPk72aIkNzfX/W6RJ8PLGl97A==
X-Received: by 2002:a17:90b:4cd2:b0:3ac:a6a5:5757 with SMTP id 98e67ed59e1d1-3b5e0619676mr162376a91.11.1796345973728;
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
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
Subject: [PATCH v3 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:59 +0800
Message-ID: <20261204005905.29740-4-idleassetsd@gmail.com>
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcd..49976c889f 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.47.3

