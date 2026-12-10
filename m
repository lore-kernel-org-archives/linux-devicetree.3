Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936374;
	b=tKNsgvgBxe2gspr5hKlxGCiHqU6SVfA38hepy575nUPtTaaW2zcY5Yl559qrURI2TmaF
	 QMWHxovavk4cO2v5HbTqgpu0m3REd5FcmnxSwJVJkOuue+T5nit0BN9T+mnNEefayF3JW
	 CTT0hmeQ9mnbB/5z8nvURCAxJN/Ue3vSqE97OeKwd4CrvR7C3r0e44aIHD76H/gK1Vmjr
	 rf6WGErk0yYFm9jpnXToY77b0tPd58FOyMO6eq+ptdzAf6RUN84DvFXX2+j+MrHb57FxK
	 jI3jbHjzMDDPkQ+M13yHeaVfzNt51T1gYuz1PIG3/ijeue8gmDIfkQshOz1umJhcq9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936374;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hJBGQYt13WTEHDVBuu7ASJrLpuA3tCn47LIvpi3sfF0=;
	b=VfaFERuXrx1X44bPruorJwunuUBPWcOJY5yyq1FzkbkOvecHq5DGqPFF+NApoGRvqK38
	 EaNhdey4r0+2TSPmIGnFu2+x2B/Qzcx1xhdwfsJslMFzAkZgSB4VGGpXdlmCbmwqhhfjh
	 e4P2HvkDJrh+OGYUBTWcZyExYLm2rBzLwy3G28tBB0rglzU2FwK22Y2KJcmLxQWK2WXen
	 SD1gW7yomWd4ltM+zh923XJYGNsRkCuo6XsEOway/2VsXYjrtNfm+qUw43k9vuk2pq8Dr
	 LGCgjmkR4BqmBVIaBF2sIg/if596wpVdZn6tgjavkXLeuatZJSuRsBaLewPja2K8gGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouJd7PB4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BC3606A33E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouJd7PB4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936374;
	b=WCJz0A6J9gKhOyXGY1A9H68ujF6Inhm6pyMAZyrDDBdykocC3yk4+XSjoNOvHNVahND9
	 rmTsKS5OBnXvOwld8ohQaVunQrxhqImYkB7JpCJcPyO2g3H/hs63rhVjaok+DAOHMPyeL
	 kSrpC/iLkFJWy5oXwhQ3iw+XT9Fl0t3UgSZ4deWUG9tNhOc4sitp4mf3XaUL7XpDrLg/C
	 lKJMPJVZ4qk6BHOZzuTyPJakWeS/YWoJrWigCLM2gszWvLMgzVjx3WD095HVp6o47qwuP
	 jEID6Ti4y/oeu03OVx+/oPWXNmh7nJxXRu9L3Klwt2CM2yJUUJ6Wgv6iRfFFMrAIMaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936374;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hJBGQYt13WTEHDVBuu7ASJrLpuA3tCn47LIvpi3sfF0=;
	b=TFA+RIKPiM0rgx/W/RbunKzRxCHwD2DSJmJ4n/pCajfFijoF6fPZPLWCMmt5l87j8w+K
	 9PO4Omun5zt4DlAUY9e3ruQnYKgmjzikDq8UGn6jlP5CuBfSWYKIiexpor4vdRsepyxpp
	 2svPumqHvwbwtjSHlaljyp3C1OLFlXhAq9bp47Ls/6q+0bRCnPaJE8rwLNP0ZnN8rQD06
	 L5M91w8lRfQ7iZ1aOmfmw4ZqaLghszSbvtmYNuUzGNtHaEFvOT2HisKr9dl5sOr6vGy7z
	 4yvCT4fbmX/MuIJ6g9zZTQLdC3rXY9PKINTqItCDsquTTVHwJweBnBk0m9NFBntR5WQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B74C61F00A04;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936374;
	bh=hJBGQYt13WTEHDVBuu7ASJrLpuA3tCn47LIvpi3sfF0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ouJd7PB4z12MWKD/ReKVqv9GHhvl6XX3HGf+z9UhQ0DkXJM59G7K1dCNaFTugsjrz
	 MMuQF7uXJrUXaKfNviXPeq4mSLakymXhv6OzeClHai6K2gx8SKlh7MJtw0o5L6gYd8
	 6SMoZ9fvHVp9R7ckhCXsLVOOKQjRsit1++suzrSq0gklMsmXa+3gHzW4ux9DD14h7H
	 T3cmYcYWwkUR88MjFgxvmgia4NB7DlxDNEoFWIY4e77VyDD+ZEBJ0cNUbFrZtemYJ2
	 eWsIR51yYypSxezfgTOCsgRa6+KRI062h5gDR0kzcu1WXYspVQtnTkqX6BkCROBqIt
	 +bZVmFfZRAVhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42A3C522FD;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 21:59:13 +0100
Subject: [PATCH v4 2/2] arm64: dts: rockchip: enable hdmi sound on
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
Message-Id: <20261210-dw-hdmi-qp-bridge_attach-v4-2-f68ba87b630a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796936372; l=957;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=SKGYqxTWn7Ux7tnnSZAkPm8WudMCdVuULW8gv5kLEjA=;
 b=Wd6DjteQpWvsmS9zOCgTfcFm41hEQglTM8DTsX0Jme7xN0Q4i2HsP4PflyShwu8HPY7MbvahL
 Xo9gtseLyEEAhX+FiiyHzU532oaqiaCfLMHDbY7bopRwnnL2eIjSN9T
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
index 94fda3bbfbc69..8ae3469d8423b 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,10 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+&hdmi0_sound {
+	status = "okay";
+};
+
 /* HDMI DDC bus fails on this board if Schmitt trigger is enabled on scl */
 &hdmim0_tx0_scl {
 	rockchip,pins = <4 RK_PB7 5 &pcfg_pull_none_drv_level_5>;
@@ -294,6 +298,10 @@ hym8563: rtc@51 {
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


