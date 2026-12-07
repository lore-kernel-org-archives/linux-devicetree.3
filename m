Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680679;
	b=ZGs5SfPTIZisuGci4NuskzaQbv1mpcG65GrF+emhPv/mg5ukDKBBelm8wepEm1XhE+zU
	 gqeOfDtkLF6T0JPzYrTYroOFwxPf2T2YTzJd5duYBJgqRWAY9H4YCKMhEKmUXr8k+qhsc
	 1DRh3vrW4iIwH2aOt+5MKBvcvk0kYTJSsZy2VNZs0J5SHSfF4d/oUr7ueSylYY2ClIUHf
	 THSYZOGwzDS6LgOKemDwR0RmSJboJFg1k+GuCNtcbgS5Do/vU+cnZOtZ35kRmgMgj8vM2
	 WH/NYa2++tkLblnXq/VbyW3l/9ZYMziqx58IrQ3owV+u2kWw+QAeqjyWyWS565M9NHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680679;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ENRJcXrqPVYzCiWJUjAy3tqrb4Rs0kQzpio/NoaAF2A=;
	b=ARkYiWpP5Q16z9qMX5zuvg2gBWamhVuhLVAe2GrQCHcjZhQhJNRNeI1IcCVkWZCFQay5
	 Pw7+ImPjJ5kG2QunTxba5h5LAJXKxw5a5/wn4hFs5YLAmdgndjeUusitqYxs+xgTx9reJ
	 esfm+SPmf/wm/+otwFBiEitoa/ptzoLp3aDEcuhxdrLNOM38PUjPyanWb5U30XDT8wGiC
	 gd3ROJtLodogdQtUDESIGcdkHJ+kc9wULrWxmWXKd8qYEtqaTxppHQ6Fs9NDXtudnfKyV
	 Qe3EysOSF5yvIiKkSVYwLApzBlxP4FoE5S4aEFesJOMiFtgo/XNZeJ8V7+rRuOFSf1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNjJvoHt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C20606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNjJvoHt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680679;
	b=uGRmeTYJw68emhxM4L8Rv52g1koGLVfkO8kDwrzNKBkUOZfVOiPEgySHlAQYEQJN7f4y
	 gghTl7hjMxuexRTv1dtm7EGW4B2cBx8qAeb/zvph2v/uAv41zR8mRGRZ6YFBBUbINju0H
	 7/RXJ62sZxr8/avkzPWJBCZoQddcbfakfAqJMuDrFEFSkhF/VBYJ8x8nssMRDDlWUEqum
	 xywMG2RbAfmdN1FM9175fZ0rOgaff5HiBT3fnbt8mPAyMJv5eizDHws/5Xu2Ue4GXgcb+
	 Ljy7x7i2YmOZi45MiP8vQl6r8foszS3zHtF2CfDHSqi2L4i0vNWXcKX7J4rGCYgYW+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680679;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ENRJcXrqPVYzCiWJUjAy3tqrb4Rs0kQzpio/NoaAF2A=;
	b=GZpPeEa/YZJFKrk+SaJsgwaeYcxSBoZ9UrFnk2iHKIfC3kWB4sDb1n0KDO/pOQdmB5/a
	 E04XNpWvfQJRyn3ptMKgrUiPid7EF3XiDhJkbGj9QpjDgHJAPEaDEXX1tIZB7zjsORKi7
	 CDYqdtIjWqnw4Ls27MptfYcBuA3M5okerN2eJOICuMZE21H7zuvdRG0AKjAqn4ura9v7s
	 MUJiRVmBrFjJeGrtaIlhqv3z1xBT0GmzbquHdqwD9FotkolS6fxqlDcGmi7ObyxpE/0WW
	 ArCirFTl70khAzAWg8UlDak2lwDzh3qxmgMsknLGbjVumMsXPmHYT8hUt7s/hXGv2rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74D6E1F00A06;
	Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680679;
	bh=ENRJcXrqPVYzCiWJUjAy3tqrb4Rs0kQzpio/NoaAF2A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WNjJvoHtYoQNM1UNy1LyRtMQ602L1VRgAnkbJVboMFOlASQlQWhEwkyUDd1JecRnu
	 4XWisbatnn4JB9EKNl2CSEyxfxOe9pKLlCRrmK+FNyu90ce5hz2h6sq1ihyZaH17r5
	 hKuR6PI+e7GkV6UIkQnAOi0wnrYZ4k2AqJe16GyDqu4uPihwwc3jsyB9MY0Jbqx7yi
	 g99Y2ATQrWtpsdBqIIt1htoYEj0yY/NFee5SUKeBw7YOolSIzkFvhEPNjJ8MkNHwro
	 3XiTnjq2+/my3PEYihZ1LDMYE6qR79bfqQOD4+kvC3+KTwer7vkon+TWxd+dZ7s95w
	 bpPNlBXn7ku6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F23B450F3F;
	Mon,  7 Dec 2026 21:57:57 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:57:16 +0100
Subject: [PATCH v3 2/2] arm64: dts: rockchip: enable hdmi sound on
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
Message-Id: <20261207-dw-hdmi-qp-bridge_attach-v3-2-088dda295def@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796680677; l=838;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=R3z6i01cu6WfJ7R7lp0y+1wcsQIfMIjda41icKlzC7Q=;
 b=BN8fQ9yAwAIb+Gx2DnCp88z5w+3BXHOFwnDPTOZILJhCZ1vp9MvgX3aY6TM3H3pwDkzXrBRAe
 ZXdbOto2IPpBQq201yzO+wTaOovK8JFbng1XlPJmgPidlPVLvL8geid
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com
Content-Transfer-Encoding: 7bit

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Enable hdmi0_sound and i2s5_8ch to get sound over HDMI.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index 8833d04480da5..ad0733aebbba3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,10 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+&hdmi0_sound {
+	status = "okay";
+};
+
 &hdptxphy0 {
 	status = "okay";
 };
@@ -289,6 +293,10 @@ hym8563: rtc@51 {
 	};
 };
 
+&i2s5_8ch {
+	status = "okay";
+};
+
 &gmac1 {
 	clock_in_out = "output";
 	phy-handle = <&rgmii_phy1>;

-- 
2.56.1


