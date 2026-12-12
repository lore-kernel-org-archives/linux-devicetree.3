Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079763;
	b=dJZD5izluhD8a27QMPCldmot97sPUHIhm2/cWhQw0hmtzHEIs/+zwBE8kHzulkbjWD9j
	 7IdwwGkccwNESZEg/cdNduVBdbcsR6JqqNt6ZpAF7O86VXMDUP6JE5QOHqVcMdWGFAghq
	 VZ+OoYVrGVeZ0YOEEn83oOjjJK/e5Pv9B2tI8BK7wEKlzkF1ggXqMQut54XpgCWf8YkQ8
	 hgYKyOwFQtoWGNDbKXbWcDbfURsOVs0cRurV0uivB7xApANqasxcAYmgtJis2ewkPvl64
	 E/g93QUyVlC8Rg5JcPArd/SabOWaSBaXCQUzbom+wjiBx0Tz6oBOyhBILDo6cInoIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lG+8xBAxa8WsrBYbBtbtTYkQ5sUcdqUAEamsQICJtMQ=;
	b=4PFguEkcZ26yTUp/UBicyTcDAInVu8U5szR5onnysv0CdPvPfzEb7BiY3o4lPQRIO6+D
	 31knhwOLdEv2D3uomRldvbr1j0BoD1lk/Nx9gy/yeDrL1PxyN801Esibiw6Skx6qjmons
	 1e98WMwU4PxV1mRW21w05xTIkyZdfgEACakpmz+0WcDJ9Na0bgM8nM1/VPyrzdzSoU2OQ
	 WvWpg0efzOweBq7qyO312CszfeCWLYxWnNqyZJxEXNc0w1PCkiOT7P7OoqAGPTf9tgu1/
	 F/2xAzLStP+JL+zUVP+ofmPJ13uk51Z0C3HIu6n/0ZvW/9Ia/pmbxFRBUgM3YprW7KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NY9SG5mF;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AFA606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NY9SG5mF
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55725f83eeso261852966b.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079761; x=1797684561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lG+8xBAxa8WsrBYbBtbtTYkQ5sUcdqUAEamsQICJtMQ=;
        b=NY9SG5mFyu8+FqGsf1V0zwsD48huZ+fA3Sz8cXvsMaajC1LrfmBfijGJ6BI2/7+jT8
         GVfjrq4So2K49Yk1ZZYNAicXizDshKMQf0rcnHQJTDS89Kr+pN6ua8N7FA0W+oBpU+Nm
         vQBfZOhJTqG3py6D5qcvdmfDFeD7dR15QlMFm49GMUJHN4unqJtYIRk+NYSv7qAzyL72
         wO/FflMWvVQmLstcemJL5k3cAagJvAjL45GzVMvX4mr4h+OIH5EhJ1eX4naolbteikVz
         xg7ojHwGVB0DQ3g+9YIn//Ft55AI2eO7p9ew7/UhWoY9uxo0jeMzA7yB4p4IJqnYdbS4
         r1bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079761; x=1797684561;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lG+8xBAxa8WsrBYbBtbtTYkQ5sUcdqUAEamsQICJtMQ=;
        b=k4ZTF1Yz/taUY0QeKBXjKH1XZenaWV1X1tgzqItXRsjSgKiXNaAXMT9/Mvd4Wvx0uf
         S6p1PcwdiSTPHHWZXp19xh75z2iEEKbIOYdmnj5p463BpmoHiJRiur+VCYl+fzKhzQDf
         xIozeUG40HmM4V/1S9Mos2/32A789vpyE0difAWxssqvDJmEBQLFTSKLzLWLgDixvWmo
         FTD9SzFrU6IjYDotNCCRzqICIfll7cmcNLI2bxeRBE93DnWcKGupGgyQUtlLGTKXgax5
         zR8DmdKodHzXbIWSD+2A0rlZ07uxsgxq/G1uHxpTnzpxqpmsq7K4JrRnd70v1wG/cw6U
         +aKw==
X-Forwarded-Encrypted: i=1; AL+hErH7/IguxiKh9H/4sf3bRSCFUaMQGouKySt5lUrYcTNTcwjO+iEYPOzXhKr++IpVDR5iFbGL5ytfESvj@vger.kernel.org
X-Gm-Message-State: AB4q+uFD1q+mBBLdMiWe93LLO92yKoomovrzzNcIu1iWtRVAXGC3f7E4
	8W17iPQdc30QoYI5mkQZRhPjHCa5A0bvRdCkF4JJ2oJpjbr5n4KXzVPF
X-Gm-Gg: AZFdTZdCBbrP8qauAdSbgcp3TF3Xq3Ysleqmklc+nnGHD0aoUUpsjRXyIqBrztoMXBw
	1Ydqmeo5nr3tft2CQh09jmmr1NZHcoXKX1njwY4SdP2kJXl/71k40okgns92XgNqsWNlrJ8gpMm
	NzZAA/JyM3lVBO2brT/CuKKiEkkZltRDIrY7qJ1DPudGc5W8aGDBXWPH4wBI2nNuweBQlPu5DIq
	b4YQuCuM3aWc+gOJHbsk+qQcDhIF4holSrool9Uha684qlspZxgTpTE6XRlJJ3pkMviQRAtneVp
	bwMqGWrrKXfUPQi4ngxGlArgShuGnQUIU/qovhvQtoMojY7Jz3r7TZzC87JLQKx0CO/AX2lfBcn
	Rs9ZF1ZQPzaAGnBBp41iELV8go2sZlJ0VLYmt77HYFgiZgFi76X38myWbO/O7wbyteTfaXSEe/c
	EwIRZteF88FAnd8TFiO2u5/8icA1ZJ1U+veZcr4mZkbi2954cX0gI9P8fTK1GQa8mrZhtU52V90
	eOL/PB/9n5DuRQ9vDg6RZJ+Zkl6+OTP1zi898b7nbkDA4I+Pnd6jIw1dy3HwjXVsPSjPIAWSPGL
	8MBwZxO7pPgi/nkWp57StYz8paA=
X-Received: by 2002:a17:907:3f16:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c55ede12ef7mr99014566b.39.1797079761242;
        Sat, 12 Dec 2026 04:49:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae9e9sm185291166b.57.2026.12.12.04.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next v2 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Sat, 12 Dec 2026 13:49:17 +0100
Message-ID: <20261212124919.1492615-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-262107@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-3-wafgo01@gmail.com> <sashiko-outbox-262107@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is b53_switch_get_reset_gpio() called too late to take a switch out of
> reset or defer probe when the reset GPIO is not ready?

I keep the order as it is. The GPIO was always looked up in
b53_switch_init() and only used by b53_switch_reset(), also for BCM47xx.
The patch only adds the DT lookup. The reset-gpios property is for
resetting the switch, it does not mean the switch may be held in reset
when Linux starts. On RT-AX56U the bootloader releases it.

-EPROBE_DEFER works: the switch is out of reset, so the ID reads and
b53_switch_detect() succeed, then the GPIO lookup returns -EPROBE_DEFER
and the probe is retried later.

GPIOD_OUT_LOW keeps a released line released. After the reset pulse
b53_switch_reset_gpio() waits 20 ms before the next register access.

Wadim
