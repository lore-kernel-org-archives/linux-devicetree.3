Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450459;
	b=lSK09ELJZweGaDVy/WZy7YVS0D3vlaXJAm47RYAgZpuiw3iWvxmYLEdlGTUbdwbL2QzH
	 0fJ4SqTurC5ICynvZ5XTTsllmwFVju8d0MDcHR2wGZnI8OlkJPR0/WsncoMoihqLJ2G68
	 Ph9sYGHj6+yOp3czDW79R4g0SdVbLi3PJ06YxnnQHTunexOxR87socSuq4cspI4F3Qp0y
	 A/yBSkSF7d1sGoW+qBWlo9cazlJ5ec0LH8yJiaC2opeAMtx48LV74GQ4enoKUpivZG5bj
	 PhaO6OUpfM2HOd3VfxEyc8uPBDREC2WCUTRj3xwAdjE3kyPR3Vcx0Zonf7Swp9ruiww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s706xB1ev89q1vGvs2K8Uwgy6EWBNhEJX0zajz32S4Y=;
	b=Lqwcsrr+/TKztzM4LtAwH7blvlUHiaeXnHAK1Rw0MFz1+5VOJPXkoBlSOFQZmLk8moMg
	 vnCh73S1tmEEmOjwjtgXY68aGb1qHM2eUU33SiDlkKjLYaiCRiyOGjpdAJ2/UQH901Xip
	 dVhDaTL6ak4YYBzhmf8Tk+tvvGFrPajHJecs+8d2k9Db6V9lwCqZd/XS5Uv0HwsGuf11N
	 LhAEioN1EflRSpnSIwdcq8PQpgYW0cNTjL7oP6kYri9Yg9xmN3PUFqPkpMLhqOC8p6cxo
	 ferVPFzoDy0YC5UBzJlpppzUArk/E8D4vun7ou1+lNAPpLdvwvtm3ApZXZe6GHJr8pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYa9GtU4;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399B7606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399B7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYa9GtU4
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso7635e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450457; x=1798055257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s706xB1ev89q1vGvs2K8Uwgy6EWBNhEJX0zajz32S4Y=;
        b=sYa9GtU4NFDQ/RBjYtCunjbZgnR0Q16WCJdg6UBsrBsjGgLuoaKH0S7Hf9kEAMFTqo
         zMAB1cAk4BMfBbWWjRPmSI/uiOTDiOakGev7yPxsqqyW0qohVJi8f3TQMQLYa+YohyHF
         0LoVVnZL3IVD8rUFIPBPcWkbCHdh81e+wE9ON9J1Ahq9cOnljBB/difcpd9BD9gEABIF
         LnsLDZkV5hwS0DbCELggN8UsgY0I0uBZGkVCLcKSnQyXNEjPlSeIwtLUClY/AtRTvO90
         dnHEVSCKKfPuwWXBhbOLbBvAcCkaHKg/zK3k/eyF7hyFK39I6tQQ5nlasroNozVhk8TK
         uuLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450457; x=1798055257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s706xB1ev89q1vGvs2K8Uwgy6EWBNhEJX0zajz32S4Y=;
        b=N5gfOObk0mIO967UDLTLxv+B9l/kik9SJnolsR9xFNs9H9PELRMJaJr7xqLNQcdB/T
         I7hpiGnJFFl1MNnewxb5Pz/Tw8AefsqdUNJUb0IQqL4Hget/VS/OtAPdp5gs+7131+nk
         ufPfYPdkcFTHbJbLNhdcy3TW2r1rqiRy8swA8FGuaV6B4+flKUS5klBzlmjwga1C1L4K
         Z7A7eyQvB4RUVzgVwfEZ0V8Chu34x07Uzd2YlR3hkxOEA1cNRBD4MAZyWzCKTefwq8PB
         +qcTIQ9lJ2KJ3yyAMHnzIUk6isFmKWsVsL6RG7xf75QD8kU5s7ueGpDaqhlO7yZPzUWs
         3oYg==
