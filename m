Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790004;
	b=NiAE7wMwJ4ALZ4PiEBx+i9mzuhTPxVZpldUGkmkyzRA2aVI2IUAVZp8jLVELk5L1XMVd
	 v1FQ8TYopvYMMiZbTgSSm8hB6QzAPxcBCPYnaQA9QvQK7sEhgTdLRShNfJ1yjKDsN6Zf2
	 k3wdUcqNbzFuvTz9Gig7RFdjJw8pYUQlI6bcijxenE/IMorwNQ587H4dvmCwjasPHibJs
	 9PJ3g3Yc0yriv3PvhqWJ/AEEMRTYH2Zn7yDJkQjb8tjlNUFT3im7CavUmedufcaLzbxmF
	 uN3nysrlJ/GcuR68BGn83aOWOwGD08Q0UZS61kMZQ2cwxqV1c7hU9zJUKKAFEwpBxfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
	b=OAqYR8t7Wjun9Li/BQnHlqE9JKom+c011mPUcwdijZwkuIpEm4h57NM3uC2ZEn3F6TpI
	 hcj4h49vKKy5PJeosVsxN/hX1xmsAu3qrhFYiploXIuErxh4ed4DH1uUUW96K+5zX5Nau
	 CUjx5QmNV83r5DtSwPxQuXPdmulGpS4fN2aTJ/nXD3pmlZj2ILmse0qxsOTEIpl7wTwD4
	 k9sOSO6OtQF56dGR/lGvquyN/XwES0ykRLoxdYBqDFW8UQ9VHzcF1w/0KWUBtTb0qTbYW
	 +ENpAaHbAOH1xyjKs49in5+vOf+jCV0xImjAzIHdke8lA2y7e5O9EDtLrdFDphXtAlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nx6b/64v";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B62D606A686
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B62D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nx6b/64v
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so16096585e9.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790002; x=1798394802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
        b=nx6b/64vWHrCAheJlxCAbid41Ditao49ZL94nNHNWX78RdWEFvCCNMArVQtWXEVrdp
         ++XERG91H+rssVG2xrO5vEJDlFTfWTfUACw0SZ31f/RaWxecPRdnx/BsA1ZUW/VImu5m
         BI0gTolxAcLOVGK3yRBKPchVULkA6VoXwaj25Wqy9bCrpaKt+fQDJlTdoAoM5Jkxk+Gf
         /iLbc9CcvYqiFKnNGWDOzRpoehmtaBAE9/IWYXqoosD7i9jsF3fdYP1toftEsdFcxAEU
         WQqDQQZP18t6lBtJqL8JkCWNMZn0dVSq6ooKtxYJhmsDwn8wZw+Ldq9BknPZ6imAuV/k
         qg3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790002; x=1798394802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4Ye317rzplx3dI1LwyUWTlhiIogH2pmssVDu62jVJk=;
        b=spjy1Mu+wDwmMdpNQbif4lPCM8IcocLJkS+zvV31AEuz6norQxuywboYCYK7YjbObu
         gxOWRZd1/ZRufWY6fuP52aBSmwVVTtOv3q84lel/P7HAbY0D+AEiCNbPWiwlGFfzZWlm
         YpJSBU3wxQxkgN7fgyrGZKir5C7t4gb6n5Nb/84+rj39WRSdahvPgW66nA8i9l/e3w0E
         BP9cYR4OjZDmbeo7mLY/cg+129SpvvWKq6a+snfuAhge72CEOkbt9JdwvhRkyGCTb02R
         x1Qcf90Y0SxJ+7tfXbQFY3qw3FbTd6d2uHku+3OXgGKmsD4QzlfhGb9gdIVGsb01s8+Q
         kivQ==
X-Forwarded-Encrypted: i=1; AL+hErF4DCZj9TiyxYM706yk4hNlx9Hy2iMOg9uK4HFrmHd5FKQHVGX/NCaM+wxTvGHZQ9JkbMRN8lnuV65S@vger.kernel.org
X-Gm-Message-State: AB4q+uF4jxt3FbnBm9WueH3CpPQRt9forZstIJ19zCWR7YwAGJlcy083
	5LcxHws9ycJVzW6q39fcCMMuOv1L2eaPHTXTiFIr/rwSY7A7xLO7L6TH
