Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911501;
	b=sEZz5k79zVA5d/dZpODS7WKeMdqveiabTZ79RzFydlEgyfGm15vhaGQxO2omVzIXogal
	 gjTpBieoYH88QB/eOJ/H3aTgc9vqw1xVQV1VtkqaZCLhn7pPnOt/Pd40/Vwlj7QZeiiWJ
	 q0E+eIe0XwKWhK8YVvvGU8DTJSCP5mMBZvny7xgZIsBBBaBa1nKv73Od5WNDUhCUz252A
	 I6GZyga73tWTNn/93OBBF8Sg9QLIAG2PwaXIHMpB3UwFeMJeyvWmVZXGgavOYCgADrELk
	 pxv7HGYo4BIQmQLWU/AJafyjF7+vXIBfk0JaDpGSTS7j/JZWjNEXowNCBlzYPKo7CWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
	b=3xxaHQti3gE+qOecB9iPSy2hLlIaa2XmX0t57in6NFJszrRxLvuLWAWY1PeynZBoWhiK
	 I2b+pwCPv7lGDN81k0wSLvUMs6YBtWVbgVhoJLafVJGwEAMSvHUJcmR7wZrTqGHv8mwgP
	 RgeJoXqUsw52UAi8+38Sa33m6nIDJs/7CRfNFHRMaNBT4ZGPPHf8Vpz1OR3RQMK/oa9+5
	 WYNSUAwdk6GkAuDH0PrTSsbcMiZJyVi7y9dypWm5wRnW5u0dLtqdqZ+RND5RP4D+Xja5k
	 r4GF66uiIjMiud+q60rPBRw/O7musNXCaiLyzJB0kSYGaoG3aen6rT3tGliPvHypYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMOBIMhq;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2647D60A6F60
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2647D60A6F60
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMOBIMhq
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so1457786f8f.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911499; x=1797516299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=nMOBIMhqBgYheQnSH5fZP7qsu2A/DdIP71L7oQ8U6q+b3ar9vE4IVZJyjJqvNzwU73
         tYubP1sX+/sFTJ2Z0KK2vQ4RsmYc1Bz4qw2/VO6ZkUgp1WE5tZS7GjlrYAVk1uYiuMli
         eCju9Y7apOLwABi0f6z/ugCe6YMZkCRJezC0vVlqWgSabUO48CENOUsRDTHsIrmKOf75
         Y8peHsIMicGLPXGi5SUSRaaeupErj3JhZgLuJRKO8EH8YjsrIsL8ultdxqCwp7GUvKuL
         FgopctClojXV6WzICKsnNMaACWkLktGtdxSwOFBUn1B9FOa94NcXtH/yNyyNEgzwr2Z/
         9C/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911499; x=1797516299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=evhNzPzP8omLEevojcGQAgvbnweUmSc/lQCrNI21jSIUKSfncHVJ/cgX/uhVLoPR5r
         /KhFj+pqlLC7myXoIgyUsyi7IDnoFzo/uVwxvGfAp/OmPSVQ+WmbTIRsJMbiqKd1fZeI
         gBOIYdP5Pr8kWfKUUmiUggYN5VVDyaSmtAyrZu+p8+5QrpJz7QIKCX1sErS2h8EHlgmC
         SsOnOrCWT54sCQvudNLtb+pz7dVfW2jh9wg6+HA9UvwFC/c4mCO5FEbK9abc3UTt3g5k
         Tv84cUlkkiLZAJYkc0n4X6zfymBYAPvlrCZGJHWobfA2C/7o66S+blufdXbcEPEFbpMr
         i/6g==
X-Forwarded-Encrypted: i=1; AL+hErFPFZMK1RtFpjXOHPQy6Y5yfJeoUrZ7WmA/JAxXuJjMF7k4ytJYqko+T2HrXE6Z1lT3YE5pJ51yygXD@vger.kernel.org
X-Gm-Message-State: APuU4Z99ZXFCO7gVOKH3B6JWysQGlW6+k98r+dCeclys4f47kVEhCbiI
	Hmzq3F4AfbpukIqm/HcgaPV11BjeQGHkL4HplKrHe67GuIpvv9oyX/Hr
X-Gm-Gg: AZFdTZd1xsPMMNxf4FQ42ciCfElOf+eE19FPKsunPcROoPSH7kWPo1qk+X6pOfQsV1l
	5w+HMUfjlTQhTWr8Us5sskw/MRNBP+QD5l3bmTUDwIrANZV91/ZbokhaDvNqARYyRoKHna+UYqv
	UXyX9WlywvmXYdyA/DqYcON0EvjByjuTuAI6Vzi+Rb3FfEC04s7uWS2MgIE7+i0QL1+n9eWaNXf
	RzfEwQBdSep0wxAZ95C48lOuw49+Uxez6mQSSDU0V738A/q7i8RxCl+GoyHXWv2sFPoWbNb04d6
	78HF/mO1Y4Y4ydZ3+eVVazcCrJ1v2mUrazsPk7kTMxvKYPriH5dmsQ4sNwU9zQxROoFORMOq9Vy
	MtBqgnO2+9MW44MfvTDYI0J0xxmszxx+wD0PeQHdpHs8T2SngeuOY0IpyLlx1BS87ULLNlKCQc/
	MuK/hFA8WNHCdz+SmPwstZhvgBzOof74bhiJjxVDQrbKt3XddIek0BrdPNXnYEgmnvEZToSD3Z0
	J9Bm6riC5B06XNP810sEoUyB+sLGMrf4lXXI27JAJZgpmVE/WmTjNHsLOdvAmk0xUmuF7YcTUmi
	xtmiiV7hjGwyCcvNIUmyDA/aFqmvEu3amLmt5otn1DY9WvbZp64nzr8Z2d+NhaY653HJ9E6K6cS
	NCVas54tY5bLB39LmD1V7HmFEiyLyVVyqDQ==
X-Received: by 2002:a05:600c:3484:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bc0ed66388mr105375255e9.34.1796911499525;
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:28 +0100
Subject: [PATCH net-next v26 11/15] MAINTAINERS: add myself as PCS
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
Message-Id: <20261210-phylink-generic-pcs-v26-11-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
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
 h=from:subject:message-id; bh=Lai1Opcjizn0t8tg0I2ZYtSD3gBQdfePE6nt09KJo40=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxI4U1qu2X9TR5zzweDXq8wyovai2AlxIOl
 9vRP0/hXliJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 1+xtB/4/ufnPk0y76D1Pwo4pZMVbwFwbbtm5X6dyriRgRYCknFq+U8hvPKIVt3xg+YdONAuLt22
 KbTQ8baO3ccN1XFccO5zs1dDFE/r8mFTQzgeW6CB2NToZhxTQGYH0iiPuduFEz+ah8Z/9cP64xs
 VPXckqwHIZrFUcQdRP3F7MEI5A2RDIUEjkkSrV+NXYZSE/ED7KHXlHdQey607Jqv7898wGt/xuh
 3hAhwlkErbM62RfUvvW68qKnrsy09GiOrC4ecuGR2G1b7oW3wApqh0ttEpBwNh//3lfANK4XJDZ
 4LaDayKqpDt5XcXbRv0kQzPMpAeJtXIeypfiAwsGSmxzqdh/
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..ee75f6acc2a8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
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

