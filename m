Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117477;
	b=dt3AC8ELT86stcTXkB9WvZvMoN2UaBjsmZoAQIQ3Uh0SJd5sTJprtgA33IgGOvT2wUTM
	 W77F5qSTKxP0W2ae72iJAjCrtHML2wwknvBHdhDPqFfeBMSV75CD2u0DmCh36hgoLUKyM
	 nJD5yiCxIzUOVmohWmbo3d1UHFhy9Q9o3LnJp9Z0ZWfzJXNj1UcraUb/YZnIlOcBcB6XQ
	 WELfpSv20tUTdc1IpcGnxOMukynMDr9Ip7NKameksFU7/ITBXIb67LeaGedxKQcQLmaxa
	 VMHII8DysJzWhSo2M4hK6JxIob1d6ZekGGsz0jROV3BT5GHFuAfso6SgIJcZ1gs1o8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D2i19unzjjXjfwT2PbZd+aoVM1xJS8ju5SGIviti/38=;
	b=B0sUF7sAtG/R63WmyG3pradMEUWoOr0lOlNmGvt9TnN9aQHErbU32u9iTPmyM8X42iZT
	 B2lMhnVAj1XV/AbARl/Gtok6wUD9e0+j2Tbbr6ywbIMRXr7y55cd4vsN+8LCGwYnpcUHg
	 vqsdR9SgEwD3rAkMeVIOs200suZXZMrD52jkJw05KvsufcimKz+8MJunuysstM144Z1si
	 1JFAnVKo+xD9LyF6TgNsX0OsAovu7m5pmsx7AKfWr+kSFlvWxYACmhhxZriYuAI3XhqXT
	 1qiY4EnO2EEVhvOZlM9QhufTUo/hOwsVABatn2zQzz1U8NashW2f1Ysdoj2R+fhNyjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=P02uR2UY;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FD7606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=P02uR2UY
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so26393665e9.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117474; x=1798722274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2i19unzjjXjfwT2PbZd+aoVM1xJS8ju5SGIviti/38=;
        b=P02uR2UYL5cmPNBVKSNuXGnlkaKWrpexgP56Be//CE9W1bigP/rBoivfUIP5Dr3Tj7
         /o4X7E1772c3ZBmJ48DhtuLTJKcAfMv0NoXYkKExuvN/6ogxAZJVEpkeExRAXxapRp14
         VK17xJwu9jJJUFlgTBozoSlDVHwwhCnSJ44HdIWpcoLEn/nGTqxHltTYTLr+ObufXPMC
         iDAZjYLgmZb0xK7/m7m8UTsFMqF6Qw6Q9+mKXdtywccJyyNCq/bXVXiJmgTeU3XumUXz
         lGPXBrp0PlMRCSCziOvka82BPnA1qNtQTsxXlR/eLi0jm4MPCq0k/0AC8tbQEeEa7bgg
         wbzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117474; x=1798722274;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2i19unzjjXjfwT2PbZd+aoVM1xJS8ju5SGIviti/38=;
        b=J53osxPUv/WHW506bziwTlyUwg5GVpHcCraJJ7pPP8BzGUWFja1bjtttnoS4g8t+b1
         xZjekhkTDZV4WeHSaENxT+XzTGWxYQpcwYWnVWjDxO8K5P8058TLUtLKbCERIFm10lNI
         Uz+Xys9l6LoBjYiC9a2r02g0woCygHM6hP/fQpqFWFWoFODYhibQXMbuR4RxMdpC6Buo
         a9ca3HtQLxrak4/MdKHLU5rXq1TBXuCOeTIxzmm2IENq9oC43qweV2YGN1mufntLxVtC
         XP3TZLX5Jc5RByUOugAxua/kjPU2zoMdR/wukxmEP3tHtFYZliHXe+RHyy3Chtr//m24
         4mfg==
X-Forwarded-Encrypted: i=1; AL+hErGAmg+S/SZp2QIzCWbuXpr6fKegHvv1ffjDe6PNqlQjyyYMe6yxkk8FbwKP69lnk4G5TujNQ38v/eN9@vger.kernel.org
X-Gm-Message-State: AB4q+uET7MR0PHFWrocqKZCiYYOpQdFteXV08sSVqFdhdU/ipn7VZC8P
	nkz8P3iX/HP+syfxDoUFYxX1ok4hUvvaGcjxcp37+pLX6kcdKbQgyV+93zHYrFFHEf4=
