Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204052;
	b=hVtUaNJKyp0E7vHiKRZekNWVQFznPC+J+38MaTv1bS6cdBf9rYJ8eB6bzDoKuWbAO7+w
	 G9uuDFdXxrgc1xxdjEY21wjnzrbC4R+RJDciem3Mw3Xtocu633TCcNZgAiEemwDlxh7ZN
	 VyHA/SbDjPgmgH1BDz9tn2V2lHDWZdx2UlMrWNZmEarBhjSrHUV5BhZgk9B/6cwSPrhBC
	 txnDHNKjQpho9ehURDFoHuKOM2k7pn+wR1Em0A3ZyOo2Cz0xNPnANHr5VWrDUbRQnrkJn
	 ae2OIHcY2AfkrrziTeNGcwiQ5e3awCphg9i0ycswtyogb13Aq9N5o0/BkefigNMwDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=StDRLk6yZoOaSdGBYLq3HEjwI0p5Rz1axHM1SbowfVw=;
	b=5Awxcxa5fimpDyAv2tmpF1lGNH4AgrQe7psT60BKxpcjBE2lQh4VuldPFFH7mqpymVxN
	 puLyJjaz8teHHyk+pae9h4e/oDjpobdF1BvKXFxgHd5L6e+fKdkCUNRQNUyw2XkU15TPZ
	 nlaRwws676fBgFW8T8cWcX2AM0TlTQzTXhqYz2nnwQ1Z9rTBS0Xy87FlXpF/g9CWAf8Uj
	 XzufQDfJYcxX/AsRPm/EulAahFXbB5X2/m2SGjgs8PmjF+8iurT/rNjyCeC0tNjCJgkMO
	 nKEaCqYEQ6negKBrsnacM9Naw56FDLz59R7J+ECihBI4VoMfaGUCdIhnqgoF7XK3skQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfGQS6d;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B52606A33C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B52606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfGQS6d
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10662038f8f.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204050; x=1796808850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StDRLk6yZoOaSdGBYLq3HEjwI0p5Rz1axHM1SbowfVw=;
        b=UGfGQS6dXqa/kTrHBuwMGTaENGImfnxx8HA/T/xJfF7aG6fTTKBJWNms8zmdAI7MHh
         33uxvC6FU3jAqYfwlNJ0VWWfcsFanKcHlTqeM93in0J9kCtXzg5fpOZJk1HChlgPONtt
         B8Kq3aB+9BRF8iUuddHM3HTQ7kXbQa9Hf54Zi/ZH9By9YhVRpB5Bt7m9S9HujsvGso+3
         h52nJjyAynoXHAcy8OAkiJ5MmYcL6bckWpVARf9Pfft1K014R+I+j2PROjD7+b7LUI64
         7OMEEjCD9MfGpF40WIlp7ArkMAC+0f5iaJcj3FDkf3h4Izb46cTWnDs53nl9rEH+/MqF
         9zYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204050; x=1796808850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=StDRLk6yZoOaSdGBYLq3HEjwI0p5Rz1axHM1SbowfVw=;
        b=YvZs8oqdZv2/sK34433IxwQUjCGzFcJq1zwKMzco/lOaxieZ6jwccRx9ynuoUP/32k
         4QR9Q4ZA2q0qY5S4eVB5HrS95Ns4F64i0hd3k7sV4nQaFoac+KFWpfNc123rlOzi3ePI
         fEsiluc+HI/9VNsyUMjr1Lcv4r7b+3odXzIEF9iZW0WZoB0sH9OQoEBBEjqZfKlM+KJL
         VlCxQiY4Z9XOeyW1K81H+WmOrV8ugT3ceZxklTvtOrLiWwaHXwcAaKC9t0MlKs0LKMpm
         EBPyqx7oOXedfLmQHXL2SL7Q5bq76p9ic/fTy9PhCkhrcewxE4ofQAf110HAKZPc+Qa0
         CZyA==
X-Forwarded-Encrypted: i=1; AL+hErFVNijTmG+I+C3tgdKcSmTHSfs3w/mM0IPKGVFfZbEb/TyjkmGiA75TBvv30HJH4T4U/f2xqBPW4HVw@vger.kernel.org
X-Gm-Message-State: APuU4Z/gWUG1c55oSzQVwwwNl02mvxMDW780XRtotFXS5CLw+0xNSXqo
	b78VG2G0BiM1xuVWnJsYH5cejYupoOrV41XmVuAZS0/MueXyXefREBRt
