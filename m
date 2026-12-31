Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726501;
	b=CN+si5212bgeBdPkNlEVsTmAGCh7JYJtx9xrjikBCgyzRYtbNsoJOy+A2wWcB3/HM1LQ
	 M5SOocFFjIK0p/lPJhF0xawuBSlxuXQZWiWHhwkSor+nd7R6Wv/JUFHSqe26ukQGGmMqU
	 4I5QewerGBg6YTlXYzRXw1zLLiqlVv2qwgkG8v8XOFx8B2MJa5Bp0+DD8hvBlXZmPTtba
	 7/1wMC+xXOsPGX02Xj3NtVcUbFrXiWAwOOmZROPlmZUjw+rRtKHj2NhwhiNScf7zWfOxz
	 1LXT15P3Nyc7kuLQFXRJPPLdbMGGzMNLHz4h47JlOIpWXFJem15l8E2xh1E7Wf4UXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
	b=SlXevMua47ZXZGInwUdGHQZz43EODHJLYvyozP3O4CkfqTkL684GPPmZXPmcIZpG7uIU
	 ZHBX6VavWgCxpPLpZYztLCmzLvBxPKxQFzA4AOeCKYRKSqRgtWXofwNNyvZAOBOXvsbSj
	 sD7zifol4PVWUNC8V9qPbchTsTUU5WSjM+1IYzZwYgWm3KcOa0KlK+bcS1xzZlW4GIg+m
	 U310L1aY8UytJvMvhKkT7yCwNMEAwMNn57gDufZCqyp81wNtMFrKFumRqh1F9ChYupiLC
	 dUgd2B/ZBUqooE4hn+7EdNhjArszqJypH/IowfEkB69vZc8lad+XshcAtXpjUnKWWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK5x2Xec;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB0F606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB0F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK5x2Xec
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3712607a91.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726500; x=1799331300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
        b=zK5x2XecHqGrz5Mo3FE6Gv0KWXYl3KmSwv5kfkO5oqX26Os/no6huu72vSTG6E5XQ2
         tUSuxIF4Wb2ykjK+NfxJl5cLZSTVDPT+dWcdr7+OdLDpr0ytaFZZAWaxtNNWH8uu6Dez
         hkyRa2LOBG3yzAQ/DvXEGkhMhmbcuHIE+B8FEo+1XjbbMdSGbGlq/4C8UBMUbqtd71us
         A0fF23tuqcFMPnEM+IGE8qycWNMKjUW9Kqde+KUIH5IzrdXfNH91CPquN+kVEcuYMM1E
         PUxWfYjjkplOCNb/rrdsuZCJBJ5KchJhJCY+rdKx7j+q9NGC3aZTRVktT3oEwOR1nlzu
         S2JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726500; x=1799331300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
        b=oU8O41iYiFmcAOjMIqxkOLWhqtqcr+iomaggb8xwZv8Y07ImfMMUot429FBm6d6lI3
         qekrYOM0RGCJMf44nF5VY8333FKUsmbnw+UKvH+Fg+IUdqJtYjbgtVmQ5Fqw0jKCSpUF
         /KprJYcRsjdq7Upv2rqV/D1eGbGTYL9WNW/uqUCcJhdjRFBT3WSVOSV3lKic9d5jlkR7
         Xf3S5Bd1fMgFtYIvyifMJcGj8ATo85FEWma59/okyEIUWjBUxdoIWMM/RLOgLuk9JpAA
         1TukeCrY7OMZ7jwV6XvNkZnGOQvzVezHD7lae9jagPdhP0/0fVb+02KkfE2//KwRp1Bz
         jvQg==
X-Gm-Message-State: AB4q+uHhhFy1e2lb6vFDw9p/lFCJcnHbPgvFKmExSV96SSiJFPDtdSTR
	vAgmMOlRLB/gWWb7cpecrokQnHdHqb8d1vZePCqhRq/clND62J9R4FEU
