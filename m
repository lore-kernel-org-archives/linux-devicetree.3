Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394542;
	b=ImqiR/7GN5yPihP/LUOW9Mk4M/DslbjlTpOH4B6+VkFv7nQxnvXc0ndjQXM7sQwDawHA
	 WnzJwMF2rRhbRt0uqKBBvtxkBpv8hn4z43tqDsUufCmLtz0Gv+FkzcOXnQ3mucraCIUVf
	 lauw72qxO5dtTWToCZ4DKCay7/K73zg+oE6ew6zfsS7JJk0Rto2Sj3abZPqqPO5IUvA7y
	 UzEWb8NLiR7MGc1REjgXCOuazgu4ybwnfovul/il4P4guecSlj6gssLqq/pEjlDr/Shfg
	 G+PGAvQn1GbLMX2H8k8luuGfebvbjPZ1i7q9X2xlY9VLUZvcrLBYpfM+yj0AJFegQjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394542;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=WPAtgMgxEKWKs98SMk8PjA2m7IZXyiYi3zLjRxfu6cg=;
	b=DcisshjR+K52j6u2T0bd8rP4WBZb94maprgn4QnnqCO0XQYIXhTkQeaZG4jDJA5m7rM+
	 fWzd1dubHRNeFSTTDSFOdiE7fkS1MVz7BCf9FUvbDa5gbGhMQWHJP6aBbY67ydCcrHY7V
	 ZajZRFNuZh4eYVKC8wUNDewqqjPZTv3aFq/0GeM8DMxCZwPxX8/5pa3lScC3JtmWg6XAP
	 Nj0ans4ePuCMj2tG3z+ltonlGAobpmrPow/dRBt2vUl+qOKR+GDfIW/wz3SaY1/153cjQ
	 ekD7DEywAe5/8Hcer57UN9zbZHQjdJRgDj6QWLT3S3K7utlSdKcaRih5LPPomBZTkWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHMc6thf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15DC606A332
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHMc6thf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ABE71F0092C;
	Fri,  4 Dec 2026 14:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394541;
	bh=WPAtgMgxEKWKs98SMk8PjA2m7IZXyiYi3zLjRxfu6cg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PHMc6thfarzzqnTG0aXph1/+IOSGMBWJx/qi6U1LxRx3bjkn2VywTKRe/g8cVyWYG
	 LynlgOgBWEGqan+PhsxFETcMeWUE1nPh4a9dyxPTlTPun9M/FqG2LA5Mb3ZH+7kW8c
	 nJVUrlUayeBvWJw85Lelrl8apZhE2hbzO+pA/gIT3CWxHOEVwldcHL3Zknppxucc0x
	 6QZawsYIucKJphvwmDwXfmigi83cnu5E8ij6JD+0Hr6KBRQOyr1SXAjnBrz/bArOYu
	 3FNra+mtg6bsHRnEyw5sxbjHcngxwvQemk7H+FDWBESwBVA+aVxVllv0nxamtVHZmm
	 M+LFcA2iVDpjA==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:51 +0100
Subject: [PATCH v2 07/20] ARM: dts: ux500: Encode Sharp proximity
 hysteresis as bytes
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-7-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The GP2AP002 binding defines the hysteresis registers as uint8 values.
Use an explicit eight-bit encoding, matching the values consumed by
the driver. Found with CHECK_DTBS=1.

Fixes: 2ae6193a1b95 ("ARM: dts: ux500: samsung-golden: Add proximity sensor")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts b/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts
index 3f5499a7247e..369572347222 100644
--- a/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts
+++ b/arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts
@@ -248,8 +248,8 @@ proximity@44 {
 				pinctrl-names = "default";
 				pinctrl-0 = <&proximity_default>;
 
-				sharp,proximity-far-hysteresis = <0x40>;
-				sharp,proximity-close-hysteresis = <0x0f>;
+				sharp,proximity-far-hysteresis = /bits/ 8 <0x40>;
+				sharp,proximity-close-hysteresis = /bits/ 8 <0x0f>;
 			};
 		};
 

-- 
2.56.1

