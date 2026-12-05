Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483629;
	b=qnj/LGkMWxKkzCE2+DiCZH6Tuih+gF7r+fTEq07k03umNIwITYAvfIfbPOy6QUpnjVes
	 jupdkkH5dCttYJ1m0kSKfhJB4GF6hKGwwUCTjBlZqgt0VTkmTixqUE6t0yXXtACfc+C5d
	 Q33Wske7rocSIo0WiDMZv2vJe3QPF5NkvgulnyewiFRDs42kOP1k2N0LhpxYgx81G0tkC
	 GDEvg9UGGXXRKs2+ONIA6pzjFz1/NVLTg0jqcWls1UTu/WBfPgldb5tZgz/hS44eQ10dj
	 QuQZmm3572SL29jdTNgbF4jmKboEuih8eu8b4ZN5MGzjwbIBm/O8vJMCqYhesK4/xdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483629;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=F2bAllJZEQQaow56Qp7ENJsYRQU/YtB/pU8SBfoagAk=;
	b=Q0wBzccMF75t1tNvWa+6du2WXnSyIdZR5dihJNoVo0ZZw6araakvtCXFxgn1o4qIyjD9
	 oYrjmIx93D+DDsE91yt7itsl/pVcwzlXRk/iccNIVXubM2hqWxNo/fPdCEhIrPU9sbjFA
	 uOE8CUBJg4ZvF0AoyOOmyvsVzCkDgkOcDXfByD5NGfKh4J+CD/qdHETWk+nGugfDh6JBl
	 1IiZPlXyu/Hkn9DXjiWItUDTm99qsZUi9JOx4Hf1Y+aVblL/n3wVCGhgNETEZsnZjlMzE
	 g5KjLMcmhBbP21j/5VWIFdvbQ+2kGniwYB13ius4Jzu6tibRRTZUHya9FT7GQcheAaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mieulab.com;
	spf=pass smtp.mailfrom=mieulab.com;
	dkim=pass header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=0KRCl3LX;
	arc=none smtp.remote-ip=91.218.175.110
Received: from mta0.migadu.com (out-110.mta0.migadu.com [91.218.175.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49314606A32F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49314606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mieulab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mieulab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=0KRCl3LX
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ubxs3QCk06CjWQ0wPUVYzljx8W5MGPzReteclOU6Jb8=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483625; v=1; x=1797088425;
 b=0KRCl3LXCAgtto8a0DqIKvjNAMWsUbEVTnhxQcx3IgBQPYi7Mg+K4RFJMZZbcrxiFFHUHfIf
 oi8LeJTVqmZIueGGEdaYuZi9rTJ709+VjizMEWwD4/FVuyySLjK0I3r5SsP9B4De4lpvzZ0i+Ma
 tb6odYAOwjrdBfKX5GDjRWpYObY8hOLp6S1J/dTryCyByfb4g4/m+XOULrZpEt8Gmv1GaNT3z4w
 jeBgnpiXtjp3sVYK40v2SGwq+HicBDn2JGTQGya1XxJDeZJ7I+B8ZvbQSOo104iWOOznU8xRGtz
 kqdzO7cGLBlI4JPEZiXZUPDxhtXLZ4x/kCHzvhJ4WQ1LQ==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9d7478db39c02602;
	Sat, 05 Dec 2026 15:13:45 +0000
X-Mizu-Trace-ID: 9d7478db39c02602
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: [RFC PATCH v2 0/3] drm/meson: add HDMI support for GXLX2
Date: Sun,  6 Dec 2026 00:13:14 +0900
Message-ID: <20261205151317.4017910-1-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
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

Hi Neil and Ronald,

Following Neil's rebase request, I ported the July GXLX2 HDMI RFC to
Ronald's v6 HDMI TX PHY series [1]. GXLX2 (S905L3) combines a GXL-like
display pipeline with a directly mapped HDMI controller and TOP block.

Changes since the July RFC [2]:
- Describe the GXLX2 HHI PHY provider alongside the HDMI TX binding.
- Move the PHY rate table and provider matching into the dedicated PHY
  and HHI drivers. Keep the DRM changes focused on controller access.

I built and booted this stack on a FiberHome HG680-LC with a local board
DT. The binding and board DTB checks passed. The HDMI console worked at
1080p60. XFCE worked at 1080p75 and at 2560x1440 at both 59.95 and
74.97 Hz. The latter mode has a 304.250 MHz pixel clock and exercises
the GXLX2-specific 297 MHz PHY table entry. At 1440p59.95 I also heard
both channels over HDMI with 48 kHz, 16-bit ALSA playback. 4K output
remains unverified on this stack.

To reproduce the tested stack, start at linux-next commit
6d582d78fad9d828e575ca0cdcff8ea47a77220b, apply Ronald's v6 [1] and
the independent DW-HDMI regmap range fix [3], then apply this series.

[1] https://lore.kernel.org/all/20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr/
[2] https://lore.kernel.org/all/20260718111527.119231-1-zinan@mieulab.com/
[3] https://lore.kernel.org/all/20260718090710.70534-1-zinan@mieulab.com/

Thanks,
Zinan
