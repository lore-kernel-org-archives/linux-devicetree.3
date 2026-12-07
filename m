Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680679;
	b=jovD4KHyPlbbIW0sCvA4FxaQaK8j8aGJtYEOsLQRarEAZ73wDkQhh3zi9UJEWJkAM9fq
	 SMRRq/gjPpQysSurhtf8nJwjca0/rNfNjvPVFgwCpO9fW2830gWokF9ev+02/tAbRKmw5
	 +PZ2hk3ZwImXszKp73hmcLvl4J29hKNnpUATRT2SlwCpWTbPLHE2yHXMSp5nFo4DF0v45
	 4KWVV7GvBdZs7bXwKksegYCBdW1OIxgHf1OMNHRJ2qxRDfRaqPY1eOYAaj5JUlrQMJQUc
	 PAXKNxCxccnBqOIK/cWPv0sKfmtG/q9NP7D8b33qJkwfNZLKz3Gkg+4BvuPX8QyPU5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680679;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9OCC2YIKFes/6EkVO+/r+cAw+FDaIpoCd+F+w17xGLo=;
	b=UlNAkYunxRA30EDsXjTGcHpWk/UZcNrdj0LAvfspOUYHzEX0e8xg2U6NuTqrys3w6DSp
	 KmNyd781qWp9LIZD57NN79mC0n47MaRar0PipSl+7JxDijyE4xBPaF0vo65cVCcCJSE7R
	 2TEsgockgwnXfcfH2B1m/prB4NEp+EGsI3dwFsg7C5kSYN8yI5bubzrqrey5OEMPV2SR0
	 udNph3cIzGiW9DrPvkBvFUy0ZutyRQNqtf6uVmuYfuKPWWsbwO618XSm4m/TpQpeJLaoh
	 4zZdHOXi/VY8Uy8SKINPm/Ju6JABFqwZqJno7Zl8URehMSdMFWxQN2fSepckdnifxwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ec1OA/Rm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E864D606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec1OA/Rm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680678;
	b=G7RhkvHppsOZ5jsiyMuK6iEi4TgHv1IkDAiM3yfCxLgOc6vyPGzlarFEUaPyUBMx/7Al
	 MHabNDUAnxQ3fukepIqni/tQ858IFTG7FP7k7dfYM+E6wD10JK/5jppo37UvNQFZHWbfH
	 dr8elgB9rn4bOZVmR5TZFovdCCPsAL5yNPvt+nVHI75dSEnQ9mYSOEfDSRwrNjNf369yV
	 kvNYewA1dodvWmd+ZuGeK2oB8HFk4jVSJ8st3V5f4MdXP8ObNkN3gJ4uRERxIu+3BVjTF
	 iY7YiLakWR8nvGRBqLk+QEfxMuxP+ElOUC2k/7xBrQk/JJZ70oKN5XtIYy1vpks4Lew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680678;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9OCC2YIKFes/6EkVO+/r+cAw+FDaIpoCd+F+w17xGLo=;
	b=NOUkME4p3n1RXmqHf3PcnkTBdh31Hg6EY6+qAcnWpbZ0OjtZhE3i3/54ebl4HKWvdrHm
	 oSqJuWGpfmAoFORRIvN18/OoFDpv9+ErYNnO5rGTOh5Kep34jFexYXHjyGBZWz3rDmWAS
	 8T7GubRTYBrjMtgfmvGiIY+DNo9DcG6vQZrI0eWZdRlel2n+p5P+2Nd2pVz6PBqxWnT3h
	 jT9b1HH+JRd5Q2PjAj1SVyv28kXDaYuJxLT9yDFMOebzs9L+LDqSqbuoh8exXg47cbDGT
	 2MUCAYAxjVaBqGEwLvDNFAvJxM4Jz/sboa/iFcjaFVRU8lXp7+6THKV3qT/g8Km0R5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48F9B1F00A04;
	Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680678;
	bh=9OCC2YIKFes/6EkVO+/r+cAw+FDaIpoCd+F+w17xGLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ec1OA/Rm0Quib8pBqKp7E08gGM4aNGIEuRGtrxGuDF26Vl3L6aKa+N8l9B+XZDoSW
	 /lU9UkEdExUer/43Mv0HqzHZcECQP+rkl1oUnRkNPezJLG9TR55QbhIOBemfjdFqzm
	 UxZhWOOJy14DAkJp7C3WYrlBts3ZnQ1SivykZuVTSnoCwNMxQL9F+3j2H6AvgPze1J
	 yyBaqWG27XGdHDsKjKMT1Jz3nm9bv7FkNBxenXQfxURCXh1p4OrbmjFtHoLaV7p+Nz
	 +hcJqq8OIv0HSdGkBLy9O9aR7ooIHRHsFA5raScePyuIbXonezzeeLCf2Akg+LTDrq
	 jTU1HkpoEhefg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C62CE50F32;
	Mon,  7 Dec 2026 21:57:57 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:57:15 +0100
Subject: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on
 rk3588-h96-max-v58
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
Message-Id: <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
In-Reply-To: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796680676; l=1223;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=D+PA1ucHCPIbbLcTZWRrR97EKL2p8oPOO8tOdskWUKE=;
 b=LdTApzJVWTt0B+bUT4ZTlYjrOD9SyM9X4mhdXiGrS554p6uXt1VJ7r5Wmxw50TtyYB5ZXkSqN
 I2X1En73m8wC/AbD3NG2sD5hLuI6yWoWc4OLFhWPvvePKXPimmnJjKR
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com
Content-Transfer-Encoding: 7bit

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. With
pull-ups enabled reading EDID works fine on two tested TVs. Exactly why
this is necessary for this board is not known. But there must be some
kinda design flaw.

Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based on RK3588 SoC")
Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index e869f7ecf93ce..8833d04480da5 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -348,6 +348,14 @@ hdmi {
 		hdmi0_tx_on_h: hdmi0-tx-on-h {
 			rockchip,pins = <4 RK_PB1 RK_FUNC_GPIO &pcfg_pull_none>;
 		};
+
+		hdmim0_tx0_scl: hdmim0-tx0-scl {
+			rockchip,pins = <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
+		};
+
+		hdmim0_tx0_sda: hdmim0-tx0-sda {
+			rockchip,pins = <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
+		};
 	};
 
 	hym8563 {

-- 
2.56.1


