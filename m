Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031099;
	b=f1nL4+/rizVLFmoc3C7WsIREd7QWnYPbXrGEMrv03ph6vFirb1BmXrGLnnlu+Hn2EfGe
	 3XNNUp34CYdi7khdXl3UjDYS3kjZ5bKiKUZJBRqTJdITucRdMduZPOP/F1UM5W3zep5PQ
	 zUhIyoTdQbZHXUxEijNf9hsnW+tuKXCnik+gusnXlA9KuaPRTd5EXtaonlNd71VrTHmWC
	 l6SmcQe7f+rr4fsh2y6dDCRAaDqDb10OpJ2qXmCb51joM26BeZMUBXRZoD6LO9vYTRU8v
	 6bAbIyfyUVZDj7hvsG0GoBnmsGUlk4hfAsJaBFDl4+OmsA7fG42IzfI6X3hA6bj83OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
	b=LbeZQpWkclgs7L2a7hnGVuBk/agT3cSD3Pdlu6QnMZSYAaffN7E3iLueGPfD6FIUePMc
	 a/J2ZgcuEaKCjPyayUCetCMjbAzJOh2whqftpPHQCG4wV8GrcTL/HcZKggd8kFnCaau1p
	 SfW82gq72pCWr4pDv7th7X1iPcjWISI9S0jJscv9mwR2pOIRygayVk0HKW+9J/6OdnwhQ
	 6MGlc6CBnlQLYInVLmwns4WdCZQNQQhxa1oA80cRccDH8spQPAD80evVhni4ZxXyJnpff
	 i+3VhjmX5CUk1svqyyXhMvjykFTNinAuC5d6FN96cUvBFWrDNviNTPwdKS0zl2afh4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFDoi1fZ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546BE606A682
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546BE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFDoi1fZ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efce28383aso1149833f8f.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031098; x=1798635898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
        b=RFDoi1fZQnujNeGUVAxZuwaBGIrvI4SOfeg+aHvHpXNiBpqoUZYGHQWtvoYDlW5XX1
         hzuXEYPNTsofpO/1ZTCp/bAfAumMBJMd7u1lOsgQhOMNvxkdga22vxt+u42mCMvOcXcc
         Mq7U5beTj5FoQ3813wuHmuJWwY+J7wvqSLDxTdvJfuVTqVymFH3KqcMAno5gMihsUVUy
         2VQOe1peS1tC1/v6IlHxdfU3GCN95/9REkdfc+yO0Psg04XWGEP4Qp/0p+x3C6NE/SkB
         a3oRZQL95bMoRQ1oupr3o2MhXPayfFMQltWcV+lnvq5Jml+dsooX/X1V3qI9OiDOVdVI
         K0vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031098; x=1798635898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZx3uvaQzURinyVJscc309/DtE29dMYVrSdTJB8DGLw=;
        b=BRAcA0nIFsZIXT7pLIBJI2ylIfZtaoiT9IFKzk+RBo4xFhn57TAlEKqUdUIFpwjMTm
         Ri01MaILRldzm2nq5FmCviKISL2PLT8esZe2MUGqz/iDAOLxSr4DOsXMdce0nI+hXxAE
         uzzC0B+5NxhpZEiuM/HFR1JD0Kt0nep848J/pgGDG32ANkjZL9psO7ri52h5vz3pm+ls
         uM3VC7yfHFIgWII5qEuvyCa/LtaRWCyAI2wTRdVX/aH9a/+4m8pNjpkxaovAD5dAFcSi
         PN0CgRsHdkd6azDYbjjctQFZcBhYiGk2RaGVboVy0Iukpw9cHwfP9iIQS5Emdrg0iGCc
         cosw==
X-Forwarded-Encrypted: i=1; AL+hErH7FtJ3SMRQuQyrAkAMlFbMeRAbFAXYUWuGsphm49iH9UO/5SHPWCMEiBXD4h/EVfn+zeN8vZUdnF9K@vger.kernel.org
X-Gm-Message-State: AB4q+uED0GJYqudTJhxb2rkAqRM0JS1eyZo8izBzd96YGY07VfiFE29g
	ICvuvsUh6ypLjzvaazL67pcme6T6GEe+0LDCG2YMcyQVh98yCx2BQQjb
X-Gm-Gg: AZFdTZfYixRUCOcJbkLLeQ5+/SPqcZVSm/RTdsq6Uzya/mog5CoFK/xTyZZil8J/uTd
	CeqnNrIPq17qPvYnDL98jU5oP12Ox5rb2SMXeUsBUilbPLJRKeWxDwkeGQEjUjniJhIP/YoSquE
	7/KSg8xKg10oAda8/e0ZHPiD5rnBgFqKn++fKJNVH6OrVRL4IVzyb9rRBPZQKpVAA3bFOR7YpyW
	shZbb8ycKYEQv84vYITUPMFEDPAAKXVxQ7ev/XJ8J6Rn98CdjmhErP7m6Vjn1DY1UrUj8djmqlh
	DlxMiQR3nVeCwYgpBe/ni7TTDUjc1X3V3XWO6O8Zm414S0czZGiw/I3+0+X/GV9j2DA7yBR4vAQ
	iLosVGICv3UrR4aSzjix9hd4MsenlXfjnWhqq+8+0uUZs3eshwOLzphkZtXVOuyzSXKzB63SunF
	qHvNQ+T2pxz2Tf+N1zWAP7RyFhdGlAELVAm5lu8IXDlf33aZZXDl+YBVWiJHH/XXfZjlFJNE9eI
	+9F1wNOPhqiKBZpFrc4Cxf6lkg906rykpMPvtAmpcc/1uGpLXDmzTbYf4bxQIhT9LBOerTb/ojt
	0rh4MF58/MZAy638QdC1oqBBE07yk7IhRp7mWaJl1t/fRXsBY5kBLR7OXyFDU+bud7jJfjXbIl8
	hsrlvZKz8XGE=
X-Received: by 2002:a5d:588a:0:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4f00def109bmr9969704f8f.49.1798031097488;
        Wed, 23 Dec 2026 05:04:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:22 +0000
Subject: [PATCH v2 1/4] dt-bindings: clock: renesas,r9a07g076: Add Ethernet
 clock IDs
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
Message-Id: <20261223-eth_t2n-v2-1-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1032;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=8WCq9XQz3lYiN43K0GLDVNI6DSa70lFY7YElpZz7tFo=;
 b=EcBwQIPNvqkiFddAcMv7NyxXQC6B4RONiUAaPdi/pIGFOATA6udsQ6ANd4XEaQc+bnA4JLhL7
 GIrEHZ+xbmjDQJYBhnZBrt4m6eJ/Bnu+72Xb55gMupdI4Pfca+gAwNb
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add clock definitions for Ethernet (ETCLK A-E) to R9A07G076 SoC. These
definitions are required for describing Ethernet devices in DT.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2:
- Collected tag
---
 include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
index 047a40641a76..b09be8fe2f33 100644
--- a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -20,5 +20,10 @@
 #define R9A07G076_CLK_PCLKAL		8
 #define R9A07G076_CLK_PCLKH		9
 #define R9A07G076_CLK_PCLKM		10
+#define R9A07G076_ETCLKA		11
+#define R9A07G076_ETCLKB		12
+#define R9A07G076_ETCLKC		13
+#define R9A07G076_ETCLKD		14
+#define R9A07G076_ETCLKE		15
 
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__ */

-- 
2.43.0