X-Gm-Gg: AZFdTZf6Do1e9bHtu3UiR/Vxdr/SEWDMMos5n0QhXnZuoqYnfx0J2JU+Pg/LmHwBHAt
	BGOC2rJNl700kOXnoChyXvEm5ZKkjctM8/uHQQ5VNk7gGwUe7e+KwZ3Z8QTDV3kkTxwQCMTUahw
	uOTVqgYb3pOCe1gD6oFm2W/ESCxjTZMP7yx79v8Iv96bSMOxEHRK9zBrQdlb+o91nr15aWWUFD6
	p72cXxrthDB7qr1SK6r87UngFxp+m7HsKoA63sBYRjRpeYhHGGY9dfBQlm90MqQCEXf7OCcOU8E
	J7Uae7v8JPJ59ZJjnYON0jFQNsxzZryb9YM+UyVYqV/6c3Ta0ruJxkhgg+NY6aB6HKv2WRcsmim
	Uqq6JskGilO51Ws6SghJwJniGwRjrTQ5NEhAchTw1HCMRkvvhbBjGa9d1D4iLwLPHodsxt7NDeO
	PqqyjugsMRopJyJba2zJl45HbgjScIClV/+NI1/yMybmJAOpJeTJwbTHUKzQZK17mRosv6RqH/h
	evA9pEwmQWq22CD8mLCNAqOju5IrgTG3gQivMZjCpiuJQ3b2PPr4Xx9Qg52UZMVYTWzyht9VuON
	+b7OQ6aYQYOJ7XGDLfMuzso+qzIJ3OfWN3bK+BLybk1ePTx2e211p56V7dwsaW9d2pLJ62M7l8Z
	UuEGwtJHDEZXMh3BOT5fqrETpIofZLVDxmhaCO96HyqOHm38wJEil2XhRDx/AZ/31fmzTR4IzSE
	4=
X-Received: by 2002:a5d:64c8:0:b0:4a6:c5f4:cdf7 with SMTP id ffacd0b85a97d-4abaa976b7fmr71744853f8f.5.1796204050235;
        Wed, 02 Dec 2026 01:34:10 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:09 -0800 (PST)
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
Subject: [PATCH net-next v6 02/15] net: dsa: tag_rzn1_a5psw: Fix RZ/N1 tagger module alias
Date: Wed,  2 Dec 2026 09:33:43 +0000
Message-ID: <20261202093357.15693-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The tagger uses DSA_TAG_PROTO_RZN1_A5PSW, but its module alias
references DSA_TAG_PROTO_A5PSW, which is not the correct protocol
identifier. Consequently, the generated alias does not match the
RZ/N1 tag protocol, preventing automatic module loading.

Use DSA_TAG_PROTO_RZN1_A5PSW when generating the module alias.

Fixes: a08d6a6dc820 ("net: dsa: add Renesas RZ/N1 switch tag driver")
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
Note, Ive not considered this as a fix to net and instead posting it to
net-next as this issue has been since day one. Other fixes which have
been lingering from the first revision were also applied to net-next
see [0].
[0] https://lore.kernel.org/all/20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

v6:
  - New patch
---
 net/dsa/tag_rzn1_a5psw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/dsa/tag_rzn1_a5psw.c b/net/dsa/tag_rzn1_a5psw.c
index aab0ec143c77..957663c7c101 100644
--- a/net/dsa/tag_rzn1_a5psw.c
+++ b/net/dsa/tag_rzn1_a5psw.c
@@ -114,5 +114,5 @@ static const struct dsa_device_ops a5psw_netdev_ops = {
 
 MODULE_DESCRIPTION("DSA tag driver for Renesas RZ/N1 A5PSW switch");
 MODULE_LICENSE("GPL v2");
-MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_A5PSW, A5PSW_NAME);
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_RZN1_A5PSW, A5PSW_NAME);
 module_dsa_tag_driver(a5psw_netdev_ops);
-- 
2.56.1

