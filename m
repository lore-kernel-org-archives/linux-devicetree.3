Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798901750;
	b=RYA+X3rJq78+S41CbmSu/vQW/qyEApiOJTBIP4XwxbLP2oQqyX4FcQcTCDLmWx4R3eIU
	 g6lOlAxam4EULZnyoMfGVmvrETKnhSu8kOtv7b5yvGNIDE3/fmacgCUplXc2HSYEFvB/K
	 VUaUFgmdL2TKKXcZyoYZBGsMTY/K2ayXRvJ+7jRmt6HN3otBDyZFgnHe7LpGfqcjzZ2Oy
	 KyLeGM7XWpzP8m590Hxv5ArIzTSzb5m0lEWm0at1pm6Ts//Jvte4HHtNtQOkZnNUhOcfT
	 8okJbX76ycW6ZOKGjrhwAOU0gboPdT3iLhYBqqtbzAKn0lsUhHqVJGow3M4DtQnCcVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901750;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=l0BSQMTgFZBep9KidSLqOBJFE+Na4RCySfPXWVAL9c0=;
	b=NkPNBbrtuvH8AUMMTFPKOvHkvNG+lQpHgw8s7F0H8fExrao/ScBdEtz+/ZQJJuvuisjt
	 ytB3BMPhc8x27QYVpfcgxXIrnLo5pCs7/rgg3RB5Kee0fr4xFUewEEL54KosJ3qnCyDFr
	 5M/oexvKg4DOd4D7uRcsttpF1o5dExQWq8uWilsIl0NHUnHEOs3+/OmvdY3Z/5T0NusID
	 5NLcQbdoObpKyvZ3uyoxFL9esw0YRC6Wh9gnYLgLT5hNq8SoTHTRGU/Pjvia9I5e1Ri7N
	 DQChARGDtzXPNfB6tBN7XrUAB7bHqfKYG6Hm3vZr76jLFMfq9Bz7zLYX0T66uxJjGxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jb7Si6Ov;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8BA606A31F;
	Sat,  2 Jan 2027 14:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jb7Si6Ov
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798901750;
	b=wK8NpBPffKydFYWLqqNoXtfmPUcuaCMCXMVSVXuipjQimd6mrujmjIMH4yLDEzDbPYIP
	 A8i6rwK3pu2bhW5ElJVkSwUfZBk3bfgescdiwJvfbG2ArUZBxtweEb4qrCWb35mFKNJI1
	 /6l7Ic8A6c1zKHr7unOOlzJDVsmyLaLO8hVNvZHsFCtClr9LeQ5ZeDxO90ROuUm3nAJtd
	 Iutq13KbM7pNGMAP7OfECuSIssnixxed2sWQ1xvxqoHs3y1+2nUD571mf08iuEhLk187f
	 O/6ys4Kd7N0U9NqVaMphHz2URsZXIr2IpfQdbeouOlajUm7QPbCXGUf99kAnTKajXfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798901750;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=l0BSQMTgFZBep9KidSLqOBJFE+Na4RCySfPXWVAL9c0=;
	b=ZVvnJVhJ9tdK/KUnXEJm+z6cXTH0WVMTdBZc9yWc6QmFvalDpLnQmKRn22bYclPdA93h
	 9tHDobEv7/FmIstHRrFSO4HZVJfU2C+96pfoA75936ggo3MouQeWf0jR8zTkoZEJX8IbE
	 ZXEUebTdmvx/K7tL+EeW9e5ddTCIWWFPGCQqHEzP1EiBz+y5qrzEdKW25eV98vbRns6Q3
	 VXCQwfIEYg3aUQaeZKV/RP5jhllT3yabqAZeNSyhV3fhLW5ja3eYvgot+qUU2mzdFlQ1k
	 aJwejdjTn1zQbbmhC7KY7kUn9Gsfk/u6y2RWD2H+HzV/3zojjqqPxLG37a6/0ACNgvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9FFBD1F000C4;
	Sat,  2 Jan 2027 14:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798901750;
	bh=l0BSQMTgFZBep9KidSLqOBJFE+Na4RCySfPXWVAL9c0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jb7Si6OvxMBLyNs0rKGI1Yzt9KQKG10At2cYtvzyyEN3yt9jdYI0y3aetsUwCw6Wj
	 zTh1X6WiMkdElLwUHq/1Yu/nuW2Kct4aoTV+Xnw9Q7iVezgTksckvCvDpR5arxd0js
	 X01PDOIS1zbmA9XQGZqugF62D3qJLPrAIwJh//nkNcZX3ufKkO5qWlKsN+XUyJID/K
	 C3oZKa2n6j5V7Uq4DOKNB7Y2VIxXCNUAFCuddRUghyHepstej5bDJIwMaJuSNaafRu
	 CkjHZh7ha4w4ZVBvXgLVhPfYUK4xdVpkC+rbSeJbcIC7axP1gEHjcnKV+MNumQySk9
	 eRqzcpl/GAEBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30362595E4;
	Sat,  2 Jan 2027 14:55:49 +0000 (UTC)
