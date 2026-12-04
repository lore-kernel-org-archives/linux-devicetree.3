Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366069;
	b=BcrFNowYEFz4COgwRNuIGagvKb2B8rtdqwbETsv6pUAWbO9g7Rne6wWkGLSfhSGUR5lo
	 F45tjaMz6PVnEoLlZsH7pNJLlLt++3ehcrlWwEySLG6mz9o3WZRexgsadO5eHa3xv7lSk
	 iiiakMpU/oSJNu+TwVF0MstxNh6EV14iWhe6ZmlF4ml/AIdH2Ld6GihnYob2EL0i/U7Py
	 Xm4gqK5PHuG8uEcmZU1grflOEdfpu/2hl/5lAkrVmqd0jx05uWDi2JJjYh9T4vW4+HomC
	 VOcoSzsWqvRS0gfq9c3A3ZXayZZjHdgSvxWeTaBtrRY+PllzCHQSzl/WwA7JoF6anNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zoynkAemJXmXw1Fh4zYuidiF+x9o2deDI+/Wi22B9nE=;
	b=djss+B+vUXNxU+T0xDu98NwHuzriBw4VDWbwSVaRBmPlf4AtMN6itPAYZjWAYua3e46+
	 TPMtKD4qI+su/p2sAjM0A3vbpphG6AAVLfPAbGrx/2wtQHQigscvfRvFc3L2bPSVjOY88
	 R7vcWjYpuwkSKFnGAngKAdkMyQ5eFinHeSzBhwWrY5KA3M5rh841cwWgiP//Gi8gT0TJw
	 QSF3GTW8k4uzsadusGUWU8+ajrx6WYJHyL6HaOcFIsBEbOi3rJQNKLLAt43g1ka5bzzsZ
	 DLUN32+PauArqIbSWH0/k9FHjdn/ADetkQwyUhNLhMP+vVZDFd1t0U4VCN71dRIYbKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjlEKoKR;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7692E606A333
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7692E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjlEKoKR
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso402604e87.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366068; x=1796970868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zoynkAemJXmXw1Fh4zYuidiF+x9o2deDI+/Wi22B9nE=;
        b=PjlEKoKRj26KIvnnbc/z8tvUHSs50z9wkqIm8b2qvmOLPsyJaDcwne6n4zjnGNacCO
         DT7lVumS/T7L3y+b2irXmOWhh63UCAIxkw/ofzZaYbnV2iM0fUPPgW2H3PUUmI8Wzuux
         t+MiJsXndeinhEuF1Y96CL5HcOBcVyNj32Njb+gvpsExMvXYpXEzGW2eodXN86quqi/Q
         iWROOYMkK5bVlwTU/AruzsIumIpB/XRbKhNcUoxEWkx4nSO6IT0DrguIqM1ojakVmrpG
         wdQm9aWccnE+OAaBwvSsfhB1qFkjs7Iphzet7bRS7sFzeRcyLYYHUskFMh0grrErYHsp
         vsrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366068; x=1796970868;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zoynkAemJXmXw1Fh4zYuidiF+x9o2deDI+/Wi22B9nE=;
        b=ubPxwYTWYxl+LTIMAQMgfeToOmR84c64OAlJBHxb7LQhYubiBFZdCX+qOuWMdcb5Id
         DyIMNzgQl5DwVO0N5KqDzFoQ3Ok2gKX1/vHEuZD68mTVq686d4TcRvPa2TmxwRxbVmOi
         snR8x/m+TpDxc3hvKdM6ApB5009W3ZUwypBnzBo+KYqt3qV10gmEXdAgnPzrbgT5AZIy
         9dx4NgZe9QPbVNAAh+P2LnlwzlbmTQbtZonSKpTPUm3eH1JxZ4DWW8LxWooBo1cjPhj5
         1aLAUME9BfnyShcRaiYBpii/5gPpI8arxDmGHRF6BOmbAg+qpzdTlwMleDFsgGgQ0tzN
         OsfQ==
X-Forwarded-Encrypted: i=1; AL+hErGp0uLyo9jDlm939+FbxLZr193oqP19IqWHQncUA9mSQIbWCSJbwHsTRIf6qCcIz/fJq3/qo0M7+/pI@vger.kernel.org
X-Gm-Message-State: APuU4Z8pRSOar12gt7CDDuzTLKptCxJPd3/XIDyFzU8KBNA097fDRwCZ
	AS/hgODBLicqLbN/SJLmCKO0o0nqCT45qZRgJ/EkII78ZJqfTMElf0sm
