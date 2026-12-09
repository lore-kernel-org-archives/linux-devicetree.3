Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855559;
	b=GPui92E6qdjyH6s3nW0TR9SoIAld7UN302DhAE3Vuzgz2qa0NLsYsWvhtUncXk2Dgu5O
	 2VgvNgZEkILcLiaYLDEQJaPWQyx+9jkWUYe+xiD0m9So/c+IJRdYK+DdxeBurW87Wi2Yn
	 hsoh8ljm3ZURJ6SFIRuGNudCG7PE+o/5LrIcTpUq2hoTgEBpG1kWo3lXiJdPB3+hqZCpR
	 zqWhg20V/Oa9pa5dCttq/G5pwsKmTnFqZVNT0AahfAZcP3x0h2lNuEi11NrIbQ93ZO7lv
	 al7D7FQTUcFXlxPo4l70rxWeOYr1nDx4PK6uu1Y7rn0qpiPhSJoSK9S/qVrHl2CalxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
	b=2PdpG2OkqoTXUVnslHjygaZ4D66fCtoHUM6DKwIwgBT3OvRn8VOLSbVLGma4JRz+zYqG
	 bSscZ1F1TcyScp42XtekcUpArQBML/trHpeUr88wuaOw67DbFzbXB6rbe5vTq82GGwbwa
	 PDzXRCViNxW6f0ZimTNU2E1Kuq5RT0y9ZljsIXzZLhSHOPs6jwcz7ApSjeaewEM4fYw2f
	 WKptnrfcF2tfn/otlnuY13Z6+5FkhcBAAUwf4SHJM6PGIxvGo2DSsZYtTz1FzmUNKl28S
	 o1gRhH6mYukfcise0JxgVSoF4pwVG6heMtrrO7Ui3MTMorNIYcxrYMiGubyHSCL8R6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muacpkJt;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726C9606A325
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726C9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muacpkJt
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so426278e87.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855557; x=1797460357; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
        b=muacpkJtcqM9U1zN1kCACbx/jl7VcHXuWGkZYJYUaIe+brNiU3naoQakDZtfxDJfSR
         U9Q8+aHIQvVVEiUlDwUSRP6uw5qALfN/NomHTKFOf0Rhk6FP4s92VLPI8QmaRMaVfQZY
         9QMOPA0Q334S8be2/2n6JAaEhmB/yJGsEInsB/saNrMLEnmDvj60nmsqMOd7NuZKVC4q
         gR7riqyTAXqZMZYOfRyLRDP+0fUhDSTgyk32OQFRQ6YzndlOGhkznBN+N75w5c8bwYUU
         kU6UukdvHx8AYoBJ1Bz8BPy9te/1Jy/btWXoNlwfnQ3A/LCdvOtTpMZ0pFpDcatkUjKm
         TYjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855557; x=1797460357;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
        b=MGWo0sDjkQnHGCD8reL7AqZm2Rj3h5H9JPXQL4qpN9piLxUOHfcHAZxMIiJ5rDfJEl
         kw9XL4/8EbBisTZvHVM+QOFO1LTntBkA0v7bD5xn2vgzUANJdwb/A686iAmaLcTHm9WU
         0WVtE25PA8WKiYSVyuYXHSmbjJ9PvepLSynoIzHNyqELZvUyrlrI4odZJeEITjVupSgv
         An9iUz4NFcBW9YDj2iTX9V6fMe32RmXFibrFicWQ8giAsclpvr+RW9Cc82EN/GrvZOOL
         o/Le86mkAKhKOdtrYckX/nePHZTgLY+ADqEwXGQylpIXXwNIXFRKjL7Z+EN7cCOoyM/Z
         kN1g==
X-Forwarded-Encrypted: i=1; AL+hErFvHgsGWG6L9cnJvATb9I6AnauQYy5okTnv+hnm8cK7oaaTeArCfpRuIo6XLeY4vkANy7XhXeR3X/nQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHglKBSmLYvf2PaJkLhjfnKiRduopA4gx5X3pjduq6VWcZbFZ0h
	BpDhSUVpyzdEFjS8oPW1IgBUimTmtyAw1IfmtKVh6veDC9j79kWDAQkdKIHo6S0=
