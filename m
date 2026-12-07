Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680710;
	b=odHHkAeR8/FYusDpGu/WX/XbRpyVspZvkYySL213pr1HKcW/07CnpBg5tmji3YfqVkmB
	 vWrGsY4tB7JawDB3Edtmuy/kUX8R2g8kzwO1hyJoidI0KY9nql/PPUyO72qX0vTv2JEeL
	 Gc8eMwSLiUpxIt44sT3mkwTa24RtbM9Jq/bH4fJN6+zff+GmhAQ1yFSt8/9VGAEzOi8Db
	 Bhr6VtTpFchD2ZeUUZF45b5Z1pEH9pIZL0KZ9wvQFLnTbjALsxrUXOK/V3LZpa5HbaAX0
	 r2UH3v3vQSijjzXrtam1HV524RbUEA22v15jzR+vay49iE1hL3/iZJyYL8hCG6ps0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
	b=DpaPkuL45V+z0OaSgWmPWHFE+dyFp8UMzuYRZvbCTG/qCQtGvCX3y1pYC/voV85i2f2x
	 fQjapjDqt1xIyv2ZNdz9mY04Sv6laXSjC251gH5uokm8LtdEAbDldZSR9KFTU96bMX2bu
	 NzXPpmlb3hF1JenN9RYSo3N+GbHGpxKB20LoHuywvVBlmnBLyfYFdJqOp1x4WQygqOzu+
	 fQzI9/GKRW4VLgBWklZvlLrZi1SMMAHe95YiZwWJixV3nZeHqX671C++sC4eE1kn3EgHO
	 lrT2RcjJtpO93oNd9VulQA4v6ilq2+rYFG4Ek9Tcf37KEiv45U7W1lHsRBqqKM/uQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiGg57lY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C30606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C30606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiGg57lY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a358881793so2251682f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680708; x=1797285508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
        b=hiGg57lYi3cTuQUKzYiGFxq1sbVqSL3b8LU+jiGBCv60KPyNcbtS2DOMfplTApDuOm
         slLN0NsfYI5MJ+AnDqSXgw27AkXut5El1uwvZsYZ0Oh+9cOQMOPOc5OD3oAM910X7pcT
         348mhKvaF9XBHQkb2P57xJ+xTeOzvAs5X8PI3qBk17qdBa5QjYjjibfirHiYrTx3VHiJ
         qxM4J57fEbHIEjNuak699b4ne2tPRmNbBBdNlX32lmx9xjmsMWWqaERjIXXWQ0vYTfw9
         x1VXFKeg9CqfYcWZpq0nfBRXvnA4a7SfvP0f5C920AnVDUhlDGoR80/qpfrSSKf3Bw/j
         egdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680708; x=1797285508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
        b=d4+4NFBV9lajTRkjJqLfcOpLSEXpNNVOpA3LPyf4jDwkXypJpPTMbcf1WMTxQFJcx0
         KCVYKxnAsOdWp7F+2X0fbaJBWXg9/D+dgTuby8xWMV+JdfnkF9bKypR4n+NA63PqOZvi
         dmX733cGGgxFgdJ5A2W9kV+Zv3vI0gj76pQjjnT7srJeN24loRZhsat27YDhVeXfjn2U
         ywWS/7rYjnr5Ean4IfkfB6qXJw5h8c87dPBwUV0lk4Rp3ksH36QBx9ix2wZz8WoAM5L0
         uLA/RQ032SBgO0FkVzkRXPjc4sWUJiY+mvXRTwMIgpKGkd41VMfJB4ZrbngWRaCozC/1
         tPMw==
X-Forwarded-Encrypted: i=1; AL+hErF9pcgsdgVn03gyFUW4prl3WCbOSHmP/X1ISb3DZWZOipMQwPrTtrYAdZgewVpGXbmMcya9UhHDJ3z4@vger.kernel.org
X-Gm-Message-State: AB4q+uE3QDvBIhn88aLu0qzJI0n7M7S8klQ+AEcmRv5P134h/Adv/cV8
	oajiwRfW0PHizDZkVgKhcLpOdJMpKF22xG0Wule3PFf6zK4ZXWqu6/5X
X-Gm-Gg: AZFdTZfnO0NUUj5BTfp5QTYeeForgzdzoxQRGBLCGL4dono5/A5gJMVEaL0hE/M2vme
	fYbWyW4tRarGX3UMYxUiZk/3bsSs9FiXJd7soQy7RRR2dG32HW2tMREOMIveV+hzyRniWhY+5uX
	AFsufC10ThqVZeVI+zFZ0h9+mJwugRppKHzKqdb0/JQzXpSem7jfIE+r6JN7T7CH/PPNQyd5pYr
	E6r8vTekTh45+ZhXuoaJzCn6y58wrf7WBU+DsisJNhabGvqh/VSajq46ibFVmEdy5CgrnJAh3UY
	i2FSnBW18cPNiHEkI2XX2spn9o8lW/gJQ20R1jyL+Ub47jIo58v9iimdJE7G7tATUs5c7XTHau4
	JazcW7JnmL/12kT70JT+SwEReCh01dS5I+wNWEnAfw8ofQSEy1VSsfAJq8pyVtA07Bf3od8nRBM
	WvnBdjaNkO9YYGIfLL3Aal5b5YaTe/eHmm8kSNTz8K4osFZeXyRsLsHtNVsr7LaRreM5JhJVpH5
	u/UoKkGDWPWd4HssvDGUoowC0AV177ZMEIKQseib7ahWzZIvJ7JC5aJIqBQurBdm5eynAy+7R/i
	JhVBrvxm2eA0UbNy/9P4sMBikQ==
X-Received: by 2002:a05:6000:4541:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4d1ec44a416mr16953848f8f.48.1796680707804;
        Mon, 07 Dec 2026 13:58:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm25803014f8f.55.2026.12.07.13.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:58:27 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Conor Dooley <conor@kernel.org>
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
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Mon,  7 Dec 2026 22:58:22 +0100
Message-ID: <20261207215823.61045-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-sagging-clarify-6be52e1684f7@spud>
References: <20261206193516.136771-1-wafgo01@gmail.com> <20261206193516.136771-2-wafgo01@gmail.com> <20261207-sagging-clarify-6be52e1684f7@spud>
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

Hi Conor,

On Mon, Dec 07, 2026 at 08:20:25PM +0000, Conor Dooley wrote:
> Not too keen on the familial compatible here, without any soc-specific
> ones because it seems like they have different features depending on
> device? At least, that's the only logic explanation I can come up with
> for why the number of interrupts varies.

My wording was bad. BCM47622 is a real SoC, and BCM6755 is a variant of
it with the same block (the Broadcom SDK builds the RT-AX56U as a 947622
board). The number of interrupts does not vary, minItems: 2 was only
because the driver uses two. v3 makes all 6 required.

> These descriptions are odd. Why are the inputs to this device named
> after the output port for the controller? Why are they not named after
> their functions, like I assume WoL is?

They have no fixed function. SYSTEMPORT has an internal interrupt router
and software selects which DMA events go to which INTRL2 output. Only
WoL is fixed. In v3 I describe them as "interrupt router output N" and
keep the intrl2-N names. Is this OK for you?

Thanks,
Wadim