X-Gm-Gg: AZFdTZdAwSLZqPJ8Nsql/ngOZ2mVyoicnjLNqvbEjQIRC6r5FlIac00hHakhTDxohBR
	YWsL1T2ZwBQC3hpOMfOFxI/YjdZ8LvONMlxB0zg4rajCFuz+o3fdghHwKqE/KUBKU/s+XBk+wS2
	dYDOw2J9Rg2E9klIFhsuPQIk0WykEJuihPZbzqMOrV8P7zvdCwe95IYxDFXetKw45SkZjWlY3SH
	JnrlbzXsDAfmd+SdLE0svQHaU1Iy8GJ8Oa8Y4krWdW+LRDWbmrkLRX3Cyw69mQhGaPU/D1vSxSs
	cn2Bc7uA5RRVcAex7M+WTs/2/mPeUCU//6OjVC9JddJWlEFanQeKMAiuVEob3UAKt6itWqgLnoY
	EJCRAbpOx+yM4h2USzKUz1IN34NC/tUkq3wIlWfaoT4D7TKmRO5NxmgWrhfLttCE69Pfq5cmXPo
	fb0yGDunxWPaewfgigbkbbvkr4xbHOUvlq3Kmgx87sYVYmsedTBBvWBxFHn3wNUwTaN/YePq8Bb
	d7NuSEmwwIxbXB1JJ366LG2vtWnp0xOmJ9hmX9yq+yCHDL1iF5rsS2VOsI2rYQSLwKs9EMaCA8u
	4/4xpZLCfjxV7WD6610QYOjqEQdVgn9zAHlzZbcX0hWvqatuCpVygvX13IX3f7zKQGbYfwaLTPb
	qiVxrZKHEog==
X-Received: by 2002:a05:6512:108d:b0:5c1:597d:aa93 with SMTP id 2adb3069b0e04-5c386170899mr221866e87.24.1796366067554;
        Thu, 03 Dec 2026 22:34:27 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ad2adsm4446611fa.26.2026.12.03.22.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:34:25 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	=?UTF-8?q?Micha=C5=82=20Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] platform/asus: Add driver for ASUS Transformer's Dock
Date: Fri,  4 Dec 2026 08:34:12 +0200
Message-ID: <20261204063414.63617-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The ASUS Transformer dock used by Tegra-based devices has an extended I2C
bus where certain devices are hot-pluggable and their presence
is indicated by a GPIO line. The set of hot-pluggable devices must be
predetermined and static.

Tegra20 and Tegra30 Transformers have EC and dockram clients on this line,
while TF600T and Tegra114 Transformers have hid-over-i2c keyboard,
touchpad and EC here.

I have tried to submit this patch in more generic way, but I was rejected.
More details: https://lore.kernel.org/lkml/20251013060018.43851-1-clamor95@gmail.com/

---
Changes in v2:
- schema moved to connector
- added i2c child node into schema to describe i2c-controller part
- added port node to link to tegra USB controller
- added usb node to describe usb-controller part (hub, card-reader)
- added connector nodes
- added I2C and ARCH_TEGRA depencency in Kconfig
- switched parent->algo->* with __i2c_transfer() and __i2c_smbus_xfer()
- added gpiod_get_value_cansleep() check in interrupt handler
- fixed parent_np and parent checks in the probe
- switched of_find_i2c_adapter_by_node() > of_get_i2c_adapter_by_node()
- added gpiod_to_irq() chech in the probe
- added i2c-device parsing from dedicated i2c node
---

Michał Mirosław (1):
  platform/asus: Add driver for ASUS Transformer's Dock of Tegra based
    devices

Svyatoslav Ryhel (1):
  dt-bindings: connector: Document ASUS Transformer's Dock

 .../connector/asus,transformer-dock.yaml      | 171 +++++++++++
 drivers/platform/asus/Kconfig                 |  12 +
 drivers/platform/asus/Makefile                |   1 +
 drivers/platform/asus/asus-transformer-dock.c | 282 ++++++++++++++++++
 4 files changed, 466 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/connector/asus,transformer-dock.yaml
 create mode 100644 drivers/platform/asus/asus-transformer-dock.c

-- 
2.53.0

