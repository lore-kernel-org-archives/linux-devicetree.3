Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524040;
	b=r32p1mJUkQsClkceB8Yi3w5G3vr/Pb706uBA/EiNmlinp7X9+DzY+OyCiCjZ1Irc1M+D
	 iPlGlqmpfUrAFHXNG/nDnYkc0Wr06jQlTEgM2gri6SrtYWJizI71CPnimhyPcqXt8Q9Ca
	 zHUpDETg1uOSsVNuT4LCh9B+cGKN6x8GLQFX9chIZQU45UUr25sY2IC6VS/FW/BvtpMUZ
	 6mjv3Ycb7rVHDpIJKbPBfYTkBCa+tamBFXwk3R/jpEfi+/eyHlOdxs7rwfkdM6aDVXeRc
	 PXCu8Jy9RFZItroHApBIU8ipgHIg2LFACm/+cqTUG1EnJ96TgUCzcTqrjLfjUASJ0Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524040;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LiNd2K6G4HJ1TS1uVSYrGyWpLQJdfpo7lIcRzIwdQVk=;
	b=JnX4rv0/hERkQFFB+yzffSQ51PLX3o6uh07mBMPjgLK+xnB0pRQepO0mwaV86D24bSAM
	 Eci4Y43/AwmhjBL4V/V+1g0MBxWi1IJ8YV+plr3bwgZzIT2Ikhm9dPVMWAS6WL6QpYou5
	 Rit9LDRKPZU9VSGzAz8KCPYJT7B3yY76XsS6lcvO28hLdvRSnMSdQbqO3iJcNH4yWMghk
	 8KbgIJogo6zCQlIysIkiZ/lOYSuHhOG3BumfFYJLWa+JTkTsPrGZltwMLb70ox7ml3E7H
	 NDc6mXoT02KsMPz2/xmVydwCevGa688KOFhQ9NYVB0l7fqp+KLWmRecKtqEcBGqGGrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWQlubiO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53075606A68A;
	Thu, 17 Dec 2026 16:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWQlubiO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797524040;
	b=T+45rdT2DIkCsmHixDMKhUXXUHLPvjbPgJXeBMVjoCSWsPKWuDKU80aInohyx47iiIRa
	 LWUe8qFtRJuTwlqzzewhxYxYVVLFdgKGbQyh0tqvbfBcvDpAfSr1rJ02Wr9psNVJLZ+zc
	 o51aZdYGPs7hcxJZH1TR5h037u5tPx+GTttdnkv7y+GvrjZl3QmXZehTFuWTanoFQ8GUy
	 glFchfkPB8WKdjZbmBHNY1QsVRlokrhDf+XXTgTS+2nuemn4+PtFCabIzyR7xhJeOp+Y3
	 jlc1n/dcZrF3mouqIwljMUG6GXJrhgmOurMrOMAOKLjBFNx6DKQ/LsmBg8CTuXZTCEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524040;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LiNd2K6G4HJ1TS1uVSYrGyWpLQJdfpo7lIcRzIwdQVk=;
	b=gu+p9GigSwGgLVvTB4gDfsLPmY2/CtchYU9eelEgwAl/ZfWG412nX8VAebhj3+IbC2Zh
	 GfUKGWZncg1Dazb74To69knIon849e7wLhf9vIB7yF4PgGt/Yy4dNYGVQAMyyfjye2Qv9
	 b0CJKuH2OzzNGucMPr8eBVoKHpROjfv217XKpvyfBcUsae7Myi58Mf12o3+KTojD25+Mt
	 XWIBFEJ0P3qSVK8iyEybQrdFkM5v1CUG8+smB6M0KMNM9wwXkim3ZeX5XK7tcjOuXiBHt
	 BOQ/xUwflQYLbVP0byLbYL+L9u1+YGzHY46ubg5swAaEX3RmjjsR/UdAA5S0TMLjZoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A833A1F000DD;
	Thu, 17 Dec 2026 16:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524040;
	bh=LiNd2K6G4HJ1TS1uVSYrGyWpLQJdfpo7lIcRzIwdQVk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RWQlubiOr7MT2OgeQG09Qdm9NZJ/DEU6yS/7sdzifXhgtdeeMR5tWeShu+cfl0VT+
	 cF7S4AzNKNUz+EYWgT5BH8T8GTZ6Uzag64xk3sGue0Weal/v7DM8czRC2Hs5Ss9Gy9
	 yJb9Gr1oJDUK6OSrXvTJabmMMPCcz4Tz5nWzpQp1cPYy/9OAn9bFXbS1kcYl/FfSZP
	 /Shr8kG/oTNyEM4li7x6R28D1yqGL2kJV6du91r7dj4D1yoQ1kz+0/rbG9bXEB8EK1
	 3mTRnPT4YSpL5zBwKwkseq0WMpzQCmp4jdWQwx2T1vz4MDXMbJi1QyAtwanZzAaYCi
	 NdPqf8xQmnrFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 39D5654DCB;
	Thu, 17 Dec 2026 16:13:59 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 23:13:56 +0700
Subject: [PATCH 1/2] arm64: dts: qcom: sm8550: fix the L2 cache of CPU2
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
Message-Id: <20261217-sm8550-cache-v1-1-b658b4ce0dfa@gmail.com>
References: <20261217-sm8550-cache-v1-0-b658b4ce0dfa@gmail.com>
In-Reply-To: <20261217-sm8550-cache-v1-0-b658b4ce0dfa@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>, 
 map220v <map220v300@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797524037; l=1287;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=S79k6Oa6tFycT9MxFdQJ0lt0jl53gZESxqnJbgyqfKI=;
 b=1XxnZKZOiLLCGwrQmTGnxxruLlVih3mTa582MANvIgRzXIdrArJnhsydONyrPi8Bl8xBUYqA2
 bkgo7CdQvQKCAFOwIHwn8gIMvdr6X1p5bR1KhnHM21KDHrhJzAB58qY
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

CPU1 and CPU2 share one 256K L2 cache, CPU2 does not have its own.
Point CPU2 at the L2 cache of CPU1 and drop the extra node.

Fixes: ffc50b2d3828 ("arm64: dts: qcom: Add base SM8550 dtsi")
Suggested-by: map220v <map220v300@gmail.com>
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 9f842ed5ea2c..db2f2a275dcf 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -133,7 +133,7 @@ cpu2: cpu@200 {
 			reg = <0 0x200>;
 			clocks = <&cpufreq_hw 0>;
 			enable-method = "psci";
-			next-level-cache = <&l2_200>;
+			next-level-cache = <&l2_100>;
 			power-domains = <&cpu_pd2>;
 			power-domain-names = "psci";
 			qcom,freq-domain = <&cpufreq_hw 0>;
@@ -147,12 +147,6 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ACTIVE_ONLY>,
 					<&epss_l3 MASTER_EPSS_L3_APPS
 					 &epss_l3 SLAVE_EPSS_L3_SHARED>;
 			#cooling-cells = <2>;
-			l2_200: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-				next-level-cache = <&l3_0>;
-			};
 		};
 
 		cpu3: cpu@300 {

-- 
2.56.1


