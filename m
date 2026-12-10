Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885027;
	b=Xp+1ToQUhvTvj9OLvaCZDug3RMMLEZrFXfEEV38qZfGVDZBRxeVV6r2CypEhOmdOO6B7
	 /bLDdGfyLa375dj/1zJsb6boPnaLIM9VIEJB2KDRq3QLepy5zFmzf/R6+/fMb3XNTHWxL
	 RwzjvCFaK6o5LOb0naJs01V0gro72t6kh1YPrMD4FbY9fDsIuFZVzAGFwCTuVQmPPXZik
	 adXL069oPUhAU7aaHJXJWPujILCP+yfz8aAqdkoNln8cR874eZtxaFiykxnoWkXH5vvDL
	 dpE2vAqzDmIQpX5omGVyfLUFw72uATzgBSall9tdzKrR77RvH28E4AXx2ggk246VeCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HgxSEq7OANVSz8LSDcX6Edont7u0K/GoigW4YwvFvG0=;
	b=txfRKSZnkYHDVwPwG3zqNFpts8zQBedSKmS7iPbBX3r6UXQjN5gekZE4hUwDP9FYNh0T
	 /jZpl65SSE5YBwJJ0RbzlSDBE/xrPf1QQKotcB7c1IC4tKvH1p2HprIMG8YD7+WObMUG6
	 LykuxtoWuaAuBtKhOg8lH+z7ZV4UsX4HwsfeHR8vAMe1BioOA973nRk5N85MeJ2HGsJQo
	 rXWuo4QotW1K5PPzOD0CJ8YN5CbWoID217OC4mDOLHC8x99OBZy6cSBeAsfvhukdnbr0l
	 4i44eQ+3xtSRg80p8MP5ixJSjoyM1m+esAPNR7/Ot2+8aaV5ByE7ii60LOqfPlahg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyC1+j7E;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AE4606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AE4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyC1+j7E
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso348556f8f.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 22:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885025; x=1797489825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HgxSEq7OANVSz8LSDcX6Edont7u0K/GoigW4YwvFvG0=;
        b=zyC1+j7Ee6jz9mR7DhJ/QUoMLk9RvdyxVb7Dc+1xQIx7FJvV63DflrUCPMGghjUjiO
         8jgXFqjk3/yykSaOeiwZaeE45hz+YSnqNfPndtLR3vw6gbICjumZ/aurQ2OYAvrVQegf
         VHJ7Hr6oLvDanaN/sDftYADE6QjHk2mwMjuuoNpDNou/kLeEBk6GTiVPt0sfwDJTymw0
         A71t05LpB+XMYLoATejLRuWbe9Ei4YVGsw84vvvt92NU2sxExXTnNQT0SYaa14gkbwkb
         9XEoqK9MdodNVvnz+kLfyBpHT/TwHw0e3h6OYtB7mRaiPn7BGc1Y6NT0G4m0xjKGjgxi
         YRhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885025; x=1797489825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HgxSEq7OANVSz8LSDcX6Edont7u0K/GoigW4YwvFvG0=;
        b=haef8o+pti4/WA98TsDU7VWX+U74bWZov6OhcNhAm+LezooxqOzCePf5Lz6NSf81te
         uiDiO9y3HKdUWvo9ebfpe/Tb2vqe/P5rVpDdXn+GBNji2K0u24/BbvKwO6XbvmszvDFm
         WN0gCCaOnUPk41z5DkwheP0PNLG2L+4NO6RtkYfJFLc/8J//C6upV2PbJIIvswTxwz/U
         G8vwcU4WmxdgIi0uE3hx9AEOLUsjSoTjlY+IbUZc714Kq7st9cgfh+6hTNxJ3lbojTcV
         N92vJ0n1FRxaK3wn/fcjO5ANTK0TqQdiDeaxljxctSSbO1drVqOWVHCWqQmn5kN2b9zB
         voIQ==
