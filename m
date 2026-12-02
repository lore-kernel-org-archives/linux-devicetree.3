Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204055;
	b=qp4dgSEXFHB/wnZ9tIy8FkdWXgqjw4c+N14pe52PsZhe98iZKfpStOrNlZ9seOw62BLI
	 OqlogudWUXPShMp5s+CdkAfgwMBvAOVL+EypcM8L8WNSza0SEELnQm5Oxg+aMj01eZ567
	 OGhrMcvkXY7SHk/iT9PtuofwFamaIDNLU5s6ILuGUNhsF6NjYSweJyMi9NP6g07fUMG5K
	 UoZbwFwtRJVVRGiSkkZBf2MDmkGtqNp+3wYyUCQENyftEjO/SNzbbD1iQQVL8HsVNSqCB
	 zDsEKmSPgayJPBfoWK2dLXGEnLiAFZ9//78PTY4hwM4v7CKOayWMqmTfRPvctUWntTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T7sM0RdLOcJQy5PctRGL/dOotq7KymYV0M1F/XyephU=;
	b=M2tHKIR9PFGNasaMAWiaLgMnFVRiv2x7jpyItA0AJADUfZZgLmIH4t9IQ24VFdzvx1Ni
	 RTI9KXe6J869w+lHEUyJhsdnOUUCtpic8nEOXZCj2sszUTd+fHP5x2h8sowSYGkQmRGad
	 uWFk/SgA4kIdUcij9O1tNFEtRbCqoYC/f1rq+WvpfQC7iPqIUBiWR2kxis8/SazPM6QsZ
	 BktLpgwyA6/W9+QoaBBCUG/9jT1oE/9UkcLTx8EBveVX083YoQL+DISeLaA8mfyFPVb4u
	 C38h5cF+XCAAH63KHt/my8psLBoje+rstDNNXR5zSIiOmdOd7qC4HMX+P/xjIZV/jyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4mi6eyQ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168E1606A333
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168E1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4mi6eyQ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1505024f8f.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204053; x=1796808853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T7sM0RdLOcJQy5PctRGL/dOotq7KymYV0M1F/XyephU=;
        b=r4mi6eyQ0j/Ll6lEvRZo1ChIF/nWnERAEfDJWfzuD1IRUJHfeV+xrkDEcbzlg5e81N
         f+oSpSDF8mrdTQFA7aDGDx2nIaYKlIvg/mdcE5/pb26SWmK9dtemDCHPMvO5AHhAMxD9
         bPIqvaIVyGywMjgqWop8O3mgTeLMO/Hay0LQHTA7+UP4tdk9fPdCEIk/KmWYwMSOucth
         ZVOo2OQJNEQWUSozkRh2Vj50wdoUYPVtnR0CGmFAgkjb9OF60B6sL8M8bhX+2aN5nNSt
         Q+1hMbQaQCZNjUMiwe5kHb060DTfpSwDArWQuvDBU1aKtspwOIX7xNpJGhk0TWqqo7Pa
         yT/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204053; x=1796808853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T7sM0RdLOcJQy5PctRGL/dOotq7KymYV0M1F/XyephU=;
        b=DO7SzIkUDciUzl7ZgHHd7f0aFt76/3qUVx5PXJITAKFY7h2oqBcZ0Ow6izEq+3MzWv
         LKaTJPBtFKgk9yCsD47BdESt83CG51QeCLTmEZpsh6FpicafCYqEZE+3+v9QNjnePOgV
         CN0O0b4iyTg1GRwgOtbc2eF1H/RcK8SmYud/hSGO5WtmKSroTedDI8XXsvTBA1ZDq1Oq
         CXzSkdg+6shg+x/oAFJxHOWgeqoU1cVA27sCMfbq7soylKS/OUsd3aFa7pchF9Fej8Sk
         6AxVrT196tNeqVi1O+2B117ZHsIXzeq0DyTYTjCxaT6KBxBylbVm5y6pnhWtAL8oN4XH
         x+9w==
