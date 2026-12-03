Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309489;
	b=mXzhJ7BIp2ZYsw4wkoEXzjlw9BUsZ6GCHdmIGSMwoKpVKQofWiL2vE/HWtRyrY05psfP
	 pep4/kSmUzbfEJUe0ryTXaU+/56lzLxTxTBTyWWuUV6rxQhuhv5aiK/htkiKdxbg/k+cw
	 490Ymg07Ldft6yKRe5ot6JaGLFiMz5Xb3CLD6yIDpzwjLACc0/dcI0FR8bVmshlYn9TQn
	 3UV7Eep+fe2CTjLwCsIuxysKVFDCRmHwBK5X7Ysf8ytbJxHxBYlNoGHqAldvbfmD2vjxB
	 /QLI350zXUknFEQbfHyArkvboiYs2hbQieBmSL/V54WzFlBelXhOEwVEyFaszsTQZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309489;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CIXQpmazWY/WhXqBQ+Dk95u1FDmsTEXMvEy9XYEnFEs=;
	b=Rk7J1XUArSAPL1A5Oi79rgRKU4LcoTINGqjZSEQutzWVTSDAT/LMMe44IBnqdu+2XTac
	 OyARBT/FxnbuXN84WL/eV1/sv/7QL72fNRprD67XkvUbHAnPeVV55tuLlEGr5hTphHfzi
	 GSkwnZe4txBcte4jKi7flN3uMeXF3zxU96rk9MKOhkzXIU1r2NrPsaoE8zghcQBaru0hE
	 Vsezt8E1ISNBVz6xn4Mng3XqKY4T0ikSh/nCbnVr8tOyBBkd0L3sRmH5Hmrwa0iApF+pp
	 0CZ5qXscuMseCSgqk9pA+Jn7xD4pU30Xl9zd3CCxFaRKtC3db8de2/zLpAX8Em9UJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=SjBL8fna;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=gI5v9sTe;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8CC606A33A
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B8CC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=SjBL8fna;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=gI5v9sTe
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.phl.internal (Postfix) with ESMTP id 4604E1380305
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 09:51:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Thu, 03 Dec 2026 09:51:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796309488; x=
	1796313088; bh=CIXQpmazWY/WhXqBQ+Dk95u1FDmsTEXMvEy9XYEnFEs=; b=S
	jBL8fna59E2ynxKHBKoXM3A0gZbqIa4iyrwH69Y3g+iz1BetrBt89tDz5jZmOYs6
	SsIUDzayR8fyQLQ5W++IQM2eJbQnJ4SevDuuXZXk6EwTf9XjmKOQUNiPiH06r44l
	u9U0EQLF+ndqTIanYRpoUwfEi76Rpa0mSrvZB66vxz39zrIrOuewLWTQ4ysUrHC4
	2BxwpH8YFgBZChgqZgzfgJKTfHO8OEVtBlzcbhvtBBYjpgyZDGjRe76sDg80kfMr
	cqlS2DdUIG+p+rTgPVeQ9Kf/IqIGCv2m5Fq+zKlKJoe40YcuMYWSY98nz56gAHSW
	Jmp/FOrCofJl94Hfokuzw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796309488; x=1796313088; bh=C
	IXQpmazWY/WhXqBQ+Dk95u1FDmsTEXMvEy9XYEnFEs=; b=gI5v9sTejHo+/Dk7h
	8hM79lY9/MONcxzEf6xM8wVYDdVWYqE20DGJ5lJRtNJSQ0Ac05I9MH/svcaTXc4T
	fK7ydD0SMNxJbY5i5eSdmlZfZa5kfFYdTWgh5b7Sy2PB7WBuuEjU1ZYkRtH6Opqu
	O22RwryDArBeTMioPu0+Lolzv7xysdl24LtOyQDpmoVuJN7bJsF6FqLDFjDAWt1y
	bugmoEsBLqah3KZn08DAxscyDhp5oIBMaK9rqK3HjnHCrWDex/XHiic0AutTEC5f
	Zg36v84XNeD2L1z32RE/VXNq/mYRtnQ47nwsMZ5RbY+B2IfC6xdSDI771nREgOAp
	FZycQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796309488; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:ivUp48xP1HyfTh5K/a7uHYT+JuoEJhDe1BPUAGPHnCHeBTv
	rqUjSx6y89/H23tVz5cqa7v4gwf7+fAs9zXqAo7y8ZJA/B836+vaFV/8jgq98hyO
	vygnemyIt++rgbZTm6UA/JvrwMZzoGaGXi9CKvmtId7utftPkihvfGAqbEWV8mgW
	SS0ENuj0vZPGwWznliln/vmaEaIztZW8RDi8wWpgSnZeLdyquBKZK8u1k+ujKxms
	MvCLWNHTvrhwtNAkA1lZCxgi4Hi16widwbyjtgnwFdvFhO+PNv5kGvaz3jeEsqCe
	XlgDKtyHcCagktSeu5udD7Lf5kzO0gxW7wEHGPQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uDgeSpxcxAt0jirTHqpVVmuvulPyREfsxQ74bQNTHWA=:UByvNTxXDGHdFJUCg2n+ZjcGJD+Wc/YEHseFlU0oJLw=;
