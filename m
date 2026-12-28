Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798496751;
	b=Y6WPhkEeIO8kJlXP1cqZJpWGGlgItI6cSpGFZyv26c5HMav64MhU/4TzreK1h5f9Zxvg
	 dZsX9YD1Ydhst/MH+yzeukaZ/Sf4EKfUkipGEzxvsBYq4VGbpAuce+GPDaVqOovuUhhGU
	 aEZHAtPZTWXyQnqMAc5tRRx7D6mSw5/POHDwdgiRnUiAevLuhvqziETmJby+XaQ5r7vnp
	 5WYDLU1yh9l3BTsMw1DZpt2eI+Ps6CGQZ3gEt7c9xsCFSE68Z8pyBHhUMbVC9mYk9J7Qf
	 Ap1yT9hXHEnDdGlP6O0jXJ6Rq4tSX10h2tX2i8qV8ao2kLTq0FjE1vNQT6DVjOp+YOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496751;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	b=Idwhjt2I/pBhkz06TfiUqC/vJBSl8NatT9dg0ZAzOuIgHQM1KivK9p3Fh/PgVuAmiiNu
	 yfPvxrE72xtW/qolJowp5e+XoUc8SWnkj8fA8uYuOnA51yD3egmNrucasruKE8rRvOoL+
	 SF84KfYnwPiBx+iU8eKEuev6lREu4uDJT3H8VB3TzpP9SwIo5Typ/1pNTsTgwwjHmJMXf
	 1A9zWy0kLLiFWHVv5PYffYHJo+9HVmmd9x/wm2/SVrQjM3oC1DkZXBP7apcUAyxk9ITNK
	 luLpZSkQLlB7/OlJh4fxjCGeSTHmjQL8Knnuk2xNBq3kiY4bqBF4GjJWk48AuJ2n/yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3v8poav;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E04606A687
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 22:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3v8poav
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798496751;
	b=lOsZ8yGlY0qzCDl1UTY0273Slwivc2l81ipFiO97HyOHEvYQOduNZB9I7E6R2a31dk7p
	 Tvn1gWKoDCObgC9aVuZV6JrhDx/lhTS4IFh1k15XQ0XUAGYaPqPZGprDjA7U2kYReZzts
	 4cfgIzp3Oaj6buMroraftIiqcfCqBI/3V/UE0JLHw6arZJy7oiJK5tUGeLpbbJ0nWwnIz
	 pZftvKqguP+CTTr5e8gVcGuf9v4q0q/xq8Qrhz621ZXOST0xVvpVuj2+g7fvtVDw9GPzc
	 VB6xvhxONdcIRWO5XeOfeDG8WFHnogSiRqG5osHNw5UpRGcTzHhlwbgZoSxoEJn/wGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798496751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	b=itjcFmkWRGYN4Ku99IISkighrf5B2x1mizn1dhSgYX9ZMBg4m/S6Fm0wPMOB+o6xxEZs
	 GpuVpG6dv+uCB1glyNRXuGW3DLlR17Q4s0pK9u4Fr91y+OXQ1Fj1MuAGxaH36Mk/YSGRZ
	 n1kKPPLhUBRH/alYvQn+rFQK3XT5L5SQEKR6t3l1Ak1AVwCsMJVK0MDi8SDmOGNYVSajY
	 HXrvbNmKoTN1zaGTmDt5PS2aYUMizD28qeOU3XVUOk2Z6RkrMNzTvpuxpEvDQzDiounNr
	 P96fY74M81EKWcBVzB1VZLRcacb89lw37VdQy13vDwnNYH1wphENQlJEG4Gou3Oq5Kw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 110661F000DB;
	Mon, 28 Dec 2026 22:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496751;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V3v8poav21VMjHx6InceGH2mVYIxjrwqP0w8idO3pXGyxlxcDO7MuCi8dFiQkJdXf
	 HLzc4DWTSLkRy7xVdHpQHOaUwWQ623fjxi4XV6wKtHbvAzenO0t8EMDxsRjqBTEi/B
	 ePFNyhsU1Dt9qOZvza+tJ6L0Z+HJFHiTr0PV17wz9XaMrNlbE/EBYMu/JcsBswpL/e
	 rmrNbomCuWfY81HVm8trrvhKDAvyoIG+rP/z/es0h1Wi6O69CHnYnkXOk+PJTh1FKz
	 rvKSS/8Hn3syFmHQQ9Zg/hic+bw7WgUAZtTRj+jvCuWIcT0jQC2z17ahijuqXSr0ui
	 pKscdd2aDe2Hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D200584B8;
	Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Mon, 28 Dec 2026 22:25:49 +0000
Subject: [PATCH v3 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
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
Message-Id: <20261228-bradfitz-vop2-endpoint-interface-id-v3-2-71187a4b0368@danga.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798496748; l=1065;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=cTInGGqInKx9qGRO+i5+9CLuSQWwpxjEnx5BTBsUdjg=;
 b=jW5XnCcI8hFhWkJZrPX/K3eRBICThSzvLZeveI+NqirAnAmPwTp7Zl3Cs/aHRjMrbrQ/yO4aK
 o+Qv2jeXUIsA1PLG5jcNS+P3lkmaf3R7FPu17E7R0yKUfIgT4X/AN+9
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
Reply-To: brad@danga.com
Content-Transfer-Encoding: 7bit

From: Brad Fitzpatrick <brad@danga.com>

The LTS revision of the NanoPi R3S is distinct hardware from the original
(FriendlyELEC's comparison shows it gained an HDMI output, a speaker
interface, and a third button), so it gets its own board compatible
for the upcoming board dts.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b163cff..a79d938d361c5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -364,6 +364,11 @@ properties:
           - const: friendlyarm,nanopi-r3s
           - const: rockchip,rk3566
 
+      - description: FriendlyELEC NanoPi R3S-LTS
+        items:
+          - const: friendlyarm,nanopi-r3s-lts
+          - const: rockchip,rk3566
+
       - description: FriendlyElec NanoPi4 series boards
         items:
           - enum:

-- 
2.43.0


