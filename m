Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436239;
	b=obm/lqKRJfGJdEdSIFoz2AY5qzHelmDWB0rWrrClN0nVb/A+i7eLsfbUHsC8V9mNt5Ro
	 0cy/mXphVJxIqgLw9e52halcLtVWLCT5r/OR7e63KPqv8dz1xWWCQ4Ngmr85RcFD1ANSI
	 6Zio6wGc2rIvFao0QWBXbtaEO5nfmyXHKky+laZgtuc09XBRSIfr5aNGv763/l+kPn7XR
	 aO66rGBW1YzoWMtw9W+gnHHqE2gDWo+fC17Vj3BJSMGGeyvEmEbYR9OyUu0nusDv2VzaX
	 s8ghl07vAokQ1Bh+KJYp4Jl02n53v3rhMu0OqmriFmpgjetOYCmuq+idyPAWAn5scJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=S5c2ioaRwSdD1SlFvddSihT8ayLDStT4iwsGLoQ5i877WwqPAGpW6wO5bvr/R6CH70nl
	 e5skhsQDbPjZECeuCG7yI98buIWwnlGL6GuXsfNJ8iyi6HJrDBBDIekoN//2OIb/CHdPb
	 fmMabpU3LVQZw3G79d5jtvcQJfa7IfkpDeJ+5l5KsFWrrEvfvi7dtX8sbAXzC4wzarzOe
	 MyIeyoB6Co5QY8LIwPBm4PLGXvKZp3m+m3xxHR5P1b308wJo7oUPO34Nk88pR73TgjbRh
	 OnyAPepMFy6soa6HD3rLvGyyTgJOtDgQjB7WHFlYYbY+lPF0/XPTl/SFOGiGEdrnFjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX1leW20;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F2960A2616
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F2960A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX1leW20
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso19539451fa.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436237; x=1798041037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=ZX1leW20UsU5Zt91A2OXBC3uHtLEIZvt6/Vv13ITITOc1UR7IkceHx0l9vFNe3Dxl7
         xLgHpGY35+QmD9jQo3T61F3/112wuKNe5lAPZ9Mou3zbVKReJYGo1Bl2J2a9Tu6/VL49
         WJPxOk13UMMSox72ZXcbt1TGMcEL2H7Rc4V3jzzNKOcX3fyiq3blsQ5VO2FiC+jSYxHS
         au1IvwA/vScDbBkJ3Uy15+TfzyXRk+2/p5+rgY1kfv5pd3NqQ5dVnWfO2/RIgY/eWCot
         zmCcP74K1aHo9k8s3tgd9wdW8Yf04fzxVi2aofGs1E7NUligAjAoK1NzQbWyml7ao4Oo
         2Usw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436237; x=1798041037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=PpXejy1YRuR8GRUK1TFvgJZs6eNwagj+N23pdDjEHks8fVajccLSRviTlrhzKilmik
         KChufsIqXVUOjRiredojgddQR2KY6Kl5jszEUG4ifGGFTdBlkWDjwjGV73DXBGo+dyGH
         Ltyoesn1yALwmm7LtI5sQdFMmFGfYr5pcrq2UwZYGyIn/GpcGchJEPIEmnifsFnb4x/f
         jr2VFqOIJqDebr/Czk7+dp9ezEggSkrg4w/d28/mot8MSZ1bhITOqV03ETSgEWg1e1Uy
         cYkVrm6V3d/OT0chC13kXik2oPCO7RqLBdbvodzcLy0Uhf1drmL9CrRepgG/38by4EYY
         9WsA==
X-Forwarded-Encrypted: i=1; AL+hErHmcJkX175phonasYW3xNtZRPT7b3k/CkyusVeizLN57H2iygHxx/25rQl0Yl8ZvwSFJ9vPisQfP9sq@vger.kernel.org
X-Gm-Message-State: AB4q+uFSwQwNELuzaCM8X6Ns6nQlUuVDIQQCKaL32QPLDIS0pwfca6Vg
	O7+y1mgqh3YM0shnyQtlQ266pmxCh+3qB0kkxPOO9JWjj/r7oHP1nSx/
X-Gm-Gg: AZFdTZeWLWSfg/RC599BBmnf2kDENcHti6kLRKZASVu6br94/TgXQ32wlXc0ROmF+P6
	gBhEIANHoLuf+vMSMsw8lq0URLG532JQa8uGoBJyTE8puVfgssnXs1tIZzjv4AjwY1fdJ84X+J4
	ij42tqcZmP/ows8VmKxS2xwfFkceFgf1CjKJtoDUHK/COqV11NUIJAY0FwqfKzt8uNWHDro738G
	Zccde1mbhPfJD9urXwqkZXDHpt16VHwrJbMR9KNZT4RkUtV80bdQY6HJjYuKED/g1vmoL2wCdQA
	bqDjgHf55QMu84yWWexSU/kV9llWcqrZ7AgXqH1m2rFyiAHRa2iHvCHBiW2FxnCXcrmDacfRFsn
	sa5iLp4EFRVAHiGQFC3r4g8d5HXp5JVrGr2IsMok+x9Q/mW5+00UnxH41yTkKwXk9femoHG5KE9
	+gzd1PaAdAYF5oh4Pbh0kYu+82h7L0G4V8WC7uWvuxmyV2HjiUGnQ9Bw0BuoHkVrNJz8eVSEUzt
	MyUQEe3FErisp8kS3LJuBrka/lTdhQp4lYb0e8931hXH0thytxz7tP+Xgl4rFkdWDWO5+TxLvze
	FOAsJE0LbFuL8mh5olwvLllRUCDar1Ss0KLD3Hj26XwWsNaRB8pD3UTfSSHV3B/O/ugyeUtBdPA
	xa4s5JW2D8sJHQH4NXnm1GVqnxIMMYQw=
X-Received: by 2002:ac2:4f09:0:b0:5c1:513b:5729 with SMTP id 2adb3069b0e04-5c54dd38c97mr810413e87.51.1797436232566;
        Wed, 16 Dec 2026 07:50:32 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:31 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 07/13] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Wed, 16 Dec 2026 17:49:50 +0200
Message-ID: <20261216154956.405944-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

