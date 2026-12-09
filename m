Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844437;
	b=CW3Xzi1lxXcy5/1LJ6jofnMeVZQU6A7m/bzxRvuoP+oLK+pwXidghpwgw88HpdULlRrv
	 TUvV1Aa5pL6689ZJssUtSR98oBS5q2o1YR/OM3GA2xM3egtVC+TU10tnBPTZm2r84/VSr
	 Bkyg80Jan1gbTIlOpGFspKmPfW7e+ON8qNm/ctILJzAmZYsuVWKI+3fEHvWZQAwAdIMeb
	 JXCxJHsm0nXb8DH0FTQCMAx25/pnL2aKet3EVKBMtKut6ddOD7jS4EWCNNsrEL/Hddx+K
	 HP6/3eBRzl0u/alAy/dH4uj+DHBR+tlOZJ5Q1Ee8wc9OT6aw6ki7bKWM5IdjNncCvPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
	b=KqKZ+wWC4WrtHvZuilfHK5N4U1nanbI7bSdwBm98YVOL0sS+PP1iaDRtoV2seLGiiWqZ
	 HKt2mFxkxvBSzCDerTSdpIsuFv/dFErsfbQiXvhaZ1llMGioT7pNhFyHTylznnxfqanot
	 y3sPbYXcLbnRCO5tZyX1ov0GbUxTg5+4F9GFX/BYWhX3WcF7vIb/sF8ykvAmQga4lsnAh
	 udoIvKXjbJblH9Im7rnN1F/8MkRfLMlFpZKtDwC5fo5FxMemq0Ob/Lr7R1azlboZfy3Wa
	 0STk0oVApXEiLVHmGkoGQlwTJZwFp3EU3yFASTxzYuDacnDGSKzsBeLMJS+aeYt6CCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBREDLlF;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A1C60A2628
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A1C60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IBREDLlF
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso897283f8f.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844435; x=1797449235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=IBREDLlFwbZn/smaTneNRBgw2fFVaDDZgili6rvybTkRLKlJOPSgIjEfGc275Ispk9
         SEzf1H6+g7wdN1AfoG8Y1tVhjef120Zf8iFV7UWxqBa7uRPvr0ehaDwyrRiLCt/BtU5Z
         Dgq5wsMITuOkfRwclW36N1y/WfMdYa1YQD77uHzIjTXuW4U1g7P4qXRxxVEfZPMb3fjq
         ZdM4F1t1nH8iqUfG8KRY8CT0mKDkjs6ACGrv5dG/34Qlq+7pYUVVffT1ZvpfRmXE+aey
         DV9IVO3YWvmuTswWYmNNKAVZjA8I/c6ZGwO/lt9/5+8lzfVI64lPqJQNQ4Hi8OdhffYo
         /VIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844435; x=1797449235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=DXvegul0rUJP1IZKw8gsQ3thiNlEcCek8CCQ9Tx7nzGXKuFcVQhEnD4gaTCNxyrdPu
         0qkkGcaR6+wQMRPpUy2gms53qpr+7bMaQyCLRJ1DjaHrMjjy+R8temlcf3KalEO0cip1
         /lOwZj2GgI6b39DToDuHc+VwHOCzA7UpSjCu5B+dS+ZlKGXmlZ42EkB7TqyA/MeBt+fR
         uIaK+Tu5zNtNdCxsSqneAKa7ibz9wr1qC1aQW+fO7AG0R0b0wkZAxSQhIaCf/zK5zFtV
         No1DUXlRLjWl4cCWROxIwQowgn0jXJmb5QTQdDjH9f0xfk7aP2tKcxy4x+s1vabpuOuR
         /0og==
X-Forwarded-Encrypted: i=1; AL+hErEMd3fZ0SYHlmqTPAHNrnpKBr2zS74MqrVEnZSWihMHtS6yvNDwaIY0jpiqD3SaU7HHAfLoGXmiLRF7@vger.kernel.org
X-Gm-Message-State: AB4q+uETxhHZNEaeER4+XWDkGq6RIRRkKGClV1zVKj5CH+5+SnDOtbQz
	YhZ4u3TJDExY/QsyhDjMSn5SHtu4IJXFvHZCx+Uj2gOO7eNtNCtzgdN8
X-Gm-Gg: AZFdTZeovhCSqh5Sw8c8mJZne27r1gLZBtL5Dl6X+aLrfKBH2pPEgvQvt3QvxzWK/Kc
	03k3pziLiE8WztwxnaX9DwA7rSTmF9AmnAKr7sFaASXcO9XKC3fizUm9QTzJHpr//ARVeLzfJWd
	w8ozx3R5OM6+0Mh9wMJYXYIW57ttKPwpgzAGtTRlLZyiHv332LZc/7r9a/O5cdjFxr0rZ/aDtwy
	RhR3Gk+8jIf/zIQAZFwMqdgKx7h4YS/UZtPqrCJXVmXOMnZn7xWUrE6/sp9Ue3VAUTQ+IuApDyk
	llb6MnJtYkVyFCtCKVp6HZdk9Qg1jaYcjOdLvoleJDbHydrQLA8vgfRWbsMoJzwbBw90ZkZGig7
	x0NOTiLEbe8xYt30ggXuiPQTl0UtW4vM3v069iTII5z5tt14hG5mzWXT7oKKJU3KfApBgEkL88T
	lSSSPG9VPMjn6o5iWrC+Jz7X4ICQRatxHrO/B+1TsrOEaABiGDprUf2PCHtPa9I1pEsfaAQH8Zn
	1w6SbEsTvPi62slDeT4sT/uoPKkzDUf+tEsu/c92tbjDC7sqej6ZasU6Ecad115PG3sGySPEoXK
	ydHZwnbSZSgVvWTR3Tmbf4vDLvc1cDraCD9wypB/VQbkKrbwuIQyuXifEv2ZAs/OUm1AT40pgUi
	qDnCskj0zva7tr1gp6XfwBUO1/Ll0/vfaaQ==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e04daef9fbmr6651195f8f.56.1796844434990;
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Wed,  9 Dec 2026 20:26:35 +0100
Message-ID: <20261209192644.816952-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index bfa5a7248973..a642823993c3 100644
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

