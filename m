Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535803;
	b=nCMEzP2tnltExci7T2P4BgjgqEueBINx+HZKugss7eLHGPzhM5vD5Vx3sE+GhF0c5rQo
	 jVHTThWyO/baL2ShIK6uYWidPwiwFVOyMampogP/A/emQMs42RAtmFxyT25m1AowCzujw
	 16iSQetWWcGRRvHaRwM7CwcOMvUyu3Jyo3FdI7fGFH9sPA/6rZXhnfONDrz3BysrhHKFy
	 GcR05HPkEHEjbyHZWahyBk25dk116OO9sfUxYb8aNjSzarcofl8HKkU350qAWnhEB1rDa
	 6EiOn+zBADOMddTsiz6ylsPPCL0PXcmiJGh7Dy3YsUH7Tmwrziy0NvL8WxFG1crY2jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
	b=DwgZafh2G1Pgj/dw8DGqp6Nd4E9qtNKkSvakDi+1LMPHzhV+3hlZW52hgDd1oJrwP8cI
	 B+CXEaWVwvmVWdkZ6R2M3Q/AWgpSexuUEzvAiOOLHHPRDI2gTdM967CxeQPzUKQ4XQ1Mq
	 7alOLszd4V2/son4HK+nkPc5UEiqCo+WH7LF2YNecFY7yuZTPW5KLAgMcUgtHZkTWcZQZ
	 UstsE0ijNpDpLzkSqFWTAoO44dLix1qj3VatxY6HweaXCf/9hfpEUBrSZ3ixRAUhUTYXX
	 CTMjo5Sdw5yynqHfUE8SWOCkJhDtLNhOK1cvn2+phEuh8A73wZ/ORVZsk2W43qFUy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj9F9Fa;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6DA606A6B2
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D6DA606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj9F9Fa
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1348273a12.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535798; x=1798140598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=Cjj9F9FanYlikzG3X06yGWzCpROAYeOeiOAykfvcHnwrG34iOEZlR+7w/ALV6XmjBL
         oaS/Bz43RYIGuzOPF27BHU0OI9IyMb53mZ6e70J6wM7bCkPOtobUco8M5K71hLqkjwob
         4lCjaVnwyx0PGd4RMMcl4H8GqM2FXNWXVJCevjF6IJLxeXGBJp/reS2BGTrcSeo1Ylw5
         z+rpSFHv02D0Iqb1OaIExd09TPkmIojrXfonmO92ceJ2qzYQbQRMwdQjjA0JNPnMilq9
         efRLzRjAhpk5r3/PjgBEZJDey3fz6p3MAyJQYaZtCPwh6EzMpu7XJuBIJMDnE8HPpaBd
         BPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535798; x=1798140598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=qBeW2BLzl6eXHGiokaKSwqwFDKES2MUlrCAWSGls+7ytMiKyWyuqhlXMM+jUBjPeck
         FVW+zNDXWJgK9QKFrojl96PW+HU65Q3VOKQQbTsCyqWS6iCFjuXHJRWtnek9F50adTkW
         4xpbh2VpSBie+tGQYIYzQGSY/YfVYdJnovbIh01TsuCKPXBcZz2FSrrvR4IPRqEMPpXi
         xl5qHMCFp/XzSMIF9jXaxqAUCTBdhktRNrXnKPV5s9WFeXtmT0RnRHm7lKD7ysBdjnGe
         xeXK59vQ8xpYK++grDXeEFVVcCojzb1E/unJ/kXFuKdAzaVJYB0lWntXQ0Vc27Wo7YT0
         W5ow==
X-Forwarded-Encrypted: i=1; AL+hErFAPuFdeua3KxzXqBrffmisZShBCjWs8dGj1oEQn6WEGXpbL6lEzHxAh5UKGTI1PyOqQyl4qETtVOk4@vger.kernel.org
X-Gm-Message-State: AB4q+uFtqbOob1YQ5n2Er1mMcg0AHYfXBx+sbJOx0MQuF8m0yiR8QoEV
	h2bZn0PsLCqitRZVlkPPTUowuFQ+BKbal7E7Fn4UUzUjBoF2E3MB+5AG
