Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798388051;
	b=eW2Znkdub0oOVCI34+1PLqolz7d8zM0MJNE9APXNqmu5f81UfsnET2Egs3UtofkXFDNw
	 oDxTZFs+Fuer6eZJgMfXa6bwenq45rAhUaC346zjQNR9p0DlV1vrVs4uUqyvox5MZOn0R
	 mJXVM/9lYaP086tSdDGx6ZYpC2UV1xfwfux/OIQER703sCvUKLPXq0Zq8ycGlvYPCYfWU
	 ORdiPF/Yw9oqIKQiQZWSC9nVf5NI0hxrBgNAv968TspsSD6l2EI8AJnv9k15DUZE0k49O
	 XRRZ2GwO/5PBdncD7uNtohfZ38CZPqdVL4JXoGdBjABztrWrRM1D1SRdo9vC6MMAXRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388051;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrvLaL2PfT1ifFA3Frao0jNKqXjUjtSDr6ny4qvi7ls=;
	b=1cTItslKfgCYuqrHc/4NeEtxNyYAubf63TYiuTsMo+NmgVOFoT5c9IOMt687u4vfsxGx
	 tnKRxpmDQQsYKOG+0Z4ino5NyZ4zizPWek1P/RHoC9u9oaHFVvzYV9nyZM2056k3EY2SL
	 pHh37WRK2E34iTwh07igNMKlSlM/zeQkRlKu4V5IygxtYRgC6owLkuYZUUi/axVv7wqPE
	 aHG5exqOK8yJblMiXmVRH4F4HJUk/6LLZD9I1rHoFAEEobq3k0/Du0oD+sUAUg7Z45hFh
	 BC7XgDCjTZah74LNA0HElbu8TUpbfhcHED82AfrCjL1v0dd/8tiNNIJIJSHcNUAQwWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZImnetn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F248606A320
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 16:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZImnetn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798388051;
	b=xv5WgyaR0LCVM9sRpTWNK0zrLvUJGrSnREyVa6AVp+HnCOIECHsncqpiyuefG81VZuGI
	 /ZubP3FZYmfEOpW8dbyzwbawfo1cxAHZ3wvm7aiFUv8TVWRKo8IhZMJZUKZloDedV92GT
	 tYpZgtFLxlctktMi+ywiMpDP5Ybmzrtcq5AJy6Ra9W/ImNrjlzAKROBnnIJ5IbMmGvKde
	 2Sq0ROlRLBlSs385GBnHeMDFKTt09YyNwN1PDK/2BLKUYm8L+7XfgjAkEt9Nv7F68B9BJ
	 YphVpWT67W0OU1b/IZvM/GrQ5BR09f7T8SINoSo2ConUiKy83DDAOu1VdvOZ/9pWgmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388051;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrvLaL2PfT1ifFA3Frao0jNKqXjUjtSDr6ny4qvi7ls=;
	b=liC3ftuSjuCjHl9N3QJFlYpH593+ifnSij+7QiNJSCrsF+p5b1zdh3rJGUAhQg2A/YCQ
	 yRGvUNJnaRZhYheEBb2Ur6BS6M/cD0JHaHjWF+/IEtxXtwe+NdrXBFRZm8h7Ig+2B+MuF
	 VBEcDbgnRVkGQorD94f1Jrmg/fFrvf815daV9Q4l0WOO4i8VeroBSEzQSAoQQNnh1pCq1
	 t1XNIe+F4v3N7AA02z7YOP6p3QTTipgmPGjqoBFmzwq/mSCT6DC3Y2xujpTEwSD2QV1GW
	 X7veZMfYD6QTb+Yq4Cka3p8266GgYjNltXjF818h4CcI0Hw1ky7c4vYI0djE/S1/QIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 720591F000DB;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388050;
	bh=vrvLaL2PfT1ifFA3Frao0jNKqXjUjtSDr6ny4qvi7ls=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SZImnetnA+HDAa0yAE0LBUvS1DX0GjuEQWXVoUgJ6xiLTQegQYSPUqK8KemuGfV8f
	 oC7cQO01MqzdEGQArXTl4DHrX5+uObqBXLzi1mF49XlYLyX8VsuoPMAZyl/vy6lUrN
	 vFC2gVdQJbZT8CUawFEzTdbLliOO/0JHuO8WCq2DzyKY+bFSRoZCwGppc/ZzlGbIh7
	 Q8XgLQyhk1c+e1hu5mqOjiqGTJ8r+6F+sFj+31nIYRfv8fTxLZbg0xgcCzdyzM2YmV
	 TsRdBoGvoVgfQeQyuy8OD9S/pIXZriyLHGjo1cWVSpH/SVIyycQSo+zSbIa21Alb1Z
	 hylKMN7mltI1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01E7858143;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Sun, 27 Dec 2026 16:14:10 +0000
Subject: [PATCH v2 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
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
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798388049; l=2326;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=I6wK3HW/U28Dntnvz98xV4NmUjtA6+Qp+3wT6d9JCNc=;
 b=KbmYdbxXpVo17uBtJQ6R/PP1a+DtAPqgpYUcufK0Y1DBd2V+SuFIuGXrXlngDvmBlKsPQuG07
 ZgnsBYm4XFRDL4hLhZsX2ZpKVyJj9wveoSj2orkyaJKLr8wIbXPKIX9
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
Reply-To: brad@danga.com
Content-Transfer-Encoding: 7bit

From: Brad Fitzpatrick <brad@danga.com>

The reg of an endpoint under a VOP2 video port is the output interface
id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
parses it to decide which interface mux to program, and id 0 is not a
valid interface.

The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
endpoints, so I wired it up myself and got the vp0 endpoint wrong:
reg = <0> instead of the interface id. It passes dtbs_check, but at
runtime the interface mux is never programmed and the real cause hides
behind "Invalid interface id 0 on vp0" followed by port mux done
timeouts and flip_done warnings that look like a VOP2 timing bug.

I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
a vop2.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 .../bindings/display/rockchip/rockchip-vop2.yaml       | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..4805b4a49e7f7 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -112,6 +112,24 @@ properties:
         $ref: /schemas/graph.yaml#/properties/port
         description: Output endpoint of VP0/1/2/3.
 
+        patternProperties:
+          "^endpoint(@[0-9a-f]+)?$":
+            $ref: /schemas/graph.yaml#/properties/endpoint
+            description: |
+              Connection to one of the VOP2 output interfaces. The reg
+              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
+              defines from dt-bindings/soc/rockchip,vop2.h, and not an
+              endpoint index: the rockchip DRM code parses it to decide
+              which interface mux to program. Interface id 0 is not
+              valid, and a missing reg parses as 0, so both leave the
+              interface never enabled behind a misleading port mux
+              timeout.
+            properties:
+              reg:
+                minimum: 1
+            required:
+              - reg
+
     required:
       - port@0
 

-- 
2.43.0


