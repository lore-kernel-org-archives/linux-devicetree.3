Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038949;
	b=4nvo5RuCjCGI6mW4GUUm8mbaBFLORwnLdeKHs1oS5VYqWMX0JN1vCzNSvCJt0bPLAEY1
	 QR/bDulpWrsPUcD/q+Kzn9IeBhtKhJSKNju+7SdrWMgnXt/CLA9yUq4a67svMtwR8iMWu
	 l6bShxxUGLwe7mT24L46evtnOyRNvZ0U3q+mgpCzMdejuKu+FXlGnb6k/nuRI9oG/l4xK
	 ycEfRU8TCtuabWlNDGuq3njrv3fJ/wDBJQyXTDUw0rUn7rYbGEjSrwTWAtliXcLKYYRkz
	 6p87+PbAL6FYkJAVHMprsE537te30xWxTl92NnA4aOdHCx2C0QmMlM5VRLfpGEseaPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=O3fGIGqV3odZApwm9UstbwOZmoQ8kltvq6VJGHVf+ykFdBZ1pCuxzVwBlHLpGqhhiOGN
	 ogKsRVTxBOOL/JUA8hyAAF6Cm8e28XnjIMSogyH/b7RRScbrZPXlesUreWhphc0x8/Pa3
	 /4TQWCeKRu22BwIoyEpDpT7a1+sBeqKvxQzPrykNWUA8+jVmw1FbJITN3JKDMjtTUfzeu
	 tmviqa4GzMmW9f8bl5ghHhAFrh1I0EDdf6FpWayOl3PtB4/uHn8iX9zOzGQbTWHlSni+W
	 pocISWmwvyuUAKAaj8ttjzHVd1ZYYn6JHHAsyU650hugpuHmTrIcrhwBZ9WEz9QwTAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddhkk6Mm;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3ABE606A6BE
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3ABE606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddhkk6Mm
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c506a231b88so1361375966b.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038947; x=1796643747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=ddhkk6Mmem5DGEFEU1TI6AQd+Gj+CbxjiNhToqpqE/CBYw5IvAh/u3F5NrnbD4cIkD
         2fBMJUxqad4VnS/aTXRXpYU5IiZ08p8DJfp0fp3H0eaEQ+l3qzlGmHFNWUxNTTxDkEIf
         RMUW40M/tlzn0AR9C02bK0ImcGihzxcW+RORrP/uaBCDzYP8mlX7L5GTSdovbrAQ3KQC
         eRhO/qvbD3sqyK+CLFAlMCjhBTfSfseLXJKfu97FbDXYa2cIwsnASHY8w42CA/5QBTwb
         OPCfGH0MUAtVzoUgD1doALzpWAgIsIpiqKEAeTL+h4yV9+NaIBWtJooyTGwqDaOM5pEx
         c+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038947; x=1796643747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=pc3xNqaVm7xWHDZ6pQ5caonnme1C+oJSfVnH3EylFVZzQvM2zKhZk4TuwA0h6uBmUR
         EuGRstKc34uXXWwyM8GfJ54gT59SI/joBmYC9jKFZffTGoosI+CzxbNgbyK+QwM5fTeC
         tXPEA3afw/U8Db6njwIJIXdj1VW0lqytYpk3qgeZqE/mCXt8LyDYcbIjXah9hzLQ6qXK
         Z0W5y3hReIJr5SjdiDcVwQFVHVRlpxHRKfI4jidTIX65RWl/wrOuT2ztKQYUvMy0bt5B
         Ry8pwL2Gz+a0e94PzpMUuATCduWFR7amuXaylhL1H3Ra+fgcbbYGYsPGwszaLAkOievi
         wwNw==
X-Forwarded-Encrypted: i=1; AL+hErHDoMEU+XeAMlJlxwH32aG+yBkDRrEg6iNFg0OjLy3A0gZ3uAXSiCqfSJqEVXkUVzP+Qy1eGyKuQTqy@vger.kernel.org
X-Gm-Message-State: APuU4Z/a/AmOcHxmMi2K1Lsvjq4atW0EFT2K6MSNi/bsKmKSW6SjTn9x
	pXaU4N3PBXEfd1+SojG4Rw0nRsrw67T5oJ2lXCU51SOzRQJheAvLPIDW
X-Gm-Gg: AZFdTZd5FSi45duVP9Ikdl9BFwkrPdm4ltXX5mt77PuWyYLI7aSUXplruXxa0RXHeL7
	Nd8snwpRnulSWW00+Fy07kv6jwIlXtdQ1U8kP5rUUbu2ijquL/frtgU9YZlE2Rte5FxUQHoqqRU
	nXQ5p83orTZep/cnJxaiSGCjflx0xWY26cFLaiYw8/z89bcORi/CrDrupww4L7IukVlzZa83dy0
	1/+Jd9CWxgP+GhRVjgDInPYiBonpK9p97aXgTbcfH1Utnzk7WcCzvegv6fAoVDs+oPA4jeMPzJy
	DUVGEC4RdJIN9a7YS05sG4h0Sp3jRanC5wcU1zBMhIOhPAJi4wwW5uVU24MWG28wdWR0skBqL16
	u8VcASLZeWljGi4RhRWwawUN7qyrMt+VKJ0zo2qEFp8CA5JcV9e1MwzfiFLOqMLEEqgmTgx/q5V
	K2/9p3xav6GUCm9ge+CNaQbzSum7Cjn7Z+GQZEkUnHEtD0EHt2ghdILVEg4ehzMErrlxZWjAOvy
	YR+PViaWR3jDOQ9beQQOoxrjayo5tSOsGvUCD+bY0/K1ZaGFX36vtDo6Ni6tLWSGPHXYZpQtE1o
	YUskTeYYEHzUUw65O3+ykrJhJ6u/5cUO/KiqvCWEdftYTvvKO2gTZ9/PJhm+UFBL/mod+SY/ti2
	LkXVDy7hyk4s=
X-Received: by 2002:a17:907:da0c:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c513a803353mr2451759066b.23.1796038946976;
        Mon, 30 Nov 2026 03:42:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:26 -0800 (PST)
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
Subject: [PATCH v9 07/13] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Mon, 30 Nov 2026 13:41:48 +0200
Message-ID: <20261130114155.72920-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

