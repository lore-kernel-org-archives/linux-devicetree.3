Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993606;
	b=tNmZVhcUSs6oXNobDfN+z8/FFtwFCIMkaFspDJcLmjn0j8dcK1lE1Qhq7n8N2ngcFpUO
	 96XMRRflqzQFrFECRhcKtcgzaO02v/ICdgt/8nBsPob2xIkcpoGhqb1F3clExo4BTdFJM
	 kFYWAtvGJ9dOb7k/TjBjBnCAFku0c0gVOvLYd9ezamMRy+5TBRj1yQhYQSkRl4zV/tm/w
	 mdJXWG0V2qIWOI3ml+Po21InLz9qo6JIi4doCJnTVaJasRFkE5hiWToixTzzpTto3ySuE
	 5SVjApHMqAGaX+THBLyypThEqxAsOKD/Prlq6xiU2DEaoKdSXtWt0P+EG/bVH5tYaPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
	b=aMU28McXMASkMdrVyyrD9oILQE71lhIEE/UF4DLdMDqKcHPGqpmv9Kz1lxYBlO0RU3iu
	 HafKRs86x3ITvnsxLDRXyqSE5XsX7/x3Da/Gk7jS0ZQTK8Bph7Bd9EOXgoknJWy/lfROu
	 ooH07L6FdBkwzJnY/YkhbqDJif1E61e2TeMJNw0v+MwfJbV9PG6valygV2oUXq25RASin
	 HljNXr/GnPR7VL+ctj4fx1lN+wQkdKf+JWpQxhM8W5CrVfM2Di5PzaJoQGKiwGPqOEyao
	 7ClMabxtD0FduOJIn9RIaYxj04RVy3GQAVVI+WJyAAGc6RA3X10k34QMPUUhTQd1OnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YEwzXi;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6787B60A2611
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 23:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6787B60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1YEwzXi
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5332919f8f.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 15:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993604; x=1796598404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=u1YEwzXiTb9jJenenbpVlw+jlclFYkj/IHTJl47PZdVSr2pM7rzVc/KWAsfOO1aYcE
         55kRcyRXZhXeNyRwH6Fa3iaOumaNnXgsKDQrIx7iKzmKTwwjWW9lnmwJA8s+22p5Blq4
         PKzgl9DY4pynR74OYCHMl2cT0Ddw8C8q8lv4QupMsmEucY92csgZvI/D4Oq8oedlqtap
         j5goS/GpnGg/d/MjqqXeIwcfOVD/hZ4ljqKokRidri4xbT2C9GIP4cXpDogET2wWKXfB
         mXBCmlh6l6NiNJNN/+EtowGEOFbfHaFLzZnPQ81ftXxTuIZjxK/Yeb7WAWrrM1fY2x/z
         rtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993604; x=1796598404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=zyWNoj5OdAXiKY3Z3XSh1rHVCY5PDhidJNKo1MFffpwnAkzL+KtSu94jSaAWYSIFAL
         Um2sQGA+R7xV6ZVEwQO2wvGsD27DY+ZbdlVKN1n5S1UwfvzvMgYY30AqsIl7Pk6OklFX
         6sDc+nX32fVrb97NPqCNZVzQLHi1RW5+zYOri8WtIZ28XPPiNCghvbzz/NG3jjulGrvb
         TBBx4O+L5nhKtPUjKeyXNM9kCdKtv/KXoipa/hanxqdB0Km/tGJNVnG1c1XB++27BdN7
         QRnzE2q/D3c55gJTq/7Rx4mJsCxXPn2nNX3Xe4SDTkida+3Ukn4w/fUr+eSnIWgYSF2q
         MviQ==
X-Forwarded-Encrypted: i=1; AL+hErFZmqKteF4B+8vfGcX44ttDnvCEvcGsU0LfgoWDjzpM6WfLnBi/bT/SS3lAsn9C4+8i7xlZQ/3bXlZ/@vger.kernel.org
X-Gm-Message-State: APuU4Z/QAnaIgIuN55k8DGMMRDcNaN8Gvq75gOeR+NYRakBsn5U9FVVp
	uxrp4b31MbPSn5rTfG2KlAfiFVweGoSsSzMedNMjiN8IEXTKJbSjBZCT
X-Gm-Gg: AZFdTZf9DlHSc7xBmdfWafWJCxKrfCJpECLd1aYvdRQLyiij2icybH9I6H8n9migMoZ
	jgwNB6D4BI3PkjFHRauexTN/w3F/eOkuOzQZnbl3W2iPh9E3K+4ctNTJnOA6ykZPSur5qzeRhMc
	OCTuGBOZekv1Yo151z0q2ErYNvIDxGHVsqZB3+6k8GsecmYSAIxoqVfENfCza02KwfG4nNzFqTz
	j8rnkQikNIKkXxpsLvNVMVCmOSezLTNEUSTXv9p436JsTH3M2pl/SoUF4ZPVNpXxlz5NvnCJZRa
	LmGbxij6Qm63RyPX3VH3CaYF/kzimpNbIyqDKe5eSQRh0LUGhN248GxBkZ7AU+84bxwiIQXJSc2
	CkHTzO4SK/LVqeiHrpWw2LELOPcMf8SGWN+Ed6ED4XFUAa+axuHBL6z6Cndu2MrIGjWm5v0PsxF
	6WzAX3jDKATy8QojWdAzzlNLNQCX/2K2qKxezpXMkV89KDMcyR5KYowv4JGILalMdRkBH7IsGRW
	QFA+Tr/ckHzUA9vFOguZCx+nxLFLTyLArfyYVdb81C8HGs7ezQhjYMaRG6XV0ILsDf+NJY0iRLl
	eo6ANezlxFX6Z1gSawZvMJYOJD48KGQI/MN1ICBDvV0R41yyPLpfquj4hgSMxe7/PqDytURhLGC
	UVU2DOa6qfHZ3ivzO5A==
X-Received: by 2002:a05:6000:4024:b0:491:f150:caa7 with SMTP id ffacd0b85a97d-4abb5eac4fdmr64069584f8f.54.1795993603832;
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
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
Subject: [PATCH net-next v23 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Mon, 30 Nov 2026 00:05:41 +0100
Message-ID: <20261129230558.612526-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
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
index 68d5736ca3cc..835f789b49d8 100644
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

