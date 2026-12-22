Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956349;
	b=mxq2mq0eEms/C4VoIpCUaqnRoh2m+f26AdcUEFjOmnFgWZXMH79v8BkBRMOb4zrrtWG4
	 tHvJAKs9Xs8Tj+ILWEx0LC795lfTiP2p/qlN3TXrVyT+3zi5sr8+s/pN9Yhh+O7DAbhd6
	 5VTKYG9TtpA4x10IkQtP/gLr5o4Ft9gToKZYaVYIKLvvWtpqtl/+NIVZJ9TMNgwyq70bB
	 hed43uvQ3yN6Y2zRcF98oIyTC642wOqEpAYOD1lXwkMwlq2BdRpSmqv0enIH24/nA819M
	 MQF5TRJI2NOIAx8RhqIjx0P1jy91a+T3p+Fhyol9W11jp+g/HnJgy06hF4mAAUXCWoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
	b=QejXFZZltah7RXpzHMsYn4gddXUZAFNS7k4tS8hRWpGMWvYsFvfudjxn7udTJ2PFPlL8
	 HjGLBfX6Z728C6XXS/3oDMkEBtf0pcJivYslbWECn1KH35zX/VyBByxzq0HaaOJQXMCKG
	 fuMglLm/3XPddFohfKhaI+QfXbM2Wk1HlStCvFvjbn+WDkpm/ytysLw5wBExY0eVaJLlz
	 fFCe+VPnpeZfjL8Dk38/UsHGBRuMWeqt6B+HT8vlD1RP92dFnCdBAHeUCj0BNGoP1yJie
	 2FS9WQvVx8xJT+IEFNrwdPQuK2YvGUBV8sdOvuUAosC3RzyQfa7/mm/eQmELyxZiNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVYNqlrd;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE02E606A6A2
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE02E606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVYNqlrd
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso685414f8f.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956347; x=1798561147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=RVYNqlrdwOk4HlUZOgb/CyLPaps9ayATtnkLR12lXNvyz2YlMRkQJ32S9g/vQ2srQX
         tQD1UgjBBvNiY1UhxvF6u81cmyBJOn/TMxgILVSqwVqdQFz9i4QYDHICYe4y/dbNZQj3
         yKGCHIMo4EiV2gYzpZAAfpy9JbGpEs7hc688rKt7ChgqLaHGIYUpKDsb9ZnFpHgH+voT
         +SQbOg7U68cYgHfMRf5o39ZOZckBUui6XQXDcpRHPsOGRrYPV//4B+VPw3/FWbypvueW
         6OmN0Pvc8WuaEOXs0cS1oKnaT2okqr5eJDfm+g00jDtOgaNfHSqCjz4YC5uzL/MngF/J
         8ozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956347; x=1798561147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=fLLgsjb7712+jVCqb1ougXcebDQbLfzBeIFMrzQJhNSofP2XErw3QRu6Hjqfu5BLTt
         WnSbXWtn1tt0QIw35V1f6VDT+PggpzkhRgV13PVTzxtO2egNAstcFioS7e0jHsmmpcOs
         d4F7Mql8k8j1+xuL8IU/L+r0wLO8i5BFpAa9Xdbktuas3U/s8O/N9mmLsh/lfZNpZGFa
         9fY/p/Rsl8hr4B/d8MNu42qDnbfDFah6U06sdQ4pgYgQ5c1Au5AKFbCP60nLrdrFMmfS
         aGh5Mjj96CnY8Gz7BKOvLKKbzw6CwXFMgWw6rnc7tKvp239DvhzpLIy9Alr3odSrlLDH
         AD2A==
X-Forwarded-Encrypted: i=1; AL+hErEhmxUlOaZ1qLAwivb60aoscm6uBmihFYen9VNVT/HsxvvLuPzhGDhpc9uBSJf0KyizjRPwUV+Ey33S@vger.kernel.org
X-Gm-Message-State: AB4q+uHndJdRfrU36MYzkv//UfkCgp4dOyheYR2mOfJDAEs7HWKmq7v+
	L3C2o3t4wr9dwVpPRe5z9jhTzwxcba5qoX8i5Y/3h9K7BDiyF9nUO/eV
X-Gm-Gg: AZFdTZf16lqYf60ncy5g1jPZ6K0mTA1N22+sxIK0HR+gKQ57CX081tCyPkHjqXsmIlI
	TdzPK2r/H1jivQkU7HLTarPxChBKXx9z2FA0vltvfbpprYKud5OxFZcW+vo6iZP7GwCCqL4Xgr1
	oWARIKSUVXCiB469P38KZRiZ0Wn6WeHLAXu2Op+d5A2BvSdpVF3/MTx8226yBaNaR3h5fJ9mX16
	4WdfQO+f2ZKMlMLgfQJUbVOzFn1fUcaYzd8FoQCGxV8Wrg7tTJdab65RLrBUnLzrH6Bd7yUo+rj
	LSAKv/+nQf2uOUsBMCFgKBmc22So7/ctuqz9anWPs/wxp8XW6hEjDc0xZ5MlyH94Cg5m+GwASTs
	ZAvFzv0cwhB01p/+K1GSyUT0LCzcrvqjHSGekOMdDoU0H6iZ5gYqY9+9zRmYoZfQsAChpmS5nVW
	/9PWGc8ss6zWg0oPFt5vxX0TkkCyPHXyjwmV7i/RUnnqDJLUEirDl7M+P7QtRVgOfWC+35oTAl2
	wxwV0CtngZ6ELNdUu5jzM/qduuuE4tP7N3etp4ZvnVNCAgmoE7A/nQmAjGNOhNTVRJaMS5E/4TD
	8G2UI6cVWEzZnnd8pcMdzvs1XGdsaFROWBYSVkBTiy3oUKzIuSWJsDyeqLXhPslUCratbZ2Ozmb
	PPCASsF/MHJhdS5YCI+/XV0toBYt43bwaMUTutSVUYglblg==
X-Received: by 2002:adf:e00e:0:10b0:4ef:959d:e83f with SMTP id ffacd0b85a97d-4f00def1505mr3603482f8f.42.1797956347009;
        Tue, 22 Dec 2026 08:19:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:06 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:07 +0100
Subject: [PATCH net-next v27 11/15] MAINTAINERS: add myself as PCS
 subsystem maintainer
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
Message-Id: <20261222-phylink-generic-pcs-v27-11-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=811; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Gz4VjfubrQj+bDC+uHyu/RU0LJYjTfo704Peg5Cy7Bc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCONKBfgyhYAt5+zut5i7WbU1nHmHOQRUVe
 3iwTe0afhGJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 18SIB/oDlowPdgRxnmEoTnpGaWrBUkhLN/BQVYMzrHEpxmIHBS4UoeQM8XrYfu+g0EcMDUIEish
 nkkZUrurZqdxuGgsUFpQ8oX379riwr1JDaD1bAqO2jAkvgbbquw4sTAg3eF18cXAYZZvC5GI9bO
 BIzYo6FsnBU1QLv2M0Tt8vLeo3LUvUD8+7m3v5R/aUNrCF1EvVobLtLdpoKowbfl3bjPgb8H0Kf
 MwjN+d8PHVVywiSFvE5YXe03X+wZSkXM7ya/MD66FvmeWn0+TNf0nvzmikuef+DgDtcvVHjEFtG
 4PR1nlPwR/lAZw3MCRq/M7M4tLFm/DA80S6cy5yUFgqJq5nw
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aefdb00f6a61..0e0e1dbf5c3a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10038,6 +10038,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>

-- 
2.55.0

