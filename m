Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469370;
	b=nndp+ENo+AXSNozkHqN/1DCOTWqO+T3BEmFj8KPNEqVBPVgWq+pmL16BKGIxdOYEEp5I
	 Usgs2BJnbIaI9+z6lQAEmd8ESPRvgN8Cg9Yxv1xe+iWvQb+DHhk02/vNHWUFDiZb+VPZj
	 uNbDiMo9O0XQN4dwAj05e1dBdqt4JlIa1bOk1OtUC5VarYfdKGRhYL1IZYPLz1/o/I5Zz
	 r3mTTN8+DP5LhH0JHYIK44AA5QFi56J3yUJNvUDG5onENZC16Hgfd2InCTQLsH8Irgcur
	 Robb8RVkQuBpfeWmRkaMWuwZln1KWHA0Pxi9JnabPGdG17VDNqwDloFilDDRyX8z7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
	b=THULvI5u0D1KLjPmzspyns2U0i5o478+i7r+HROlkBMP7zX10SEytLULI+Myn9/ZjfRI
	 EPFK1kwjtCIb0KpiUYTOd9dxfi6yPAwIUEVULvY2ZMZj3jHZRVg6iErSHb41to/39Z4fd
	 kh3BOqcv6gJRhVxkNuejyQhtIqBOOkC/XyWKj/QjRA4ezrDEmO5TxU6iGCrdnJUgASYcP
	 jX7PlzLJyaa/ku2JKRPGHfFuDUIb9lKJ+aCNmfC0HysI5fN5lzhmtOc6HKpukXLmboFmH
	 YcaUIYv6T+xj70imeQlMCbIc3tM+i8qK094NB/ZTov1097jb20EzOPFEfreNwqM4WAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxGEWnqD;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C715E606A322
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C715E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxGEWnqD
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d9a3a6edso2551156d6.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797469369; x=1798074169; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=QxGEWnqDuy8TJOiAowrMkPZcs6tkcvRmlouGGXqWy4sauyO3fjaXgDMBS2nzuYO53m
         hO152xBCnS7Hzx5mNNbmR19HfLyuI6epPkrJ8wfPhfLNJnFToOrlFnySQDQOx20fy8Oo
         TA7fOfGvCCV8ya2j43w5KAjQH3skhvtHiDkKwPIyWf6VgYuo6cxzCrqoCGGObwB9//yZ
         OLusXlO+qYtykJa48KMe0kEz6aO0aLrZ31ffmCp+T8P/c9KF67IHHFIPpzTcchlDw+69
         GbsqDhGJR+tMowJYY5pHQPFNzK2O0MfjY0KSEbpxrVY4E1upka4ZNDlJ0rOR1pqW71l2
         4ivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469369; x=1798074169;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=zPrgSLBKfPPQO4Oi2mXRDMKLQEGLkFtQJJp+gXy1emactLI3HsQZmHprkR2WjVc4Wd
         qCaxpWUUBBT2MXqZYe7R0SdFYkriRpFFUaRw7jUXnZNT3O0+JxGLpHBKEjH0OkGq2muC
         AfNVmrVtZhvIL/dwmM6uVeZd19JEfX8+cj4xkLpjCxvGqCF82TjdDSKfaNZ7X7VQ7Bpt
         BGklbQobODtyz72HwGDJFmwue9ez4ZsnNH7btqmlzbtkOK/vHeoebSI2c1b+X+DFi2I2
         aWrTKePpQphK1SLQ6wsx1ziaOD49D1KDc3d3wK2EcZAd/8HZvFJWFfsNhOMjnqjN3HVS
         yb5Q==
X-Forwarded-Encrypted: i=1; AL+hErEFFzLIJ+tlKzraBV+FtO8eR6udZYkkl5ch2+XPIh4j2Sibz3Un30Nvx0RcM0hOcIdxtqLY+dqIO20l@vger.kernel.org
X-Gm-Message-State: AB4q+uGzsaYmlCM7RoNmPW4/AfKORhAaHAG2Fcmm9J64CxGaB7T6zxmZ
	/0Vvz+lBC4V7BuESeRd4Trk4lkfx2P5cJ538hXYgxcxvuzB32wD16Tj3SrMfQiBmqY2Sf8X4Io2
	QjEOexodzXQ==
X-Received: from qvbke10.prod.google.com ([2002:a05:6214:300a:b0:91f:8f6:9128])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5ae7:0:b0:921:dacb:cc31
 with SMTP id 6a1803df08f44-92453391227mr5368266d6.52.1797469368440; Wed, 16
 Dec 2026 17:02:48 -0800 (PST)
Date: Wed, 16 Dec 2026 20:02:47 -0500
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217010247.577731-1-willemb@google.com>
Subject: Re: [PATCH net-next v26 00/15] net: pcs: Introduce support for fwnode PCS
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Daniel Golle <daniel@makrotopia.org>, 
	Zhengping Zhang <zhengping.zhang@airoha.com>
Content-Type: text/plain; charset="UTF-8"

This series does not apply cleanly to the current net-next tree.
Please rebase onto the latest net-next and resend as v27.

-- 
pw-bot: cr
