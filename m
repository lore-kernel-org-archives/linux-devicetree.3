Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576276;
	b=tgO3cChoTkifgjnIXZhhTkwTXu7W0a4mSdaeXJMZEe0yyhRCGC9c8Hmb6zqXd3PVgiiQ
	 nOPMSBp/9u9cIPSEQF8a5aopr916hUCIHcyte82GmsS0BIlOlbNFRxxTchmVz2uCHJSFF
	 OsmyGhUFhw9/iS5DIyWnoHWCXqUCFFhbw/ySS8NNoUyJ+H9ALgTj8oBN9EKxYbnlw+eBq
	 FRC1XbQOaWKR2FuhaF/RpVK8suPLgrzxE5+Dr/0+/NqBkq6rYAt+Fvi10T7rA/UP781/6
	 fkpqlbuxtGi1r966hbgZXPol0Uao9qApLdq1zHGtPdlsOnjTe+wVmZJupOLGc751BVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
	b=0B9iN59bUlGN1ZEtqSnY3Q4alVbLFyxzjpeP1bx/+8qePW6e813vSQkMeamGUBhhVK0Y
	 2O5hss4sC9k9ueiNM3gN1KMH6tKsYc2IZGcoGuYNQJy7rQANp39HO13I1sKt2X33kg+iR
	 dz8nomCfoKavYM6fiuw/dTa2HDfZEvbpAPhYogcQtxpVp0civz2nm/08rZWTHi9BeBLXh
	 PvQ5x31ttHUIDUQMZt6w1crHMk32JL/hIxzVwwGH+zwuhUYwweq5JMa7Nw2I1KTxAO7MZ
	 Ji7Rm0HlP158MThtJgT6lbDVmXBok+8O0nEQyTdi1hcCiKtV1dNiZlM3JvefucJo+NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIYXkD5A;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959D9606A6B3
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959D9606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIYXkD5A
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1510606f8f.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576275; x=1797181075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
        b=GIYXkD5AFN+t4I0k1UFlQJu410GZGMrNNLyvcrEWP4M7XiFwvOWsDrP7rQS6KfXbFN
         iBO+LQdSSj6pe7XZYKJSMalIiF8vCqMXpiOooxRafF7tNWNr/ckG9JAdmRepymK2c9vp
         5StO3N1M+t+cyzxhexbSJYhZjysXpOlOhbm51OojLX7Q4gyJcQhrawN0jSAKBxuW7cLr
         1G1TOERWZ8k3nAplwz7BRKcE2GZrBep+qXLG+jZBdW/vhEcRid1BYVUaGHuv/jYxsB8a
         Jm8sGcgR0+b8qBmFyv7gkCGR9kBVKsoq/DU5TqvKx08mr1ujDB26L0dbqzfidher4aFl
         Gsnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576275; x=1797181075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
        b=iOdFyioGviEwVGRafjqwqe5MpAwqWcAAMspMKtmGfJhD++D7D3IuN99E6D2y5SlMbm
         k1SafOjkN6KyWl1R4YrNvMBmWy+eFQnSnY+tA+XGqV+U9SYkhJVR1iaW9Lme+L50LcYy
         iGx/3CQl/oGg0ZvOi2ID6taqxOeC4lqRqeZ2p+a8yytX/4cbNLTmyVHAs794D4vA/8PR
         CdKNv0JBfMcjfx2kCdbvhQ+w1V0Or+oDskBiP3VZ2L0IFaLCZ+D4gEkesj6t8pkr7I06
         BuluX+oEqhJEfo2hdZxkcpEXoULChxMeRVYwhCzbGguXqjwIFhTIUmUqaNY33DL0qgWi
         oBPg==
X-Forwarded-Encrypted: i=1; AL+hErH1gJI2LFkGToHmQvYxplhB9sE7Vt5IeRfnj0mXb8/ggwCoFFswfKiAoHPJJbnKv9CVKgr50TklkhN+@vger.kernel.org
X-Gm-Message-State: AB4q+uH372/LpKxRJ3YD/EA/Wgh1TnDfglGcxxR21sLxS6ZmOI9EIHBA
	2sMSv4m0fgAPy5NaJNgQeTfnyXWgCOOLPbSVZlRYzyTR3JFqRQGSvftq
X-Gm-Gg: AZFdTZdLzkdXbB7AoJzHXoxc5Q6+gB1Z/nvQB4dL8T+BEQNxd2fD/xxq+Y7jaAssnYY
	nFolF2vxp4OlMlJaT2EOxKddvnzvFGnCwFsp8ukUC5mtlNihRfCV58Jyf0h7j2sCGTtx4BYY0tL
	ZH+cpqXbvxO6mOM49sunRGMiZScTFsc6CxE6mlpMZVC7GLivFuXgGB4iO1x8YrPDip9aSKBle2P
	jV/LqRLAuDTi+AO1HSzakA8FW06QWZR66B0UQGvISTbpPX8HPyMbdb6+DYGbE2janr9GMGyG9nV
	W9tOn/ia1nuI7E1uEZW8mRugoiG+9PB/qzY4C9jKCSJDEF2+gpzCS34cEQj4DHUPsBQ+7CPCXbj
	RXoX7C1O9dngRixIDGdEemu+TA+yrc7n91wUOL7FczPBqyZ47To6wtbS0wm4QMj8IMWKB05qj2V
	NF4aNh9sqZPAO60VbjkKFdjyNhJfG0HxTMqlDRGeTQgzgy6+XACsYYUkY4W9gVQ+7iNEhRGzgas
	rIl1BR/bbWC2OBGhepfdaTpQTz/bzLrDZ+UP8ImghyzdyEDQid/eRRyeqmAtotHSaNNCby0GDUJ
	2GorIC9UoAX5v+vXe73IU6TthA==
X-Received: by 2002:a05:6000:45c1:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4d1e909aff5mr9039529f8f.28.1796576275054;
        Sun, 06 Dec 2026 08:57:55 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm12053226f8f.6.2026.12.06.08.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:54 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:50 +0100
Message-ID: <20261206165752.71177-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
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

Hi Jie,

On Sun, 6 Dec 2026 at 15:26, Jie Feng <hjf3108@gmail.com> wrote:
> Vendor sources note this as systemport v2, but since there is no name
> collision with bcmsysport, I guess it can drop the v2 part and just
> use bcmbca_sysport.

Yes, I keep bcmbca_sysport.

> >   TOPCTRL flush instead. Is that acceptable for now?
> It might not be not fine with TX frames still in flight.

Right. In v2 the stop path first disables TX/RX in the UniMAC and pulses
the UniMAC reset, then waits until the TDMA is disabled and only after
this does the TOPCTRL flush. So there should be no frames in flight
anymore when we flush.

Thanks for the review,
Wadim
