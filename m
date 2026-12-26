Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798306386;
	b=o/NNYPq5wi3jUL42DVEP+f7T0nWDwLx/+UwGpnVwf8Sa6YPWozcsm/1nwQCiaclLQaV9
	 Tu2g8xUfOJQSCV/Cj1b6jEcKgHvB0rHSK5IsPU3CItZmfP9UQYdvCe65fq2Unw/wWpQfm
	 RUlE7M6aCsJeZjSt/LrhmVPEmzsMdZpcGBfebpWHrytGDYEljCyUeR/CDl2gG8fm6Tf/b
	 +bBlWWVUDmEsBgC6BfiDRg4f59mEC9a/ye+V55811lRNqvPctY67sro4OVwW62oTUTNDl
	 XYaUZCDrSytOXGr8ou2GyWyQKOfph4rYwfSeriwb0BXKR6FWYaP3igUi8RFmKKChtcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306386;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1Hpm9hh2l81KRoCzogtQn1v5WT7qLjRQ+xjjOZNjryc=;
	b=FU5M0BwKjo15YQemMs9qHzvfFvBxhMjHXX1p5DvxNHA0odLle9wacLmcXPdbFVs7tFW9
	 qzwadiCw7ckTH2USDB0wGosMI7lNFocURm+cBjJAIAZ+Q/PVMxlTYA1qHZXTPuoci/6sn
	 tAradWZpYHR8fGPZVJ0jHB94lQTLpcL0ZbRngd+noEBBSVaTnRS9yIM1G0GWdKgsNpVyO
	 /38iGWeC49KrGV7NCLKs9UpqmcWory44dQpgw/37tXMEz977lx+9JyOp9gsEPOsDJdSs4
	 Fnm05npNAHnd3GEiytjVVZBO1lJHaMFzLuE3ZtSrFpIbjjIYTLqA6t/AgMwQobpspuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btmRocjG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBF0606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 17:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btmRocjG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798306385;
	b=JijhqswCjVJHSEZXxrsYrRIu537BmunTHh6dDu48or1UpRaQgB0f+cTZaVcRPG2IeKiT
	 gK78RH7RPXuUvDdz5FILzUrQVoowK+wIMjEZhxT40Z3xMPiIG8B676BUdLi2wNt7dAIN2
	 NkxUECuQYZPnZVcKY1zYi7b5+/9+Cl7xcLcbS3umDVgyPba1lArxRg+QJRUDZFKNIZleW
	 h9B4fbDEWEOlJ7IWbr1r8EpBe8o39eA//DAgPaag64tN9Ia4ptgC2v9VLCkhW/mwBK7sk
	 C1sWUpVxkEIoRH4JHQp/JT/XjKBw/DQUO9e+v8qbXXX1K+n0ROtO2zFfwEWJiS8eGTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798306385;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1Hpm9hh2l81KRoCzogtQn1v5WT7qLjRQ+xjjOZNjryc=;
	b=hMX5Jpaa8+hnYDzbZbZYJgkbDTycdweIzsMyZZclYtx8KFWgaeoAhCbUF2ziidWG8pwu
	 V25MHZEp9l3hn9114KGhBD+hxfZXeVsyJK+oQzAUs+fvNxw9LEq1MKKJax7We2wSkMMqh
	 oOe5ssYz0JawwfR35MRYlAxWWLpTVQtRKbR4fVUzJB0yUkg/WJ34hsipz26aTVxm/RMF6
	 maM1nG7xNNhmBK9wc1oCeD1/VygKIbtA+8PnmN/R6s+1ZA0KrQwAJSpA1CZa3Av8Pbwxy
	 GvUwzGs56V/8JJHrYpbx+VoLcrA2cYo03hXIvPxePS7tqe+KCm4Rs3lJ4JYui9xu2XQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 60D611F000D9;
	Sat, 26 Dec 2026 17:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798306385;
	bh=1Hpm9hh2l81KRoCzogtQn1v5WT7qLjRQ+xjjOZNjryc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=btmRocjGzJjHs8Zwut9VQOIGpR24q8s96y0zri5VpYjpjucqdDaDrnln9KCvDgHJl
	 uKH03GSSGa8ESbTycomXGN43EMUDcBvE9m21gCz/QcKbM0q7+4p2BbGB+p+OkEa/kI
	 U822ieEto3H9yjkr21koUll9HGz9CujFnau9LCj8WxreoZe8eMQVQv9F5WCYIcWAeN
	 nCQZNP6Bf+ulkTIzLruGARYeuG8NPeIj4iDw28p5xvcXhnXv18rIjA41513Jx1SyIb
	 I2EPAWuRW8xvBVzHD+1tn4VLy7EnnJH3vbiDQbtTg0QJN3tR98chzbabteLCHd655N
	 kVYQhSeQytHIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7A4957D9B;
	Sat, 26 Dec 2026 17:33:04 +0000 (UTC)
