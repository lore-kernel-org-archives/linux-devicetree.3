Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798566408;
	b=10M7P05E/xsx+g1YGQe6cdqkvQZX+R+vbTBdRMHqYgJtTQvTZNWWkZjx68+OOnZyYtxN
	 BBwKp1NDDAQNq6Llulvt5A1/S6497gJnCSpaA2OBKrLhYJ6CmbgnMWf5u99Bzlpr/7LWz
	 gVB4R0vfXaIRLSVuSyaulJIgS7ReI+5ykUO/zMhoH5S9VM4fnvz2RQQ84s0c365WT46K2
	 DhzYBjDvBYtwJ1/KAaxzL/InGY0BbhbhsjeJmBmRV3zzthAhZO1gb0y8HOnLD9V47yIMO
	 wK75j4gb+xati9tZqlrQbNRTV1DyfrIgf3f91Ol9N6FGrTuZtap6G6iKowWV6AvWWpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QiP5x530SC02rxvUunQ14+quAMMdXSqiuTSzj149N4A=;
	b=p5I7JcKiH72yoi2a0TQVQK75qykGgTcJgAKZm0dGOJlHmlnqVjNfdWxh0mnJDJaxe1xT
	 jK6DsIe7LVSZQNMLMyNY0tbGkJuKDisljP82AAaXP0uwdgFUmc+Pbh/jQa15iPy3aY54m
	 6pL3FSBpDad94/yMVPiAp8suJhNpOIOS3aMkb3Ruj+Nh66Ow2AGa/uOlSBiuZJRpG5PK+
	 sbP8M0mXeUf0x6SXWMIvedSJLUAzAbcUtXQQSp3ftA9k/XNIE+TnlCO3kbIMII+UID+A3
	 /yK5sVnE2fTcZJcHbJlqj/gIkYOB9RGoE59gWFQ/DCiXWtHt4shXQUolEdW1EBYqFFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MUZ5Xb/c";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51877606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUZ5Xb/c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798566408;
	b=2sAX+qfblvJAGCLpsysEljGv/ZXdOmVABSzqRf3WOsebR7I4CNMqq1gA6DQi+MKnlX2A
	 cQfJ3XLPUc/2pOcJ34MKNTGlyE8PqYjTpmW4fd5AGJ7ENv89knoWcQzTYnSD9n2G18tsU
	 BDz43UJW4xDZj/G4K3ZIi4Fc5q5Zx0vlSHZCtGx+uvAhMsUDH5dgBx2V33xN/P1OqMnv3
	 Ygj1ZNQ7nL396R6xD1NxVPZ2uJnJQFNyUTH9I2ZT6qwMHj54WLdiehZ9II3jKW74mA4rp
	 KzXl7gA7iAygOApkQ+I15506swSLPcsFdGzhea06qa1H05KwpFzSUSN6ynNtDIEUNNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798566408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QiP5x530SC02rxvUunQ14+quAMMdXSqiuTSzj149N4A=;
	b=G+M+l8eBdFecsejScPuQsnfgADZ+AdzcuZ4exnkrN84OfTdfBD8RsayZcm74YaFUfrf8
	 8t0EZTBj7J8PJrYBKqRSnrZYSkX0Li4wmsWAsK2gVvj/0RBcNh7/gajxDUGnC+N/fTZaA
	 6AV+HMUZZcK5gj5++4AXN5K6RFNy8XI3BPA7gHnqpwE2d7PibHu2QyTKzcS5sJL+WtoJ6
	 fbehL9p+Nj7K4DLB4O2CjQ+Z575HbJ45S/X21MuoIDInjio8ZqOZ3CN7zCUotsLzqIWca
	 F7kG3kkjTWjhUdwzDc3qd1pmY+Y/+L43SNvn6Sb3E/WTOxIncximoaxI7hx2R2xHftg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 962E11F000DA;
	Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566408;
	bh=QiP5x530SC02rxvUunQ14+quAMMdXSqiuTSzj149N4A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MUZ5Xb/c/+d7Y/xvO95lAcwd5KH4QHIxNQBZk60hmVdnHaJqG3dMD/PtL5V44KXSS
	 2krJ7SrMLOA6HGCtUQzThgaavwMeUgJAlEZLAWFDRPKr9Ze8y4CEsDgrIpPQHDjX9D
	 kd6yErc2KL4bMzzqGEQiVmPzY78GzqSIcjmrAWxiPZS9abgyDjlUByrag/L0/uaj2j
	 b7qThNPLYcK3vlXSA9oL4HKZyNAJRr5fz06W28U5lyOBUmdVLRWX4GZI8hnWafLTLf
	 pS+tY1+PEPAlgkuhK4ta3enXCRRyPJ+sF7LjLSdZwLmEbLkJ1Num5OdGgtevg7cI45
	 WBu2o5vDJJuWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25BDF5880F;
	Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Tue, 29 Dec 2026 17:46:47 +0000
Subject: [PATCH v4 1/3] dt-bindings: display: vop2: require the output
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
Message-Id: <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com>
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
In-Reply-To: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798566406; l=1980;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=QkYixFbpR11Kf1Mehl80pG/PjtxRdIeotgQccrdPUGY=;
 b=ki7jjxnO4GzuiUf38hiis4lR5VwanmdFfzaLamYbDunwN/8fimQX+IH5x7sPvofw0T27ZX9YM
 VwugDOhxBMtC6LgVm97BweQWwCV9uojZK7OsYdFDfDOPnd692dDEIGF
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

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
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


