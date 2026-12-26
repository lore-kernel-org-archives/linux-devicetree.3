Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300546;
	b=Uq0uoelcUcs8Y6mKWVHtsnd+UACyXZlkW459YmCockj1FSRSX5fHwwsTC15pS9Kkv/Au
	 eD3Ggm7PC9SSVb/zh20tQj2R10JEwsLgnTY5U7rj/KgOKJ71PvluYzdHAPJMxB/fx5pwf
	 blfAVP2ald5kvrHcu0xtuhJyIcjOE4BVGi4cM135PCvMFXLehgPSiPEAUPbdY7JtYqTTO
	 v5Xjt5/9UJ/0jdD3rbmaHaukkAClFkJ5UIcY484oe/2JY2QIGDaDm3EkuQM8mRNkBFjdm
	 zCSfTphszIjO9y1zSWvJLEBcjOw3iQF59Oj6vrYsDgAPbVVIGniMxt2EQsLqCcFiwBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300546;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=4cVwWSkU2LQ5tdwxq3onVvCE8CEGJpA/rjtKc2s0jBQ=;
	b=0RWJduUJpbuaDx9jn4QpC9HsFi4kRKMBMhwsAwHsFXifKlfPpFGy9JAYnZdlM5CUd+ck
	 bnbImBUwqoIbnAKw1l7UIVVzg2fEQBQHZSSNL0M658ioRSYiXvV8Ne+c3ioAA6EOa6lue
	 ky2/u/RodzESGXItqtSX9vhCtJL16fVuKyz5tOj8EZUicoojTcr0kAE1FMSMae4WmLuym
	 llx3ZWq+5j1MU96XgLfrfcpRYrNZOOFRDQ0s0PX4lyquglGahH+Ygb9YeGKG2mMfZvI8P
	 o3j04Sx4fC3d1mb7cmhjYOOiesX44jK0vHUVIYouPYT1CfKGAb7imBsZeRFeXNP1vnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lineageos.org;
	spf=pass smtp.mailfrom=fe-bounces.lineageos.org;
	dkim=pass header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=p+UXpxxy;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=BfAaLbpe;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880E0606A680
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 15:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 880E0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lineageos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.lineageos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=p+UXpxxy;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=BfAaLbpe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-2eefaa527c; t=1798300538;
 bh=4cVwWSkU2LQ5tdwxq3onVvCE8CEGJpA/rjtKc2s0jBQ=;
 b=p+UXpxxySoZrZNtRDPNKY+IqpRk8v+do184zhOKdFYBdR/kilAgdhM437gIM0tSPPOJdE9ult
 i0dieNXz0qUKwBX0zHB1MCpy7GUz0f03XVUdIWTDaqUbpc4TCAKc1YFPfywD87k/E3ovzJ078+O
 0lEhFwwV4GaeX+QRUPla9XY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1798300538;
 bh=4cVwWSkU2LQ5tdwxq3onVvCE8CEGJpA/rjtKc2s0jBQ=;
 b=BfAaLbpeHuRI8rit6f7E0oWyyO5MRNfroAM7o5ayYdYa6PG580abLNEXUUCG8nwQ2VjAteB0y
 zCt3pbxHJvcnBM3IzZaV1V0Vk3bFN8ZIxdy4NFISfNd93rnVGR4LutaRVAAAg+4RhP3T2bCXTIs
 QUJVU31pUrvgClI5Cxnu+Os=
CFBL-Feedback-ID: 6b2fe37965b735d581923784:c7654e2605363cf63754206abaa61226
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2fe37965b735d581923784
X-Forward-Email-Sender: rfc822; niclimcy@lineageos.org,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Nicholas Lim <niclimcy@lineageos.org>
Date: Sat, 26 Dec 2026 23:55:12 +0800
Subject: [PATCH 3/3] ARM: dts: samsung: exynos4210-i9100: Turn off VARM,
 VINT and G3D in sleep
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
Message-Id: <20261226-i9100-suspend-v1-3-47d9e9d9a361@lineageos.org>
References: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
In-Reply-To: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
To: Russell King <linux@armlinux.org.uk>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 Nicholas Lim <niclimcy@lineageos.org>
X-Mailer: b4 0.14.3

Nothing needs these supplies in sleep.
The L2 cache loses its contents with them,
so this needs the L2 invalidate on resume.

Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
---
Depends on patch 1: the phone does not wake up without it.

Tested with a kernel based on the Android Common Kernel (6.18.70) and its
own device tree: 3 of 3 suspend cycles resume. That kernel also restores the
enable bits in max8997-regulator.c on resume. This should not be needed
here, as PWREN keeps the supplies on while awake. Power saving not measured.
---
 arch/arm/boot/dts/samsung/exynos4210-i9100.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts b/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
index 85e4d334a..d19e52d04 100644
--- a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
@@ -630,6 +630,10 @@ varm_breg: BUCK1 {
 				regulator-min-microvolt = <65000>;
 				regulator-max-microvolt = <2225000>;
 				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
 			};
 
 			vint_breg: BUCK2 {
@@ -637,6 +641,10 @@ vint_breg: BUCK2 {
 				regulator-min-microvolt = <65000>;
 				regulator-max-microvolt = <2225000>;
 				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
 			};
 
 			vg3d_breg: BUCK3 {
@@ -645,6 +653,10 @@ vg3d_breg: BUCK3 {
 				regulator-max-microvolt = <1200000>;
 				regulator-microvolt-offset = <50000>;
 				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
 			};
 
 			camisp_breg: BUCK4 {

-- 
2.98.0

