Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798831255;
	b=PEOOm3zkcV3UQF+r9cHYmMAcc76XeB4+dMGkzqVd0UDWm86VjYrssu+CScD3gcbCeOS4
	 IN2Mvr5IDymkvDV3eVjXNbIW1GlNHhHXZxHkzQ+CJ5slj5Af7eLl+3wGMiEkC+bna8+e/
	 hr2y9HcR59kZ+e+ZFfeO4bldnyegJ1GNSvCgQn8WAEb+PZyTneOhgxW0omTjyVskQ1EJw
	 mDxqm2M7/gDM4GD0cPrKBZVgliLKTvrQIX3B3IcOQdgeMjz0pVkoSi4IJbkNl4reXQeMH
	 Otc5vtY5CEd7PqNfhd4ZEEhgb5UsarJLPiI3k4/04wWQv5F4/kZNIK92f7sdjm/CQWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831255;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TIUT9onhs49gC0p1zXTFflAy7MtuwEEQBhv9VAMttE0=;
	b=Vs2Egzxo8DDlO4v85k/OF+eduF+1tMQwHPSnLnf4IUx7aab97VjZNUViOX7UpHLAo7u6
	 9eKgrMf2HfdGhL87Q16bTq+dETMqUMNfvfQcCA1BOk7qLcIiobAUZIpZE0BdK8LLroRdd
	 1sVw96Ya2Ibpy84ntKgU/qHNBnGPnezv3xrmj6+ufIXMkBlhQ1eo0dYHG6/ZWat5ddOAJ
	 IdO98ZEGQJWM2eUOFtsewhQwI9XXMBTpPPGZwSRxZCJkth4X97/5EB+69Wfc/nMfBu/Rc
	 8s/a858Yc/+W0Biqa0qQgdFUqTPhrF10KlAaKSyJSLdjCj+iNcKk7kAp+EZwRt/ycjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahd+3+vG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38299606A31F;
	Fri,  1 Jan 2027 19:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahd+3+vG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798831254;
	b=BYBfUshm1bUoTqk9DNEHI4n6cqPiwwERAm9hYgjpbei1wjDOhnjBMZ6ZNfzHj0UeG7Ad
	 rAnX6698y6MEWdFpnQQcDXNgE49xLUO8e1nhk8fyxfA3HK9zKBmaPGxsBMRlm5hgTjAvF
	 VVUqLJgaIAIm/yLUyExOW2HTtKqzyuy/Utrj3MRqiEFSg9N5LTR1IZZpvLz+WyQakfNon
	 gUIO+lj0ybz1/XGo/OE+wWg+dvffY2I98jIPip0J2sCWB//K7efGP4bvEq6Ld3FusKYGJ
	 PDS7RWjyO3iUmyuqGxTTpOEML0irvtGs2mULjZfOLvYcydXyjfCPV3EPCkkXVbAWAxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798831254;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TIUT9onhs49gC0p1zXTFflAy7MtuwEEQBhv9VAMttE0=;
	b=NCJXqvC1yNAZSXFx9hjFP5BaCotKcKb3Lq4/Gl4GcZGjTt3tk8Rjdx9bLPaMUDdRM9I8
	 /4UWRzWAdm1PFXGJrg6YKUC4SSAZ+HCwSGZZb35N+MLhusznJa60JlzlGVhGJQk72b14N
	 7aDkK+UisTnFGSqEK6y14CvdTPPPWNusZ/pHHGRO7pru6igRop47fcAGeE62jaj3jNT1e
	 eX3smYHV1WvEE2gPj9Hg8DMHXm0Oc96986i39+b5ddLgele8ImKGj/YdrZgtdWcNHyxIr
	 /LokwL41352cCNIiC4B2E03O7Jt67hZiZ78i3mfACmz0bqTsqPuuMtYhKa8R6QWvxow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D0D51F000C4;
	Fri,  1 Jan 2027 19:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798831254;
	bh=TIUT9onhs49gC0p1zXTFflAy7MtuwEEQBhv9VAMttE0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ahd+3+vG1IjGeuWh+zLElcqJqjwd5ppWIaCLxCv8nUoOPcCUpZ3JIYTEJY5Ln7D58
	 HC0qCQHdlYleaUXsNORo97rDdaUKqjVFnxmVugdxKj+0w6kR+0TCQPaNI/rW0y3OeV
	 SeBE0vEtJflR+177A07YflzbaeFGElP0Vzf26Sn/jQ+FckH0xsvTTNM7bZ16GVgyul
	 tsWJ/t3pOo6kvOxShWSy8yEselS8afuOYACKf1JDbL+8KxsrNmUNHYT/ce7fTVnZxe
	 O1Q/VkT0SWAmJGKbOjKdFsuBZmCjGrmAMS8skHKd/Bi3HOrbBHwRera6iDcYwkZj0P
	 b1N4W0qgOq5UA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C52E45518E;
	Fri,  1 Jan 2027 19:20:53 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 13:20:54 -0600