X-Forwarded-Encrypted: i=1; AL+hErFa1KHse0qVlb32E/S3FDkh8mPQsFP+gnQitMjFPNTvfiCEik9LpuO4zSZ+AAgSln7Yj9GyLV84B8q5@vger.kernel.org
X-Gm-Message-State: AB4q+uE2jae1H6M7qTIlCoPjWuFq7HKbm2wkB7dL98JLPnpIL2ssuaic
	JEFbcy7jY2f1SwwVAHClnZo7/8LBC6UOMWdyqmqA75MQoiDDBgDL9zJj
X-Gm-Gg: AZFdTZet+oZLJ1PwLJlejV4oiAzvQO00e2E5iUWu77d84VmJG4zVXK1dIeUHoFcoiJZ
	l1LHSmkoD8wVuQhD5VJD+Ce/PtlMCZ9lmOKsUwwbNiXpUr3G1SO7YXo4UKOWiY1BqXRLAkbi6Jk
	jI4pnk4C8QdeTu+EmUbYDDGBDUYClWNYxGNe1/RsJzY50vXXa3rnuH1Jzlml1v8t/dYNTjL9tTR
	CL1w6Pa3p+TIxUx6CL1oYnFeXKrubr6OzZtkRloanseA/jrm0VV5BBu0isLiaEnceW+HEr3oiRo
	qt4LAgk36Wh5hmnl7xVOVbaXbMl48Z+g7is0GxcshhS3+yMNb7bsHX8nO2dyECb7nxUmkQVgf0x
	qpCvWyufTAPOyKjNQ4NV7l3UMcxEMZ9D/sTaiH62uJHfAljzIkdZZMhNBzzz6aSSK7HlBEVFS1K
	eczmVqzNPSO27dM/t9x3MbprkEU0q4jQNpQid+IpYmKN7q2iXHHQPPENRZjNYwZWZej/ghIYIb1
	O9o6qbzH+i1dx3ftWIShsjoUKzDUterGF9qtujmJuC7GqYqm3XfXhUa5mhnmZxP5gHjL74TZliL
	yi+TkFj8dhnB1g6PUna4eLr5QsYH5KC25tF/YJTT8nZpQHseznVSLFnMhlzYLcuuCsuKaqeA9Il
	fMEqfFfj9U1THY5BR0cWVmfaU6HqR9Dbv6sCQWPnqBiDhe7zw0BaY79q2TRs6m9S5h2HVk3RfWh
	wcx0ynVSwID6o8
X-Received: by 2002:a05:600c:5249:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bd92d37f51mr74716965e9.27.1797450457325;
        Wed, 16 Dec 2026 11:47:37 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:946:dcb7:a13:ef9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93499b26sm30279455e9.4.2026.12.16.11.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:47:36 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH] dt-bindings: media: renesas,r9a09g057-ivc: Add RZ/V2N support
Date: Wed, 16 Dec 2026 19:47:27 +0000
Message-ID: <20261216194727.3026064-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The IVC block on the RZ/V2N SoC is identical to one found on the RZ/V2H(P)
SoC. Add a compatible string for RZ/V2N.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
V2H and V2N SoCs have Mali-C55 ISP 9000043.31032022.0
---
 .../devicetree/bindings/media/renesas,r9a09g057-ivc.yaml   | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml b/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
index 75ecb47422b2..a56c88d09d8c 100644
--- a/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
+++ b/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
@@ -15,7 +15,12 @@ description:
 
 properties:
   compatible:
-    const: renesas,r9a09g057-ivc # RZ/V2H(P)
+    oneOf:
+      - items:
+          - enum:
+              - renesas,r9a09g056-ivc     # RZ/V2N
+          - const: renesas,r9a09g057-ivc
+      - const: renesas,r9a09g057-ivc      # RZ/V2H(P)
 
   reg:
     maxItems: 1
-- 
2.56.1