X-Forwarded-Encrypted: i=1; AL+hErFQ2hEOPT6TAdgcCzrRvLLH9PJSO0SMY/2aoDwQAOKulQgwH7BSMGUZBpRIChU8CP+0mJk3/nIL2KgU@vger.kernel.org
X-Gm-Message-State: APuU4Z9kGGJ3d8UzBwdIKsEacQMn0RK6SF2vVcTPQxuP2BtaU2UqMJid
	AaFAvjxspINjrYiYHmRk1RFvN9BUfNRbkrM1yNFXUKmD/9EFiKzflPNU
X-Gm-Gg: AZFdTZcGWMKfRwO4Qfbc1GHksE3mA8x1N/y1rrHzfpBE4EBR77vQYQcNhNOoNZ9jq6U
	buijUDwoVjL6kLR9h6MKfBgqK+86CnpltqU2SLbkc8rcCAFzOOO1NhaRDEhRX7d0hfMRCY11ndW
	zhnLfOoT98jiPeyB9Es4OdRKOf/Nm6HKB/PsDsn2z6aP2suQh02M4NhoR4qx9HzbfwXqJJgmKxu
	pqZOtOUiIsFpluyOqwL91WtrB/mqloSi0FAwusdtPB7UB+qEVlU6l0dADVdxVzq5n26cTDLPtuu
	YS20kVvE838VTXwhhNZkm3ZR/GKKZBCtk6Rc6MJr/SHzEmkex741/OtfJDIX2pICa8bFdxZP8FS
	rLCHFIUd9pv8VhxualQ2ZY86C9zsLsr+lzz5fIiSioBekGdXocU78irkMxnAfuTuP7Udlp0WP+F
	SXL50fk7ROupjuw5QB0+zP7+PrYxXf18+lJzGErKQdI8EWgh0bBgU1fZXCVTvihsFNHCUUFcbvU
	uJq460fm8szwQnmBX35KoesnIB5BmBj3wn0PPi2vphRWh2aLkstZN2HuxWz2ocHIQ9deJJklagj
	xLGPnbYQCaaseZK8GpcxEn7riigB6nrZbgnzefPwDVBYI84+WO09EBcyFIPxKTE4szTHJx+xN9Q
	C95A+amnYl0OdsnBGfSifCDQkDLWcsAcHoZcqb6fygh1E5n0mCMDfzhIlRqnLzBBPokS9fyAWFZ
	c=
X-Received: by 2002:a05:6000:2913:b0:4a8:7115:fa08 with SMTP id ffacd0b85a97d-4abb0f3c202mr80636503f8f.13.1796204052699;
        Wed, 02 Dec 2026 01:34:12 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:12 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 05/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Reject the "ports" node
Date: Wed,  2 Dec 2026 09:33:46 +0000
Message-ID: <20261202093357.15693-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

dsa.yaml accepts either a "ports" or an "ethernet-ports" property. A
devicetree using "ports" therefore passes validation.

Replace the top-level unevaluatedProperties with additionalProperties
to reject the unsupported "ports". Also explicitly declare dsa,member
to keep existing devicetrees validating.

Also Add ethernet-ports to the required list.

Existing in-tree device trees use ethernet-ports, so they are unaffected.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added RB tag
v4: https://lore.kernel.org/all/20261104182105.1102555-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 .../devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml      | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
index fab6aa6237e9..9c477ceb170b 100644
--- a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
@@ -45,6 +45,8 @@ properties:
   power-domains:
     maxItems: 1
 
+  dsa,member: true
+
   mdio:
     $ref: /schemas/net/mdio.yaml#
     unevaluatedProperties: false
@@ -73,7 +75,7 @@ properties:
               phandle pointing to a PCS sub-node compatible with
               renesas,rzn1-miic.yaml#
 
-unevaluatedProperties: false
+additionalProperties: false
 
 required:
   - compatible
@@ -81,6 +83,7 @@ required:
   - clocks
   - clock-names
   - power-domains
+  - ethernet-ports
 
 examples:
   - |
-- 
2.56.1