X-Forwarded-Encrypted: i=1; AL+hErGLYHHx6QoKLEdkpHlZuQHsdz10rIgHn6pDora0YFLCpzg9WpqLXrk4We6feIhn9tARKbf+KcoUwNLd@vger.kernel.org
X-Gm-Message-State: AB4q+uEvcUmMiKP69R3BMN2cBVTHmOxExi6lm3IdWa6NN0ZFnEdueCnF
	bChByIKNAFa56spFJc6H2cir9bObSxqzykUnnF0zkiU2FsiLWekLt7Kf
X-Gm-Gg: AZFdTZehWpqeHw49BQ63EgnsF+Ltzmd6wlLtLcBIJtx8sSV7rCTS6NGNrO5ATzWE9Kg
	sHFVteTu4+YDVMQrb/ZBr1Uxp0WIsqwU8Vv/APYWqOU+qliuOz8GBRaJLGEPRYBr6cq5HgRJ1pc
	+iuxEON1Y1G727AYMYSOD+yErp/G5vSYLEQOhm6vte3z7L+A3zh6VJ68LD2enGSD5S7c2KUGMFm
	Hc+0qsTVTZ/CeRmIUyI/76ZFn42CaN7T9t92gDS1rS2GKDiusTD9NBf8lzQ+sFaGIG7HVCIQ2bL
	fG8kbJXCuTcSAbbuwvPIJVPffDUEEpuVqnqWTvK1RMwOXiy1IibgfB2ITIgNeRJOujTawuvH267
	5IWfWvmqQmKFPTjRM2k24J9efaa5XvsrU4nm+R7ZTevlILZ2rzDuyxqh4qKDjoG281uv0e9jLKB
	8CTfDGZBqViY+fI250va1C5w3IF/SwGzb56zAVX5I9+5qOb85AKO80PmhPosmf5wsa+ekLOk08Y
	AqHRU7pEZeT3iE/tY5t0uDnsIn4RpEdTlMJhzi8vo+TIn4LXwAamlz+LZ1B0LzFdFB8r7dgcoS5
	ZU1vTe6V+Z8FWjjJcYSWsKvSN3zicRhZRMmdLinWdHOZsx0nIxhFcP3QqABXzE4x23IUZpUzW8l
	TPA==
X-Received: by 2002:adf:e00f:0:20b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4e1ba55c18bmr1899092f8f.21.1796885025111;
        Wed, 09 Dec 2026 22:43:45 -0800 (PST)
Received: from localhost.localdomain ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e22346a2e3sm1851701f8f.13.2026.12.09.22.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:43:44 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Biju Das <biju.das.au@gmail.com>
Subject: [PATCH net-next] dt-bindings: net: renesas,rzv2h-gbeth: Document RZ/T2N SoC
Date: Thu, 10 Dec 2026 06:43:26 +0000
Message-ID: <20261210064339.8476-1-biju.das.au@gmail.com>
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

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the Gigabit Ethernet (GBETH) IP found on the Renesas RZ/T2N
(R9A07G076) SoC. It is based on the Synopsys DesignWare MAC (version
5.20) and is the same as the one found on the RZ/T2H (R9A09G077) SoC, so
use "renesas,r9a09g077-gbeth" as a fallback compatible.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 .../devicetree/bindings/net/renesas,rzv2h-gbeth.yaml         | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml b/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml
index 1c084aafa8f7..aea2d72e5256 100644
--- a/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml
+++ b/Documentation/devicetree/bindings/net/renesas,rzv2h-gbeth.yaml
@@ -14,6 +14,7 @@ select:
     compatible:
       contains:
         enum:
+          - renesas,r9a07g076-gbeth
           - renesas,r9a09g047-gbeth
           - renesas,r9a09g056-gbeth
           - renesas,r9a09g057-gbeth
@@ -40,7 +41,9 @@ properties:
           - const: renesas,r9a09g077-gbeth # RZ/T2H
           - const: snps,dwmac-5.20
       - items:
-          - const: renesas,r9a09g087-gbeth # RZ/N2H
+          - enum:
+              - renesas,r9a07g076-gbeth # RZ/T2N
+              - renesas,r9a09g087-gbeth # RZ/N2H
           - const: renesas,r9a09g077-gbeth
           - const: snps,dwmac-5.20
 
-- 
2.43.0