Subject: [PATCH] arm64: dts: qcom: sdm630: fix anoc2_smmu context bank IRQ
 trigger flags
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
Message-Id: <20270101-sdm630-anoc2-smmu-irq-v1-1-c87f86fd5742@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJWyK1XsWwoO2gY9KiHSAmh
 LtbZfkW/28gVJgErs0GhVYWnnKFPjUQHkO+E3KsBqOMVVpplJi6VuGQp2BQUlqQyxvt2V6c835
 sXYTavgqN/Pl/b/1hWfyTwvybwb5/Ad+W7Ut5AAAA
X-Change-ID: 20270101-sdm630-anoc2-smmu-irq-757899bbf39d
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Konrad Dybcio <konradybcio@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798831253; l=3202;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=cCOIDXKY74AQon45vp5xlIR1RLKwfltIMGF95jA8Jb4=;
 b=phY38RsafMpjvk2CELq6ANhv2SJrtB0TNgclmNCr2vdn+4+1ocOrEpgAOp311aiol69LlpY7Q
 ovmp/xuYX+kCSWORlmwTfH4PQyQThU/MyX+UTJ2lyZqzhHiUASccVUW
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

ARM GICv3 SPIs only support IRQ_TYPE_LEVEL_HIGH or IRQ_TYPE_EDGE_RISING
trigger modes. Five context bank interrupts on anoc2_smmu (GIC_SPI
374..378) are currently declared as IRQ_TYPE_LEVEL_LOW, causing
gic_set_type() to reject the request with -EINVAL when a device (such as
IPA v2.6L on motorola-payton) attaches to CB 1:

  genirq: Setting trigger mode 8 for irq 25 failed (gic_set_type+0x0/0x1d0)
  arm-smmu 16c0000.iommu: error -EINVAL: request_irq(25)
  arm_smmu_context_fault

Downstream msm-arm-smmu-660.dtsi carried the same IRQ_TYPE_LEVEL_LOW typo
on GIC_SPI 374..378 (copied into mainline b190fb010664), while all other
context bank interrupts on anoc2_smmu use IRQ_TYPE_LEVEL_HIGH.

Change GIC_SPI 374..378 to IRQ_TYPE_LEVEL_HIGH. Verified live on
Motorola Moto X4 (sdm630-motorola-payton, 7.4.0-sdm660+ with IPA v2.6L):
the -EINVAL warning is gone and /proc/interrupts reports both CB 0 and
CB 1 registered cleanly as active-high level interrupts (GICv3 405 Level
and GICv3 406 Level).

Fixes: b190fb010664 ("arm64: dts: qcom: sdm630: Add sdm630 dts file")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
Tool-Generated Content Disclosure:
- Tools used: Google Antigravity (patch and commit message drafting),
  scripts/checkpatch.pl --strict, and dtc / CHECK_DTBS=y.
- Scope: The 5-line DTS fix and commit message were drafted with AI
  assistance after live hardware root-cause diagnosis on Motorola Moto X4
  (sdm630-motorola-payton).
- Verification: Live boot-tested on sdm630-motorola-payton
  (7.4.0-sdm660+ with IPA v2.6L): the -EINVAL warning is gone and both
  GICv3 405 Level and GICv3 406 Level register cleanly in
  /proc/interrupts. Passed scripts/checkpatch.pl --strict (0 errors,
  0 warnings, 0 checks) and CHECK_DTBS=y on
  sdm630-sony-xperia-nile-pioneer.dtb (0 errors, 0 warnings).
- Not tested: Other SDM630/SDM660 boards beyond motorola-payton, and
  anoc2_smmu context banks 2..5 which currently have no active consumers
  on motorola-payton.
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 3a1014804fb0..fedbd7f94d2a 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -647,11 +647,11 @@ anoc2_smmu: iommu@16c0000 {
 				<GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
 
 				<GIC_SPI 373 IRQ_TYPE_LEVEL_HIGH>,
-				<GIC_SPI 374 IRQ_TYPE_LEVEL_LOW>,
-				<GIC_SPI 375 IRQ_TYPE_LEVEL_LOW>,
-				<GIC_SPI 376 IRQ_TYPE_LEVEL_LOW>,
-				<GIC_SPI 377 IRQ_TYPE_LEVEL_LOW>,
-				<GIC_SPI 378 IRQ_TYPE_LEVEL_LOW>,
+				<GIC_SPI 374 IRQ_TYPE_LEVEL_HIGH>,
+				<GIC_SPI 375 IRQ_TYPE_LEVEL_HIGH>,
+				<GIC_SPI 376 IRQ_TYPE_LEVEL_HIGH>,
+				<GIC_SPI 377 IRQ_TYPE_LEVEL_HIGH>,
+				<GIC_SPI 378 IRQ_TYPE_LEVEL_HIGH>,
 				<GIC_SPI 462 IRQ_TYPE_LEVEL_HIGH>,
 				<GIC_SPI 463 IRQ_TYPE_LEVEL_HIGH>,
 				<GIC_SPI 464 IRQ_TYPE_LEVEL_HIGH>,

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270101-sdm630-anoc2-smmu-irq-757899bbf39d

Best regards,
--  
Edward Jessen <edwardjessen@gmail.com>


