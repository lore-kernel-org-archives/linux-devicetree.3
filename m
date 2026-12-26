Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798306386;
	b=XfmCtmBhoNaXFq3/nc1sBpIeI+lTW/z4T90iOHSGOfStsbalwZ139hwFhkLJw6Idwisj
	 Ibpre83aLWRafw64VLYSjePDXYv67hsoxdpo2f1HGcnKo3ZemeAVJraRSM4NBCWdrFkjM
	 jP7AqaTrVbb25cFVh+F1rwsFo04jCw4BrIC2nxMWkG2kyb4JARvS+uFCzRc6xQj/2T+7Q
	 /yO3AtUrrVs/wnYMQX/r/xmmyHqKGH3VPRMGFRUljgijY0GMBrZP+kI6LW4AiAcCuSJgd
	 IXz43TQddU6tYl/CAU6ZMprZwvWwkm/nc67yxVq63U2tvawu72alXuHcl7jA4JHgQaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306386;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tmrkQipUIxUlQoZjRLJQkc+oJPWIRc9pT82q2NTkgL8=;
	b=eO73mCN8zFUtKUVPiGHt9dulIkP3/DYI6lu9M/XBdO3Fm1UBJqDGc7X9LzQ6hp4dj8va
	 BEZX/b4vDiwDpoyErkDeDYyeDXOUnZF6zjrajQ6uS8pdNZDbXWd9lwXwwIQozjficB2Qe
	 HjXTldbBu07wixKkOc3nFUYB3WtKt8h/lc2/Ale9Rhci3fuXwRy+mcYHILjxh1oxuQo6i
	 KTaDxNBghF8yoDbetpruyQkT51PxYexvbng6bAj9IeTo4nIHLjHEkap9HbVE9MXIS00Iw
	 +jKpzNRcGen29l/LpFHM/P2YghaTxtpdb4CLImoC8l99l7VVc0iI5+jSg41vzva+9Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEYjKV0F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6411A606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 17:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEYjKV0F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798306386;
	b=WlQ+gTHGRJJHkGae7bza0uiYf2whGQnB4VVr8/+i32k2hDywTeRR/E6LZn8rQsTHZ6nd
	 yC7n9bUsXMX4BAkth6NzptTs056tR6VedLvcL4Ck7WC+OM/d/RnaRbyHR3ISVFWXbhVlf
	 jNGkb6C2LE6HZ7fJZX/u7TRQoG+At3pqpHgEu3oPL/a0kg83yeJB1MVIqAxbLKGfTO2FU
	 5DzqSJAUVR4mUwUv03mf/36Lq7kVbHL4roj3IJm8GbqMRFm/eXr/pQDay9LO7CTEZcCaE
	 ikKkI+tJDO7Q7WpnU7iJSF0oJ8UwjikOJw9FAn6Wk934LYSSm+bwT2y+dG2w8RJ5yhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798306386;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tmrkQipUIxUlQoZjRLJQkc+oJPWIRc9pT82q2NTkgL8=;
	b=AvGGKvPC8ZHQgZtNaAk5v4A1m9rCn+DaZknt/83iiA/lBBKG3PjyN/WF+i+HChoji2hg
	 +tlJobFxdWvYduNfI7wgb/5tnWrdcMXaY1S263is1ZnTmyVkj2lcm1bof2Qx4QgKSC8Nn
	 ThhfH3F+WFlDT4W5nz5Bc5POLsTfHuH1gKDXyFo8k5MmCJYYY3nGmydcpvhi09QJ/JSae
	 PTl9aAU6Aip6FRyqh6mtDD+VviKC4CJK79FFgsY9RSyOw69Ofr3Mb4m/iTy9EhFA5zijE
	 EvnZoCtZTlKrUPuhcEx319s/iOBENnDFxmC/pLYCPybvXgUxNfXb4sLKYvdpkB2mx1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E30D1F000DA;
	Sat, 26 Dec 2026 17:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798306386;
	bh=tmrkQipUIxUlQoZjRLJQkc+oJPWIRc9pT82q2NTkgL8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dEYjKV0FMeaz2HlXtfQax5D3slE+NJbBgiPJFiCmU72wzeyRtzxrWdme4PNwXh7eJ
	 ks2AAHuki6DePFnjzaFKV94xtCr4PghnuWr3Oz4m1cXzD0Jfg5goPjOVhYycKfvBQ0
	 QrPyLI0SkyQ3RnX4LZ93xzVWUQPDZrU9KBaLdL7PbEojPQ2BMeMvm9GXn7xC7fxzPr
	 2XrzAA5UsdsHmRvg33EDdkYGfMYGrJye5m97JlsF6ySTJCXo4xIgT6pkMyNLwaqwyq
	 zkBiZwFKktHo2Lh4eZdyaRPOF5EATI3OdQ8FbSyYkrHM/NQCbHJfejlYzdkb/YvLWB
	 KiUTbUsynFpGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F0DE57D94;
	Sat, 26 Dec 2026 17:33:05 +0000 (UTC)
From: Chris Jean via B4 Relay <devnull+gaarai.gaarai.com@kernel.org>
Date: Sat, 26 Dec 2026 11:33:05 -0600
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Aislpc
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
Message-Id: <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com>
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
In-Reply-To: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798306384; l=988;
 i=gaarai@gaarai.com; s=20261226; h=from:subject:message-id;
 bh=E631cq3iRqAq9fIVPloUfqr15N6ciPk1Nc15wvgzd3k=;
 b=HnXXNOKkofGVUV4xhowFNK8SzXC3jgs6PUbHqqogP36E90bPWAlvG6MFv7A/Qy/EYkVf+xbcb
 XzABbLo/IG6AzNoyq2RB7nJVJkOgaUzQP6HkJ5BsCgSHN6/T4eRSzx3
X-Developer-Key: i=gaarai@gaarai.com; a=ed25519;
 pk=Jlsngc10KV90nc06Nn2tgbDIar86dSCWeODyZ3qZxGw=
X-Endpoint-Received: by B4 Relay for gaarai@gaarai.com/20261226 with
 auth_id=2001
X-Original-From: Chris Jean <gaarai@gaarai.com>
Reply-To: gaarai@gaarai.com
Content-Transfer-Encoding: 7bit

From: Chris Jean <gaarai@gaarai.com>

Add a vendor prefix for Aislpc. The R36Max handheld game console is
sold under this name ("AISLPC R36MAX" in its sales listings); the
device itself and its box name no manufacturer.

This patch was prepared with an AI coding assistant (Claude Code,
Claude Opus 5.5); see the cover letter.

Signed-off-by: Chris Jean <gaarai@gaarai.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 6dd6f08e1563..aed80759b75b 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -82,6 +82,8 @@ patternProperties:
     description: AESOP Embedded Forum
   "^airoha,.*":
     description: Airoha
+  "^aislpc,.*":
+    description: Aislpc
   "^al,.*":
     description: Annapurna Labs
   "^alcatel,.*":

-- 
2.53.0


