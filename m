Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157575;
	b=VEs/6FZgu2seDoKCm4ipoVH6Xo1Q/cOf+r5Pwlk/LUfglkjG76tYDz8DVJnIBh7TZxMG
	 KEvsMwy37fnf3Lb6SksUEP3e3iKlJQqXBrd4TVx/ApiHi8JHImeKw2+xfAIvnyKf+O9xE
	 IQkRoSbXLmWBrLi1gtUXrQ9UDZrNqbG2dQ8n+3dXWtLld00CHf7xLkF+JE7146hwuy9rJ
	 yRKtP7qrvf0z/VAD0Ws2XcaITqWaagTiLtA4cCFbgIkuEl6GoZEL3zyrrvR8tej+bCgrv
	 mtWvptiNjtR7y8OseuadY3UnGb5SmO1oUOyotRD+nLTSkpghxxXlY9Uv3vmmQO0qObg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
	b=Rgg/J/ZgYUy4la5fQg4jWrKj9uyiyHOrlUZGRvsmPozXrY0DC2NvQr1Je4vnwqxtW16y
	 SfCuOOhsBGUnRf/37j195nHC8eBTXe4WsAHnrVP/9DNQAXBH2n+L8l1ORvRFfwbuQ4uck
	 J/XkMUOqgXYZPNFRA/52d2d9w2Wk474HHo0wJFsT/wwan32ngs1MGtElFfdoNT1wjZq9u
	 bNnFBeOSCEPOgD3ebnI+QL58bU1yW61yhDS3iM4KwCPDKzHR+UefWCR1bn2YJPupClsY6
	 VIssOm6GQuanW3+8FjO0MSEa6nO68WmYoCYXUJpITLPD4s43Xz2v2If8D5hs35TSbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E7ixPYnr;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF344606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF344606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E7ixPYnr
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55abbe80d3so408248066b.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157573; x=1797762373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
        b=E7ixPYnrWydD//ldrR/9ty58fhmTKhFLDLg9we7hjwxiR62SmDzpd65AUm/IvsR500
         xI5dwPmCPygJYCnB77gjAXzizDq2DZIeSIknivx2HVt6oXNHarslR7nOQ6GmxwikH/Tw
         MT41rl5QGyS/jpXf6VHOiLsS76/6JvuvNMx4fvoqnuYw0wnV3Opd6sq0dEa8fQAeC2y3
         SFXmSPFjP8NZjC0Q3OGukyGVA1AAh+de6+IqG5urtACimBDg69R1SDPlkxBqcYic2UWP
         /RVcb/Ts+Eba57tecUPAqmkJBDdIXnXApYPTEUTNbmbMl5Sf8cgVua8KiDqokhRjTZI7
         XNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157573; x=1797762373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
        b=VmHo8rvvR2CBQvx6zvCzVz5nuzvwnmo4TbF3h8aapD4ODzx6h2MH5pBZZMPS457RA7
         YUXLME7rmybuqCnCgvr9LHz0vGddw/XHRbeLLcGfJc02SCLI++yhbG7hsm3wES4p4zDc
         C1MU+ElDsLrQ5rWdD6ff5s46Aq2T13AO6f3Oih0B4EHS5Sb7QdB4xy8EAiVx2ZynrGP3
         uifeS6RCWGrArLQTifO0IeV9KBrdZR4Y/Cau5XCKljb+r2fubOr24zuPLgLI5qNHUM01
         qqxmH3j7Y9VR33IcKU7BNfiOLg/XB/UKVX92zqPUP5P0Yr3HF5UWzPKQckLYcjtTYDRI
         C0uA==
X-Forwarded-Encrypted: i=1; AL+hErEcLDrqdZpe6pBhBiWeLTJgsqKxcGrdp35whQcu99IXpD+wzTEocO9uEDf+clMUSPRUXgIopUYekzoo@vger.kernel.org
X-Gm-Message-State: APuU4Z9qTMA0tR/g+2enf2vWduOnjDBtdAHzI2JXKoJ8cYz/BBXw65+J
	IHsRTD7vbrXQbbTejkqtdVZbLmML8FpsGItbOIyPYmXzLGj17Q6KHWn1LauUGGN59Ns=
X-Gm-Gg: AZFdTZcXf3cAWWEcELIoFgWQFAKZjGwvhxdh47o3Ccf9JROsXTugfw3DsXcoFCOI8KT
	P2xDg+CS7KDbMLubarL/S61YNhamwq5lHPOze7WXpz8lgkXq3KBKa7mzKOtNQuCNnsOPY4oqedP
	+fqJrT4afrxZ8//CLc6enJ7YXF7Nxj1iSWFLZKHrolkIKJU6a2s6JLgKEiS4IjqipruglyXZ9Do
	cW2dW+Id3rEaWOhXxGTgJeOueqAPlst8o8+lAYoiQgv1k2V5AYL/f9pY5ERiK/7SoxmRdc2WPx0
	PEEY9dF/CJHdP5FEVbwV75xiizXsYQCG5Dz93RCSJWGCvdHxOxcXRiJx6nVh1XGurNhlz3f86fO
	LZLso4958/u/svaPAmNSBtV3oSiIPL1SBECXVsb3iJc/8gG9iq3eDFSnrFEbflX9Vt3GRGUOaF1
	2Pvr9HKDn47FHyrNViDkyhcv6UYba7+ccs8rdsOR6pyf+Uk4biWwOf4L2cUzW+MmwUkzThyQv5n
	4T3fKKVCACrvNmet1hz07WMVkDvjGRpIfmZynfvh07u5+uuKDQtmv3S/EqBYjf30K4uwxLp5cGu
	JyLdDcPbMtjwtpyhaQUxo3be
X-Received: by 2002:a17:907:859c:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c55ed9572abmr216626066b.4.1797157572873;
        Sun, 13 Dec 2026 02:26:12 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:26:11 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Sun, 13 Dec 2026 13:25:49 +0300
Message-ID: <20261213102549.870390-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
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

The SC8180X DSI PHYs at 0xae94400 and 0xae96400 are described as
qcom,dsi-phy-7nm. This selects the v4.1 configuration in the MSM DSI
PHY driver. The downstream SDMshrike description identifies both
blocks at these addresses as v4.0.

On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
the CRTC was active, but the panel displayed noise. Selecting the
existing SM8150 v4.0 configuration for both PHYs restored readable
1600x2560 scanout at 60 Hz. A probe-time PLL lock warning remained.

Use the v4.0 compatible on both instances. Leave enablement, supplies
and the panel description to the board.

The visual comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
matched the patched Qualcomm tree byte for byte. The live DT showed
qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
and enabled at 1600x2560, 60 Hz. The second run did not independently
verify the image on the panel.

An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,7 @@
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3253,7 @@
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