From: Daniel Nagy via B4 Relay <devnull+andy1210.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:55:49 +0100
Subject: [PATCH] arm64: dts: qcom: sm8350: Fix the IPA interrupt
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-sm8350-ipa-irq-v1-1-c6c4d371d4da@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPQPOWsC/yXMQQ5EQBBA0atIrVXSSkSbq4gFrZqSDKZrRiTi7
 tpYvsX/BygHYYVXckDgTVSWOSJLE3BjOw+M0kcDGSpNZgj1bfPCoKwtSvggVd4X1lVk8w5itAb
 2sv+HdfNYf93E7ntf4Dwvs9hNZnIAAAA=
X-Change-ID: 20270102-sm8350-ipa-irq-29ff58c9283b
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Daniel Nagy <info@danielnagy.dev>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798901748; l=1967;
 i=andy1210@gmail.com; s=openduo20270102; h=from:subject:message-id;
 bh=bkCRq2Us+M7g51pIW56iLZKzNLp2RvT3rZ/HoFs7l6k=;
 b=W3e4lk1iwHBKjhmwZrc4/7OiAi2Mt//Q7dCoLvsZtjYPawRD9q9WqSjYHAz+8frMLiH1SqIQR
 rfAAU7bcv6PBxa7yBcNJCWgKQbQ8Dvp5Z/k2qVRIZzTE/beWwH4eqJb
X-Developer-Key: i=andy1210@gmail.com; a=ed25519;
 pk=/BLXJ/3rm31bumQicp0btL7AGbOzYt8CW9yJEr7e+J4=
X-Endpoint-Received: by B4 Relay for andy1210@gmail.com/openduo20270102
 with auth_id=2098
X-Original-From: Daniel Nagy <andy1210@gmail.com>
Reply-To: andy1210@gmail.com

From: Daniel Nagy <info@danielnagy.dev>

The IPA interrupt of SM8350 is SPI 654, as in the downstream device tree of
the Microsoft Surface Duo 2 and as on SC7280 and SM8550, not SPI 655.

With the wrong number no IPA interrupt ever arrives. The response of the
IPA microcontroller to its initialisation is not seen, so the driver keeps
its power reference and never suspends the IPA. On the Surface Duo 2 a
modem that is started a second time, for example after a crash, then
asserts after some seconds, each time again:

  ipa_hwp_init.c:420:IPA Assert: 0 failed: ipa_hwp_init_rsp_timer_cb

Use the right interrupt.

The bug was found and the fix was written with the help of Claude, an AI
coding assistant.

Fixes: f11d3e7da32e ("arm64: dts: qcom: sm8350: add IPA information")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Nagy <info@danielnagy.dev>
---
Tested on a Microsoft Surface Duo 2 with v7.3.4; on linux-next this is
build-tested only. I have no other SM8350 device: a test on the HDK, the MTP
or a Sony Xperia (sagami) would be welcome, since their IPA gets its
interrupts for the first time with this.
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index a4ef0cd7f..1dee0ad40 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -2209,7 +2209,7 @@ ipa: ipa@1e40000 {
 				    "ipa-shared",
 				    "gsi";
 
-			interrupts-extended = <&intc GIC_SPI 655 IRQ_TYPE_EDGE_RISING>,
+			interrupts-extended = <&intc GIC_SPI 654 IRQ_TYPE_EDGE_RISING>,
 					      <&intc GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH>,
 					      <&ipa_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
 					      <&ipa_smp2p_in 1 IRQ_TYPE_EDGE_RISING>;

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-sm8350-ipa-irq-29ff58c9283b

Best regards,
--  
Daniel Nagy <andy1210@gmail.com>


