Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392240;
	b=ObVUSrKemwZkZIvfF9c95PeQfVbxn8MnwtB0Mhwiu6fHvBkg+viX1KugLmv3J1YoHjpO
	 DEZe//NW50MnMo59u+s+24SqQQ/iccOUcWUJgqi4oNZ6UCa7IMzSRPQME4fQ41v350U5V
	 4zmRXPhlVMSAzGriYjkVFGsyWN9w/aSg2x8675YYmVSrMU024597gnFJ9gweSVmi87y2Q
	 hpJe1Kmf5KyCOSSQECYHDe0g3j6uvJK7I/3dSbRK4b8qu9V3uFQRODhLF7jLb4d4m08Wr
	 MTJvskP+0nBDocPFIZZAuSAdKbwCn8J1m+2Fech2JWKUzc+iEbVCDLmndNKRItzge3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
	b=mJyb7sniFRnb6X7bVQZEw/4rLiyWdkL/iTqMc+sllli6gvj8FbwV7GCk02pkgx0nGByh
	 HzIBTeHfy/Ip017nkrsYM/26e6jiqoaUqIh9U9wWmdTxIcJ1w2i6KXzxdX/lSZZ21DGkr
	 YPWASTSUgjv80Jg+jhro6H1Hjj2Tm+ApwCzxpLsPXHoy6rJZHX1TD/WswWbxCw65b+Z4y
	 e1wsNf8aoR7oeqgHS5/YCIwbIEd00LoqI6sxOac7BCOUHoivw/A6jjDTGISgH3l0eqx+E
	 sCskqwQY1TopGr63hHi28yMn5mVXL480vwtcN9XHg1TyQYJSf+SOlLcCa7n9WO0CPqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvkGIhDt;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0807D606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0807D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvkGIhDt
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso871065a91.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392239; x=1797997039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=PvkGIhDtjjS5/ky+ftK3fg+1f1I+lnwqc+OSNnO9URmUZ95zIXeDBYGDkkhE0M8aY1
         ydXc/burYF9LTMK0MM8X0b++jYTfGxCbN/8WO2YKs4+fReoGH76E9iFtSEhZn+vMR8MP
         /hjswe9IrlB4LNsUzq+zgZNW1pB6FXuVeEeUqZSIwJr/hek2FM6ad8anE/7Zcfr+zh/I
         L6aY5BqYnAAEZmXzM8I2A3Kr1TBlYIPBYtx2CvItpr/rAIWNVbmFcs3V7Jc4qZMQnhEo
         FHUl1GA+ghd/rhNZbv1MhwibETYjLdlOoUV3gmp3/VhwlC9ciGe2GbWd/20GFQ/0RL7E
         ZiiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392239; x=1797997039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=GMSdqdAvmG2xZYGhCTorc7e4ArjdUhhwK3ZIJ7uovnCTtDIsxdpj7vZW0QBTe8rLna
         Wh6rj8sfvhCphQje0UF6q3u+UhlDlHWrx+FB39cA+gE5+cpJbQe3OsRLa32jNvWM0+S9
         PQAUGJ76fqmwDWnxfDYgQTmhJGAk2UTEsHbKjznL72oUbn6fn+O9ZHudVJPQOTx8D+Lk
         in8pLyUxbS6/iEoH6GyRTPXXa1uOYiSicHQrWw3cHJL1dDgm8WXXQU53OcoHYr954pVS
         PrE0BiNPrFsdqiReWnxN5ce9kRutm30rDrb4RAdm753u+fazBqboAH3xhLdoloZm875X
         2gyg==
X-Forwarded-Encrypted: i=1; AL+hErE4XBFs3dr1qvRk7umA4jHn56ZtAKwVzmrI4zGFgSNRYoZUmbE414/1FjNvktNu0TQrVpRrIGP2eDnu@vger.kernel.org
X-Gm-Message-State: AB4q+uH90Rq6DqYXu2/Ja5LsfGuvI41e2eydpcuvrVERNGKv/HWRFtkT
	9FHNA3CaPiFeoYYW5gEbToXJJ3fu1knowNFwer30uwLuv+ptQtxyC2ZN
