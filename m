Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391725;
	b=2Gdqro9rFKf73KnDkj8oBzyu328FXgMxcoqjSWRffd/7kMo62sHCNlkD8QxYR8dk6EDb
	 XqyFZr7apfLEJxxnvRdRn7H4Q4NJNfOhC6B7bfscsvSfGFAP/iQvzD0D+1p2mQpsKvOH3
	 gG9h3F9GuduMb/gU21jjfb3buiPXvY1fmECXlHrAty10vIHB25yugcL5VOodT+GTPvyO3
	 7gJfMCUICsDCJ1+eTT41Ttd3Xi/gPlj62StVup2u7dXkTJS7jLk3CKvMIQgKvwSrbZeHt
	 147U5J7+MYZME93PhJR2ZJ8uzMzWxSXtAXCyOMvANO4nlhC5BjdLipCdpApOZkw165Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
	b=gr683EmtYpQHJrqmlUZ/Cma14n9sipFOgb3ZsbOYPfK8CetWCmbpHaGVrETvHGhRCB+/
	 XC3fHx77fpP3UrMvEoT4CZzvCOiTvD9Ch3e65hCHTsdimj7J6w35lNQJ8TVTF2h30VI9n
	 M+bZZ9zfp3+vywWAiVERoCY6GHoQewK1h8wcYV1jE9tiXO4wWYzH0zmsrPGmewqR9Fm5T
	 voeHECJxrgJKp8dtNt/yoNe0buU9/DOPfuyuPBtclRDLqiIcWVjsr4n85xzx+fc/uxdDV
	 7u4g7KJObVJYwAi+fRroRQc/UOe0hgpzl3WB20zpuOxfhgssSXNCJHBaAT7tahmK9/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dnk7/xPi";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7C3606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B7C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnk7/xPi
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2f59de176so990495b3a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391725; x=1797996525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
        b=dnk7/xPiLHO2D+3VphthExYQETJWVQY8wFN1dbZUk2lXM6ROOb/+a4VE6d3+4yYEwv
         5A8vD1U8TWwugcSqYHBUzp9kPgeonwrCv21x2Dt0rxQ15lWsweC7z4ZvuOAdWDSpbVtI
         IcD++USKKRC3/YG/WnYuEF4QAdH4+B+QX7+4nv3Vf1YYiL+NDu75xZHDl2JKu5dUfgYU
         RZ4xUcc2/qKDWcNmn+EeP/fWJUfphcYKuBG/0imygEd9RmF5GVzLz6Vpcq0wRmF5c0sH
         5Rx6bqDAEhb3rTIm3AQGpKgjCklKtdBNBvIGYI7WmmwEPR6dcWZbDDjN9yofTxUBn40y
         Jy1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391725; x=1797996525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
        b=1bTLr7aQ98pVzoI+pR0mG2RfujvoLIDZr6D1T2sQiM3T2lHG6jw0FtFqiLst2awEE+
         Fdwyoq3j6hjag6vcFeI863Cyk90ezDXtbx5md+xqcJQt/7phyKnuGuYFw5TxB/8C5N/t
         FLAsvVavmHqVA0xXMuIxnPo12vc9cCUqCRiyX5B4J7ITHe94swMGKcwlyhrE2ups9r43
         M3oEEz0E1KJGmkSSlhoio0EOpCZnuCEmq5yjbdtdS1tqChKqYu8YkBu5lRzj+VtOTbMl
         pM2/6mZYgYrq4GFMS6crto4otv/Lbq+lW2KHs3OBrIb/Sk8kTcyNykc+m4DrYaJuzNqg
         LYHw==
X-Forwarded-Encrypted: i=1; AL+hErG1+i9rjQAyb9ts2Sz1MVLRbmioMhPGHO1BepAQlev6/VVmNTA1xUIKpjNEMk1qMD6DsvhdFgnERs9K@vger.kernel.org
X-Gm-Message-State: AB4q+uFT7HBd71m2SHnEAg8Cg6LP7TLAztHEh8gRZOLnQST0UNNgS9i1
	sZBPEI4prI8xvelMX4aKHN3AZPf5mhlEj/DtLo3ksF+rkIc/hueBKuE18JUflQ==
X-Gm-Gg: AZFdTZe5/xoX1/SsTFVqr9Z8nOrbH2sp0AyzouCturF/tf6s7ZnEDTNJl1ijCgcNNGL
	jTNwfsLeqx4ktf1FDqj6juXKyrK3vmJNrnoCAG40fuFgLtsDpviLyG9rm1i+W4WpolT2MEsXNBW
	gLA/Z3Y/5A/1okfk16u86hvtHqrBJ/udpi/xAVbNXR2LbOrqlWlbYMFnzPnnTe5vmUiXDA3ujuM
	RbR77PBcsja/QtRpG7WYTtgN5e5dhrEuyEog1Lsaw82+Y5I+rHeD3A03K5ykCPOl1vNKvOIeCAu
	y1ya35MKUD86GsSeexHOW+O6GU1yWlXjSbbzsTGtJOExDkY1VPM4B9duShznPpTDBXy6Pl1IBx7
	Zn4AhXYbUqX0DJ2n0sRB8nAPyS/A5ZgXP70guQIjPwMdXCR+RnyYfqbs0v1zGI6cbsPH/PAFZYO
	Z7oQl5MXKfkxZxuSGMnbSITwmB6lU5K6hbJTS0qLHDCLDZyMCFwNyIJpYz9GaCw5cHRWlhsWpwl
	MjxtZ2rsP65d0O1lG1gm86P4AoWGGsovClonmRK1FuHewjxbMPryAN3MJNoWbD2ZeQ23IpQpKWa
	4DtfRc0qkYhUz0HoCJtZF7P5yjYcZ0QFdXXk74H4l2gZDCEW11fo9HMmVVdTOPacc9u4
X-Received: by 2002:a05:6a00:194b:b0:8e3:beab:f56e with SMTP id d2e1a72fcca58-8f0a3fc80f8mr752314b3a.37.1797391724600;
        Tue, 15 Dec 2026 19:28:44 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:44 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 0/2] ASPEED AST2600 SWVIC mailbox support
Date: Wed, 16 Dec 2026 08:58:16 +0530
Message-ID: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The AST2600 software interrupt controller (SWVIC) provides fifteen
bidirectional doorbells between the Cortex-A7 and Cortex-M3. It has
no payload buffer or separate transmit-completion interrupt. The
receiver clears the pending bit, which lets the mailbox framework
detect completion by polling. Clients can use the doorbells without
accessing the controller registers directly.

The aspeed-g6.dtsi node and the SSP remoteproc consumer will follow
in a separate series.

On Linux 7.4-rc6, the prior revision passed ARM and ARM64 COMPILE_TEST
driver-object builds with W=1. The binding and compiled example
passed targeted schema validation. The final driver edits are
pending build verification.

A separate B650D4U lab implementation on AST2600 A3 verified both
directions of channels 0 and 1 (GIC SPIs 182 and 183).

AI assisted with driver revisions and patch text. The submitter ran the hardware tests.

Prasanth Kumar Padarthi (2):
  dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
  mailbox: Add ASPEED AST2600 SWVIC driver

 .../mailbox/aspeed,ast2600-swvic.yaml         |  63 +++++++
 drivers/mailbox/Kconfig                       |  12 ++
 drivers/mailbox/Makefile                      |   1 +
 drivers/mailbox/aspeed-swvic.c                | 168 ++++++++++++++++++
 4 files changed, 244 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
 create mode 100644 drivers/mailbox/aspeed-swvic.c


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.47.3

