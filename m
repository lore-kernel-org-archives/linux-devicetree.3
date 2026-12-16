Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439116;
	b=3ae308YzeTMdna+lm0pZW0SVkJykYXZJ8RXLH4ePHCXnA1EYJBA7+Klp9+jp2wRvgFtw
	 ODAWvQ0410a6O/1GC+o9djBa+g/wzWLDC7QpxmGIyTqJY9haeZlfsr2tnvRgVw47h259z
	 pUd+MAPgQmbKkPklCPXYt3A4EG6zQMuQkReNVlxd66gSrmFYi3vAW71V5+tj2EOneWhj1
	 EGzNco8fbycfyKdH60jDH1/yrup00zk9ENoA3yTI2IZ+aVs1hMTmKSkADtVdDXw4eUVqp
	 3RfzWcFJgcW9cygVZ6+IPXoZb579nrA3UKPxWYKg/NVP/aUCH4D8ZC4C0l0D9UzDvew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439116;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sv3btmf2WdIE2fLV5ToGuLy0A3MFLLFrE56KJGDpLbY=;
	b=wD2kXKDIqhpSfmckjPG4cYNSg21khaEJqutZYlBtP4FfoJNlpy9+QV5C9rWEBC1bQTpS
	 Z+XrXOdoeNazHnY6TjQ1+ws/exXebvy3GLlsNLe2eZLRhqGF6se/Mi4yWlq9XP/b80YkD
	 QnIeSGB8TlEh/UqLcEMo1ngk1TKO5aEJdNaeck9aat1XA3dKYwviSS74kyyawH8gbVe2P
	 m5fQR6ea9hNwJxBx2CjN7i5rv5SRuiT8JPn31B0v3XoHhGkvo2p1VYv76Rn9XiIeiyjZu
	 f5RYd2mcaMlYbAKJ1Q4L2TAA09flhk2hRo/pkWNvJpe+x6wZSd+99LJSv4BUYKg4znQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LZ+qJNA4;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEE6606A32D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEE6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LZ+qJNA4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=sv3btmf2WdIE2f
	LV5ToGuLy0A3MFLLFrE56KJGDpLbY=; b=LZ+qJNA4WXBD/pdGczKe6U7NZJOS+q
	vdl2gg24JzgD9AZnO0WSzYcXSmtTtVd4Y+79D8O0w+l3biWiAXuo1vaV7E5wh1DK
	JAeTx+4bb13A4b9xpfpO3Tw/SmgX1GBzgHGTpJG5ppUMykCC3hGoOC5r1hLnL9qF
	ny9D43CxJq/LA/PGshnrDFqzN4VRHCyQK04/Z/XgI0vviB6z9li8aiulvFItQvBh
	vpQAu2dN9f1r5cuKLBaBkK2OIXxbMPtXblTVaaYnePw8Ac9EmcAuMeVDdhRLMRL6
	Ty4cZAYxx6cH1WsDq7SzHTevug4pFTU9X+PAcAG5MK8s4XHPHaEkLigA==
Received: (qmail 1113788 invoked from network); 16 Dec 2026 17:38:30 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 17:38:30 +0100
X-UD-Smtp-Session: l3s3148p1@d5Go58JiKKgujnvj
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
Date: Wed, 16 Dec 2026 17:38:20 +0100
Message-ID: <20261216163820.25441-4-wsa+renesas@sang-engineering.com>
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

Gen5 describes a second reset but only one clock and interrupt, so
update the binding description. The driver needs to be adapted to deal
with one interrupt only. Changes are described in the patch
descriptions.

Tested on a Ironhide board (R-Car X5H). Regression tested on a
SparrowHawk (R-Car V4H).


Wolfram Sang (2):
  dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
  watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs

 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 37 +++++++++++++++++++
 drivers/watchdog/renesas_wwdt.c               | 22 +++++++++--
 2 files changed, 56 insertions(+), 3 deletions(-)

-- 
2.53.0

