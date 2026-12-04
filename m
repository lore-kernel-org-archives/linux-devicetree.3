Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345970;
	b=SPSuqOcBsoRYd4MAa/YfcmQLdoLbrYQSVbi4QTJsO3vk8meI7I26FXshf+OWbFx6HeBt
	 yTrqWoUNKE+LTBRYrMjhlC9IbPGzCx03ltrrnJl5fFSSsIEr0MbMcQ8uYhKfY0haSy/xo
	 t1xI1B/GdJ0qWGtaIiF9S+Xnj6yE+PYonFWQuf+PNwPZl+rAdC+kdZIvmFVAKnFcpz7NV
	 2QBNitOK3vXWR6ycWMvXtr9ko+PKcdqYXl9TShq6UM5FeIa0r8RuO28x+vo/0XH++7NmB
	 4O1dCRVO3iTVv5mIvISN+OdqucsQcmmJdAKeyR+Kpcj6fFVJPIqnb82hSxR5/psQqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
	b=TVgaT0t0TTSQ0e74P2qV8nBRCMdDJ/SrPKee/2hEr0sWU4PKf3TzZBW0T0pc1U5IJ5tR
	 SrlkAERep9a1cTZYypnmi7xE3b9PdsOtAEf47FrmJHWK07TGgY7a/NFnh96Rw8TEdxsYp
	 vEh7RlisEDMp9w3DlwLFNG6RQ7NkLr8cfglK3cyDrArOK0HjMfIIItnmoqbGqUITgkV4Q
	 NyYudhRn3yCbePKXeFwiHIHykY0/R48ZxXV5dyfDomIAwVmP95o2SSdckb3xK18h/TTqx
	 bUvI+tCYFgHE9EvWv4b3kEIbdQsSmr03yjMz4hCQscLIibL5dUn+STrBf6kMQTAtOrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aurYJr5d;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A6F606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 00:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A6F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aurYJr5d
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04e3bf46dso4218585ad.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 16:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345968; x=1796950768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=aurYJr5d2rj71qF+O/dRvvHWT0C+KeCBVaSnZ2Ta0OO8a9buYwQFBsrtitviauqjiF
         2gfy5wJb38qpabQi4vegYg1fBsg+PytUUhrg2qq9p17P9d+XfLrynXMFzR+fdgf6NYW2
         42HQblZJdqUtC+J9kn6qgR1k+VwHV/hC0W/DTp0bA9saU5a7kaGaYjnBSOCubRq0hSCI
         G/ok8OCOT1W0CTRd74QPXC1mjFYxFUYmWFkpdBgf4UZ5IMi626H2KqZdFT8lpNXfkED8
         eg4Xg+FOKKo3UsLejwgPoIlkGKfNmJinDhlEHWn6gNW2c+lOCBfSAjEmy4hU41W9CGHu
         s6cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345968; x=1796950768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=QuRINU9BqWQX93WMJfc4d1de7IuxOZu+TVZxP8/OcxBdcHi+pjdkWRducs7/dIbq/S
         bQqBzKqr5SkwSb64B6YtfnUXcNyW89h3XTe/6NT0fwC9SAt4rf0hgGC2VY8jW4s454/1
         YhcHkKbAXZ6G4UNGHa3O17Re8mTr46mXPa4ap6QbJql8wg4UUvLdVfT84Ufh22aSDSgU
         vg5s8f5abj/8CsjYtt/f6zh2Ya0Deof4aGo267T1d4k0Q1wkh2xnK0yrQmF2KQ3vzYua
         CN99jSozTKcAuwxWChmj1PDs3NSVEQedcXF3PZ1hzFA6UxLmgpCOftoki+AakHQsSX2N
         0Zew==
X-Forwarded-Encrypted: i=1; AL+hErGwLU1Z0vruiJx7V92rx16xithOpae7M6JvTnA0mLtrnkJqgPUVWTJWSe9EXyipvTPazKBX1zX94Bma@vger.kernel.org
X-Gm-Message-State: APuU4Z8R6RW76+LG4d1tPO+3TGVCO5G7xiMKkD6vIAeinpZqqa5f8+My
	k7px4bxvpDT+qTFsr5hYtYGa+kmlqNlOSoYOiHSUsbem4Yxeu/vWzM81
X-Gm-Gg: AZFdTZdX6eB8v+g7XAFhmMHx4LgTIA4wu8rizFncho7ldAJMXfcSnzdYncflrKfMdJj
	ZnyxaVJXxKsoaBu39dp0DNvbh+DT3Ib6TIYNGBL4Ce1RXZNqXlJ9pKEz9xCaglzOUgplrQ5EOER
	w3zeOLdSSzo4jopYQYrGEKPIf5yZZ6VHhE7o/Zr+OYMWeXfje3pZVLEm9fKBUlnD8OnuICU37fK
	mu1p0cgcFrFixbbdKnVLYNqQP/sezdEttSxtPbEaXFvhgSflJTeXahbMruHeX9X4rPnLa1jGeKe
	hsuTCmPGh+jtY/7yWPHA0Ycul/9g+huuvlvgp9BJn/+4U0JbtMuTuILSvbQwdnLCDq3k6q9atRH
	9S95uRWe3f4hKkmwLb4G648DR3n6FpL0fKw3hMkOL7l/EhCj+ZldM59BaCW1TwVPwOW76XO0iPG
	x/S/Xj8W2iuwklQKyWi1Fj1P3TCpTdq/6MjJdhz5c94PiaXuuibstcxO5Z167Hvm5Q2zKqoSpy8
	662HDlENwGV831I5D0XmhRRe8hEOuJIJRVTHISJffYwRSeNGQOrSbdo/GzZv/K2E6SSwKnrIT2U
	GpI0g81mT+ylOWVGc4PhOgetbmfZX0w15QY4dw==
X-Received: by 2002:a17:903:2ec8:b0:2ec:ff7f:6f8 with SMTP id d9443c01a7336-2f1ba23c31amr2760695ad.57.1796345968356;
        Thu, 03 Dec 2026 16:59:28 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:27 -0800 (PST)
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
Subject: [PATCH v3 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:58 +0800
Message-ID: <20261204005905.29740-3-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70da..658da1fdc4 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.47.3

