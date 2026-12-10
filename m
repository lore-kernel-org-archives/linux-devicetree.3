Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936374;
	b=5IkGld6B5xvQwIqOilYsimniV90roqEWTy7CdsIc+quceLgzl1gClrQ4lAnepEUIm7mW
	 2qfeGL9SL1ZNtwGyWggptcLVMagyXktoX8Soe+K2HvD7JGkcgHhoZj/nt7kYJCDZhJBgO
	 vl85/QPcaKq6kxVD0wlqI2RHBhvkI+A5couVTYQCmLukKfBv9mV+ILHm3A5eAeFzjsSsZ
	 bq4jw0R9FjABYhsylLlTagUBZeDjzkJzApCy8gSBRaMZXCYxAtrFVGBem55IakwwA9F4F
	 /C9r5j1TbpuqgLj29/x+AlASbXacKws6Se2gH4cFKKZOk+Nn/WcfAtOdtMqQuNspjjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936374;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KkTWJXO/bVcUZ/07o5Y6uokTv5umgdK/FnL86qQ3Eqs=;
	b=NE13nHs4O2jF7XjFPIxMYdgjj85jZY2AK1SLpalAa6O7loMVVhxyDLtk1gq9tO386gL5
	 dimDObpJNL/BzmZf5JjBqhTJvtlLLPOX0NVAShsOfa7J/A9hEyaAZf7ff1xSfeFnjtPeg
	 vK9ye4jTX5ahqxe0l0wBiiaXpWpEITuWytBDrjZv/fgrvfJEYRlM9wPWYgfdINUuIabbl
	 1lhsFVgLxHsIMGwnllFjochyG3nXA69LEwXFW1xNbrsDbcMqbOLrnyTMdXChwI2jv2WPp
	 bA71z1d0qJsBGDMnicc/kfgqkD8TOWNlFXpVv9JzbaTIuu03iuxFlSCA3OcOv7X9xAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OO29oUm6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857B7606A33B
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OO29oUm6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936374;
	b=A4TI4w+Ljzcvgd+/hdRZq5yEHCY8Uz+LMGBCPwL15aafbv5GDJwXccMhQxLnmR1mIwJF
	 p+4mRCMVSZ/nYt8r2j4mufvuGMSoM0WZd3cNH6jo8itWDU49tp/D3uirivpF3cAzvscg+
	 bapb4V3gi/Z1kb/1s8L05fkHyjrRfDBzAk1tLl8U3tAMtXBY+IlMhtHSM4HTroOKDkiWq
	 j2Vnv3ffu9s1miebdGxmimVux3gJXtSvAvU47M/yRkZHSRGEA5eXkboqUU9kUl01ri3hf
	 UCyk4JC2+1CcFFndZhpEMyJ80sE4uZqKryTA1Jxc/8J42tDpZA8pzA/2I24TCz/Ik3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936374;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KkTWJXO/bVcUZ/07o5Y6uokTv5umgdK/FnL86qQ3Eqs=;
	b=v89NkPLbywE9x6RIhNCkYQANzWrMS4LZP5WgRdJF7GJ44YEzKffths4N4iUg3xaHKThm
	 MzA+Rfe2T2DyaNPeJ825mmAPp82AhzY4o2ouPEaKC9HKvSuxrdOi8XNsi+44AI2zHgJIL
	 qQKVPNp7e9VHD2rEHagmW0mMysU6OcK8oeA1aeBo4//5NLO199yl7nSDTmBRB3ruNOufv
	 6gdYDyEAQcOP3TU53cGsdqbn9ixAiJxZZ2E+JqgiZm0ZeMuSTU7IhmE1REHC54WcORUbH
	 RY1Jxg0gHXf3UIw4ty+PqVYYNPIZE0taEyyZ3dw9AzASBTmgK/84CZej+7xVyomWSxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 86FBE1F00A10;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936374;
	bh=KkTWJXO/bVcUZ/07o5Y6uokTv5umgdK/FnL86qQ3Eqs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OO29oUm63ZNQUvjV2j7ck/kzEAcpb+C68UOVZHePnhPjccNk2sZPqddHpENanSLQa
	 OPljP00M1DH7Whovh+oNVRg/55/StdgU0CwNUNdHHKRydBfQP0RYllMUBE+4d2VAKb
	 +YB9rKD0GR6e9LPQFxaWiDcC6WiduKNzwnNkY/2P2z0xx+csqv0wqKD5W+YlTMAWxI
	 qRWdR4/bcxtpYYU88paS0+wyGW7zMsGpG6W8WIdteyFAfzw6DXNqLaESuADXHAUU2j
	 w469zYnjtEjBlpTqGjW3YQIqmproPpIt/BxkfHnwQMiYilVlLSOEzTI3MX1UbwgluL
	 TtT1IJF5UcPog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 12A6152301;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 21:59:12 +0100
Subject: [PATCH v4 1/2] arm64: dts: rockchip: fix hdmi ddc on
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
Message-Id: <20261210-dw-hdmi-qp-bridge_attach-v4-1-f68ba87b630a@gmail.com>
References: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
In-Reply-To: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796936372; l=1159;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=YvXG9VBoxixQtQihnZoUjUoUule8GYdTq6/jzTaaYPE=;
 b=Eym2gV41vT52BN/AYTO56rxTKXTt/GcsbPcLFRwqKsg6i4GkkBff9Cz7H4tZZU0NHLjSaIdP8
 pC81OfwHFcqBWv5TsOQ+niX5A8Xrde0BG+0yUrCyiNcPALv8oiLLWjm
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com
Content-Transfer-Encoding: 7bit

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Fix HDMI EDID reading by removing Schmitt trigger input on DDC SCL pin.
With Schmitt trigger removed reading EDID works fine on two tested TVs.
Exactly why this is necessary for this board is not known. But there
must be some kinda design flaw and/or signal integrity issue.

Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based on RK3588 SoC")
Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index e869f7ecf93ce..94fda3bbfbc69 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,11 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+/* HDMI DDC bus fails on this board if Schmitt trigger is enabled on scl */
+&hdmim0_tx0_scl {
+	rockchip,pins = <4 RK_PB7 5 &pcfg_pull_none_drv_level_5>;
+};
+
 &hdptxphy0 {
 	status = "okay";
 };

-- 
2.56.1


