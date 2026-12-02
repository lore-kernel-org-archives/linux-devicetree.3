Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217735;
	b=gA8kgfhNADVLvRAiTd3zRLmAqGi8fHDUjK70l4eG22ZOh713b6bjY1VW3Kxgj0uyfau2
	 MsWQGsCNGQvl5XmRne7QZYbN3azaO3hBVRHdFcF/1uj947srEJUKaRcA2ZkEIbvlf7bp+
	 S6TR9l4c63sE0ya8oXYSK2UaAoF2OYfjlKN7WdELwdmV7L/Eo+JE8uCTNiKTXVHK8w3aO
	 duzO0DWCHyzdQJ3FwHNUJs/FXrSP40KKXuqdyn9ni39ovEJmiCJxmYkClVXSo8v8dti0+
	 JqAXPPT0lGtSuXL/r6A7vUJcB2MLujeWqJA+vTGPIYWKf/evx0cCizPq7KMuonf7sPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217735;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=SYkf2/0Pi5dr80NCkqTHwIXlAP76zuqKyNxyVTGMMCg=;
	b=kuNKZPIW3fviG7UhVJ1ExpSpRWrRqMci4Yv6PDvoArQLCh3a4Bx94ZEr/rLd5iEPhKVp
	 ZJ9oUXYV5GPl3X5UO3f+oehFPbHv1NNCYxfcHBR4tr+0250zw9Q5EPcPYeFRNZoEttgyq
	 rw5CdjbCCZZDKRw3N+0pZeqPQhCjAKD9t6t3564SZW6fRm9qSfL++QQ93Nq85eCgGh7cm
	 4A92KNxfWDmFwldnhMedniSXhqHbKXD9MM90xsTsy7uUHut1zBdVfrFvqcWB7jIx3JZ9e
	 XspBnrUo9BKmYE1zBPZkZJg99iXC328czGyqFrIwXIedOac3qZDHuxmC51b/41i+y0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="t2ecxZc/";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4C0606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t2ecxZc/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 942F1C2AC48;
	Wed,  2 Dec 2026 13:22:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8777A6075F;
	Wed,  2 Dec 2026 13:22:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2A29B11EA1908;
	Wed, 02 Dec 2026 14:22:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796217726; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=SYkf2/0Pi5dr80NCkqTHwIXlAP76zuqKyNxyVTGMMCg=;
	b=t2ecxZc/dujfo7SDunpAXAZGO7hhZBHqTR0P1PyZybuvVUqBH3+CJV29ERP07IVIjadnmK
	0SbcyImnFsUbImu76yRfZKnAFm6/lF98lC6nba7rdcAgQynj6XTz1t2zZ/n8o9d9H0/nwl
	ihwtp6bP1XitdlJV2YS5g7Vj4uqFHngEGT3PLNBv74UW2O2PqtNs2b5wNrBuR5AU3s5qRd
	MPs+g0Jg+Ahg7P23WS5ralTvxY2r0I2BKRcCLNVqK7WNXUR7WwWeyY6XCNyWLM/LQZJEVu
	vUIcw7eLsw6Y8/eAdzTP8JE6X3Dqp2Ca2bAN+EAPoTjlAYwdKqzLfCEgKdi+MQ==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v5 0/4] spi: cadence-xspi: Add support for panic mem writes
Date: Wed,  2 Dec 2026 14:21:31 +0100
Message-ID: <20261202132135.470814-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Mark,

Here is the v5 of my patchset that updates the cadence-xspi driver to
add support for panic mem writes to a memory partition configured as
pstore.

I decided to split the spi-nor parts which have to go through a different
tree, and they depend on the v4's [1/7] (see [1]) to land on 7.5-rc1.

This version 5 attempts to address a few concerns that Sashiko had. I
expect it to still complain about a few things, some of which I will
debunk.

Changes in v5:

- [1/4]:
    New patch, to address cdns_xspi_is_sdma_ready() not
    handling DMA errors.

- [2/4]:
  - Use forward declarations for cdns_xspi_is_{sdma,stig}_ready()
    instead of moving them.
  - Increase MRVL_XSPI_POLL_TIMEOUT_US timeout value

- [3/4]:
    Update the new cdns_xspi_sdma_handle() introduced by a third-party
    since the v4, so that it will work with panic writes.

Cheers,
-Paul

[1]: https://lore.kernel.org/linux-spi/20261016102917.171095-2-paul.cercueil@bootlin.com/T/

Tanmay Jagdale (4):
  spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
  spi: cadence-xspi: Add irq-less support
  spi: cadence-xspi: Add support for panic writes
  spi: dt-bindings: cadence: Make XSPI's IRQ line optional

 .../devicetree/bindings/spi/cdns,xspi.yaml    |   1 -
 drivers/spi/spi-cadence-xspi.c                | 133 +++++++++++-------
 2 files changed, 80 insertions(+), 54 deletions(-)

-- 
2.47.3

