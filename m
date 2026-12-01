Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093907;
	b=ymfmDVnEnBFeSwbHu/2XrQB+F91hsMs92HuWRCM09YZZZo5G9RcZaHSxEkkHWhKwsF3K
	 oagJ6MGnUJ9IbrFC1KCLQrKWnZqz53AX0/RMz8mYKaBX+Mk1pCWaL43CiNWiY5H/7fngf
	 Gf3/iAcb7FyM+FKzlY3ctwE2V1nGDGRQj7SigrI0WjRKBvm7K+VPPQfL2Sla4UEWrazPe
	 68ni5j8oruG2KhT3lt4Hcrs7d+0r6w68tYBQHfCthATNEKnFPf3od7Fi4ch+/4rD1J71Y
	 jTNbtYbnJj4677AAHfWmk6UY2yzGkj7vLAvu823E33tOybY/o5RTCIoqUdJLF5L3zRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093907;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=haZZDod+6sJEN2/A0/Yyhs/TRah1Ww7qbCMimAF4z6c=;
	b=eREZfYFCtHxpcS9W0aE1QdnTuAFdwVPRo3OBugpg6X1SRXATtMxgKIYsGKdaCDfeTylV
	 w4eU1K5/H5WpamW5DD6NkTanbB9V7/aOhawJRVjWQ+zJLyfRht0mFMZ0D9kchZZXvGL+J
	 ZBYFIKssx9upiqneUW1PRBkyLY9uSXe1Xh1lmHtSo86s0kFjXwHR+xkVUdx6xBRoCx5EQ
	 he6woagX4rDJcVY5W4/PF0aM/Eefng3uvHqSJee4u/TdFCkyvmRG9WNN9IRSIX7xOrPaX
	 aniC2+ZLhaSiXF/Qk386bDDbDe7ozLsongxepPC3OGcj1g+yHrK7uUGPgQtAfX3C6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=timdoug.com;
	spf=pass smtp.mailfrom=timdoug.com;
	dkim=pass header.d=timdoug.com header.i=@timdoug.com header.a=rsa-sha256 header.s=fm3 header.b=ZTmnok5d;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=02DcHLzp;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D56606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 02:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D56606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=timdoug.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=timdoug.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timdoug.com header.i=@timdoug.com header.a=rsa-sha256 header.s=fm3 header.b=ZTmnok5d;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=02DcHLzp
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 101531D002DE
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:58:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 30 Nov 2026 21:58:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timdoug.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796093904; x=1796180304; bh=haZZDod+6sJEN2/A0/Yyh
	s/TRah1Ww7qbCMimAF4z6c=; b=ZTmnok5drJyPKknHvVw0ZJc9T551OiEynNk6a
	SbxurxirRT/nukmHttzIITv/o9nqlCpZcxjOeGlwjKHxZyA2MLKKbGOf5efJKWDA
	qaQUPSpwCf0Kc1rt50WeKwzFQetwLDnIVlzcYwZYPdgkWQzxKvmiDd2TMOb4HHSU
	AghTmrUPmRbZzptT6mKvtY9ZQaHuOX76hJPktLdhCEN5KYfabu3zoWQyPGFHrcxH
	VK/MQH22L2D8ZuXIz4J33Fu8omdC4h5UnXjx+qIXU88u1ConOk3i+M7QNfur6/71
	fdweykMWakHXPpslRaCF9H/GVumyFu4B0xA+dLnBElySWqNbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796093904; x=1796180304; bh=haZZDod+6sJEN2/A0/Yyhs/TRah1Ww7qbCM
	imAF4z6c=; b=02DcHLzp6gNhniJbuox7qbT24xVlSbiHH1OrGQdGQwKg+Ap/cOO
	shAqYdc5FSmrK9DRslBy7qC0tVKj/9RJKE6/sD+ddrlSatFyxt3Mr0fqBz164fBc
	Xjos27q+ZtrpEzx7n4clROvIvJXfPHF8wciy+bPdpl0hWghOVKB0R+UZz5uRyGSr
	MJP2m+7U8YUgVDfa0wjVCsionh8XM+HnHQzFn3tk6wtLtUbEHToaAKv6UYvrSoYt
	/zO0eohIjESjVJ0oP7yOOhlNSmxuP3bZW7qk/HA53HDQvhb+PHAXaRk7p+vLFYFx
	0G7w1/yK3fA/iA+DBsX3ESxUc72qI4lVwgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=timdoug.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796093904; d=timdoug.com;
	mf=PG1lQHRpbWRvdWcuY29tPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:RNGuH/rTpghFdXiZO25e2sATHGr9KR0tWddqpMoU+JQuVA0
	paeJwxxpfyzXE015RvI2321ktr1n1jiOfKBSMuIFSOVplgGA99BQAEl/T5eRbphw
	xgF+PzbY7nDTmx56c2Sad0jH64QKbemPLPyWSeOQ7CONKpWVnoLNc4+SEraHwSFu
	5p8BwG5s33GbH1N0v/BQwlPi+NbNwLyfMEK4w84yDq6VqX3ZdkgFflBSF32lV6Qr
	hJwwKsco3Dtct67ZY6GKMGoGI3yrYOywYGxh1v/inLZlhXS9C6fgr1XHyZMvDMiw
	RhCYGuyJ7Aju2OuYoS4GL1PaZUu+4OqIOtWjWaA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:YHovFBpw0F359bBGD/QjbaMa10tX6Wu3xCgFGJ624Ww=:gQyTxyqm800xGJDaP4RPZhEV44sdG8vOrhsTZyDi0ko=;