X-ME-Sender: <xms:74ERa6geVsg_tw0n8kBX2AxLWhMOoraCTPpyFnfCWGa4zu-CR45Tcg>
    <xme:74ERawNFls_GitWOnCz12hesKWmM9qlIHggdatKUe3g3p8pgfsL3xbG4UVaZYHa6A
    RnNCIarWu5FLZnQODukfE1OPr3e9CJOR_LHyyXtER9USEdwKHtbZYro>
X-ME-Received: <xmr:74ERa1ecKr0InMOIdjfAd0vpMRjhgwGHOjSSYNLBZntxWxjrBUtwX73MSMMm3Q>
X-ME-Proxy-Cause: dmFkZTGcxm+DPltJBujdB40fgnNBoHImsRbCeDbJ1Dm5hv/MxwDVUeU7DZqT73NmiBOjla
    AUA2Te1Dmj6qCLfk09P4115WmiIQ2wmORBI9Baw/vPORj3FKaHz1wrzNwnZYXWa69n/3pj
    UhcwgsHeJrP3WkkAkf01J1kEb2aZZu3FnLVwt5KwWWkIRVbgsLxbWfRUxw8KPvds2BEhUr
    nC6Xonbj9DTvwXZiaWvYb4hJuSPD7RJrmv7uv+2FedZKC5JaDZB+dxd4vssr7GRMmbEF3d
    SqeJaZEz3Sdvz3qzcH8GHmRWI5nZXBKCoFZftYzFdSvdkvxL7422izlJxQBi9TPV9LUvU3
    /Lz6X+Wz5GORdueuYh7Sc4ECUX9QGnh08ZvLSCXghdBlq8nTTGFTPvguVnsgC3o+owhSRZ
    4C8+d4QBBEL6rz79yj4ZhN3FNXcMVzz47PmDobrpaGwkfT1Q+mJBpzQngg128umGz/rxsp
    GL/osPSFKw2iVXVtLe7PKUHrbt0HbNgRU/0M7bL7FB5noXjoDdtGKfyVffr8MYLAstN+U4
    yr2VrV0egOZXDj4xlQIUU5VSMrQUYm8JQC+k/X6zW31t7GIjCf3cFoq/KAZkQmwtlH5dcu
    qLQczw6mriC0PFlo0ggevvEednH0Tnc1BA4JLU6plp3KmLcGyg1SzcVuF5BA
X-ME-Proxy: <xmx:74ERayz67AOmYK6dJmLBB0c-MPGUKgVW9oeTl_S5xhQZpDuzzPSwvA>
    <xmx:74ERay2gtT-5aFgkWfM-oY0XkXhe3OmUZKXmhOJT8Oa79TZxemzoZQ>
    <xmx:74ERaxchmj47Tjr7Ut3TUe7KnR69PuyKFJnPng4KE9rBLqTWUIkrmA>
    <xmx:74ERa_VRSte3GzK9qqOXXcDyzpO3US5dhu8g5_kknXyQgYt2bXjIMg>
    <xmx:74ERaywINInUQ9bDcH6V7pYaZoVeQX5iz3NCatdMvt3CbOl0ezGZ15Z6>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 09:51:21 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: [RFC PATCH v2 1/4] dt-bindings: arm: novatek: Document NT9856x platforms
Date: Thu,  3 Dec 2026 14:49:48 +0000
Message-ID: <ade0bc6e6a5044c79871dfe9ba62ab402fa6b41f.1796308246.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796308246.git.evan.zean@fastmail.com>
References: <cover.1796308246.git.evan.zean@fastmail.com>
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

Document the NT98560 and NT98562 SoCs and the NT98566 EVB 2V3.
The EVB lists its board compatible followed by the NT98566 SoC.

Signed-off-by: Evan Zane <evan.zean@fastmail.com>
---
 .../devicetree/bindings/arm/novatek.yaml      | 32 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++++
 2 files changed, 38 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/novatek.yaml

diff --git a/Documentation/devicetree/bindings/arm/novatek.yaml b/Documentation/devicetree/bindings/arm/novatek.yaml
new file mode 100644
index 000000000000..17c7bd69be90
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/novatek.yaml
@@ -0,0 +1,32 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/novatek.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Novatek ARM platforms
+
+maintainers:
+  - Evan Zane <evan.zean@fastmail.com>
+
+description:
+  The Novatek NT98560, NT98562 and NT98566 SoCs combine an ARM Cortex-A9
+  processor with integrated peripheral controllers.
+
+properties:
+  $nodename:
+    const: '/'
+
+  compatible:
+    oneOf:
+      - enum:
+          - novatek,nt98560
+          - novatek,nt98562
+      - items:
+          - const: novatek,nt98566-evb-2v3
+          - const: novatek,nt98566
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..ab5350eaacc5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3369,6 +3369,12 @@ F:	drivers/rtc/rtc-ab8500.c
 F:	drivers/rtc/rtc-pl031.c
 F:	drivers/soc/ux500/
 
+ARM/NOVATEK SOC SUPPORT
+M:	Evan Zane <evan.zean@fastmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/novatek.yaml
+
 ARM/NUVOTON MA35 ARCHITECTURE
 M:	Jacky Huang <ychuang3@nuvoton.com>
 M:	Shan-Chun Hung <schung@nuvoton.com>
