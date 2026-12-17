Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526357;
	b=l69ZaEDzP9spoq+OGJjFJrerbJVkB10ee64VyPHfN5ymQGcJ23OXYBwYZHXjKsZd5cmi
	 IfgO32LS7YjuGDNkgpg2yM2ZQlDdw7HO8as8guqkpMHnCoJWzOffN32MaQG4pRH8C6sKa
	 LBQHHjCcea2ytkBy8RJyCdc2+WXzo1zRdEhsxrkDWLWMeigCNelmIj0oiqYHypSvr3jf3
	 mR4g5NEGV2i1DsSATyY4tMB75wyww6JC0WSIIBJgE/Za1iJImTPVjSsmwULlPSaB/RSy3
	 y8CjzL+5UPLVW7eko2dOVHBFQR6rtl2MQ0/E1SYQ8dYPV/Nsg4HlQtv9p8U8GoMe+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
	b=CAG+6fyRnsP+wf1RpXAxBIm3dsMbJ/FNL+rWn8/2R1zBhCLmmPLFWn9X78IXzywYfiI7
	 gwjMpqkYVQ/YQN5acKGad2IoFP/za0H88jSj7S3Fbjf6Es2ZwQhLAX1xEZcGIkSWGIc4K
	 dnGoDTF7afHYFfTwi+51UNRI088/81kiLi89PPX/rhx7mqfmic2/P7HgVpqygLPptD0oc
	 aKZdjGCLkGmjNg8oWMPhPCpxi5ExN03MsergYGaR2ynGBlLrCYxwaG2z1ZmnfpNRZmbtx
	 /jXFlsje72hwf6tj/cpiWOvdMAI8Pj1gKQwv6Q2qgpx3GrHgBU5af+M1NA/N9foAh6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obTpj1JV;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80646606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80646606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obTpj1JV
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so11937eec.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526356; x=1798131156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
        b=obTpj1JVsmKLSeOw7XaRXJz/elyYlASFXKjqe7ylQFigM+TSZy3VtAvj6sY04eqg3E
         1Ap0zZtyk1fGTPS/YQ/k1KuAZ3k2gRwpx97/kslcJTqYAerlkSaQCKl2jHEWX8NpFBUE
         e+AsLKpa9ztPGQzBLHBTQJ8ALuNp646tt2q25a0iME4jsrkp87hJGc5WhRdxDFYAEB3Q
         Oy+0BJA3YZZY123iM991rL4ErjLfArUWTIGJuTVtpWaZ0E6bQ5gde8GLKUsUfhkFEgt4
         dERD+mCY0BYC8NYh3Cfy1fkr50GWyOn330wziRViNLVCb07TBWPcg3tDw4y01lP03iIn
         0W4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526356; x=1798131156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEgJlFWyecu6VRgOQXW0AQ+3hubcTKFQXn3JliSRXv8=;
        b=F5Kx6hxUfPAn0ImEI/W1CDcyopgClwpfiK1XwL6mfcOVAN9ODZpNP1qxY3gjokMqZb
         Fk0l6Ur0UMDMzyLBPpyEJmdOHWpRRZ6nRd5pPFYj32D4RW39qAKgnY6gWz8X0nnYOG9f
         lwz1n71e4PGi83qIusCTjZSQVtkhnXrTMqsT8hH7JH0I+bSV/id0mUWnoswX0PunKD96
         LprNWuAYLduNa7hlAYNMLrn6Cgebp8ub4h3FGoama9il3vrHoUKaWeZzUU+fAXRmhum9
         UZZdcHi+PVkRWUiHvJEs76jYyTo1tQP/o0b0SqWSIc8l5xVanCKPZ24XbESuPIDMCKrS
         xTfg==
