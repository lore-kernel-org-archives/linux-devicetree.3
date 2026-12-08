Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733722;
	b=3Xw8Se8RDOUULf0Ni/KG4rD+n1XQLDhtMPQW/Jj/DNke3wNcy0fnlp9nMWieyRcULYLZ
	 qLAinXLAvwhxzb1JAytvPMNtWe7vqXfWjS87ZDojiXcC7PONTlaKkke11raiJW11oDJDI
	 63+P+jxRJlYzKBC4J8Ohr6hT7Pzv1AjXcrQtMHwfMW4ZnFbGdMFZlKNpupjTXW2THrYxx
	 3UiCdQiQ6vAJcnwndA2dscRyuxtd8imUT0t/vsFJIb86PN/0qee1OYfIjOzjg/urx0xNt
	 IKQj7P47ZuOLZBJl6uRzq4DlEEnzMYERdYy+zCMYKXFAdO3x3VsWG5eElJqwBXf9/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=YU6mYKtuCbiMc3BwskVN6SKgZ3C1BrkoBlJI0M7IJanCsjHrnfojyM+60Zj1XjCNQn1i
	 Q8No9TYcMBN7hIrxlJ8t2ynsUQdfA1wEeG4aJDHZicPbkyoLGmerG6cF6W5cskfwTYMsY
	 U0KftFcYlE/FobdtkoXxSKdNhtxeg0BDcR15GXNjDuKRRoVbC74StEheDfBt9eOAbGmTa
	 NUADrwDpRwF+ZhTN9Q8HFhv1l4UelCbq7DnhTaxPM+swG+iH35jXB2NVFJiOmxHDg3MoU
	 6P9oZZem0Opw+kIClj7NZUzu5+NfoRvqWmA9n1NOCy5DbSCAlHuhreRU8w0jc8tkcFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZV4WFb;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD2F606A693
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 12:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD2F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnZV4WFb
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c54f99933e8so425931966b.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 04:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733720; x=1797338520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=SnZV4WFb7l2eMmWH/uPTkGAmLBFhollFm0LLPvuO60gMQKQaLdsHh9q7b3B6NTdc2/
         EaShfKP9X7AXxqARPuxznz2wy1CLTN2ct+agLDbSH+6h+ek1ILxBX60J73SkFO78vitW
         Fo9frlm1iLecMfUrHr2Oy30e1wtcKLgfjzW2d58Xlf7uxg4MwcLHHsvT2F+D/Vs7GDOn
         nlNCw+Fd82rqj3fMoDB0gQd8dVaJ3A+dKNNreNfZSO47zmvZWK3RM+kg4YE5y23G5ISh
         uB17YIsq7jbO2H9UNoQBG4AcnP73OKkS6Sf/xAVBSW27qBcej4wm+pD+gka4PuwdcJw9
         2GZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733720; x=1797338520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=nr7OYf+p9Tcd5scC4puKlz6TnCt20X8E0Q8g7gEH4y/f5LDnr+yc3TRcIeNPxd9OyU
         ImtdGnkWkqChGx2HcTrjo5omOnfcAywBX5eF7OqAkF3NuW9AnI2NlNSIHW9+xulblcXC
         8cSVRut51l7sL6b9gkPhA78Ge/pUO7UGyu4RpbN02fVuCjU0mwjMGagum4uoCHyBkVhU
         omqFhwTCE1u76itu4oqRGG8jI297S0ICqA7sSoz8huv7PzlejqaMlWPY3AaAcrh0dbPI
         1gFgnr4HwUixxjjfsvP0OQptOY6lE8x7XxdrkB//dd8BQrkZicLMCxmlxCSq30BWiahs
         6iVQ==
X-Forwarded-Encrypted: i=1; AL+hErEf4YOkmmMqo0VNtbA5O59EtDjLqX1v0IID/8+Nrsm/AjnGfC0wshWSSaNG0qohvDmpagtSKddyeODX@vger.kernel.org
X-Gm-Message-State: AB4q+uEEdSWcSsNmqtcNiBKfbFtz8IXQmgTsSXVpaLWMpD+9xSjzCMZo
	VvMg/jCvjJqxJSRib/9YRd/hKrI5mBrabmvASjw9Ls0t4pvi5F6plQej
X-Gm-Gg: AZFdTZf8Nb66W0Rf4N8nZcdLq9y3Zi/lXUlRfOydYLFA+dhfS9pzqrHZ4MHJirUFh05
	L8UYd13XsXXZ3zbQ+DBqVEClU76HSXPBQqKOv3aw88+BLj8kODyRTn0k/TmMjOSHpVpyYYRhMpK
	2nIBTdOe7mcBd1DJQjBuCNGz6Cl7llMwpHAwdKZclPMSjWN8PX5gh4Gcv2xfVxKJb7fs/jzzx+U
	oKIfIzWJ8cTA4C3YtahvJrhJ10uLRAZp+tf6XasmhimLxHrSsp0gOgd+H3HUCXUgXZYMOhqjB7p
	2erCKy6p63tMvOeBRzY6QihFz18qJ7Zh4u1pb2Q8I0d5el25y4fkqRp7hQP3fOCFnEh9SvIxlOC
	f4hEi0b0kLVe2mWTrcK6L5BwS5EYnZzNw3PNNLBQPiJH7eDdyxPTLXaRQtwz8b+jfpB8/vHGu94
	1zVvyY9muffo0Xt4pIHabWAbTcKItCJ0gMuUk6lKDVDBmGTKXvgj5KhyTeOfD9k81s0eUX/rj1W
	JlvufPyzXlHRJy4nSSnE0X2U1HFjrLn/pY+i465D86W1TZ7cw85sEQHlBVjMHaq/RHZy+9rrBZa
	85cG1ZDTdYkW8Fui8grdnwgV+j6aV4BYxauGPftAD8VQJ05uPvU2hijPqNdjwwFsv9iACtn1oWp
	AqfujSiLL7Q==
X-Received: by 2002:a17:906:d555:b0:c46:d493:501a with SMTP id a640c23a62f3a-c52621f7019mr860964766b.22.1796733719334;
        Tue, 08 Dec 2026 04:41:59 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:58 -0800 (PST)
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
Subject: [PATCH v10 07/12] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Tue,  8 Dec 2026 14:41:36 +0200
Message-ID: <20261208124141.181932-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

