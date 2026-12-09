Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852159;
	b=mNHwdpdSxPdKAF4eTlDc3u1wRALOi7MpabqVuBgKzqcLSv4SliECvtfqPJr6R0vsc2+d
	 e/X8Tef2hl4Sgo2bnGFb41IYx+oBXX3YYA2UoeHbrcmz6hO31iyEKMligG9olExFaKmyG
	 /Z/nkGdAM00Ef2MYqy4Fn+lwIAYpccFD/7WNmtyge6hin0KjZGGVrtC4Vdmyt/k5ST0Wv
	 cPKJu/VESHdK6HCqAS5HHRol3sn3zXm6gtmHC5UT2yZ9DzOAm3vHbTK/f7AOKxacMwuBl
	 ORXhNC0gcuNo+T3uxIHSFJc8DUO+YonXZSUIlY3NvLJBv8QUKN23DvS4Rpv4OSImKqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
	b=kPwNYB8WSjo/EgKsuEsmJe+IazLYeQkszN2eDIr7+yhvCIy2fHLzqi9Tzqf7Mdw8X3PU
	 VGU3lV34KnuXyIjQz2uGULxVYEup4/Xrunzih5hyDf2tWZIt8srS3p41o1qS/Qjrnhf42
	 nus57hgOBxOFRLii+deRfSIrObUnzrIEavLtvfBTJYSagYIJy+bxJgai15PPpR2tIsCTp
	 kybn638PFuNVcexOrAjI8Jujyma8fsNo5SOENEU748XUpYmmtljjM7++UCMrzOpJ5r5Qy
	 BAXarL+RfOqtKRW7I736G07pnAEJtERkxth5bcVe05g8/1/TR0tzrdEZ4PFeDF2Q5LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIkM4Qup;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D967A606A325
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D967A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIkM4Qup
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5545be0390so208237066b.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852157; x=1797456957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=FIkM4QupkZb9us2KsALft8t+AWnrSrWnAqVOy72qVcKGmqhKQi6PBR9YVOTxy9tDVv
         0SqfeVXRhy1QajJG/0pbrQH/EmuaFk68DF+yLtv3LpqHvcPYH6xEbZ6hqj1Iu0cbA08s
         ibXUVqOwgX7aTa2KZIj26Qtfy32NeYW5BRRVwg6gy40qFDrhVbsGtPHs3/VLlyoiVdc8
         oKvr98SW3Fyv9Pj3DUTN1n4bx0cFw9YaBzhb2e5cFYp75lOy9Ql5/ARyuxnSZfcC38Uy
         dpg8T4ZWBO5st+tQdkDbvMz7g2aYMkhD02abzwIzzgIyKBERRm0Inyn8oLKl4stGgfdx
         ecnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852157; x=1797456957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=vuI/oXxlfoRb+ZZqECZLNMsZ2cXeEy5YW+ZYdO2JRPduVBl3bR2uEMPQefvJoE9Bba
         vGJIWcgeVe+82AEhLe9xneWawA/PC6XVo4Ac6qu1k4RYHqaAfhKyTcJG3jgbmJyOZfLa
         dVo/piVDieBUGUPJcs6ywz3QM+Y0jjN3SQoKTRMlXDHy9VtFo7JoDBjq6AqqizI1Ph19
         bT4RC+vcPnXy3Y2jxf3IjRFEiK7YgjDaOEb/3PcUhthr76F/DIRwisFKcC+foogxwgo6
         h3erH+1Vg73RqKr9PGjiVLOIfq6CB6JK2+erDz/Vxs59W5qPPtXkjOp2a6QTpFbpk2xm
         tHuQ==
X-Forwarded-Encrypted: i=1; AL+hErGl/kDScDjDxTE3nrjp/rkU8ULJPior3Zt44Jge4QPjrLnityE/NiarO7TLmlAC4XaNag3tAbhtJFKC@vger.kernel.org
X-Gm-Message-State: AB4q+uFW/4MUTWgXwOW13qWrNalRds1h5lOYfBZUn2brVoaK4tOf5uZj
	Xkg5yZIOuyu5Qd3RwoqTPBnqJBXDY8+NrFQDndy/0aNpkQrKeONxOuhu
X-Gm-Gg: AZFdTZcXahdIr48Mwi/K2buZj5haFPUH9IIpeiB0p83+HQzeewPCX3X2qpSNvUxFvsR
	itFt0dj6d2F3+d+NUEvjOepYrqzsaAwwnibaMv4XYKjRhTIVnAejWBA+B/yQ8+YxuI37CF5i1n6
	fhrjqVg9b/gfvvkXofiP1x2SRq5w+C7UUpVYo/0MB5fNihlWXmi/tqnretZz1dmKkyqEPHmaWIG
	qSj2yWnGOXmi+BYacQAxjpEdVM0qh68lfzE/FGIvXzO8McR04hACHyDuDeHWVfEqHnsIDufkaCr
	H9ZHk5VI6xnOvbsyUH6F6GvzdjXXspJsJpDy1wIzUIDp9f2jHlKuzFNZdf9nzv2ejAcumQ9FgVg
	9HG+gEXnhIHKcEpH7e3JZ2/eofQCvbyuzzO2XwZGSPkavJnUAJOpOnYuPsxD/zqTjkk3vNNLNjV
	hvGQ6IZig2wGT3+PW/xWAj1o9vdICZ+l9qURI3hLoVLccZs/dLbg3j93iYiTEFiiCK30LGIQRA8
	x3MTvYW0gG3FiXfVHYCdNinjzOiEDyy3pG5poJTM69//ViHuMRfgfhbOOZsHwrtIoGvsurzFkX/
	jNkLIqp6tu6naMN3RvWXfM0psVp3KhHNsTMEPrqXMaHL0Vo=
X-Received: by 2002:a17:907:7917:b0:c51:3bfa:8d3b with SMTP id a640c23a62f3a-c55966c361amr305786966b.37.1796852157218;
        Wed, 09 Dec 2026 13:35:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51eb9sm111699766b.62.2026.12.09.13.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:35:56 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
Date: Wed,  9 Dec 2026 22:35:37 +0100
Message-ID: <20261209213540.409737-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209213540.409737-1-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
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

Some boards wire the switch reset to a SoC GPIO, for example the
BCM53134 on ASUS RT-AX56U. Allow to describe it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
index fbab3a1a8d3e..4526c7e5bdca 100644
--- a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
@@ -72,6 +72,10 @@ properties:
       which contains phy control registers
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  reset-gpios:
+    description: GPIO to reset the switch
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1

