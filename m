Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287646;
	b=NO7ovs2m2gUQJhgwfR1OHvhzEx1b6xfRmt5j7WGOrDbG1HeCGPIRCtPONQGvblKHdPt3
	 yIuUGIwGuVaMvMjRT4IbdirYwP/ehp5Tmkc/Er12pU8/eiKXdGLzHKV8AfNUICO0TxlcW
	 Cfo50nh8D5Ny8MgES4+JMTQYubwkHXL7F87pJb6x/jGkU6HN2cGifUUpJWlVV+xniIWda
	 bwJJK8GEHza+X9Shg9hSBcOqWWzWJDR8VWu6Ev9uM9HnUft55dhL2dRbcJP0gkel/TOUY
	 EcT87rG0twwxZZ+IhAI1cdPlEcaA25jgF6fliRI6gXiwYQ/xSxxkyeCAj3fe5uZfkgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=usF5ubaNS2XVS1O/Mca03dwlLUHIniHKYcrJ0L0yF0I=;
	b=FYr8JErQfV9HffmOMYTSqoWzxUISaIII09h06tsBFSd0brfJha1OHIgS/kUdvMsmYIB/
	 U63ZpzaYGS5bzojnbljZDEQ9BgBNe8lfhwPKi6bPW7BurhQ63B+/EbCM5YuzgIgYYLJzi
	 comGwq94DzzjMYs/wpJlrvVTl0s9vN5Uw5JoZxO/kaCr5LVRlgjGvK8AF/wocDzu1oPGU
	 hMiXIBVKIeLkQMku7jxlkes9VdfXMZE1hmITs4Z3b07wScvrcCa1Lts6viNeHj5bb4sjI
	 8WDqBtURhwlA11BUIoJHb9yIbMfyjYjpRbKVKjpQlBqxJzQimcinZ4JbQA/SG33b7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNWa6Jc;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F02606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNWa6Jc
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so8983873a12.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287645; x=1796892445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=usF5ubaNS2XVS1O/Mca03dwlLUHIniHKYcrJ0L0yF0I=;
        b=UpNWa6Jc6KzjPvLOGJsEIN97x3unEJ7mwYX189zsqpcM7nCLRRLKQt+i91ajY0wNxc
         wchGysHEI49y8E4vNGWL7HeKwmHyWKXrSppPp4Zty3w1t1izD04Om+Wkd4OwJe4XxW40
         9qlLNdkiTbMJUz9P5nYkkpflSFUli75kfFqqJ2Df1Nsm2ZVX/ABUrv6y0ckbYplO2xUK
         F4z9JSBERXtAsLl4dtQw09mUR0vXQDUbFzaqASLVyKSNsmvIGxB0zf6NkjHDGiaBlIKj
         aEcL+GgWQpRfmr1L/KpC/a8h9OS62oaETJWf1OOWMCMbxrYtelaAU5f8EDJnuhMK1//d
         kiIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287645; x=1796892445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usF5ubaNS2XVS1O/Mca03dwlLUHIniHKYcrJ0L0yF0I=;
        b=k9yEsvpcPJDQL9RkxvyIJ6NXWurMCFN54d/S3Kzs8eYAOJ+V3mbHtghopkgfz0erbI
         1CIV5F0sw9w+c0PORXSx40FNGWqfWikO4lBL9FanF0JLXtErlKzyQHcuBVfj+UEWtcw5
         p3L93EHKrFOomujke9MgP5K9Q7RDmvAVKt1LxjgDvE6DEpJUPxO5NgxvtidvunG94stD
         VSU+yV2ARnOFypQ72tNIp1YjPxt5h3ZKgvSTHHNcT8FBkgCmS2+GMEO4IrzN7LByTeFv
         SObt48ftbr7bDfCWC3GSVcQry7QJrgZwzijUOnRDHhbI75xjmuvLymGCnYftm3/EvQ+Q
         zoWQ==
X-Gm-Message-State: APuU4Z+R0tHtV0a4SG9HYVDBAHMBnI+0irYkaE288yV3nFh1WyqTUCk2
	xDQBRdwFgOQCZrUEhWeFWFOgajLgXWgNlyY5bRnna8AaLRwx9eRkkdn5
X-Gm-Gg: AZFdTZfF0uEI7lS1i+cRArJ6X7ZVD6gSXTPRbIA/D+c+xpeH6evdIaHw6PnnDWZVgi4
	p49CYgN2JZPcSxo9hHLTauHSLt/+nXx8fpvxVX9ktRjhPL+HrjI9jZIny5RYxg3pHsI85YQqphV
	30u1kzpX++tsYB5SCfHNDwpayFrK3TW9yJCdr2P9/6mHDY8Qv77/pzNRJuocjOh5igAsluBU4dm
	5lmcH9Tv+wtg42t8sDkPo8DpbBt5XJ7Re5BXkFB0Azhaby2O+5KyZX6Sxgq0y1HbDgWhFfhEhdo
	Q+yF8Ww/MyJ2G27tyrHKWQDKij3PNIx1a+0b8MtDrVJ8ImgNT5rzsYByxa5TI864HmF9nBCoMdk
	MSkompb0sVUsB/X37IujlsxJ225e2/3gBVS2fOp3+jIL3xOdj7hIN8hFrTdf8qz6rTJNCt9Ta0r
	+2J2klN4WeIDwZp4BvjMlm2c2AbdYykYsK6sS1qM7ZVJHN9puGWycsDJ/Xr3dgserrPbs+uu6Gl
	NklU9/XrVIqVwLiJE9qC7ihyWNATTVPZ9RJhuR6bC9U9bc9KhUmhdmou5QyR1npP0HvboxOFMkj
	bSAOB3hYmTGscM49AoKMJG808GwqRAGYJAMGH6rWDNYKQxwnK4BPYzEz7AJBnvUDdOS9a+H/tAk
	FNbtg8rD7dZwfhQNOGvhUxwHbHUZhYuSC
X-Received: by 2002:a17:90b:5109:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b41c956568mr43067738a91.50.1796287644709;
        Thu, 03 Dec 2026 00:47:24 -0800 (PST)
Received: from cs00-MS-7C09.. (2001-b400-e350-ead7-f2f8-9ae3-fb38-7c5e.emome-ip6.hinet.net. [2001:b400:e350:ead7:f2f8:9ae3:fb38:7c5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm3237475a91.9.2026.12.03.00.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:24 -0800 (PST)
From: hsyemail2@gmail.com
X-Google-Original-From: syhuang3@nuvoton.com
To: Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: [PATCH v1 0/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
Date: Thu,  3 Dec 2026 16:46:33 +0800
Message-ID: <20261203084635.5694-1-syhuang3@nuvoton.com>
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

From: Sheng-Yuan Huang <syhuang3@nuvoton.com>

Add support for the Nuvoton NCT7719W, a temperature sensor with one
local and two remote channels.

The first patch updates the Device Tree binding. The second adds
driver support and updates the hwmon documentation.

Sheng-Yuan Huang (2):
  dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
  hwmon: (tmp401) Add support for Nuvoton NCT7719W

 .../devicetree/bindings/hwmon/ti,tmp401.yaml  |  27 ++-
 Documentation/hwmon/tmp401.rst                |  14 ++
 drivers/hwmon/tmp401.c                        | 213 ++++++++++++++++--
 3 files changed, 227 insertions(+), 27 deletions(-)

-- 
2.43.0

