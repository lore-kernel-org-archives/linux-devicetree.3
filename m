Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949950;
	b=uvATPlD/yAv4tbfIK6+PwdPlVLS208qwB4hdpZyww+/bRsS0yR1KuXNwakN3W8LRjDKi
	 AURcznzXPs2LlvVdxeEDTRPLIZeH3H2a1uUDNAIAJC7XjIdAyxLqwGjtKoUfHm6nxXNQh
	 cQLmXJyPmGR2niM3y+t77Q6ccGcGE0lHpg6YwlcRWuiVeL+ssxj+d9cX518+GpyKeuCFN
	 s5fdvzYhLWTUFFbj0Rnm/ZK18wCOT5lIzjZxjSoRzwH2wOAlEOkqrhsoxu3qae0xNeCYT
	 Et0vqBUfLbBytVsZO0+v+xNGULAhX4Zuip3OF9MBf9xvpZkEa7X183n9cemt1ThrUwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+2SAmAWuybrMtJU22ZbE66ubmu3d7miCHEm56c76iQ4=;
	b=zigw3QF+1H6dM6DD8jXrHr4Q2WPauSMf0xRdmADTdUjLRsSbXuAgXDveYYJh3ZUA3TGe
	 Q33Guqx7lRaDiUN3ydyp3Z9UB+Xafu7t0gdpYqbdtK+KNkLRwwcWLmSvA9eESvmv3B39Z
	 ycK/duSDxNvJU4Yh0A4ArpqYRHC2bbzRbNppEnwr/Q8R/BTDWHl5JMbHKPnvHsbXNxrMh
	 oOJzS75KdhK2I9mjnRRuUhIwsy0HgaXaj/+dr9B3CkWo+WrUAI+7eZ5HBw8xm7Wpq42Ss
	 GfKrh3YHPPXKaycO1ABmpNvVtnkVMjB6ZjS/MSsU6qxdXSGvQ0lpwADHMjGVJIdfz2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Lzfh1wVp;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741CE60A2639
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741CE60A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Lzfh1wVp
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50aaad19fbso100895166b.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949949; x=1798554749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2SAmAWuybrMtJU22ZbE66ubmu3d7miCHEm56c76iQ4=;
        b=Lzfh1wVpwJGBhhuAEMPtVMjGeSMkYXfxstb4JJ00Xf1gRHMTm2n7P1WumXwbE7lkkP
         LBY4n1ecepC4U+CD8JCk04vOok1yeMki37aqHBjlDxsiorS0PAJoI8GDBaulcAA6TuT0
         h3z9a3Ca2vlCyF3N0L1upoVDEOLUM+knQyVYrPyPzSPKx1lzpNGHSILml+6+mB3sbAxh
         95/h6JCaXlb6okRkv2C+cuDbi5Tc1PpqPVqWSbzmQKaohZTD9HP/jNNVU/lLXpIKBcci
         UAymoc+49yrA3XfQJLk9JRmrXGSKiHjUfByx/DwQ/gnvIKPK0rsZjlggDjuvacXk4mLs
         T+kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949949; x=1798554749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2SAmAWuybrMtJU22ZbE66ubmu3d7miCHEm56c76iQ4=;
        b=ONnCaqmFE77tqTpKa3dtZkHdEVbzXSDoueCAQqdP3RBg1JWg4KNWbgXTTprsf79c5b
         ooRAZ5ZXDmCyIQYPwycLa54DUJbVkaXas2cnEFhQgWwMYSybpmZ1gcbmUjOjn5DtxzC/
         Pn/nft/nf9CYP7AJRGHYrcQKpSGa6vOiylSX9rGJDO18TxwEDla/TgOMLEIQrtkxjD/F
         ZvHhnLvItcAuk2afSlup/eqWzw67QAbWOEJ+fwquj6uKBomlQIabrHIb+O260QJPN8HJ
         v0q0QE9fmlvB4whU2kw4JDiuV8Z3sCSpqFEa+8ZOIO3taQmEmXQ2rFKtihMltXmOSMsx
         UQ1g==
