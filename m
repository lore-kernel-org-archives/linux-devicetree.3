Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904255;
	b=zWG4+NrfUvBURJbgr1EJvAM8OuVNvHJ5shiJ7S/Ytukf7KlSXZ1xf8uyNy3xj505+GKZ
	 Bi3ALgfJnZQ3dX8eMCt39GNs806AnifUcogIs0CoX/uvKsgEXxW1jEdcVExKiW98DeALq
	 hWuWPWiveSsyy0FemzB4oN38RExWuHJafWwgkrK/01p7LPsgiC7/bgWGau6PDQvtEaQt8
	 nd3ATZqVz7MtKtgW4O8jG5R2muOk+1kIrI9tD6lMXraUzb5GDpz3CYQ+p1X+7DHDBhsOY
	 tCOgvJy1IvdpPNwSfo7djKdAh2Hmm5sTAvxJKmv9iWmxin4A8JFunPwmfSLMMXLYTJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904255;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K1428hnbXx0lDKKwfer04kilimARKEvJ3l1ZQF/kI1I=;
	b=3pNwgmDNoVjyOCgzzDZkaD9/CEBdoTHd5i9cR4GfASbX41a4EwSL1ICGyNxLU375Rwfa
	 LZgnLJQiiOmzBDdwyOoINXsdL8Mxlp84K/99b9XfKgXv4bc1RMMpc2PxQgcHW7rZpdi7z
	 Rkr3HpOMCTQ9szqBqeh5+QUhU41ofemmKpMpBvSe27Zz+QBr7MGJpwT1IrSag0PyrLwie
	 e3auLgNwS4R/U0XtfPs7M6ouxSEprwxzPvcqnCIEdisoEZwzFvooc/PcozA22JW4YkSJX
	 NhX8sHwy+wVZGeIE6+DSY7L9aS93qDkOykFQWcxSd6X0BPmIBYUDA3ohzs9jcYhWzzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kwiboo.se;
	spf=pass smtp.mailfrom=fe-bounces.kwiboo.se;
	dkim=pass header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b="g/5nQ6v5";
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b="NeU/VzCd";
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1D9606A321
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1D9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kwiboo.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.kwiboo.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=g/5nQ6v5;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=NeU/VzCd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-e1b5cab7be; t=1795904247;
 bh=K1428hnbXx0lDKKwfer04kilimARKEvJ3l1ZQF/kI1I=;
 b=g/5nQ6v5jCkX0WEeaam7Imiq/z7cyiYEWge54SQC69l9wnZanHccSZgUv98P1KUL8PqQ0QIgS
 plWrMi/Qnu6YS1oEjWAzNohKBVaPLi8WE7eKUIBuEdMFv6xCdLTetNpibSWLuFRSkw9VwJX/vph
 yt25maHmU8Hi5CF2u5X/CtWnJ8eGRecPSY0icW9b/+zgpAkJfjf9unarCnNvyJayDzhISkSwHHW
 lR8tBCN2bdOAlMYuCPW9E0FKtOToMci3sIJHUfUv4VOTr2qsgc1lYDJDdR9SA657KFJpQVj7gLh
 6mVHsDORWoLDoyddl/lY2ohHdD/IORZiLMlhWxRV9b6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1795904247;
 bh=K1428hnbXx0lDKKwfer04kilimARKEvJ3l1ZQF/kI1I=;
 b=NeU/VzCdH34evCFFQ/5CEZtIEnjatXnuYh9Tv0yBkXn/qqdaGbUo+uukH57aZ8ehpTdwjA7W2
 mdqSgRmLkS2Blxwj9NxRY/52MUUuQbKsybv2s2qt09TZF4ULNFp6M1JiSmgzeNUvHIrV/bzCnTH
 4eeGwG0kXSdyAbpU6THxc1Y=
CFBL-Feedback-ID: 6b0b52ef265b4cf8ece3f81c:c9708f9057531e14bb39eec7a8e59edb
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0b52ef265b4cf8ece3f81c
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.39
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Jonas Karlman <jonas@kwiboo.se>
To: Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH 1/3] dt-bindings: nvmem: rockchip,otp: Add compatible for RK3506
Date: Sat, 28 Nov 2026 22:17:10 +0000
Message-ID: <20261128221713.47445-2-jonas@kwiboo.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128221713.47445-1-jonas@kwiboo.se>
References: <20261128221713.47445-1-jonas@kwiboo.se>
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

Add compatible string for the OTP controller in RK3506. Similar to the
RK3528 the OTP in RK3506 does not have a phy clock or reset.

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
---
 Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
index 7e4d5e1c4ced..52f2290a8a50 100644
--- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
+++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
@@ -14,6 +14,7 @@ properties:
     enum:
       - rockchip,px30-otp
       - rockchip,rk3308-otp
+      - rockchip,rk3506-otp
       - rockchip,rk3528-otp
       - rockchip,rk3562-otp
       - rockchip,rk3568-otp
@@ -78,6 +79,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - rockchip,rk3506-otp
               - rockchip,rk3528-otp
     then:
       properties:
-- 
2.56.1

