Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671826;
	b=jfbMtL9CmCrmUUweMTmR6D7V/nBHwt6/szTgUGxEFn54Rl3/Kbq6W1GKWTiPQPP9y4x6
	 tn42hJirbb8YnYRCxIMcAGpR57YEAZd0ryUcZTS1VLwc2QD1yP1YJ52NssOhhYbPQruvZ
	 EQExJ1DIcGRROAoD81p34CCdGATQj4QGE8gsVsptm3UEcIG7bhPjc/r0rrg23ew154yCA
	 N63kl8rEifib2v0t1g20siuN+joFKGpXOOu4OlEoe1AM1dt4Ss1CJ08hapGtkhLxnVcVh
	 tJcW2rCU+bflgG6AN1iXZaJ7NW0I2KtdklH6HtlKRKHpH1J2dzb9EgE9rxwtNCVbqeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RuKEMQc07mOTDMZxfJRc4cbQLynx58ZGrdazPpgndws=;
	b=XdOG/jv/JWU8PZvN/5x+JIr8KFZwQAyjIynlTWxirBf1hfEY+z0PMirB6n+Fgxjn0aiT
	 E24mFmHEoGT63r43gBg7qRwvo/A0t8MXhNPRHGs509AM2W2R5EmcF638btyobzmgOkPNY
	 9GshstfDb66AYhok0CqabwAwenlUUjvb3sIIDFv1pAsS1aywjoMjmUs6XwNCp14G4XQPq
	 0tgx5KjqhuYK6RgglQdZcLj231x6r0RP7GGcgf6ezzjXCp4OXb4ST16OnBRyVht/X/NF8
	 +hhMn9B+JSGv66sPh6Hhj28EPd7yjrPsIWuZHMMwYagJB/XpYXBgcjy61lAZzB+ZVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6RmpOwV;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1BA606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB1BA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6RmpOwV
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4125347c88.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671825; x=1797276625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RuKEMQc07mOTDMZxfJRc4cbQLynx58ZGrdazPpgndws=;
        b=d6RmpOwVFsKSN51CSQZSGEnsfcAsbHskyqnxn5iSZE3gmIyUUVtJeMP6mBEjlRfWee
         k4CKAQ5Y5efBTItSyHcfr/0zM3ioTVTREZGc077QlkYFzPW9ANXafb/fHn2HvktZ1twr
         oAfFGGdrbTQ6qv1XCchOk8omPUv5XdG5cD8zyUpJT2J4ITSeuca5gp0DxnUIfa7xNeuh
         TAoD3AAy04N7qdJBCHq8ca4Be4zONslwtD8pgXsaQcE6R1pxhAfux2CmrJwLVG6puxaa
         NgWw3NLH7AIeOFTY+pA35ZLAuUOPmIHZHGrZ9ZNMp0Tc8DQz+fKfY0v7aZUvVml6/zE1
         QeMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671825; x=1797276625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RuKEMQc07mOTDMZxfJRc4cbQLynx58ZGrdazPpgndws=;
        b=j6S+IQ+s7mKDkaOfS2fkIiNFKU1QoxgLuM27X4f3P0vXtOfawkyn6bNwdj+EsUZYce
         3WXKYOe9ZnRs/Hpfz2xLK7zqyUhzehDcmnHJz6zGvGHnhp6yulZfX/lB2ijxOWOKhm25
         CIDMHvmpPLaINpEyPEpcutAxu/XOD/MejhdTnmgxDSQMCK8zG/avM2K2GVSkdPU6/BiL
         Qh6uFATMlaOxmqQdGZxvfo7C3zV49yOeyyI4uJc+nciE1yf95o89Z61VSi6v5TGaMpps
         NTFRV7ZLLkg6NQcJAmm44vVBiHm3eemi20OwfkK6DAjMTEuQa7UdmeKKXrtK6lNIpYN0
         v41Q==
X-Forwarded-Encrypted: i=1; AL+hErFTR29zBGuksb8DIoRNaBX6899HkP13mQTQgN3z4TgBk6x2EOG81m9sX2hKpLqC1pfavrlHRklgvWOZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGRSA/hAD4ri2jhokbHjt44JJKSTf/kMvjYArMSNaOpLBxgZYG0
	ibwunTObHjQ1Yg57kSfRljXoBJAZF1Cf25q13abIw3jPHyDBhS2TeZHl
X-Gm-Gg: AZFdTZfq3bJ/BCewcp/U0O70LVQVGbOtxi3MfPmBoN1wACJCg/cEZXNa5k1KsFeSAA0
	S4O5bD1SJSrYx1CHYK0ysVLhxxOihneaEeIRYIA2jBdaIQKiSC9TfU/WTiR5CjBTAfIgiPAUiY6
	pAbcecFQ3tjIhl6PXO5L8VGAGE1FjUSK3YVLHPScR+kShg9hvv7aTnNmd2WcJnlB3UDeGI52Xey
	XAWkamEKpSwaHjsLI/anNXi0FwoYTkbbtHvWBSVCU/KlOlO1QzLolbq0bcwsThm+PoAblona/nY
	jdk+xn5cX3uNSJRHQjaOEZGp8rGGjt3w5dxjwWtmd6kCFC292crMTv9jdzbdQ65v3uG9xTtHWWq
	DNpjkDjDOYSuAhuaGtDSycU8tmVHr7M5Xj5ny7/F+DieLsSPhiHebR1RFzrsBhwiLoABk5gW6O0
	IQ8IuSwxJ3fZzW2OEEAzMJ4cFKFlNgau5RMo5pi/KHVRH9kexetOivdEajpeGOSaKCfJTLxm575
	hnJAlUs13ElO/Ciaw0nHCDsz8tlKNNlw4es66XIppkVaZb7+U9qqKqw1eakFt93VjYSNeiDCvqS
	eCdCDDCFwC51Ne+2EuyvDHI+sF8FWearyNCXQHH7yn1unXmpMNgsbqqeGjO73ravmB3x8IO7S8E
	Tgx+UfUv5hDzC/IXYXpNftDJgj8gc1Ctelv36L0w2Q8FM
X-Received: by 2002:a05:693c:41c1:20b0:387:717a:9086 with SMTP id 5a478bee46e88-387717a95a2mr6878245eec.21.1796671824528;
        Mon, 07 Dec 2026 11:30:24 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:6177:86f8:ca5a:e0b8:817c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm48974087eec.14.2026.12.07.11.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:30:23 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
Date: Mon,  7 Dec 2026 16:30:10 -0300
Message-ID: <20261207193010.158276-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The 'gp-gpios' property is not document in ovti,ov5642.yaml.

Remove it to avoid the following dt-schema warning:

'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
index 308db8af7371..a94428e3c25f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
@@ -366,7 +366,6 @@ ov5642: camera@42 {
 		reg = <0x42>;
 		reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
 		powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
-		gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;
 		status = "disabled";
 
 		port {
-- 
2.43.0

