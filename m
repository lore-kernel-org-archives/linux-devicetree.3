Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507824;
	b=yZey8DoM2nqRrSmYOvK3Fe3km4SMWjh/hOxlDV+c7cp9QKhopd6VYcisqi8GzRvbauAQ
	 Rgmihb+66We6+nB1ZTzdB4t7DTgQ6PqQ67My1TfRFUswvAogL7Awl2jsnHh20PCdfLpiI
	 x29rQUPrwn/KWuMR2c6fECwviZ/7msg7wwhepqFNlmK+gk6Bmx8aXF3jlFXS6/2KJ2H1J
	 FwcKFhc88EbVlrNJD37AhISd7iNrswZ3J5GSXg61/4/eH8AErsXmTVmB5WAY6VCwnFko2
	 JvBdoaEaTPN4eMxhK9xC/DdTbgMr3pvEYJQT9LXiJ4zBiJJUJ7l4PSKpAl7XOJQos5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507824;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VoJu5MYwg4B/lznyMzd35x52lF/Q1Jj3CrPT1sVZ49o=;
	b=G8Bq+uhQYMd3OM16/Mr9xIyPs5mM+Y85ZKIRLsnD0z+91qP309hyhW32HRDSNtPBM0XE
	 38Y6K/U67/nP/xIpCr/CZZydoLa9geZeIXHr7DMBudKM10iwwMahGFGcOJPpFbn56c0bn
	 2fSWNR4OObBGyr8Htc7/oJ/7vg5F2Aed/iYPlBLBn/8w8JCOSQyssTfVjn1+JqSZTW2gX
	 fT+PZPw9IApjoMXLqkVrI/N+KL0UwTNJk21FTu9ZTvJg0aGKtFnJNH+p1GZgXvkPk5rIZ
	 5EUmhDo5BTGPtevgYRIYbaApGqItfPGq2s08ikm34qEfwDW6WmGlH52bS5qTqm4J77Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ST2zAGAq;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B594606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B594606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ST2zAGAq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=VoJu5MYwg4B/lz
	nyMzd35x52lF/Q1Jj3CrPT1sVZ49o=; b=ST2zAGAqLMxf5v7xE5x+N5mMC8HHSn
	zKk7CSMtIDm52gNO7/sUZG1c23y/Y/HzgtKUbsDT9FDhItB/VVHxtewtjk42Gb7y
	09UpHYjF+t0F2sy3C9Dyy6y5qmivXr5eAkcK4ikH0OQN5Iodo0xNXggl9bQO5nrk
	NLOevAcUxiEPjoehE9/NgtEjhEtw2TH9Tm9WOO0HcHongpD+Ayh5IIZgBNAKj9gU
	l2vWPCDYPBHvTzkKFqrngM6VS6zh9ok/hqtAjvpXlNVSgxF+/ppfzkQybY+u6ltP
	/GhfVY2uwe5K5atv9db2CM6O+AhkEn7UfzcWFESDgscnLa+QdcWnHklA==
Received: (qmail 1983907 invoked from network); 17 Dec 2026 12:43:38 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 17 Dec 2026 12:43:38 +0100
X-UD-Smtp-Session: l3s3148p1@5Ef25tJiTMQujnuN
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>
Subject: [PATCH v2 0/2] watchdog: renesas_wwdt: add support for R-Car X5H and Gen5 SoCs
Date: Thu, 17 Dec 2026 12:43:29 +0100
Message-ID: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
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
Content-Transfer-Encoding: 8bit

Changes since v1:
* patch 1: added tag (Thanks Krzysztof)
* patch 2: handled get_match_data() returning NULL

Gen5 describes a second reset but only one clock and interrupt, so
update the binding description. The driver needs to be adapted to deal
with one interrupt only.

Tested on a Ironhide board (R-Car X5H). Regression tested on a
SparrowHawk (R-Car V4H).


Wolfram Sang (2):
  dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
  watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs

 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 37 +++++++++++++++++++
 drivers/watchdog/renesas_wwdt.c               | 26 +++++++++++--
 2 files changed, 60 insertions(+), 3 deletions(-)

-- 
2.53.0

