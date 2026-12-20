Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790005;
	b=EIlekQyz8Lp5Fa5tFYZzSlw380yh9L8AXKRInGVLTW1R7IXP/GktUCM9PWnydWJqWIjq
	 NYu5hF0yfd7o+RTMjYK1Uw7/FIzLJ3cMQJjkm/ewiTHkGViDRWRyTUn1Z9GqSrQhqb3YU
	 v8UAeAb72XlLz0SbKD7VpOFeTveRAelwebbuIn5Stdb75cZAEZYRz9QcM6bV4Ne6XxhXR
	 s49dVp1qFkjV9V8A0yMOHm5GWwNJ5LemLWMYlHD27aj2VoT37OHX2MBhgk5w/V24I6P7S
	 CwmC68dOtVAb1535CnH/jXCIVT0Dj9yj9otgfo8OvgIOA5YzlfMB7JKpXTFwRffgoSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
	b=bRv+IUnMP3+9hJxf9fqicZ6fZ5qH1h9CcnyQpXDHkm550mUt3wyuy9zPng3X/IZgsfHu
	 M+METZAmP8PVjNxgcLmQC0crTe+vz1C2n4NZnVngk0+uRhb6UUKXkn9b+mwUclAGlqagq
	 9fdFqPirwoGYvHao/CcCN8wEXxRhCePfnSu4P8N7Cyr8z2yrGV35Sa7jrPlRTYZty9nJm
	 /OYlXI719nYZc6MCxT6VRgfaxnar5PRO0D4e/jBDdyrYm6kCMYJG5eIPB0uaUv7eOckbP
	 bwQq8exhoeT/tfGwu2+l/o99H8N5ZoGZEz7rjDUdrmLbCXHYPiBUyhcyV1d26E7JIaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F76F606A685
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F76F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso6591995e9.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790003; x=1798394803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=P0Qateq0aRb4S2enVNYOeuKsLuYROYy6ZHybdjwubDijeHS5Sims8GMNbItMrTfvu7
         cfKoNVwS5OWcRXN1wgBd1B2Win0ZSXkCQZK8o4nOwh0o9UvVk/bbWTGZn6IAFJta0iXM
         lvz5G8ukH45jXiS/5tIlZqDf86Xx4WhXpVhDb6kcFJq8wg/fcHVKtyJs5JOeBUYDBDtQ
         Vl3Dv4QyE4ltAVHRjFvjwhTdAsC+FwaJ8oUIUjOdEAqKLGoSnt00Dv+wGhNqi0AfnSvI
         LWnhWUPWNiOIUJYSSSlNGntFDX5CaOtK8f7Q/HEp4tBuXz40jxXQMK5TENy0dI47ZrBg
         zNLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790003; x=1798394803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=AxjAeyBQZtEtA9RZDiXbP4KN8qyDisvDaA1R4xOb29Pg7nTvospV/pO++9ETPoAcWm
         O/NeoWZDux+Yf21dEAqCwvB3EbITmijKyRGrGQB5rlgju4ePl3RT/X+AI7uqX7x+yGsk
         MmiOzJwW0u7cogsQlngq8WujwVh2KIKLvCNRgnSaQk0V3sy8lBMEoe/01RP9JEddaa64
         4EU4gWUmQxYtX2pRPWIjlbO5p9+h9Szga6SU3jN3FeOKzrfY8aVVf5yuZ6ljKy8a5z39
         7QjET7BYe12+5eof42XogXRrCCGp61d4bBtX2k40Eag8nVrFz7qWkANGzMhSn26WDQy1
         baUA==
X-Forwarded-Encrypted: i=1; AL+hErF7VCdNZQMzOgOpG7jvnl5/vLgLlPs/VfVQpii6DQrdUM8B8GQ1Le+bCQzO1A32MiS910b7Vb0N7I/D@vger.kernel.org
X-Gm-Message-State: AB4q+uHtjSgSoxGD+lnt1BSZQo01VH2Uojjp1gX3V+rgrAVz92ayE+Cw
	iJsnHtowZ+9DGncpayQQcF/FVT9b0Jki30tAsI1wogaSDbxa7rFljFxTnoCXwA==
X-Gm-Gg: AZFdTZc/ZS3KG/bkTUsvxo7j0PV8ShqfF2ROhPEwrkAQ2uga/7NE+QU8DK5ZAnXpjf7
	rFsbfolhlwiWvo9uNOzfVY+zcma+QfB4aZ7cLgO0DRChMW3Tboa0HEKn9J1lTN6/DMut1AsepDo
	XJhbD9UCdOb6fFhYPDG4XTY2tYj9gkh1oFF7+TenGWaY0/BPunCqd6K20Zo0OSeFw9Ru2ig29cg
	t3NZfOj2UUZ+A2UNPbUsxY8mwwaYdsnwvsVWi4ddnJ+Y+0hUeZqpzssdr1BVR13Oh3vMsMS7QDi
	O6ayD6cCdoHZNJi7pdOuBbJl1Or74hETQqH291jRbCD5qjUHVx6freLa338aAQulkmWyRf2h8ht
	HIiMVwI6P6PjXGWYShYQHnHMrT8o6kSLlux3szQGUQn0rMMgbb0jTb2cPNHYJKi5XYO2sJ3rLCr
	EBqQTyNSksVDhAsHl0iqwggydGbxC1a1ZM7xl1UQayeimZrxuDnKeNQZSzYntY3UV1JOXAFqXGh
	zK/H7DxxE24ur2NvCAeFQfTnn4CYzWZbWGieitJlhb7CeeKU0XnbVd9BAY+MKNDSXbG2TkPa3pA
	6LaiBmANgIkDk8ONLfsuAHucVDm8CJbvcUvZmNx3rvtbIU3Rn32a81mHVXHs9VDWP49W8QSzDUN
	wNPzWDvAXKdJs
X-Received: by 2002:a05:600c:6291:b0:4bd:9cbc:bd0 with SMTP id 5b1f17b1804b1-4bdb28a73a8mr83177565e9.19.1797790003033;
        Sun, 20 Dec 2026 10:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:42 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:37 +0000
Subject: [PATCH v3 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-t2n_bringup-v3-3-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=1187;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=x1qdRDWdz6lmMTNbh8Uyod6SX6tjKd92YUAtUA4Ib0A=;
 b=JMmokaNN3y3pPhgiJeRAOL8V0ErGg4S8ADcKuujGx92GYIVYxk8ngYE/iRMr4HxjeWXdvRewz
 8Kp63ijW42AC9dog/dtGKXwCM+1Pbv080Weg2zBgsOy6icBTsPcSV+W
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

The RZ/T2N shares its interrupt controller and power domain
infrastructure with the RZ/T2H and RZ/N2H SoCs, so select the
ARCH_RZT2H helper symbol to pull in PM, PM_GENERIC_DOMAINS and
RENESAS_RZT2H_ICU.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- Updated commit description
- config ARCH_R9A07G076 now selects ARCH_RZT2H
---
 drivers/soc/renesas/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0853fe4919aa..d740bc0af717 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -402,6 +402,13 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	select ARCH_RZT2H
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

