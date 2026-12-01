Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118811;
	b=b1phM8G2gChpbLUDKNM5qzyiK5KDFnIqGGq0LpO7CPG98DkFOdrMIf3Uu3sbyWKQ/iKJ
	 H2bpfHJT9vloqmWFFf9ezl+0LAWmATvToWM35d1WgjxiLAIrrts7pIVvOb2kd0oPYXMDp
	 3MTn/Okc7CQmKFDG5c6hIIayN90Um9TPDAse9z0d9s/W/UisZTxRWYcEbNlnukmzA6dZy
	 iVeB6fHh0YCLpOozKV81QFN409KNmMd0pkJfbc7Xr0ZYKxlb72ZBEbq5KrazVRZ90FvaB
	 FirRyFtJoWk3JmPv932TAlOAstZKjfMvIbx8/Sct17U5ESjpxHR3Ue3hVIZPHju4l/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118811;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w1KQ7NGMrp+Z2YIwDVQzDipascQOhOQ1BIvkaEvhv/s=;
	b=G07wpG0XUjtpz3U/jwFMStnfM9qt8jzGnTRG4enkxGqE6gaSB9kiQyPRkQKN+/5qR3Oc
	 VkW9akm7A0iKSVynT/AtvAhn7KqbF0ip8jDRyiMZfljftkGjtzEN3MWn3bqyHPxHyab/v
	 RyoFmQlSjLlH7fnXOMuG4NVaW3IyyQeVpc4w/Iab2YFRPF/lV845LiEpl4DiGTLLbc1ge
	 RTJVyaVVZpsX2e4nvWbXbTaU4spMEV7sEEeI+76LBk6AVuZAgyK5MNQ09XHSP1+CSXbhN
	 Svpk4LxY+wWIEgVD5TBDLbj2oE+8/+W/tKdHhje/OD75mXkOB/hxzOQ0V7DPaHeeXhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=VpDjwTwj;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E8A606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E8A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=VpDjwTwj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=w1KQ7NGMrp+Z2Y
	IwDVQzDipascQOhOQ1BIvkaEvhv/s=; b=VpDjwTwj+dPtuVbI4Q0s458W2ZYdQG
	Rjn2F3D/3Eg9/cJoAwPUdHDuHefaqf8SD/cTpig9iy1gvA54zrQKNedv+NHLIRHY
	RGLrgGpqfrb9t1ixA0H2FoZ9oS/ot7EPKDaoQyaCU5F5dP3vnu0g6RWAk57w+4nR
	8LRfHdR3mgS8+KJ9H/P82ZBMmm3SPIPeRd7btBk84CnnNcuCCF5ertVr8vW4iZgf
	D4aPDEa+3DtsVGLovDd4MtV7kBaQ6xtwEF7WrkAlKATTYJ00voFrIy1y49bLo1DZ
	kSYGtJxXVTtawrWkYc8VLgPABqNeIZx4IoKZLcxyVdEcup12BdoDMs9A==
Received: (qmail 218326 invoked from network); 1 Dec 2026 10:53:16 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 10:53:16 +0100
X-UD-Smtp-Session: l3s3148p1@jRHHfo9hXLEujnuD
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-i3c@lists.infradead.org,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Subject: [PATCH 0/2] i3c: renesas: add R-Car Gen5 support
Date: Tue,  1 Dec 2026 10:52:57 +0100
Message-ID: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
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

Here are the driver changes to make I3C work on R-Car Gen5 based SoCs.
Details can be found in the patch descriptions. A complete branch for
testing on the Ironhide board is here:

git://git.kernel.org/pub/scm/linux/kernel/git/wsa/linux.git renesas/x5h/i3c-experimental

Looking forward to comments!

Happy hacking.


Wolfram Sang (2):
  dt-bindings: i3c: renesas,i3c: add R-Car Gen 5 support
  i3c: renesas: add R-Car Gen5 support

 .../devicetree/bindings/i3c/renesas,i3c.yaml  | 108 ++++++++++++------
 drivers/i3c/master/renesas-i3c.c              |  84 ++++++++++++--
 2 files changed, 147 insertions(+), 45 deletions(-)

-- 
2.53.0

