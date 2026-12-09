Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803607;
	b=tyY6r3Y8Bf/FMhF52CpWr5nn8AfbmzmFn5G4ybGgOvfGCk/UpKn3YxpXtNGPIiw8+dOj
	 b9g2bcQyf3sAKkVWMnUjrTqSmuToiTV8Z3XV4Zkk8GyRC+DafNWM/5fD/jgB8UtcCkEaF
	 Scz6QIo4/+KQS0Fhl9rnwmcSTjbx/TuaDav0T6chkp5MTOnm6O2JSjOWRS7HYxwHyUQ41
	 FbaogYWXjIlZ0tmeUI5194dILYgXgDK5TWB0icPuqC6MhpzDY7PTG2lticZ4ICxOeDexh
	 NSFzmEf2a0v1PiT07E/muTP/r512/AlYEVeghFklClpj5XwoQBzg4sfWrW1j4g31/4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
	b=5rKW31TPyQwLLbTMuPe4f+SuEgl58bvie6nmXm0VTSmevUkb3Zy2PYlGeO5r5oO9d2tC
	 hNJLRixqFT8ynI/jVXp1kWxrYTRlLBugNLhgkA0rIWwZ23JW6uHuO7v+u9HnPo6ujBr0Z
	 QbIokUXZhwyBQPbtyxOGBb8TqSUYSoSBVZEkGzbKUsB8kD4isYCcgYlwz1oTr28dO9k4m
	 IYU22yLzn7aYYnZtzTPC52cWLjQTvCsZk0rNhN7UqbEuSblqWJZ8UAe//wcwVzMnQeyGh
	 HFBR5YfF7oFI04ombGYkvr4+5NqeKYsJknTt8XQ3PBeE/C0o675RJQeK+VUR8R9K9hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNSIz2TO;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC0A606A335
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC0A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNSIz2TO
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5587af3de8so98991066b.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803605; x=1797408405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
        b=hNSIz2TOfjWCszHj7upWjtegwn+iI8jkogOQudvgkXs0TVcqUc2E9g3dWL+o4MAoa/
         aP+DmOo1E31JgQWiUCewwXQ6EytTfiiozzxTPaQTivWW2ZsBJdAiQwIu7QLZrIyrC1q8
         r3+YeFjZyWZMv1oiZg0O7fOEChoqxrB90RboKPNoE4OXDbzILfS0iHG8FDQ98EBk+u6z
         08iWhacpxOzVePFtrlreUtsg7vH+h1sRT20pfer7WgDNMVE2NkGqwt4FRUs6woxlznT7
         vop0UOfbhTEb/N+5kjXKTI9NrH8HJu4VsLvGwUnE4dlztHQqX/aiGajKLTXxdufR758A
         v72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803605; x=1797408405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
        b=1lfvxxd1qeyvkAz5a080rq+o2bqrscfo/qbFb4r2tkR4dr7/e9G2Qnjm6dkdfNvFH1
         y6xfqBSj9+PFwAYpCcRFW5SO/WxNLzKzVqlGCU5VAroFc/xsbKTikjF7rUUgv29kPxN0
         hylWSiHBakPycowVJwpY8fVG1q/LPzjaA8+rHyrYCXtJyd9oSGWudDY6ZtwfLXya0yia
         n3TGAEUmghedVnp5u3D4lYSH0C3hkG11sn/CLOLPttOBtwMDmEJ9I+/qNq+/dKkQCyZS
         d+7UiSLXZNCJFipvG2Px8sDgEUeS+KhkVJuwHnocqn5joiP0GOfhtz5sLTsHyp9N4+sd
         eeFQ==
X-Forwarded-Encrypted: i=1; AL+hErFBnVEGjBi/ZkZLmTVJgHNT8Wq1eOz0oNXGznyIHXEFdsz9TsSf/DoZ94ZdxNkNYQsWagop+MOIQgDM@vger.kernel.org
X-Gm-Message-State: AB4q+uFx0/AVVW8VVAVfGIgpvQxsAd0SNC2Z7WfuLCNB+ddpSh9A8iTi
	Ldqb8jSVdXtvtsOXdOtuA8/ZfyQYqwG2s77qBdq/tEUVPN3itkYSD3GA
X-Gm-Gg: AZFdTZcLanJLcdzqEvU2ulvMZM4ZrxUK1PDdpBxHplLAWi36PuU0BEWZLZnQ/oBo1Ws
	hKJgvfqPV4JhfVwGDrk4eS4/ucVe8wAUodrL6BE2T+52CwhiCb9jxQfsz5yua5wNHL4BamPjAFt
	x7VC75UA3WtFtlkKsbi+o62GP51g7u+D2PKbRccVOkVc41g/PWWkoBwCVt0G7R4jx5kNAU5ukXN
	iMcDeg231iztxK/Z69jdirQEq9ia9mKUg6fCq9eI16ry0kDttqDs4uetNbGbSvsLwMFP7lVr6Vp
	q4hPo6GcofdpXcakrTaX/0NO3LnnSd0VE2ROk61Bc40/3wNuKQX10bx/E9Vdw8djQ80O6Mc54ZR
	XhZfbwJkSsvPSAz0pvVjV/3QRyGXsZHo0MTUey9OJKzeslCl3gkki3NLuvmDSH8ThdnxdC5/LU/
	eK8GLL1qv5JW2MsHgrOpJu1wk80FqDmuJNj9g1JzGoKZgdmjEmP+WgG7gvRIcUAxXQNTXwBlvtn
	mzuWb45JELBkXQivragHqbDQhHhL3IDZtg2zDQO+gc8rwN/BOknPI6o0gT0e+JjMCM1vcioHJbG
	LiVycQszwiBbHaDKSmelmqmu0x4=
X-Received: by 2002:a17:906:4348:b0:c55:8c17:3798 with SMTP id a640c23a62f3a-c55965dd926mr106378966b.33.1796803605319;
        Wed, 09 Dec 2026 00:06:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8543sm58164366b.45.2026.12.09.00.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:44 -0800 (PST)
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
	Jie Feng <hjf3108@gmail.com>,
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
Subject: [PATCH net-next v3 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Wed,  9 Dec 2026 09:06:40 +0100
Message-ID: <20261209080642.24787-1-wafgo01@gmail.com>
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
(BCM6755 on ASUS RT-AX56U). UniMAC is like in bcmsysport, but the DMA
engine is different, so it is a new driver.

Tested on RT-AX56U WAN port: iperf3 TCP 940 Mbit/s both directions,
ping up to 1500 bytes, MTU change, link down/up. With my local LAN
patches I also tested routing and NAT between WAN and LAN at about 1G
line rate.

Changes since v2:
- RX: do not drop frames with RSB byte 0x0e bit 0 set. It is not an
  error bit, v2 dropped all TCP frames (ping still worked)
- probe: stop the DMA left running by CFE after a network boot
- RX/TX NAPI: ack the interrupt before the last ring check (Sashiko)
- TX: fix tx_cons ordering with smp_store_release/load_acquire, drop
  too long skbs, try_stop on a full ring (Sashiko)
- lock UMAC_CMD read-modify-write (Sashiko)
- set max_mtu, RSB and frame must fit into one RX buffer
- name the IRQs <ifname>-rx/-tx
- binding: describe the interrupt router, drop the mdio node from the
  example, BCM6755 uses the BCM47622 compatible (Conor Dooley)

v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 ++
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1185 +++++++++++++++++
 5 files changed, 1281 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.56.1