X-Gm-Gg: AZFdTZdbf/8OmT7bMo8R9KsxKPawE2fzSWffl2kJ9bxS7fnGe4wacR/LQGEBqPf2nqP
	3hYAHB8qSD7MLfDqxfQZePEx1gP4i5uXFFILcbZrDVjxon+6QUB81zLxX2b2iSNdYHnjZt6Qcux
	JK4J3K+q49DJ1b1HcDvEs8pIesC2ZqfyzMYYNYUug8rJXBdtPH6DXp4pzKoEdK5OItWkpU1cvp5
	GvR3YohXBKqm8PTffrrgGZeibEtBfh5s7zd3SrF3s3Q+QDYll4g/3C/sbf2KmNrTWE0jNuDw41F
	BB6RuIseIj9j2nCe4c/q0GNDm1qzU/E0ygv/S9/JdfDw+H5Xe9a75Z6LHPAnnKcpwavDH29rpaS
	jbjZmwUjyv8mYGZ9yHG0k8mknw9f558iNZ9OGJ1zwHbmBiRroR09190F84SJ48G28JHE4Dm8T1W
	Mv4Xb25vnbuHbL44ONiiTTANsFmOEOA7cpjsWLvRwlSxUAABhBe6ABx6mDFqM/Z1+UcpczquPf1
	gUsc/6RHwP7pqHFhfb7l4REkODQhhbpH58+Uh7eeq8+TO6mLpx/qpx/dDbgC4FOzb3wqvWorz+J
	40jIW6wveabrlYcFIMQXpTEjIP2UaqRcjyqvtRj4OO65LOUPxpEVvgaWHkQiCJoHPxhHdE4mevo
	sVxWWw7iE5WA=
X-Received: by 2002:a05:600c:a09:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdb258ba00mr80255765e9.16.1797790002031;
        Sun, 20 Dec 2026 10:06:42 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:41 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:36 +0000
Subject: [PATCH v3 2/9] soc: renesas: Introduce ARCH_RZV2H helper config
 symbol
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
Message-Id: <20261220-t2n_bringup-v3-2-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=2100;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=86Ub5XGg/522tuDw0g80lK3FPeVF1surZHyl2UUehV8=;
 b=rLyBOIwtRjohQner88XH6ZvYAKJMJotrdAs0qI17mWacRPb9AJcH96oHehYNP0uJmt3+yO27L
 WvWhmFjbieLB5oGIIyo3a91978YtgXt68FmxaI0r2Uxv2xd/iHGrTF7
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/G3E, RZ/V2N and RZ/V2H(P) SoCs share a common set of Kconfig
dependencies, but each SoC entry currently selects only
RENESAS_RZV2H_ICU. PM and PM_GENERIC_DOMAINS, which these SoCs also
need, were missed and are not selected.

Introduce a hidden ARCH_RZV2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZV2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, including future members
of the family.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 3afa7e1e075d..0853fe4919aa 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -70,6 +70,12 @@ config ARCH_RZT2H
 	select PM_GENERIC_DOMAINS
 	select RENESAS_RZT2H_ICU
 
+config ARCH_RZV2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZV2H_ICU
+
 if ARM && ARCH_RENESAS
 
 #comment "Renesas ARM SoCs System Type"
@@ -424,7 +430,7 @@ config ARCH_R9A09G011
 config ARCH_R9A09G047
 	bool "ARM64 Platform support for R9A09G047 (RZ/G3E)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G047
 	help
 	  This enables support for the Renesas RZ/G3E SoC variants.
@@ -432,7 +438,7 @@ config ARCH_R9A09G047
 config ARCH_R9A09G056
 	bool "ARM64 Platform support for R9A09G056 (RZ/V2N)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G056
 	help
 	  This enables support for the Renesas RZ/V2N SoC variants.
@@ -440,7 +446,7 @@ config ARCH_R9A09G056
 config ARCH_R9A09G057
 	bool "ARM64 Platform support for R9A09G057 (RZ/V2H(P))"
 	default y if ARCH_RENESAS
-	select RENESAS_RZV2H_ICU
+	select ARCH_RZV2H
 	select SYS_R9A09G057
 	help
 	  This enables support for the Renesas RZ/V2H(P) SoC variants.

-- 
2.43.0