X-Gm-Gg: AZFdTZcrYfIJFuj7crn8afvADZ0Fj7iat0cQdP70zlZ33mwfwIcueSvKV9lz8KYd4up
	iuOWVs4URbseo9Yfdtc3tPQmuvkbjCtXAnWbRLSKA4ab5XMpz7ZigVeT5j6PnocKoKooVX60qd0
	lY3uvOuRMGUwd1sbzYbd8xlSQ2/qrq8T9OViQkQzN4sW76yiqwYs3lnvxyH/bh2D0v9sAZKt1cn
	TJkIWlmmSY+R/KBxsNQvt37rLmiLacn/vmHz4ZSL/hHurrN/W4aufwFYCsIyy1OigG1Qi4yuZQb
	MN5AsmPv4S4KdrlqKtmNIoqqCcbVDL+nhziLyNNBXkZtY8Yz1Gj2lsy/fRBoXniC2GeV/xtmqCs
	PHD30HB0wX4H1UdVvTRcyTmw6d4B543YVg1b0wJPJd5wIsjUxEEvYp69Dbf1A48ERRpQydhMOfE
	UJ9M31sNoyBntQ/yVuRoCs2dm2EpKKiHJvotwAYt+uGGpC6kkcObg9AlSTguWR/yooDXNO5/cUo
	ltJyAw4apIDTDIYGJzBFOipj1LovMcbXe7c8dzGmv2YRLZ69b65VjMJShBWPvUJuLP/FXJOEM9I
	ldM8gH/Q9XLbb15z1eCkZ5iqqXx8qoL5UjuCJ0/VeH0TqVLMSsOZO4P+jKIHdjCa6TPq
X-Received: by 2002:a17:90b:4a4c:b0:3b9:4665:f82d with SMTP id 98e67ed59e1d1-3b94c73a06dmr635089a91.7.1797392239168;
        Tue, 15 Dec 2026 19:37:19 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:18 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
Date: Wed, 16 Dec 2026 09:06:56 +0530
Message-ID: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
(SSP) that can run fault-isolated OpenBMC offload workloads alongside
the Cortex-A7. This RFC series introduces the Devicetree binding,
remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
the SSP.

The SWVIC mailbox controller has been split out and submitted
separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
which this series builds on.

This series remains RFC because firmware loading and start are still
gated pending two hardware clarifications from ASPEED:
1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
   reset / clearing enable), is a bounded settling delay (such as 1 ms)
   sufficient to guarantee in-flight SSP DDR transactions have completed
   or been canceled before Linux overwrites the DDR window, or is there
   a status bit to poll?
2. Does the SSP have a separate SCU clock gate that Linux should manage
   via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
   currently exports no SSP-specific clock or reset IDs.)

Changes since RFC v1:
- Split the SWVIC mailbox binding and driver into a separate non-RFC
  series.
- Reordered standard properties before aspeed,scu and added a complete
  example to aspeed,ast2600-ssp.yaml.
- Cleaned up driver headers, Kconfig wording, and probe validation.

Validation (Linux 7.4-rc6 base):
- ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
- aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
- scripts/checkpatch.pl --strict reported zero errors.
- A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
  boot and bidirectional SWVIC doorbells using a cooperative-stop test
  firmware.

AI assistance was used for driver revisions and patch text. Hardware
tests were run by the submitter.

Prasanth Kumar Padarthi (3):
  dt-bindings: remoteproc: Add ASPEED AST2600 SSP
  remoteproc: Add ASPEED AST2600 SSP driver
  ARM: dts: aspeed-g6: Add SWVIC and SSP nodes

 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
 drivers/remoteproc/Kconfig                    |  14 ++
 drivers/remoteproc/Makefile                   |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
 5 files changed, 304 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c


base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
-- 
2.47.3

