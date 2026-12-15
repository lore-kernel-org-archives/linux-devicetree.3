Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376288;
	b=UjEw8tobQixQper0k9B7hzmMWvlMzM4OAII2FM2U6fd8DeF0fqWlQOOpEa3FsI9EAZYp
	 gUPJxfWuNI2S4NXBR7XnPUftqRJWgEDYP5CNkDFQy10F/p22NpTiAzAlGITuJSl9eFU1o
	 xj5FVgI0Hvz58D5APE+6QGMn5VAVx9Vg7bmP9lCSxtAJ23yAR5psmCdf4joff94HIkfq5
	 DB0732PE62f6663XdojBUX4EHRAgj6vYsmJUksIBRWn5BHr3mrhwpypEEteCXvq99KISS
	 ngJJ5xtk61XVS5HfFCNxUzsR8Wawo/J35xoW6KMt30TLVYA9uD8ufhkUwyPv2tzb8UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
	b=CqbtDo0C8cfGNQn3GG2zUZpdQ12s4gxiraRmQTNw4dCKpJhTtypL39IOQ/fa8TgTRMy0
	 0zQkryYPJtmo/QfpBJFwV3jNAQIJGQ2tmACR0lJZz/51svNz+9P72f99U7EgUW5JmI44c
	 EdeZCIlXNFrv8So7I6y9CSusG56pA5eMv/Ji4nt0wFHlUL7JDEhUzp4bhdU2xIQsmmkGu
	 rzLzsGSJP/wIX6OpaDesxrEZsy8u0Qx1FJPmSyTvro9XbEy9Lg7fJtAQkhmgsvhD+b2MM
	 Qm6oaVTcclRSdmPHDu12GPqLt8kSu4I+bhBXbVtokHNhC4YYWVRSVxa4xNg5VHTHGwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4EE13lC;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305C8606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4EE13lC
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3aff917a861so11974701fa.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376285; x=1797981085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
        b=E4EE13lCNYW3PCtHu/FGlDfFCc0R5c9viO/t8LQfGiCzKu6P+nyxmzRsBB8uUvs1ky
         owRQ9I7z5DBX64cBXnF7B+Wo0//kIQxleqsI9AHPc5+oIbUNRonWeu7/zLpwXcH2lj7l
         d8huDGFFc7Vsl1MKcnu97+vGutYQheXkSoIguOMLAPCKpEbkpgAlRfk7AxXydVIRStKr
         dhlqOvxgxJ5UmEa5c+O392KYa5M8HaVlFs9SU+vjsNGqWuGuqxDXCobc8q5Jmg1eALCi
         JHD4kWfZqqOkIYSbc1pzS0bZ0/VIA7SqMGCaCvh0is7DpUuN+iwQmX9H5RahO4Wcn+yE
         mNgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376285; x=1797981085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
        b=IgrxvUJ0IcdRoHiVJZF0m+IHKsKFy/62UKMGOsk0zrROwNL5R4+lYd4izHHY12vg/4
         TCuP04ubhK07QyFuU8z/ziRnXOfrvSXGEdd4efx5OvGNKb+OjB+hUF7a2eD2vWPZSn8M
         e2+/I2tcJgu0/csPRMdMbvz3ooxpXp3NoPVD09yz3WbgzTxeb3xvTdnS8CEdLuvy4j/6
         npCwwN7C6txz0kBiMrxRlgjdheUMV33+BXQLbQdd+qifSD14zlX+scl9SMT+LcYPc1Ev
         rVaahcXqvF3+KI9X/oBN8/I5bOgwiB0uSA6XFtryG6aSRrkcnjf0to4MSD0F1qbFGjGI
         Bg0A==
X-Forwarded-Encrypted: i=1; AL+hErEYyMQ+JhDb6wTDqRT9536yztuRpGNEVEpf7xtqwFSzN4OH130LpQoF903PywnzRLUweUF45mMnY83M@vger.kernel.org
X-Gm-Message-State: AB4q+uFg0tnUv3wrz3yY8NJ6TZRNOJQN6ycu7WLqYMYDk1kx7+F9JJio
	uAvZuiThVk5tSU+z5ujUE9sI6VCrBW7aiGU0P4K7nbjnRv4H+z15rbnU
X-Gm-Gg: AZFdTZcdj1ax6zwP2ZZHIcCR+y0oqaejRYPFasEWVoqWAFB0T2tazYwTKTD1IGWrV+l
	j/OHyKKkB3tIO68mZiuqZsd4GAcE4cpXBXekSfhZV+xh96MzBKVXrO4WuKFICdSupWczNA6vdT9
	NiKg15atNYgR5tpS+4pr2KUX53uZadGRBN14cxcv/e0J/DN9Kbdg5j4BYYGYxPtTvS8z0sO/bjd
	9Qn6yNM5upL7nw6iSdf85Q6bZtNXHLT7A5A93izDBe1uRNwwSPYDnMNNMuHgL+jKgJIS15Oz/Ey
	ObohyLl/yD2FNi3sT1BdnuT5VrvJnHaJTs9NH0CNpAGIYGvKc/95lCi96cCSluKTjZ4iN8Axo2f
	9FMnuOOHosJPJrqiLxeM6zkdAWFDsYv/D9WvIEQ1KRaS1RusM/Mwv+XkOPYpgv6/cLTmphuQH55
	NWI81oBMv2o00F8oZg+v0BxlSyG7shoPAa2OcR46TTWAV4qQwrsSusFKSsSWe9OzxGIgQIc9Vmk
	LIzVbjnN0Y7UznLIdtifIhZumJPRYeoy8lXFsvQpQy9rcx17crgE0s5z2/XXtF86PPWz8EQQwNs
	1rVGt4uZgKdxj5IB1oeNH93TxYNWNF/hJ2VGt6wRJ9HFdCvBam4fPlG9sf9ZKlxIY7zUyC011po
	EXNaLAwINDoAsJ/Tf7pN7Evkyem52fHK5axA7zW5Jw9LKNwWBjr+nsPPbpjXDODR8N3PmUdDV59
	kkwnqUauQtaw4ZOLivG7Vc0uNIVKO+6zuX15PaeRJwlMX2DEiPVayk
X-Received: by 2002:a05:651c:3612:b0:3ae:25db:8a10 with SMTP id 38308e7fff4ca-3b9c96ff4c2mr2602901fa.18.1797376285112;
        Tue, 15 Dec 2026 15:11:25 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dee80fc3sm1746431fa.30.2026.12.15.15.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:11:24 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
Date: Wed, 16 Dec 2026 01:10:17 +0200
Message-ID: <20261215231018.168707-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215231018.168707-1-gabin278@gmail.com>
References: <20261215231018.168707-1-gabin278@gmail.com>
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

Add the Tianma TL062FVMC32-01 panel, used in the Lenovo S5 Pro
(lenovo-sprout).

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../devicetree/bindings/display/panel/novatek,nt36672a.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
index a2222eb6add0..05fc1e350206 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@ -23,6 +23,7 @@ properties:
           - shenchao,fhdplus-video
           - tianma,fhd-video
           - tianma,tl060fvxs16-00
+          - tianma,tl062fvmc32-01
           - tianma,tl063fvmc43-02
           - tianma,tl063fvmca01-00
           - txdkj,txdi600yanpa-43v3
-- 
2.53.0