X-Gm-Gg: AZFdTZd+ozLns1XnPkm32r7Xu/O3GT6QaMc03JGxBcx8HXepjbgXk+gSePPyQv7GZV3
	6pXqRo7Yk9Xvk2QqHqVkYzxvPam65k41TE1YyRFB6vkE7Et2cVAZo5IfcX0mPUTXnjC/Aa5NCjH
	9XuGvEeBHST7wTYhsFkC+sTmLhECsXm32cg3OIqK0aWC3Vrvub1W6ZkdhW5YBbB3MkkfeckVoAe
	De2383Y/W5ZvDzI+h043/np4NwdhFs0jhPDl+m/aIeZo81akHqFbEt7xCTlSzkEJurAVAumsUjN
	eW7DCgcRE7bTiH8lebsrc8DgzWg0atfy/0A+Z4pb3eJuytUXCQeAUbrj2qQNuNhZePmpLRU83Zo
	RV3UH7m102RHQITfGJIinCzuw1qUxlI9teRj4UYY/GSw9CNXCvFKvB1Pgng73thfFFjMKtMEN4I
	IHEhPoXjw3+YNFCQ0QxghNZLHDD97uY/HwfvEa3CB+Xf38Hctqf0R1SnpGmn9uxMNv5hPOD6y5s
	MfoLxq8+DAhR6QFOggr1tQ3KqecY3M5he7cAEfe28VXDVH9fgCqzNwGelKOD56vbtyPMxM7AueG
	KyUaKONSZbWu88lgkgiSz7b9GI3ygqgltuf5WyHDV2459Td6b45j9ygeIjXNv/zdJh0tmMx8wF3
	EcVpfjF4b5e9FxH70ouQe9/o9hcULxU6DBy7ywruy6VPcupuD//WUMu5JtVm7kZ7mdZ6tiBZfWB
	u6+JuYLVI=
X-Received: by 2002:a05:6402:1e93:b0:6bd:304c:688f with SMTP id 4fb4d7f45d1cf-6cb3548300amr1819828a12.8.1797535797584;
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 0/2] usb: xhci / MT7621: optimize USB 3.0 throughput and latency
Date: Thu, 17 Dec 2026 22:30:24 +0300
Message-ID: <20261217193026.24565-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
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

This series optimizes USB 3.0 (xHCI) throughput and latency on MediaTek
MT7621 SoCs without changing compilation flags, disabling features, or
altering block device max_sectors:

1. Avoid two redundant uncached MMIO reads of the ERDP register in
   xhci_update_erst_dequeue() whenever clear_ehb is true (every xHCI
   interrupt handler exit).
2. Set imod-interval-ns = <0> on the MT7621 xHCI DT node, eliminating
   the 40 us hardware interrupt moderation delay per IRQ (due to MTK's
   8x IMOD tick) that stalls synchronous USB 3.0 Mass Storage (BOT)
   command/data/status phases.

Tested on a Xiaomi Mi Router 3G v1 (MT7621) with a 64 GB USB 3.1 flash
drive (SuperSpeed BOT, O_DIRECT):
  - Raw sequential read (256 MiB, bs=1M): 103.16 -> 114.41 MB/s (+10.9%)
  - Direct file read (256 MiB, bs=1M):    111.30 -> 116.93 MB/s (+5.1%)
  - Direct file read (64 MiB, bs=64k):     59.83 ->  98.13 MB/s (+64.0%)
  - Direct file read (16 MiB, bs=4k):       8.76 ->  13.39 MB/s (+52.9%)
  - Direct file write (256 MiB, bs=1M):    58.61 ->  77.16 MB/s (+31.6%, 1st run)
  - Direct file write (64 MiB, bs=64k):    12.20 ->  19.65 MB/s (+61.1%, 1st run)

Herman Semenoff (2):
  usb: xhci: avoid unnecessary ERDP register read when clearing EHB
  MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0

 arch/mips/boot/dts/ralink/mt7621.dtsi | 2 ++
 drivers/usb/host/xhci-ring.c          | 8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

-- 
2.55.0

