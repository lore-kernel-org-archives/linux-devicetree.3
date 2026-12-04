Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395024;
	b=2TJINdheh1mj7n1vuQePbH/tY07NUgRjkugEpuRcfWVCFyXG3EGm1+yOfonwo0JssMF7
	 kBAe8I4+dnK2CXwLMHUubJdhzaxfKoiuo4awGyxHoMQfGSxGr9FavYMIU/UwBLqzQtvtn
	 Zygton+lW2zQZarsDzp5UQJZ02RAPGtNri0fq5KURKJ1j/SRgSqKhGI++GGat26DTGwFN
	 pF6IeKWwPoi9s5ayP/R3hf4h8FBu5HgpOOIAMaYuHYchAa3ENrxW2tkUI1an7uw7ewGmp
	 MNBQEcZm1AsQZQtGl/ndJkR420gSXroFdHtJ2zpvPgAxAVz3l0PG9jjyfjGmzX8jLFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
	b=QabZEj1tkPrtxKJVYmjr+KtcXCS67fNbEnQAP6ulPL91lCuBLPs9EBeYBx9HtnVXNHAT
	 1+g53n/GAwkAfT+CYVKIiZ4wjhSb5vfL+yeypSl0geyPMxNZOEz4nxsb/2Gpm/Vxwx5Ez
	 mGVgjossRuucu3F6FmZF3MiAebFghnu7yXr8OyO2yQAedBNRnvsCNaB9JwDyrlkPdgHhz
	 Yc4r4D3Aop4d1lYaC8qXYbDlkeN/u4HIheILvs53YotpoA0Hr1H0A1/0vcKMkSuIKNyPe
	 BgwxFWSIjhKtXnO0nt5gqV8kRqLwoV8l3OX2j38rC+LAXc68k2WvzUA9wlMonoui5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvxaQueC;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A8C606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A8C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvxaQueC
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d28f75d62so180662166b.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395022; x=1796999822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
        b=KvxaQueCIQ/Eh7M9DKXDScW+9F2eoRoXE+kG95Nxq1UhnSb3aG033EIg9WNYZt8u3n
         1sucPjyWa+lTlHpleXSFcE8JMEswoZ0Vhn4fJor4WOO7KtpsJ4QTysKYuNULM/wo8SAF
         8qPsuu1qICkpWeaoalwPtzp7qzSzvAvbt3gO+XjBo3b4MPUL2QogvTJGt8Q2vuuUJPy2
         lMjnhS8pQyX0UrDFvYgGrn7mjBmy+oAbx1jUEJM9iSy7PlM8uVRcwWXmpgeES0TtS/ag
         5rWv3XdKd7rTRssI+7hegLppcT01IUEDxLBEs+LZt3DSZ7uA7yKwzxQj3VXXvfgALrhj
         7ZGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395022; x=1796999822;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
        b=TEaV1j/h/4arIB8HqYch9tqGTzLD+ZPlhnoWTSQ5TwVEGiFDdCfWmaM+VhBVoFBSjA
         Jssvlswr9HEBaEmz21bpg1to9OsxKjXo5EY/1yRfVpYsf6KxcAEKPHdtK63aQ/45e6NY
         kDVrL/oYnc+vmFICFnfoFUQUJm6coFkcGKY9Re0KiCCnKkt8YGeQwklH+zn4QCNZrWcS
         UlD7edO8GqNAp5KoaRD+c7+Z1vMij52QbpWR+I2AtKtpqyyvCFyOtVvAt04fszZ+Kv09
         4stIJm3bBopft5Wxpv93tOU98QxSA6g3DuubkL0WI/hRnyhEisgDB8V3pm4HnqusNlPO
         GAOw==
X-Forwarded-Encrypted: i=1; AL+hErH4MUO67pRDE8bRvDJfKD92zecsjYeAb8+c8wnrSxQN7gzWxLxLesCzikRDUBs8mzl4eUpn/+L7R0wG@vger.kernel.org
X-Gm-Message-State: APuU4Z/Eg055CNk0IYzRi6vrvIWOe5SNMTWhpl3M9AZvMBWgUFvnv9n5
	vpf+I0m7pa2tRVA63nlx0TBKW/NcQqY/Y9TnuoDv905g9P2CvFT/rByl
X-Gm-Gg: AZFdTZffJ+81fINqFccH3PekleUOxLjA4Uts1dDslk8wP8SaL3sfSBUL8/EK8jWn9YN
	1SBYP/b5lHvaLkRlW8e/Im5kpO+v4bqwG+N4Hn46Wm/b8uNHvAopduflkUv+SFOH3yGz9p81enY
	TQy/Bjpi4Ab1OfEgZgrOI0ZRjgs6h87jKcy1JiXE7gMKFk/YTXvYSUXqmRApbJsT4fe67p5V8gk
	S4+o6x3RbuxDbPItrbiaLaTUAgQezjbtFyWg6+bAvHzOjzK+8dVi66Vf6kEngS+QLSzJGWeWaxU
	Dujow6/SNGAULj36ticxxm/XSGzpK8sao7hwiX7WIsEYkV/6HQG8zOba4MoTCfd3hG+njlA2AcO
	pA1uvXpGPHqEh7sZpKbFFkhpOQ8Rh6CsRp8DHK4JmYY/vuGKvfYYRr4QgUK7qeelBxpeb0sT1sU
	7g7TicM4bgVl/gVyDUWHKkYrkYDqQEsf3ql8r6G90mpW1oVNieC2/WtRg5ELHs7SbxAbITxnEUJ
	qGWnGVdyskY/90gqjpdBKrM/nYCZJTLMUxDKAU/8iOEhdKdIwP442oH/hzklzv4nizxbUcUIRGV
	MVs6MOsGLy+i2/ULwRbSZqEib2Hs
X-Received: by 2002:a17:907:86a8:b0:c52:5ee0:dace with SMTP id a640c23a62f3a-c52624b8a60mr175447366b.35.1796395022000;
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ff9b2sm123451966b.48.2026.12.04.06.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:37:00 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Fri,  4 Dec 2026 15:36:50 +0100
Message-ID: <20261204143652.386911-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
family SoCs (BCM6755 on ASUS RT-AX56U).

UniMAC is the same as in bcmsysport, but the DMA engine is different
(DDR descriptor rings, 32 byte RX status block, TX completion written to
memory, other register layout). I made a new driver and share only
unimac.h, like genet and bcm4908_enet do.

Questions:
- Is a separate driver ok, or do you want this in bcmsysport?
- The controller is reset by the PMC in the vendor code. I use the
  TOPCTRL flush instead. Is that acceptable for now?

Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
WAN port of RT-AX56U.

The board DTS using this is in a separate series:
"ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U".

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |  57 ++
 MAINTAINERS                                   |   7 +
 drivers/net/ethernet/broadcom/Kconfig         |  13 +
 drivers/net/ethernet/broadcom/Makefile        |   1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 891 ++++++++++++++++++
 5 files changed, 969 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