X-Gm-Gg: AZFdTZcyVnOnDw+tXWw5tGm6NApEe8ZoET26chvH9B6jMETCvUd9Uh48uluYM4oUjdw
	+Jo7eyRMENulDr3JEPCJY4112ezGwLYxeVKYvb4oJGkRgViEoGDyA43qCuaMMtrz/HzjLAgHEAc
	Ro76gRB7dApVDFZISbNfmAviJcZVnlHO6SgTBPWWm7F8hvIrhEYy+OLChqZb1MrboRyIrun4psL
	mMZMoo9NM+JwbYH6bnbERDQtrXC+K06iGxbrrS/TxS67uas7pfnpscJ91mzQ/YWPajaim9tJnT2
	tiYW35T/vhuDOyu0CtLOa8sXvwv7ZwAuAVng+WyzoIV/mYu3cFiC8XzJYis0Zigap+oLxHkxeGX
	M6jsfclywiwcWlr4+Uf2IFi95dsvicRSQZb/QEIZTPBo17cYsSUKyHDotsI4WPWbDRrh2DUSb7i
	Ee5htxY9M/65opAlqzwMVubGDW2YpDMcM33pRX+UKmWHT3ktrQKqCmnTMrP9eSak5CE3Cx8FCzA
	z9lDAD9qVGz5qXgKO5kxMCbT/ICtOvcm5aWxbBLuezh4LnjmVDT7QxinbHbaWyMoIm53l3pAfmj
	PF26U74Kvd/ir60FRxf/ihOShJOQ5d0I
X-Received: by 2002:a05:6512:3f09:b0:5c1:57bb:d916 with SMTP id 2adb3069b0e04-5c418eaa54dmr149230e87.2.1796855556382;
        Wed, 09 Dec 2026 14:32:36 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:34 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Subject: [PATCH net-next v4 0/2] nfc: s3fwrn5: Add optional supplies
Date: Thu, 10 Dec 2026 00:32:16 +0200
Message-Id: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2Myw5AMBAAf0X2bBNtqMeviAO62IOibaSJ+Hcbx
 0lm5oFAnilAlz3g6ebAhxMo8wzmbXQrIVth0IU2SimNe6XThW6Z0VG0dGNdtJVpJmOssiDZ6Wn
 h9C97EEe8FGF43w8QznUAbAAAAA==
X-Change-ID: 20261112-m52xq-nfc-netdev-709568b66d1d
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

The Samsung S3FWRN5 NFC chip has several power supply pins. On the
Samsung Galaxy M52 5G (sm7325) the PVDD supply is switched by a SoC
GPIO, so the driver has to enable it. These two patches add the optional
supplies to the binding and make the driver enable them before the
enable GPIO is driven.

They were part of the series "arm64: dts: qcom: Add Samsung Galaxy M52
5G" (v2). As suggested by Krzysztof, they are split out and sent for
net-next. The DTS patches stay in the Qualcomm series; the DTS node
uses pvdd-supply only after this binding is merged.

Changes in v4:
 - dt-bindings: document all supply pins of the chip (AVDD, DVDD,
   PLLVDD, PVDD, TVDD, VBAT), as pointed out by David
 - driver: get and enable all of them as optional supplies, not only
   PVDD
 - dropped Reviewed-by from Krzysztof on both patches because of these
   changes
 - only PVDD is switched on the Galaxy M52 5G; the other supplies are
   untested
 - rebased on net-next
 - Link to v3: https://lore.kernel.org/r/20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com

Changes in v3:
 - sent as a separate series with the net-next prefix
 - no code changes, Reviewed-by from Krzysztof kept
 - Link to v2: https://lore.kernel.org/r/20261111-m52xq-dts-v2-0-063289405882@gmail.com

---
Asdlerto Korry (2):
      dt-bindings: net: nfc: samsung,s3fwrn5: Add supply properties
      nfc: s3fwrn5: i2c: Enable the supplies

 .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++++++++++++
 drivers/nfc/s3fwrn5/i2c.c                          | 16 ++++++++++++++
 2 files changed, 41 insertions(+)
---
base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
change-id: 20261112-m52xq-nfc-netdev-709568b66d1d

Best regards,
--  
Asdlerto Korry <korryasdlerto@gmail.com>

