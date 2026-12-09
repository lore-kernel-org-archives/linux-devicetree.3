Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851680;
	b=E7bWa6b8c/R0D5zMHfzE6Y2EOMwXY39lCU4Cbx8pRDRxgsyeQGdb8Taa9QrZy/9RiIwi
	 t+LJWx416nANTRxRIrGoPqrd4VXlFoejroth3vliH4Mtbm0dUSMep7xaRoEzRoERNF8CS
	 pJi9Ku0B/Kd5pogT84GNnuK6uLDVc9WNsRTVxr9OEuq5OxKnYX7DkykXhFceioxh6ziya
	 LmJTBkDALUAr7MIWCUm1UIrUJB1UKBgRqis3xroVN4pVo/7gEHIu3mK95JUT5F1IgvhAk
	 WJUICGRriDH0hnUUCiQdydCzVAVjovYXxnY0ARAd5Ae8Wn6EmqMn0xScA+7vUene26g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=We6tiE3MdU3v46TTKlIyRLOmBqNHeL3+u8uy+QaUp34=;
	b=2VtXHSalShJX9b8+YaFy9dP2553EdhYwohB6KASlsnDm5bwCspUzXQia7kEKWbabkwAT
	 VtMMD181mW4pmJUZLajZkIwjymQ6s4VI/DMRl29RcD5CDRh00tB3mPKGiEqeZB7DZ6DBC
	 fUXiVGdw86ke5waQgM988fd+WIdsC9l8iwQ2UhMq3zmGXaGZnwXvMsbS5SWasWZbSvEYF
	 XoyOQg8qqPwi4D8auYs3nWiKPdY1X5VvE9t6UcyAkQuw18ttJjU/9u/6SVDyh4GlJzH+Z
	 Dn8XDtlKnZMLKN5MmpcVT/OSq0uTcp3hfG4xkI23MP7wcAlx/IXyIGB2mpU+GcKdv2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wz/zij6p";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C36606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wz/zij6p
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so1972731a12.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851678; x=1797456478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=We6tiE3MdU3v46TTKlIyRLOmBqNHeL3+u8uy+QaUp34=;
        b=wz/zij6pDgmlIyuqobL+6hkTj3qJGnT6ionWFHvXM+ISGuOI4le7chs1nHl1Lvgn8G
         PbA6UC+qsI1oTzD4gtfYQzEbmvd24w7mMJcn/flKRcXnn+31TSxwaWZYDWwnqgzxNacl
         2Xk+sanvSI/PJzTBL3BBILnc09P6tkEiBR2IG3fWr6XpxaQ+jJN3NQ6vsRXgYX3Ep+v1
         /9Y0zBXOIgqVFUjEH8OBnWQknojK0urxQajdK9Jd9C7NmJ8fI6L9q9y+4//kAjL9smqV
         LHA8qEenEdikZ0PP6qRIe+3TXJCSoU8oJTYbxGV37Zq5ymNSbIPeKNXlSTbNhJrero95
         pwlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851678; x=1797456478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=We6tiE3MdU3v46TTKlIyRLOmBqNHeL3+u8uy+QaUp34=;
        b=OYmTTw4lKHK3EOtgXcKaXNFXcKPhI2inmSOWMFZpsxNHXWyBbGQdgene+zWv3uC5Wi
         kc4I0lH3XdOKtsWu+n2FRoyMnVYS3NFMb+zoy1Q71EjAhNM0ILEIqVEL6T6VcTOhwuJd
         waF74JVmlNGrT0j6EckAj0nuuqyAmOxF7CfBL8Dwcxp+vZnqmHd1W8nRuK6bhYc4Logx
         VuKWu9+V0F/NVPtu8bX5On2ItkkWBnj2XMNJRBU3J5cLF7+IYSdG+IsNaYvjZtDo94+X
         gWMBUiK3i7ceTuA7h6mLzQnHEgowU8o6yRKOyElmuOlBFIf4hWguro1GRbfaPr7SlXOT
         KgSw==
X-Forwarded-Encrypted: i=1; AL+hErHXq+HB47zI+eBeE0Am5yBrX/PGA9S79tDg8Rn3JYFpqAv3OJE30DVrnN6QBS/VMLutHA9Q9YdAOXuv@vger.kernel.org
X-Gm-Message-State: AB4q+uGI/UPltilhE+/1/7VY7QgZg3ciNXZAshl4g73/QcuoPN7wV31C
	3aAK+RClq373XG2liPsYpiJzOKl1DUb9XwVjYHLkx7ZL2JqbzYQUyIZQ