X-Gm-Gg: AZFdTZcf1K4oRGgAdQHirtz0OjfeS+DU8Lk3F/bCawqYjUZZytzkWfvB5o7b1KcFq4Q
	gMXJCNDxwwJOHORzFxRqs64OLFgGTl/savToRWQ7uB5F17P2EMO8/BfTUkFVROr7nxcNhpol9FE
	QwQIeMl54gGtC1x4ZulJIr/PoBrUnNh/lHDO7/KqOmTlcje/IMB2tf1j5BPx7vhLzS6ok0wJijU
	XRtqTD1E+u5Ggp+wjzTZlLaoO5ZzcMAuKd1cshlB6lO4E6PPf9UkYTnZdQ3yP0vApEk83R/cDMU
	cZ4upd5ZpHxfpM/DoZYj78JfiPxZbbcaXHezkO8zWvzRo15pmNHGlcKwXO+EGMKRxty29ycvYw2
	VGDBUkDcby/fplKcdfFtIawo2aBQztpWON0lJikd5oqk6xmZ8T/Z54AzJvOC5RTk9IklBAvDpP9
	yg316h0Ymlm1htkeC9i5ita5xlLJnO2XPoXw6UklAcrJ7PYyXb/zTO6gdFbFP/I5DswYHt+x9U7
	++v/yO8A9mvz6e6DxG8N3nmaPY3loNW/39B66PsUG5BCX76piVAbWt24pPDkavmGsLbIhRh0C65
	ACwM8bNAevtGvlKVdhnXfJ26i+8Z3c6zEBHPg6J9oW6fNShK5vsXMv7lZ9Z//v4FAem2H2WfQUC
	JxtXip7iNMZMgKdLQsuXEPcK0jcbFKiOvV1pI7grsO0SMZEYghw==
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr141410715e9.25.1798117474129;
        Thu, 24 Dec 2026 05:04:34 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:33 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 0/6] arm64: dts: renesas: rz-smarc: Add CAN transceiver node
Date: Thu, 24 Dec 2026 15:04:16 +0200
Message-ID: <20261224130422.481754-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

The Renesas RZ SMARC carrier board has a TCAN1046V-Q1 dual CAN
transceiver. The standby state of its two CAN channels can be
controlled through the STB1 and STB2 pins, which are connected to SoC
GPIOs.

This series adds a device tree node for the CAN transceiver and links
it to the CAN channels, so that the transceiver is put into standby
mode when the CAN interfaces are down.

Thank you,
Claudiu

Claudiu Beznea (6):
  arm64: dts: renesas: rz-smarc: Add CAN transceiver node
  arm64: dts: renesas: r9a07g043u11-smarc: Document CAN transceiver
    standby control
  arm64: dts: renesas: r9a07g044c2-smarc: Document CAN transceiver
    standby control
  arm64: dts: renesas: r9a07g044l2-smarc: Document CAN transceiver
    standby control
  arm64: dts: renesas: r9a07g054l2-smarc: Document CAN transceiver
    standby control
  riscv: dts: renesas: r9a07g043f01-smarc: Document CAN transceiver
    standby control

 .../boot/dts/renesas/r9a07g043u11-smarc.dts   | 14 ++++++++++++++
 .../boot/dts/renesas/r9a07g044c2-smarc.dts    |  7 +++++++
 .../boot/dts/renesas/r9a07g044l2-smarc.dts    | 14 ++++++++++++++
 .../boot/dts/renesas/r9a07g054l2-smarc.dts    | 14 ++++++++++++++
 .../boot/dts/renesas/rz-smarc-common.dtsi     | 19 +++++++++++++++++++
 .../dts/renesas/rzg2l-smarc-pinfunction.dtsi  | 16 ----------------
 .../dts/renesas/rzg2lc-smarc-pinfunction.dtsi |  9 ---------
 arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi | 13 +++++++++++++
 .../dts/renesas/rzg2ul-smarc-pinfunction.dtsi | 18 ------------------
 arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi | 18 ++++++++++++++++++
 .../boot/dts/renesas/r9a07g043f01-smarc.dts   | 14 ++++++++++++++
 11 files changed, 113 insertions(+), 43 deletions(-)

-- 
2.43.0

