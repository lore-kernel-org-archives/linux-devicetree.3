Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798496751;
	b=ySnMbOgkDOW0eBW3bev2zVgnVbNpeVLWxgXW+6o1BM2plwK7JiuClK9tcMUI1e8sNEnK
	 zCxhwGMasnxklnLdvYJvfN1haepkHI6B/WFGrH5vIQVzur9Icv8m148yUaBLyv6nbHioB
	 Aj7wrrHYv9GqEtKEIAqGz3WnW2VqWnD7doOx4kmvTddt97jaBSuWYWNNNE19YuA6090gB
	 SXyjlqJ0o1s2bB2Cwu8gyoCYHoBCslWdHHh0QchZJqd4dH7eEPaURwFc6uolH4EW2wh+4
	 WJCmGONAanj1wzzS5e4NxhVhrX71TxD3N12a0BDJsKM64PjbOfd95hLB7b7T9gdUirw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496751;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u5guApRwWZjn2KDswNC+vaeQbGgHUFV5bshvzemyqaI=;
	b=IqBjuxIN8T2qhptGRdstn/kdGo3qaFWjpynyt8JCj1Q/c0xoEI34P0CGVKJ5x5Xek8NC
	 Jp0Z93XQy0+iihRBj5Z3W3Algs7L71RUMmVrXC21sB/e7BpIV6LoC6y2mmo9ndLPSmZjn
	 3wZF49edY4pyDX5gRq5dfLZuKB2G0oXdeIshyIDzrgkmBFhZkGT+M43phQ3EPRu9baLwI
	 69dHSN2lUHYKvMjHIpV9pHuF++ur7VE/pvy19kCChS0agaKRgF6u0rwFANpuGq6nJmpNr
	 tBsUb/l9lzrgLztLvTvPBajnBjZjMHlRqCqSGRznPYJbIERpiBcz/3hhKMidBt/ITXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1QY9qjw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663A2606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 22:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1QY9qjw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798496751;
	b=YK7r4u22nqM1khh/Ft9UUQ4e+2IBhyZqCfVXEYn3MU6CpU6aHLYfNmIZAh0rj/EKG1M5
	 UkPDv5iKpw1OPguhQeFIiqlCm3U0NYjYrPhOJIRkRq1oZDrTpXUNcJX6MYjZJEQNkfjkm
	 8paDChLiCi/GPVpzs4Hbfc1pnILV6fqxCDHkT4/d2j/asiK6BrNbv0ucsP/17hJPlEFXh
	 m854wWZDNi2c0uxsWuTFmyT1HxCOPtIRF+emp97+HVje5JTh/k4x5tQcaKGby03LyztGk
	 Rmd106t4m7G6UCXSADFdR2lXUSKOl9SfScr7nBXPR4loDJoH3yS1wue9ViluUa/rIEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798496751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u5guApRwWZjn2KDswNC+vaeQbGgHUFV5bshvzemyqaI=;
	b=bhNnq1zgnGLf3FRWn77AcI5aRe5xlRc/btQgnGZgr/RS7p3NfYzl/lIlHPwIo7oS+7OV
	 ULzhqBzW7b4B+YBEQ+ASa5977sjL4wIzxEM3Qt0s9IuPm6dR+mt40EFIqY+ZJqt2LnAqb
	 lyNvFylZd7fGz8L2QP7oNHlaHNBP091BW8TqGcnj+nyakJQGD48tUCD3yNJTvm9fBJ6vt
	 xL3XCAYMIAYO2p0tmSbNorRH1PXX7X5SigPzU1K6lFXlV1JTHSGWts1DrAt7p5Z4ObV8u
	 3VPwMRz+KSHJrcw4PjQdEmsDyiGt9FOqKbh0Epv9wva92Lw8msl8D172RE+Lhms7/Ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B8FA61F000DA;
	Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496751;
	bh=u5guApRwWZjn2KDswNC+vaeQbGgHUFV5bshvzemyqaI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O1QY9qjwpsE3kzEa9rYbP6SdEFGxejvPHBejf1L2mB2TK/viy6r/GLYlWJuIO/Mkp
	 DrQEdpYeNp2q3pCnDXfuy/eXQ7/LMZ4uqvPz/fEnV69NSsiyBeBAlkHnAdplc6o9z5
	 Nfjwfn2gGL5D9SoNFhAW9h//Ka0KXPDba+YfAy+N8xJCHeVnG/udd9b+wGYwWahtmc
	 K9S50dbPlBeK7xn16jNbX6HbIOwCSPW3ilrJVpMi2Fd3gQ2m1AQNASV6HWgiaue31x
	 pB8ULSWmRiOoZuPTaaZ1w7JS3R7Hp2aoqqo1HU9LLKO8+Fq34CUdu3w8Ptf6bkC+b0
	 NXNeguMHJ2TaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40F005849D;
	Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Mon, 28 Dec 2026 22:25:48 +0000
Subject: [PATCH v3 1/3] dt-bindings: display: vop2: require the output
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
Message-Id: <20261228-bradfitz-vop2-endpoint-interface-id-v3-1-71187a4b0368@danga.com>
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
In-Reply-To: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798496748; l=1928;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=qRTmAKIP+cqlE8vIez6ZjLjAp8wxrD/3LVyfgAQmnec=;
 b=GDSEKc7QgYKsn22tmslK71HH0iY52ZFUKLCGzRcHMhWLJDw4Ld2LuSER1VHB1dm2zBGeGB9Sc
 fhxN7BzeRjOCpKICuK5JvgOEQw2xs/9nqH4tWZBC3PxpZkwYzssUtHY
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
reg = <0> instead of the interface id. It had passed dtbs_check, but at
runtime the interface mux was never programmed and instead I was left
debugging a mysterious port mux done timeouts and flip_done warnings
that look like a VOP2 timing bug.

I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
a vop2.
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..21a2b1248232a 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -112,6 +112,19 @@ properties:
         $ref: /schemas/graph.yaml#/properties/port
         description: Output endpoint of VP0/1/2/3.
 
+        patternProperties:
+          "^endpoint(@[0-9a-f]+)?$":
+            $ref: /schemas/graph.yaml#/properties/endpoint
+            description: |
+              Connection to one of the VOP2 output interfaces. The reg
+              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
+              defines from dt-bindings/soc/rockchip,vop2.h.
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