X-Forwarded-Encrypted: i=1; AL+hErFrULz2mlW9xY4E2QjcESSGgy3FoN2ETZMWO4SGG2hjWOV7f2XdHQ4uFVzKQ3M4Uju2IkJxE1Ajb++F@vger.kernel.org
X-Gm-Message-State: AB4q+uHxejTwMq2ih3bdGirRbRK3Rh91v2Lv44FjK7I5PWrS5fV8m7KD
	xS4phhD4AjSbDNYb79xGp0TVHO+BdAKrr6/adjoLUmWLjIdWj1W8FkRe
X-Gm-Gg: AZFdTZdHaaBmuqANtd9JARM5ABqjYRk9U5RGXcy1g8h8SCRDYthlydqo/Dou1BKQoVP
	XGN/nSaPf8n2I13dMVxdbJ0mCSXFKCam0fph4XELKtJAv/Oa8GbLViTWIbNbOEk/oYZc2cuq+z/
	Iek+BM6+lrPavzJ4zFtW8SGzwCwmeExGSROe4KpOGtU2PCDVk/bfAsOxjeaYssNUdVdVrJjGHth
	QAXMq/EuyLiKs0Jm7pA+7tZzQCXy+qhMcREond2suggBqJi+EJMPJEZyI1UM9IJ51zgAcyQFMtq
	0TyZMaQX15TOaPWn1wGcJP3NQWJwI8kyN8ZP4w8usYa1exUbWxyHuzbitfpmclf0qNdL6LEJkQg
	5bixR9JV+lvP9hZFp9jNzbKC4m7LPSjeGGhjPvKHH7RKdKMQdg+yO9TiAP8HpHCg6MmeKeisgh8
	vHWmt+PHGqXbzmCj/TiKQZCB8iy8jmB4H+NCygfbFDsueOqLXEwt7FQTEF2Qj4Zrgc9VWQfHS/A
	ls6MpVaw0UhLhCw2nwKhsRZG2IAPIr0S+qJAyjxKlkT8Z6PCvOKBxivMLN0uVRqycEigGeofCnc
	cQvzSpYU9o23vU3CXxx70HE6bZciCGD7IOoHBfC18GnYpbBQEaat47aYOOT0WfM5A+esoXY1xuH
	75yM7ePXgiwznA+RNyEux
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr3159413eec.17.1797526356499;
        Thu, 17 Dec 2026 08:52:36 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm22408543eec.10.2026.12.17.08.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:35 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v2] dt-bindings: bluetooth: brcm: Add BCM43752
Date: Thu, 17 Dec 2026 16:51:57 +0000
Message-ID: <20261217165157.2284544-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Document the Bluetooth part of the BCM43752, as found in the AP6275S
module. It needs no driver data of its own, so allow it with
brcm,bcm4329-bt as the fallback, like infineon,cyw43439-bt.

This takes over an earlier posting that added the compatible to the
driver and the binding: the review asked for a binding that permits a
fallback instead, which makes the driver change unnecessary.

Link: https://lore.kernel.org/all/20260628095500.29810-2-hugo@whynothugo.nl/
Link: https://lore.kernel.org/all/20260629-cope-hazing-0523f9387b0b@spud/
Cc: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v2:
- sent on its own, out of the YourLand CodeBook series (Heiko: some
  trees apply a series whole or not at all)
- subject prefix as the file's latest commit; no change to the patch
- Link to v1: https://lore.kernel.org/r/20261216135757.2179563-4-weihong.guan@gmail.com

Sashiko noted on v1 that with brcm,bcm4329-bt as the fallback, the
allOf rule on reset-gpios doesn't reach this compatible; the same holds
for the existing infineon,cyw43439-bt. Tightening that is a separate
change.

The patch was written with the help of an AI coding assistant (Claude);
I reviewed it, ran dt_binding_check on it, and the board runs
Bluetooth with this compatible (on the fallback's driver data).

 .../devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
index 5c44d84591..82890f5fc7 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/brcm,bluetooth.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - brcm,bcm43752-bt
               - infineon,cyw43439-bt
           - const: brcm,bcm4329-bt
       - enum:

base-commit: e3671e6b14eca4a112a8f4ea8bc6e43b31f5131a
-- 
2.47.3