X-Gm-Gg: AZFdTZd940DV8zjeIBA0H+XIHTqEZFu832wi0tGLMi5YIg92IHEcCy7x2oLJrQHk6BY
	HKe6jOBIAIYa5A3aSVdGn42bvRBknupoyaDdwFT1h+L+JbJrNITzATnG8zhMamgCgkInrjBgAiS
	L+WzkcmRkJS1Y8gO6N/6Rq7DlIK35GttmWSvVY67CVk6N93aRNqelhYifsB2Z/w/GdcrvM0T5g6
	juB+UyT9iNnQJ0NjGUkzGGDQ/oN+ZJv/JIAo/OtPw3IGDdatqvkRbDiShzRZmY0IidtGIzNbDgV
	hBJCluYywKgTFWsE0p25yT8LEUOl6SJkMR4GAbwseMhi5sbgbEfYJ10e0+7O3/FfxthUbKlsu7i
	zWbA//NlPt1IgZAngy2a4CgK6sjxqLgdJyyn+A9yuMEQMjd6PUTOHCsPevSICwPAfru6jQ0bV14
	6V2Kt/qK2RZL0SxSPRWkVfYA/AZBPkZbvilUwey7w9V2nXdTLaKsyY4YWBcHa81HFpMvuJs2T50
	eiMlrwsHzcLq6oycrVEMe3fQYIjtzDM6vlUj7TE0MPocYa633xVy9RSAfyj9/N9zhl9A+r9HarU
	NjGxe3R7hpDI/jAU6zQNEuBb4Q==
X-Received: by 2002:a05:6402:c751:b0:6bc:786e:7cfb with SMTP id 4fb4d7f45d1cf-6be65f9e838mr2633569a12.33.1796851677203;
        Wed, 09 Dec 2026 13:27:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm1019986a12.16.2026.12.09.13.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:27:56 -0800 (PST)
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
Date: Wed,  9 Dec 2026 22:27:48 +0100
Message-ID: <20261209212749.407130-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <816aa34c-68f3-4263-89f6-abc97cdef6cf@broadcom.com>
References: <20261207221352.64396-1-wafgo01@gmail.com> <20261207221352.64396-5-wafgo01@gmail.com> <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com> <20261209081420.26328-1-wafgo01@gmail.com> <816aa34c-68f3-4263-89f6-abc97cdef6cf@broadcom.com>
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

On 12/9/26 10:46, Florian Fainelli wrote:
> Yes certainly:
>
> PLL_LOCK is bit 11
[...]
> LNK_STAT is bit 0

Thanks a lot.

> Do you think you could do something like this:
>
> 1. Add a serdes_map_lane for BCM53134, mapping to port 4
> 2. Reuse b53_serdes_init(), the PCS ops and link_set.
> 3. Add only the chip-specific PLL and 2.5G init as a helper in
> b53_serdes.c, with a PLL_LOCK check.

Yes, I did it like this for v2:

- b53_mdio gets serdes_map_lane: the IMP port (port 8) maps to lane 0.
  The b53_serdes read/write helpers use B53_PORT_MII_PAGE(4) instead of
  B53_SERDES_PAGE on BCM53134, and skip the lane select because there
  is only one lane.
- b53_mdio_probe() calls b53_serdes_init() for BCM53134, and the ops
  get phylink_mac_select_pcs and serdes_link_set from b53_serdes.
- b53_serdes_config() calls a small BCM53134 helper. It writes
  DETECT2P5_CTRL, stops the PLL sequencer, sets fiber mode, forces
  2.5G, starts the sequencer and polls PLL_LOCK. On timeout it returns
  -ETIMEDOUT.

Two notes:

- With fixed-link, b53_phylink_mac_link_up/down() return early, so
  serdes_link_set is not used on my board. It is still wired for
  in-band modes.
- I only fail on PLL_LOCK. LNK_STAT and SPD_2P5G also depend on the SoC
  side of the link, which can come up later than the switch, so I only
  print the status with dev_dbg().

> DETECT2P5_CTRL_VALUE are bits 0:7
> DETECT2P5_PD (power down) is bit 8

OK. v2 does a 32-bit read-modify-write of bits 7:0 and does not touch
DETECT2P5_PD.

I tested it on RT-AX56U: after the switch reset SGMII_STATUS reads
0x0e18 (PLL_LOCK, SYM_ALGN, SPD_2P5G, RX_ALGN, RX_SIG_DET), and the
IMP link runs at 2.5G with iperf3 ~930 Mbit/s on lan1. I will send v2
soon.

Thanks,
Wadim