X-Gm-Gg: AZFdTZe9GoxHTZ7x6ErDIC+lVpKs6SSpg3ZGwK9ncHTlhM0t/YLGpcrXIbKlxV8UcBF
	+sPYvCIkpct7/2wl7X6c4U8i1gTtK5PUFKh0Hnlf1R/EIuDBVCzOOvnFCvpWAox/yQUMDBtMAg6
	8aE+VIdmdb7J31RDSZHphcWgF7UZ5igb7y0YJsgZFZrcQ6JXLZ/np8jeGTPvRCVJa9aFV8VF90q
	7KEI5JqWpXYk1ehPg8y4OPiss7CGsZnxL3+oQ7elI4i2yzTbkJGxaTtx1FO4XoNtjI3xA4eZEAY
	mzGpEdGXVoglbpi5tBiKUgQNvYKF1uHDPIpU+iVG3GcQhTJdWSnZ/5fOE8Uwecc7R+nO0Odr3oH
	tYNkPW68Y3YDmWdbW9gLXYH1ruZoph576QM40RVe29AEiRFQD8CiyRd0vRdb/9CLMtl+ie/8NvI
	r6bd41RF4fDbM7LYh9KuGL/VW2CqTUTbuh79lVwwHnCSrW2hBt67uIJvD94KhUZl12DhRZ591j/
	D+veOw5FrGpv1HTNM5winA5j63KSTgHxPyCSKI2EGHxyX/5QGT9HHLdjEUtIGlqWYTHIZMiD0bO
	5gA/3ZKXrDCdighAT4V7BCiyPM++wgpLVKYomaqET6YTcyoulPqukRfRj7Ucv0Zm/liTMQspVjO
	oeN75JtW29bIwrLI2J/qGdg2s2I2Br/YA3cxjorUKuf5r6w==
X-Received: by 2002:a17:90b:5210:b0:3bb:ec78:d09 with SMTP id 98e67ed59e1d1-3bbec783a45mr19302486a91.36.1798726500070;
        Thu, 31 Dec 2026 06:15:00 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm58087308a91.15.2026.12.31.06.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:14:59 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Subject: [PATCH v2 0/2] ARM: dts: aspeed: add Facebook Baliisland BMC
Date: Thu, 31 Dec 2026 22:12:52 +0800
Message-ID: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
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

This series adds device tree bindings and initial device tree support
for the Facebook Baliisland BMC platform based on the ASPEED AST2600 SoC.

Changes in v2:
- Patch 1/2: Add Acked-by from Krzysztof Kozlowski.
- Patch 2/2:
  - Drop redundant max-speed = <1000> on mac0 and clarify rgmii-rxid
    comment and commit message per Andrew Lunn's review.
  - Rename standby-power-regulator to generic regulator-1v8-standby.
  - Remove unused mac2 RMII3 node and conflicting GPIOC0/GPIOD3 names.
  - Switch i2c1-i2c15 clock-frequency to bus-frequency for i2c-aspeed.
  - Add mctp-controller on i2c4 CX8 NIC mux child buses.
  - Drop idle-state = <1> on i2c-mux-pdb to avoid mid-transfer NACK on
    downstream linking board CPLD.
  - Add linking board LTC4287 HSC (0x46, 100 uOhm), FRU EEPROM (0x56),
    and two Delta Q54SW120A7 bricks (0x65, 0x66) under i2c_pdb_linking.
  - Relocate fan board and linking board I2C aliases from i2c20-25 to
    i2c60-65.

Link to v1: https://lore.kernel.org/all/20261211102821.1874867-1-peteryin.openbmc@gmail.com/

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>

Peter Yin (2):
  dt-bindings: arm: aspeed: add Facebook Baliisland BMC
  ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-facebook-baliisland.dts | 1245 +++++++++++++++++
 3 files changed, 1247 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts

-- 
2.43.0