From: Chris Jean via B4 Relay <devnull+gaarai.gaarai.com@kernel.org>
Subject: [PATCH 0/3] drm/panel: st7703: Add Aislpc R36Max panel
Date: Sat, 26 Dec 2026 11:33:04 -0600
Message-Id: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWpIW3iKmJRNRiJn3QQibi7Y
 vkt3rtAKDAJlMkFgQ4WXuaILE3AD27uSXEbDajRZIhGhdxM7lSyWatzVejGd8ahts5CbNZAHZ/
 fr6p/y96M5Ld3Avf9AEd4oYZxAAAA
X-Change-ID: 20261226-r36max-st7703-40bcf6a207a7
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chris Jean <gaarai@gaarai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798306384; l=2613;
 i=gaarai@gaarai.com; s=20261226; h=from:subject:message-id;
 bh=Uz10HFnlQhwwNXUxcTfJEuP4LNSfLr/OTjOL/LOpN7s=;
 b=FqZ0pIBCAVHgu/yW+ywkpoybjDSl95VEH0Tu4GY0WDuD0JAKxGn8wdvDnaEYNQ29VWR+z7jEu
 Iclt6XOmtHgAKdf4F556DFl7k1o5by8qDSsnimHQWPJ33rzsUAlfcb6
X-Developer-Key: i=gaarai@gaarai.com; a=ed25519;
 pk=Jlsngc10KV90nc06Nn2tgbDIar86dSCWeODyZ3qZxGw=
X-Endpoint-Received: by B4 Relay for gaarai@gaarai.com/20261226 with
 auth_id=2001
X-Original-From: Chris Jean <gaarai@gaarai.com>
Reply-To: gaarai@gaarai.com

The Aislpc R36Max is an RK3326 handheld game console with a 4.0" 720x720
MIPI DSI panel driven by a Sitronix ST7703. This series adds the panel to
the st7703 driver.

Since commit a8e72d97ce2e ("drm/panel: st7703: move init commands to
prepare()"), the init sequence is sent before the video stream starts,
which this panel needs. Two things still differ from the panels the
driver already supports, and both are needed for a picture:

- sleep out and display on must also be sent from prepare, before the
  video stream starts, as the vendor kernel does. With the current
  driver flow (sleep out and display on from enable) the panel keeps
  showing a stale frame. Patch 3 adds a display_on_in_prepare flag to
  the panel description; it is only set for this panel, so the other
  panels are unchanged.
- the DSI clock has to be non-continuous.

The board device tree will follow in a separate series.

Testing: the driver code of patch 3, unchanged, backported to 6.18 and
run on an R36Max: picture on a cold power-on, on a warm restart and
after resume from suspend to RAM, each checked by a camera with button
presses moving a menu. The same panel description without the flag
showed no live picture after a warm restart. On this mainline base: the
driver builds for arm64 with W=1 and no warnings, and checkpatch
--strict is clean.

AI assistance: this series was prepared with an AI coding assistant,
Claude Code (Claude Opus 5.5), working on a port of an open-source
handheld firmware to this device. I asked it to bring up the panel on
mainline drivers, then to prepare the change for upstream. It found the
required differences by experiments on the device (several kernels
tried one after another, with the screen checked by a camera), took the
init sequence and timings from the vendor device tree, and wrote the
code and these messages. I reviewed the series, tested it on my device,
and am responsible for it.

Signed-off-by: Chris Jean <gaarai@gaarai.com>
---
Chris Jean (3):
      dt-bindings: vendor-prefixes: Add Aislpc
      dt-bindings: display: panel: rocktech,jh057n00900: Add Aislpc R36Max panel
      drm/panel: st7703: Add Aislpc R36Max panel

 .../display/panel/rocktech,jh057n00900.yaml        |  2 +
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 +
 drivers/gpu/drm/panel/panel-sitronix-st7703.c      | 92 ++++++++++++++++++++++
 3 files changed, 96 insertions(+)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-r36max-st7703-40bcf6a207a7

Best regards,
--  
Chris Jean <gaarai@gaarai.com>