X-Forwarded-Encrypted: i=1; AL+hErG4UW13PEeKiK6MmaiDL1WZOfUnnlifgBbuIbake2+SOpFwWDiq7CSRbgGBQf2A2JrGJWXlPjNXaGUf@vger.kernel.org
X-Gm-Message-State: AB4q+uEYCBF8w8xZCo0hKt0FUno7P9TtWhORTX4HhuGcqcOyI6tylvps
	COHjgv6DT48026ptKmq6diszhKimIwBybX9UTjHGlKRWfO7bLGpo9p5MHNTUZbvlLhI=
X-Gm-Gg: AZFdTZeFzpxqfUwYqhKmrm58n5NuvIYWOO4S1DLWRr8qvKZOV2SSTUlRMy17V2hcH0j
	CPOKD3IrUm5CIitmnhyxZyaFqehe95h2fnbwcZwlwCoITz0w5MMcZSmt2Rfl4ZYklJGVWTkn1M1
	3ujDwJLCGjzGTKsIOi2P3C6km3eeIaJnOAKZLoob1LqiQz5XFxIh6YSQkDcUx6BG625Avpeao4d
	PQXn/fsl6nzHL1Ln7Hcd3ODOO6CA9wCZb2z92brUoTWvbAD8dfgRid7xtuSkVLUfP5YQFsTnw4D
	2Mtt/KMSgmWB7EONRrA1cjEk6lhvxa7IMb+O84rXaBel8skCGp7+tlKy35VbDFghxLXWNXjC7gY
	Ir4ynq06Lr3Pl2sR7v/msL0aNsfYuwhvIhPV940lCw5wFNGDUOfsnOmi6rkdsVuuhaFm2FDw+us
	l8GKPk2ZKZvevzXYebR1qzGeiTrs2cHMoTp474fYEoi4B1DAOADwThZA85vBioZieApcH4IEZVd
	oWD4X4ZBv3XhfAOT2X4PsMF8+chmZtMQ+x2lNkYR3rJixI7hecBm9Zu8Pc2BsNjoI2WfQM8/pY9
	jRJqZwc2o9Wyuc824RrL4CxcnV3HiS/ecqG2dsoQvURUw4JQVxPCkbIRdjv/AJZAlwf9n+nr3dZ
	GC/GSAyC1N7Lypnfuh6PsUMw5yRjE
X-Received: by 2002:a17:907:e8f:b0:c59:b602:7c94 with SMTP id a640c23a62f3a-c59ea81622dmr155886066b.22.1797949949032;
        Tue, 22 Dec 2026 06:32:29 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:28 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:23 +0100
Subject: [PATCH v2 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM
 bridge and SPMI CLKDIV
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
Message-Id: <20261222-px8618-v2-8-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1110;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=zdYg8+HfPlgwYB61fls5pY2mgQwkHHYAGGsu06MvQXg=;
 b=w6vX1xwlFE5ar896G8JmHPgCgD+sozSIMCt7t5Yx9HCeA7YzP3rihEbDWTP8AorBR4HrCou8o
 Rav0GzQBj3hBtu9hPYettoUy1+qP3qLV9QQZ/W2La0TFifVWOj59VxD
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe. On both phones we also need the clkdiv driver which supplies
the input clock to the bridge.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5d5be8e01110 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m
@@ -1506,6 +1507,7 @@ CONFIG_COMMON_CLK_MT8192_SCP_ADSP=y
 CONFIG_COMMON_CLK_MT8192_VDECSYS=y
 CONFIG_COMMON_CLK_MT8192_VENCSYS=y
 CONFIG_COMMON_CLK_QCOM=y
+CONFIG_SPMI_PMIC_CLKDIV=m
 CONFIG_QCOM_HFPLL=y
 CONFIG_CLK_RCAR_USB2_CLOCK_SEL=y
 CONFIG_CLK_RENESAS_VBATTB=m

-- 
2.56.1

