Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073222;
	b=qCv8sAKBeWzL7lm49UadFYJfGl/WC7C+zA/cba4rjJwkPpn8PtcYdKtvDPwV2Yuk+rd/
	 QbPqlOqtH5ddX7S1qxS/xJS4h0/7TV19WPazSKMIVN+LNiw0Y1n9dqVLig8TskhmyfC7V
	 RaSrTc3jRA1wTpzq/OANHeguumOdrsDB+ZGca/NnUBBiaQ/vPBru2W4CbvMvvyamA0Am+
	 5WuTxq1+fM1fU9PpMRgLGTNzCAd34RxMswNTWP5qCf0r8FOoBKpyjwmnwyQjLYPQzWsdR
	 cdrfLCte+HhqXR9jmErCzuVX1UeQ0x3vpx6TkVnd9E+lTtuv07GDwEgpVfy0x7bHA1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073222;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=UNkIevRhhD6Hwr494rbb08o7ZpuR6uUVgw89PFCv8Qo=;
	b=nUXkt6udrTjTtQ5fsnF1iL3Ue5+upJFqHjgI3grW5RTRPoH2kwRLzmFERMMvGQwBVNYG
	 cmwW9BCxPtsQb/2h1rxz/9kqavdQwEDW2J4WV7b6VXSrX9ZgzOK3HFszkhLVd7H6EHqaa
	 lxWFCL9E6McoLt9Rp1CUYB/ndlLlCvbmokdB9Nx9unM5iumTuu9S06nKVIVox1q/mV81i
	 Y9NVJm0xjiBDMXNm1VgNvjuqM3K9CocxywP6AE+pRJblgf1q9KlPuVzSHZYQnCubespk5
	 d0Va/oUdtGzd7tSDcpqYgQtpMN9g5hwkjLxQpU1ZgNYObRexoUskz8HnQPYpHYGdKQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aurorasilicon.org;
	spf=pass smtp.mailfrom=aurorasilicon.org;
	dkim=pass header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=EOtqXnHr;
	arc=none smtp.remote-ip=57.103.70.72
