Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804065;
	b=hF0/Sw8DOIp3BvrY+S3bYss4S33VdJWcPjdK5/fXd5P/wlpKdWXv5t9GVcEUasHaJd8a
	 Y34IlExvSc9T8ZqD2KmwU0+Y+dNtIwg1rqt8InD3y43v7V4lLP/fHUCsaX5ABOrR3Ibni
	 N/TKkAlSA7PWSY5Nw0nDAVaxwd/IxEtRq08Xr8RlbCEdfvtxv7WDTXFw6Y8dr2etj5ZhE
	 Qcee48m6Fkku92RfYlmwWWZN1zPhWf6A8G1wNEOw61oG5N6tZ1DG63KagUeGNqcOPxI2p
	 5ShaeNX09cGKKME6PmJTcNF+3z468aP8JSH3wGf3yCA77QbiYWsp24DaGcN0d4A/efA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3NrbLJ49sYp5bZhVis/oQ0HKqOvd3PyFTFnvAOxCq1c=;
	b=3GUDd66f8ZPILx0pytDaV2h2l2yq9Me4AD+yvWPJNqWRGK1X/mXy7QCf+qf1HOnOm22C
	 VBrH/up7YOfmLtrIDycJur+2RvOguxMcuErAeAPnvE/OSWKjZhCTofU47iOV0W1KL6Po0
	 D6jg693qIYSY7pGxYMf3MXbu69A/wN0f3R0uHidp04/N6b0iLK8NgO1YJJ76vf2+zGvCJ
	 0Wp6z00R2Qp+0Ugq8T/8sLlgrtnfmZZr4M8WVP3BMos09OVe7O7xWe7iuusICiegg9U8W
	 kT96H0jJMtFSTbvLV+NiiZXBCcvVwCzCh13F+KVuGcOSKUAhOVbK1hs2sM85pwj7NAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEfGZv4h;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51C7606A336
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C51C7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEfGZv4h
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55725f83eeso74014866b.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804063; x=1797408863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NrbLJ49sYp5bZhVis/oQ0HKqOvd3PyFTFnvAOxCq1c=;
        b=fEfGZv4hhK+k5wrpWKRqX5qWUk5lC3wkDxDALXQyUmKjimFcSFJwg2RaHnLdvo5SJw
         AAaYXOUJBPSKBv5tigRgHtjCeFXanCV1+Fus2aTH9xpi8qKtltGSXMu1cH/xr8Pa5oSf
         fP9NSbqnxM6bNgjoPjuCbBYG2Wy5pYxkK+/6YD27670aVcV4F+icmwP2zzA+wW3IKQw0
         3ZSSsY6/VpKzvZ683TQv0n9pGqMG7D3mbslViOmOLIeVYs1JbB3yLDSD2/qL+KHBnFxv
         2eUyxE2o4uPHLAyVkDJrHZ/gSuxQRu8hw8c3nEiOKzBJctCXN8+3t3FIz7l/WZztb9PH
         RseA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804063; x=1797408863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3NrbLJ49sYp5bZhVis/oQ0HKqOvd3PyFTFnvAOxCq1c=;
        b=nuHP3p6AOR573e7tRN09HKkBDRHhOU9I0ymszreWx/B+Gv+D2lNNjy7cNZJmH43sg3
         kZVyo5tpVhddZWgJFaIas/bixvrfW0uOwCFHAahkkCg12MjScqDXNGOIbQdVvey49eRi
         SXNal/5/6Ye0O1tnVLsGcQNgyMn39vhjlIiMqjL6zQGTOlW707kYZbzTqlWv0DznlkXB
         gewd+mij9YB+UZw7D5Q8K9Y+pRKxfv++XQ+gpTu7wjcDIbCVjNH8j02Ehb2gtTO1Ghd2
         w+MrK90m3RiLOSyq55wjsrbWZtTVtgzYQprpNjn57dY8eXGVuViXWxUgDGGgICLx/43j
         BGDg==
