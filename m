Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852173;
	b=GrGZ33xHEkgfrcz1cxmwjl0KEG3F1XFvuLRgaHPGhKFg+CaUx7oROKQ6B50dn0rNaxnx
	 JfAgcLHhhZpoxGkfYtQmV91ltDh3GiaIDOt4hm2Xt5v6ViA0JMK21guaG8zadu82Qcf5q
	 M9aVhfBYlV4XRpMdsO5v0BGauTjAI2iP09QZjR+9Lh81uFIVKuFmMe9v7C7NW+zyh/YbD
	 qi4vk+KX3QZ3XopahslSB8Cgoug7f8kCaJELedvWt2nJZmq6cQCEGVKPrimXT3tdNt+mS
	 SNgEWIOXgvfYXVOW0ZoRFFZGIqdFRuTOcZoxnFgVo1CL22ix5f+6iN/bEzPXBX2n0HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T0PuXkNHyekO6fTWiVDiJDBq14rBwxnpQlCQXmveGhw=;
	b=QPdrYYVoQ5tmBS4eSIPNQLJaIX0NN+JNIdsg0jiM9CWxc60C6BlxiHTXmnKebhvFjHfd
	 nypgOUlzAEz1ZsqYWphKqLnOljJbmB45sLOZJA8fugsFWZ39LfY486cFxRkdWFrZEv0nU
	 TGAfWgikddzaVcZjz3Oi8j4qAnE5H/FLy3eYXwVRslHx7xipActWx8Zmvb3VYFLieY0Gd
	 xeq6/YkUmVbheWHQcuqsmvaGsbxrUa5ffatqbrb/D+5WecIdUQ6jT6MKS417SnDFW7I79
	 oVpsbEp47wS7b9NJtbUiG5X++Z+fFH5wluhdtnjbpKbTiYFgtHhDPDUdHpVlSvVOXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckzgkLta;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF45606A325
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF45606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckzgkLta
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1957242a12.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852172; x=1797456972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0PuXkNHyekO6fTWiVDiJDBq14rBwxnpQlCQXmveGhw=;
        b=ckzgkLtaEjL1q6NGXoJswJbPYQYCcNPF3xcuoasyRp8HbqX7gI3W9s/CZigRiQNX7W
         u9yRoZWo3W2MT+gM7QCyzo2etTGerhOSQCr4Chjb2nbic/q1DTCNoSOweii3eJF/9rI/
         0GKzr+iw0/FNg1Z7zNjEVnjSb2MbcYB+/0wNO9z8E5g99rYxZ/iTtJC1kR8yXI92oFq2
         ed7RruL6vfslwmc4Q7lXoHZ30us1RT0xEqMKHmbcoU40ld9YJqCYLA5DU24e6ePrrciN
         RhGrfqwzwO2f9LJ/xva9bk5Dsf0SCZuRo52miOIVPI2JlvD9vJFzzP6BWXTonvNG/Lvy
         fddQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852172; x=1797456972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0PuXkNHyekO6fTWiVDiJDBq14rBwxnpQlCQXmveGhw=;
        b=HMi9Nf3tbaDRpcZ2JCrkZKxx309ioWPXVxsVBtms5kRfdFMvHwFWMI8vwvh2MtelH4
         SwOgGhnkLAlyohNAjGXIg333dXWd7HXGOI50Cuv5ldQ26IP6x2wDiEjkMtSka43lttiM
         gu0MKB7HiY8PfBSGHSAKqfM99IYqoGVkcb8Z5aZ9zB04y9Q+E7KQu1VugCEzNxF5BvdC
         0x5QZnbM6JfRXtKPkog4wgljS4fFxZxRV2do56iRibL0v3zV5rPTrDS/9QiOFgz7BRuY
         wiNc4dETzmF+dq2TovicVPV8auEEiwr4y1ltIoyYMW7oaVaJ9y9ue58HucKjs4jkjU4M
         hYUg==
X-Forwarded-Encrypted: i=1; AL+hErHA1ecttBvaHarBdM8qLSn34avDAZ7OE1jra4k4toS6yeu7n6I/ZV24SnYf0rHDR3APvt17Wl0JsYtE@vger.kernel.org
X-Gm-Message-State: AB4q+uG6/kSeP5wXdy3RCJp01W+KMM1meTv+Q1hBQmwCiKMg9qWJdirF
	TI8HYdfnS9vigPuaBke64KpxpjpJCOU0Dd6lRcl0NsRAQ+BwoaxbDMNw
X-Gm-Gg: AZFdTZfxEwdBZFqLa0tQvDBYMrJ168rqfH4zJH8dgoNZHd1nscYN4wqrjJIfg/kq3Go
	eGswJDbL14RDzbzdD2jjM2IGjTIvApKVkYUPTz1DWAx+tLQs1OUz6ak5Q0ZAVwFHs4vxa4jWe8Q
	v7KpyW7OHr/v5rVoZZcS637kHCtkM35O0SKRePTrRJMFmFbtc0Ksa1A0E0Lwpt0UySIcGRR8OFN
	N44L18FJDnBR088BkPemaOKcQqr7XjklHqbNpQiseQQWJt4hlsnxrSpy9Dmh7n9macLXlgG24eI
	ko4JbFi4oLsxEf7/K7iUWSjGXDGDMqfdt4goCmz1gC3zLQIGPVocTU+9FGy/pHPhbku5iZcaOwz
	amYXEIBK+Kat5WXqPROg9tFI9NH7UE00RDIuP4RU0D0Q6XNrRkOwLaiqYE3qQBrhz5br4PT8/r/
	MthVvBzBh+ErWABbzJr2Ot1XYVRPgi3fVG8MUPWKyjCRCGYaQSKLk4/k67Rb7RGfXytUxoh4dCd
	4kSCRNdPU16zxNkGgLSTIY6iOKykfVPTiZVVOD/kstTIRr/blUJ88jguEPabLLIvGAa8wcJhF25
	1/SJc4+apTHNE8ESpmzJCfmtJ0gq
X-Received: by 2002:a17:907:c23:b0:c55:9bbe:99d8 with SMTP id a640c23a62f3a-c559bbe9b4fmr240517366b.37.1796852171608;
        Wed, 09 Dec 2026 13:36:11 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm112087666b.74.2026.12.09.13.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:36:11 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
Date: Wed,  9 Dec 2026 22:35:39 +0100
Message-ID: <20261209213540.409737-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209213540.409737-1-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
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

The BCM53134 IMP port can run 2.5G SGMII, e.g. to a BCM6755 SoC.
Advertise 2500base-x for it and force the 2000M speed bit like the
vendor driver does.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 4ba1b0dab1d1..5344071b2e2a 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1457,6 +1457,7 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 		reg &= ~speed2000;
 
 	switch (speed) {
+	case SPEED_2500:
 	case 2000:
 		if (is5301x(dev) || is58xx(dev))
 			reg |= speed2000;
@@ -1635,6 +1636,13 @@ static void b53_phylink_get_caps(struct dsa_switch *ds, int port,
 	if (!(is5325(dev) || is5365(dev)))
 		config->mac_capabilities |= MAC_1000;
 
+	/* BCM53134 IMP port: 2.5G SGMII to the SoC */
+	if (dev->chip_id == BCM53134_DEVICE_ID && port == B53_CPU_PORT) {
+		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
+			  config->supported_interfaces);
+		config->mac_capabilities |= MAC_2500FD;
+	}
+
 	/* Get the implementation specific capabilities */
 	if (dev->ops->phylink_get_caps)
 		dev->ops->phylink_get_caps(dev, port, config);
-- 
2.56.1