X-ME-Sender: <xms:0DcOa2K_P8it2Ho2BStZqK5FU4wTG6c4pxpgrXwjwNBtXK3Rk1pYTQ>
    <xme:0DcOa0IAcczjhse7LWD1dBFVBIt3CtDa8hhu4YGiWVNY-mRI1RpYH4dYfbkYuVOCK
    diWpKk5hiXnvsuOWqGXmmIdONQjKqxJHIOfWOmcB3oEAeSTXRNM2A>
X-ME-Received: <xmr:0DcOaxjR8J5gsZMT_-Jtw_CKxO2DrVl8vl8dRr8uUT4wAHTy8yygbgEbTSsz>
X-ME-Proxy-Cause: dmFkZTGyoaekJ/hB9zy6glyYa8BhM0J4wD0XPdsf66Scsb1z1W+DpLHZzV1Tqa3moorcM3
    f60cgmF3KVQhDWLWrgHdtVas8J7MfPkBEaS1FGwYFRrJ8PvV2DkURK+L9f5NIlLgFEFf8X
    iprVD2oAW+xVyoRFE+U0ZJ7el4sw+pu6ZhvCeOtsy8oSxBDZehCjcl8WYGTFz/GdQT8myY
    6VLE4RhZl0o+L+/6Dt2I8gzANngbSZUPdeKN8I44k2eQcoANe5QcT/cZvB6TAbVPEX6SsU
    axl+aTMDHKd877buM+r4D4dfX60jntpIDZ34dk40ZiQaEn8rDDPSAnlFNebJGyiwTh0xhQ
    9ZCD8p0ypyA4+9szQm59XVDyVbgZcxXZYkhvavHf6L+4+sq03psRDM7BKbK2PZ+eUG0YVm
    qhjk9bVXvMuVFvClGBKH33PGwnNKG9EQjDIHkoP7ttCQCibwopNX/RZteD8YkAvc5WJewi
    /mCEgapEpUqrgFHGx8T6Tuz050RnMFW52SqYm/oNwk7ZpMMImBD04a1jCTW2BCAZOWVvXa
    gIeTyvmWe/PBe0rMfcjneXaIXfQYbJ4RmLawP9srcd2X94hHTAPsJn+M3+rIfednDmX9BW
    zqYq6gBttOqPxGKXkNnFf1gwAbRyWW0HLWOB36+KjV49cSGHmWYkII6r6teA
X-ME-Proxy: <xmx:0DcOa-On9ly5lw8O8mwnPGovclaRMNNXHpO2UdZL3RQXTYuORehzoA>
    <xmx:0DcOa8ovmlhF4jUurtM9EhxjKvLGickXuVtztUMxXwStTLHuXPeqGA>
    <xmx:0DcOaw5bRt3CxoXe8pYaROt5L14wOFHcN-grMFvzFh79TP4wsqRucA>
    <xmx:0DcOa6ic-XgDu06HA7zixq8IEHBB_BoeDWDAMxTBonhUzeRHaw5jaA>
    <xmx:0DcOa9iOpA_casWnQG9HysvT4_qr-JI7j77FKzFj047aWvPh45G7xNyX>
Feedback-ID: i12bc4175:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 21:58:24 -0500 (EST)
From: Tim Douglas <me@timdoug.com>
To: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Tim Douglas <me@timdoug.com>
Subject: [PATCH] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
Date: Mon, 30 Nov 2026 21:57:41 -0500
Message-ID: <20261201025741.74939-1-me@timdoug.com>
X-Mailer: git-send-email 2.56.1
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

Add the Cortex-A7 PMU with one interrupt per core, GIC SPI 120-123.
These match the arm-pmu IRQ resource (152-155) in the vendor 3.4 kernel
and the PMU node in sun8i-h3.dtsi.

Tested on a Miyoo A30 (R16) with perf stat.

Signed-off-by: Tim Douglas <me@timdoug.com>
---
 arch/arm/boot/dts/allwinner/sun8i-a33.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi b/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
index 36b2d78cd..7348fb110 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
@@ -180,6 +180,15 @@ opp-384000000 {
 		};
 	};
 
+	pmu {
+		compatible = "arm,cortex-a7-pmu";
+		interrupts = <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 122 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-affinity = <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
+	};
+
 	sound: sound {
 		compatible = "simple-audio-card";
 		simple-audio-card,name = "sun8i-a33-audio";

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