X-Forwarded-Encrypted: i=1; AL+hErHVyn7SNlpXCWCBqr0BMbYAmB7XYXiTj6qSlynbNvO4iruSbU6eeJ3cQqu4QZEfTNKuDxzoAdkUP119@vger.kernel.org
X-Gm-Message-State: APuU4Z+gqijlUTqtUAIzmAm2sO2Ph+CPJ/Z5yZqbZmPZQBfUIqY3my7Y
	5ANM66I5k5Cc+R2DuT6mvJO5hFsLu7e6WM4mv+kCgBnzfDeSLXv+voUR
X-Gm-Gg: AZFdTZdY+LfiDTRLm6k2PjfiQdLYVvCXXYEmMYyq46EzW35dZzHydbe16E4seyj3hBA
	q3ZinmoMpdpb/ZkiCDeeNGU3lc01bn7IDj/U7axrhO2mg4NE0AdTHg6I7Mo0L1PQY/7trpeiJvF
	0ck/A6J0R/q1NR2VnlBXI6c4TX38rczElkczrmZ1pQSC/dJ0qeeHoqM0lWtU1JaNJ+zUweblTlC
	oO/hGvNqW1VGGSIE4FPaTE0Zqgcf53cZHJS++WiPLijiQZCL2jONQ7eOGlobuEUchHvTxGv8tLw
	gEZDqdQ9VS6LOynYffFZIUVVwasNB43jwjNyXkFWvbl2Jg6nrRiFn3alkTsQCEDmjthuy7HO19v
	yjQ119+bKLPNKbA1bBCkFl0FXiv13aioTGk6NcYZgiJScE/2XJuF/goElTT/ZJ1j1FC2k928XoN
	Mx9ggMS9JkAoAX2rLyQisPQmETaTmOvpn7adberl+G8apUNh6D/J4atH/skM3fBlWdBiSJorpkH
	ZFXlg2e+AWcMJYqUVfaNOB6oK5GEu8O1JNer8txsCq7zzJjgazp0thmPo0npPnuNRzL0rW8vZ26
	7lrMxrWhx+l69eFEVBG6w/+TBQ==
X-Received: by 2002:a17:906:c354:b0:c55:8a17:785 with SMTP id a640c23a62f3a-c55961b1b22mr105986466b.32.1796804063156;
        Wed, 09 Dec 2026 00:14:23 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c1048dsm58099566b.46.2026.12.09.00.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:14:22 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed,  9 Dec 2026 09:14:10 +0100
Message-ID: <20261209081420.26328-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com>
References: <20261207221352.64396-1-wafgo01@gmail.com> <20261207221352.64396-5-wafgo01@gmail.com> <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com>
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

On 12/7/26 14:36, Florian Fainelli wrote:
> I think you can use a few more checks here:
>
> SGMII_STATUS (page 0xe6, offset 0x40) has PLL_LOCK, SPD_2P5G and
> LNK_STAT, but the patch never checks them.

Good idea. In v2 I will poll PLL_LOCK after the PLL sequencer start and
print a warning if it does not lock, or if SPD_2P5G or LNK_STAT is not
set. I don't have the 53134 datasheet, can you tell me the bit positions
of these three bits?

> 0x14 would be port 4's MII registers

Yes. The 53134 has internal PHYs only on ports 0-3, and the vendor driver
(sf2_platform.h, "sequence provided by 53134 AE") programs the IMP
SerDes through this page. The writes do reach the SerDes: without them
there is no traffic after a switch reset. In v2 I will use
B53_PORT_MII_PAGE(4) with a short comment, and the existing defines from
b53_serdes.h (B53_SERDES_BLKADDR, B53_SERDES_MII_REG(),
SERDES_DIGITAL_BLK, FIBER_MODE_1000X ...) instead of magic values, as
Sashiko suggested.

> The datasheet calls this DETECT2P5_CTRL, a 32-bit register, bits 7:0
> DETECT2P5_CTRL_VALUE. There is no "SGMII IMP enable" bit. The patch does
> an 8-bit write of 1, so the macro names are misleading.

OK, I will name it DETECT2P5_CTRL and do a 32-bit read-modify-write of
bits 7:0. The vendor driver writes 1 there without a comment. Do you
know what the value 1 means?

Thanks,
Wadim