Received: from outbound.mr.icloud.com (mr-2006a-snip4-10.eps.apple.com [57.103.70.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBC2606A697
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DBC2606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aurorasilicon.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aurorasilicon.org header.i=@aurorasilicon.org header.a=rsa-sha256 header.s=sig1 header.b=EOtqXnHr
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPS id 63C0E18001C5;
	Sat, 12 Dec 2026 11:00:21 +0000 (UTC)
X-ICL-RepId: 01a269e9-3709-7623-ae15-6a16c375a612
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aurorasilicon.org; s=sig1; t=1797073221; x=1828609221; bh=UNkIevRhhD6Hwr494rbb08o7ZpuR6uUVgw89PFCv8Qo=; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:x-icloud-hme; b=EOtqXnHr6aYf2CVTknU2IhqT5UVZujfy/1+WupqiJxoTUXqAz2LQhqgOe8OGtsocuPSIWp7MY7ewK5jquVlE+2gv9mGbsp2wQkZsS18t29m5VPpHEi7bbhAvzMjV8t7Tmp296Xf37g9M4BjjWp3iN2JiFebk7leShXU31uIpxxfdNvwwCIyzDXedaDcMElZStT1W6p2ENxOLLHmpQVrLhJDyz1CcIJvDqQ3mI5tSGso4XbGKfqX7aYdlgEJPaGRRvCkRT3xcvsW8OGSUgEGAtpyaSZ1eJkStK7UiiIf7PU9j/p+NYAU1SW/AXBkwcoTU6byYz/ASmKZ/wZS+2zP64w==
mail-alias-created-date: 1786334582283
Received: from [100.86.161.70] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-2 (Postfix) with ESMTPSA id 42C551800296;
	Sat, 12 Dec 2026 11:00:19 +0000 (UTC)
From: Ryan Murray <ryan@aurorasilicon.org>
Date: Sat, 12 Dec 2026 22:00:08 +1100
Subject: [PATCH 5/9] arm64: dts: apple: t8142-j704: Correct the MacBook Pro
 model year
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
Message-Id: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-5-54315d7a72ec@aurorasilicon.org>
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dj@aurorasilicon.org, 
 Ryan Murray <ryan@aurorasilicon.org>
X-Mailer: b4 0.16.0
X-Authority-Info-Out: v=2.4 cv=PdBqFShd c=1 sm=1 tr=0 ts=6b1d2945
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22 a=wr3UKCLlmGLio-K0T5Oz:22
 a=t-IPkPogAAAA:8 a=CKCxWeCRAAAA:8 a=C8Jynfx9hQZPZPfUQtgA:9 a=QEXdDO2ut3YA:10
 a=98DSvwJP-PC3Li7B9DIO:22
X-Proofpoint-GUID: v8Pu_te5ach7Rmy5lcpAAYvwGGXkf5EK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX4iyXLGXFYpZC
 L0iolXH+38eTKhN53p8WcOu6Jko3l/QwpZRdmXNziCoVERy4ZlNa0Kays2GYjoruc7wacX0uM/w
 ywZOtANClBfQQKJ6vYGQnTcFns8dyuUz1cx/aLjT6wTVj6VL+KXAE5C0rLhedNrvPbF1z6VKWT6
 C+VTIm6isQROivjyjzAIGaiSqRhagRuPK1BF8KUlHNoXcD28FVPN33UNecjSWZ/qqoMqXgJqnQv
 xfHxNXCwmhuZCAKotH6Z0nNtWtKWLKn0P5wNX691j7OPGq8GMPy5w3iRQ/Lm3YuL6dJNbdEnFvG
 IyENk2x+LRKqdKZ2g4OYBpvO1TfgkQYqwEXP07psUU3f6VL4Tjgx6ekw163ok4=
X-Proofpoint-ORIG-GUID: v8Pu_te5ach7Rmy5lcpAAYvwGGXkf5EK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MyBTYWx0ZWRfX1EAH7PiwWkxi
 q2oQoi1/7Rkkt3GkLdOMs+nEX8UZ8jN3tHfbvZ4iC+nnBqVmrpSC58mRmbDjoFmFHATH2PZ0BWp
 shcyKWagc/YRmRF/GOy01dSU20w8tQM=
X-JNJ: AAAAAAABZ2SwDCfKUx2/FZPbkZKKdZ66FAQPjltLsAvCOESI3p1QJ+RoueKi979XpTWZQb
 WnJ9hs8z6dVDZzjRnrgkM1j20JNACrWffQ+heijBffs1LVVfHgBTfUH+tT2zA+MULJvphv
 vF6CpxXJADkKeg8YnJEICBxeJ+EuTUb38bpxS2LVTPjOTHFIbEqXCWuusLgHeGCIcj4Uzu
 iS7hS2MGNJoAuZBLQuLD78tNK5npTAlvb+/vwuZd8GxJvXD7svv8Dk30Ly1wTehMUFtMef
 MKLug2rjnbDTAyrOwK8JGQ7SFhspcyCr5SB55oYhDXkNakrrKPpT+NBWp1NCmcXLK08K4D
 1Bi9YZaNtO2fhFtFSMRMF1V8N6E6lGbh70IhDqw8wf7yUJb3utpeZRukOO4TFllTbdhJm5
 oPW5OO1wJj/JUoRIjCJglGyTmIrzqlsw9A5s+JWdDnWlnS4OwaL6wM3lRK8twFQbowRG8G
 NexuV3bjhbQJJlEqr4CGkDKLHdqTS6ueZ2oemo4hkM2py2vzHa+fRP8idjYEaxU1wp5DYf
 tN7VdDkCQibIWNrukG2aA4ZBDMx7MpNIVKVKD4G9n/+nnd7YIrnwwod9nXzAMN55v/wlQ9
 vHKy5fLNGKXCJXCIuxE+4wEhTHgiISoCbkxyEDJtqICpJ9TDIiyYfPk3EPO1jfnKh7J7v/
 flZLX94mzaSOonDNa3nyrKDraQjciGfx+pB8QssapJZirJdTwAYTB0lFXn9grpD9bhoBiS
 P8EJy/Bjr3dKbqhBFsg+3FvQ726JAiHQsU3dKgKjQu2a1KXIXcmKJLTsaZhPbdjEM05ISS
 cGkuyZ0C7vq6pZQ5jhFAhRoK6LLp1y0CSdM38e4haZLR4q4p/uZtHpZGdO4XDn0vTGV3ek
 PQu1rOtSGTpLV8

Apple introduced the 14-inch MacBook Pro with the base M5 in 2025.
Use the year from the apple,j704 entry in the compatible list in
arm/apple.yaml. The introductory model list still says 2026.
Omit the year from the header shared with the 2026 MacBook Air models.

Link: https://support.apple.com/en-us/108052
Fixes: e0856d119ac3 ("arm64: dts: apple: Add minimal t8142 (M5) device trees")
Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
---
 arch/arm64/boot/dts/apple/t8142-j704.dts  | 4 ++--
 arch/arm64/boot/dts/apple/t8142-jxxx.dtsi | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/apple/t8142-j704.dts b/arch/arm64/boot/dts/apple/t8142-j704.dts
index ef8cc463f..08b86403a 100644
--- a/arch/arm64/boot/dts/apple/t8142-j704.dts
+++ b/arch/arm64/boot/dts/apple/t8142-j704.dts
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0+ OR MIT
 /*
- * Apple MacBook Pro (14-inch, M5, 2026)
+ * Apple MacBook Pro (14-inch, M5, 2025)
  *
  * target-type: J704
  *
@@ -14,7 +14,7 @@
 #include <dt-bindings/leds/common.h>
 
 / {
-	model = "Apple MacBook Pro (14-inch, M5, 2026)";
+	model = "Apple MacBook Pro (14-inch, M5, 2025)";
 	compatible = "apple,j704", "apple,t8142", "apple,arm-platform";
 
 	led-controller {
diff --git a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi b/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
index 3fa15aca4..a5a01ec23 100644
--- a/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
+++ b/arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0+ OR MIT
 /*
- * Apple M5 MacBook Air/Pro (M5, 2026)
+ * Apple M5 MacBook Air and MacBook Pro
  *
  * This file contains parts common to all Apple M5 devices using the t8142.
  *

-- 
2.56.1

