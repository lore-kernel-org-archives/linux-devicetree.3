Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798388051;
	b=PWoBKpEXF2n8MTUUonFXmVsekPVkaHwrhcVP05LbpzJZ350Fdy1hdfWEz2ciro480x5D
	 wFzbB/BMk0GTvnEdef2CbRv44Hh0BUY8MNlWiWZzm28xnsbX13eI7q2rgAT+lCXUAN+8x
	 aL3/Dx3F99egLpgkWAaAztRBt86nJFk7CU7OwyOdqFlgVpCTP0oHa852zjpuHqO6sgQ/B
	 wL2h5FEaOLocviuiNlbEq75at5ACYmn0ys1/n6R2IE4PcTRkaobMDkbZy/et2nR8XuR+l
	 YAHjEBr+vAXBHO6YtRZeTfr90vb3SsU+uPD4+62klYHDtypGyOdqWBXC7tBPa87bEIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388051;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	b=obRIIK1y9zBnVnLTK0QYaTEEmsAfuX7z0ZSeIyMv+o15r4Y6yu4DkRHDN3HDcypV9rwq
	 /UWDsFK+8X/2UdJuq8rGFXHFGCsclEgYM2Joc5h/SVOefnGlgZq5syFExoOfoBhvZ7Kr4
	 9tISpIET5CDNUp+kJSeLB9nXhE23xAfbEnNfcfCCPOZqG4Mm21MSkjkx45Zpfty6I+MgH
	 l7EAVaQWdWqI0X78HaP5G1CD2Nf7Ir5OQSagfMc70AODKH5T19KnJ+tr/QvjZu3tL+AyX
	 rfFNxPZ/w66OcKnq61NwlsQisxUvkEbeLRUIpMm4MY1yyFlKdaz4PVW62YXK+yMkskQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHIhIn8i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64014606A323
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 16:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHIhIn8i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798388051;
	b=wKQMwhHMfvYwzio7wgyBKGb4MGiqmX/+X9NekBbNh8RB3AOSSyF/9NkLrbGzgrZ1fhoV
	 dn7Dz/+qju18V5Z75Ezr4MpwgncvXdGXu6rc0quSdW3SVL6i2qQr1wi47g/kcqyDSVl2o
	 o9dwGkC/qPedgabqu8iJA7/E8s89fjvUPw/gFZqwv0J4ojzmwDystNulYsT/+wmX06w/s
	 dQPWb2/arjutbq1Bk1wjMnY66MTF6b8A+13NnsGGsDnzDPqHMImrJK0ofQPn4uUscTWYq
	 elllQwxXqZ9ARLnCd41HBSEVkJrVUMjIPZu8+H+EbJx/UTtuSvSIdGcbdOOAS+DtBdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388051;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	b=jIO8RTwI0v+j1KGK16TbaaDxdNSGr1HKBFZ7Y2H8D6WLuLQOFtPQJLIcUT/eQwrLbMU4
	 3TIlJkCIzSXRFYA+74rW77i17jMihxNRqMaoCIOzBx+XFrF5jELQYawpk1r1GT19KoLd1
	 e+v979lF5sEd/8n4tVqNDFdMrN234Ko3K9S1D+H1D3hQG+XXc3jYXi6LafROMhP95SMgo
	 GyPcFYTvx0dIBQQniAhQiDzhLgu+4vQBEUKYnraSuChqtfS400Yiy1VjqtC5L/YsRZ3BJ
	 9CJKXInbmHuJfQKj/KyVwHpzF15h16fin9E+VOry1wZlCW3QYSN+ptfFHIl5xSv4wjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1E551F000DA;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388051;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cHIhIn8iQSLL0xCiYOp6nWVCrr2Jl0lvcmjbDaobBGBQA9/cNILkWUSbSPoBKCUUo
	 1rTE1yPUB6Uik8QsJHKnkLSoyQevFiSqdM44NA9qJ2x8AtpvFomemOR+DosnRIZXK0
	 S0gm/pFzQR0qXa8Bl0YW7e7khpHjx4BMH/k64rJoC3dfHmAm1uB12RfXNtTv0yynWt
	 SjN2hwF8mzhdfyOT8pxXKxgF2hOOOuZcfAY2N0nUQTE7FHp41WY64n7/ZtsqL/K7Ja
	 lTsWFg1sI1Ms/RkJuO0wXla/0ef4W50SNJdrelIdmnLFdleUZAkjpv4H9bI29HtIDx
	 8iwbOkhnVmBtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41F1858147;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Sun, 27 Dec 2026 16:14:11 +0000
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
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
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v2-2-5b0e8bfa7c11@danga.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798388049; l=1065;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=cTInGGqInKx9qGRO+i5+9CLuSQWwpxjEnx5BTBsUdjg=;
 b=Gn0hbt5DeJXO/3jQQ0Z9oBW7NaKCd0vyNjpDk0T8TA5Q9dgZePrxFytvbpF1i31PR84j+nDRs
 kd+XefXk0YXAXyLG/+aLnFCTEgeQnJXlkZNCpzTzl7I8hccEmlI4pAH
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


