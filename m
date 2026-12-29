Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544650;
	b=GxubFJSoNZR0d2WQRAU9tWfiL+xawuvcjev3vOwt9ILvxsl3AfNSnhHvJSaupUQF9Dya
	 p2fbWIS1y6342Oo7Ja/qlERvQ8JZptp4slWFS/I51/Xj8LpCikPmuVy/ExdyHez6Ax7t+
	 apfj+m8KwfabJgWaF6qkhP88+fjZZqXwLIUC8cmt4ne7fnaVNtoBaZdtKi+ZesYJC5eZY
	 3+wxjN7lUoTh+zOz4D+xiQLVy5BKflTeheI9T/F6Wye93SJ7VbN4JxUA5nP9SYiwj6OrY
	 uG8AKx9sXjvMW5Vpa8jchs8NjO54bHgBL4qUBYdSZSqwoKqsK8BwPfvoTlgPTrmbXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
	b=yZBOTfhFh4PUZLArOyGv6OcXj0ZTml71lKHPQdLo9oqSqm8zqsPi2NsaPRz+lBCHdfpk
	 ACQExPbfq6BHvUczOe3HOx2tdrSqVyNKjEEK41TSawPm6aNNi15oq4CiVhEgDE5uUzXiz
	 Wi96rr2tLCKylDhuzWgv6vPymnP2OuOjXSulHDxDXrrgJGWKRnzQij2d3DcXpQ3LSffCa
	 cNoB9XGtQLbLGPxcW1qzcWOc3j/Nq24P11qPGjqxbJrrxfZY3oyCnL/qC+5rYlzAuot6C
	 6KXtOq6GZeEWSJy5GreDQ+EHz6uuqLKUutV3kpMN45AzCuaqirqG8XQcC+iDHisRcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eXSEmFKZ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90394606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90394606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eXSEmFKZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so40859775e9.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544647; x=1799149447; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=eXSEmFKZHtoTa6LsNofOno8V0NKGF1HjeI8hxw31HDYtpUjdreX4D9e55dPEo79001
         zciWlZtHBsypuGXrTyv3dFCE6c5YTyVq2kwHaqZAaZ7FxrHZNzm0xMlCgx8vrktiCmYV
         Wddzno0PviPigtfneZwt4mja+Hj0sW4BO0BhKESqAYv0Bhqj/lLaZVFwg+uCw/jRn2+j
         QMGDQ0t5jXY4v2Xfzf0ON8UoD8nxvaFeky/ZtDqE87Bz9lV5YahjIcHc58JI9T/UmxVQ
         5okPC5hjDrpDep1ck+WOCZmUWh3AgCWfgvFyc239q5006uwlB+Vn1Xq2ldaEU1vg7xsK
         SZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544647; x=1799149447;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=A3B4EvYv7LL8+5ZDTC7IRSOlqF10ZkWma1GyGs+4LBAKh0GxynJL0Z+b1eouRAxD9X
         CYA+FG32ACb7w1G/Q33pvjw9x5nCftHY/1cs8uiT+se9OE3w3brUpRmHz3NEKgXpVmSu
         KUe+RBS8VZ4y/ukFdEzYszdzbJEmv8SBLB5DyXlzW8wBd05QbfmuQO/kVg72imcUsRFK
         2HLE9SWoXadoDLJ0UDahkQ61S9YzrDC0EDcDxKR1WvfpDVCp0ulfJmrjitZ2kClIG8r+
         LqJIlLq8zmhTA5StHX3Uf2CckX7uh4pWKhQeryVp3PpZA+Lx3O0ZnJ0rvh3RrcJhSOfh
         HLAg==
X-Forwarded-Encrypted: i=1; AL+hErFEcIIKXpSftNrLTGjXbTzFsuAvcuJJ+Q4RKpgAxnvt12EKHSY4mKQcnCDt43at8ATe0XPHGjcerGr8@vger.kernel.org
X-Gm-Message-State: AB4q+uH8uA5yLZvTd3IZS+GIAvKmXoKZkRTzBanoIXIkzCMNnsQ6SGV5
	R6Upepr8474HjE6CguHfwALW17Y1BuTYub8MSeGwP+QvJQIG9CfVUb1DQcD7gZ8prLU=
X-Gm-Gg: AZFdTZdfcfNDQQsrsklgdzmBtbyGfF70E3oNZ/TFzxY2lIdvzN4U6GOrNc/H3FZuMAT
	lepdl8pGEN+LEnOleHGZquJjPd0Tmy59/bwl06vEDiJtJKlgHqUe2/ClT8pWtfeOkULicLoTiXK
	yYhRdepSHWmvAqeu7cEb0IuLmA4XmDP35Lt0uaNJG/q+jr7BZVVU3oHt/NYUSrAUD47uzsX2u+9
	laHOZJLIcCE/mffbP/H8+jzVoACq9eN7WQNv2ubzCbLzdQi+vrGFsrw8Pi/783QiUd6KalN2F2k
	oF5sgCBJfGuyJAosY/jxjZ7/7hYlNM3J6VE/aKa4MsfLIPCU+Yrg93WFWOtxzo5wqPFXMIrOGk/
	pHrH2N71yjyX/kzGG2u7MEf/u4FakxEe/dnw1ObUavB+C79Wp0xe7gifn/ELoUC5tM6X+/QfDhh
	Jcbs0RCsZDaM3yzql7XNA4HcJ+FgAv5/XjgTftgO4ILqYTQ7aq/54cmZu8/dimoQxdzrvAbKQSg
	Z85OXox9df6ZmqWKTL/Aj4Lsp2VE0DdMGPlqa4vOdMTxdaKsH6fwO77Y+PA6COX/uvtK/+HGSWH
	NtgVobwcCgkQ5CbjNrZQe5YyMXocbkmF4kLoQKjznfCpfhLuC+Rv9zK7z7ScA81VRLJAAmqa/st
	3hsjQGpjtPGxF9WLPRkCL9NguxA/7sXJkVJpODYJadF4BaJLF9OryqJB3BbQAXZi8pXJpvlFiAf
	PfRUk=
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr267959885e9.22.1798544646899;
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/2] Add Amlogic S7 audio clock controller
Date: Tue, 29 Dec 2026 12:44:03 +0100
Message-Id: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBG4avIrB0wEWLxKsWFJn/r1KIloyKId
 zfV5bd4bydFFCjV2U4Rq6hMY4LJM/J9O77BEpLJFtYZaxxrxe0SZGL/Hdh1D4cAW/gSlJJfxEu
 2a/dsbuvSfeDn/4OO4wTvrD6+cAAAAA==
X-Change-ID: 20261216-s7-audio-clk-6b86ede20c3e
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

This series adds the audio clock controller of the Amlogic S7 SoC
family (S905Y5, S805X3).

It derives from the S4 one, without the clocks of the blocks S7 lacks
(PDM, eARC RX and a few others) and without the audio top clock
selection: its gates run from the bus clock, as on AXG and G12A.

---
Carlo Caione (2):
      dt-bindings: clock: meson: Add S7 audio clock controller
      clk: amlogic: axg-audio: Add S7 support

 .../bindings/clock/amlogic,axg-audio-clkc.yaml     |   3 +
 drivers/clk/meson/axg-audio.c                      | 134 +++++++++++++++++++++
 2 files changed, 137 insertions(+)
---
base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
change-id: 20261216-s7-audio-clk-6b86ede20c3e

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>

