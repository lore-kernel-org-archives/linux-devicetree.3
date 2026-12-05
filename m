Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796447069;
	b=wmAK/PzJG3ENdtlC4urigTLiwdarm0oQphCgkgNuzH5bi8jGVLuuY/kjA7cvwdkqpAk5
	 DciuGsIFamVzJ7oeNh/sq05lGIErYfGLjdwMKYkYBmzqT8b6ugjfY/CTeagGjAYwkG9Hb
	 w68zkKpuP36pa20SzpFN8boCeOly/czLV1PSu1WA0gZjTW/fzU7pyPLfQ9R+efhn8cSir
	 0e96wZmrhCq+WUQ9SLNQJQHyboDzg9/ePuHTCAe6qHFJngw68YG0pZ0/U9LzxGGdf62F1
	 gkJxHA2zNnLEgmI4TV3pmshLDgdSPa5pt8DJ9P7I3g509+nIb7jrDVmf9y3N5JA45ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IgDClbaQV20s9P8HFff9bcmx3+xdl9Fjakjg4qvjL7M=;
	b=eTC/77qT5e2diwyAsKR3+lkHoErXRpNXFJ6Miw81+JNGfLFJyyijrAUwcci4MKJNgBiM
	 fH+bt/ScmzUT7JZrJIuiYXv73IBlnTZexPQmrnzLptH+1VC7+fVueJJcblNrCT2sovK1a
	 SobHiymyeKbYFxFtIWfPSpecqSxAbyU2f88crMAlt8kHgMYeY4s8UssafzFu0aT4cvgsN
	 vHrNMGMexw5HW7/aL1fp6MH2e5NT5hIYkJo/T+ZMTSxitRH0pOJFz13NRo4XcSgGLw+h3
	 htJ33GgDcdWrGlC48gxPWOvAH/JlKhEFYTEjgob9ucDkAKFAJuDSS/+q3SWiKRB2zsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jt0AfP1B;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A61E606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 05:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A61E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jt0AfP1B
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfe501002eso81227b3a.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 21:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447068; x=1797051868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IgDClbaQV20s9P8HFff9bcmx3+xdl9Fjakjg4qvjL7M=;
        b=jt0AfP1B1+Iq5fF5ZuMcd+PdV3FWovo4cCEu6WJaYvyXeSH2uJLlbgqnADi4DkProc
         Ppe3Ay8ohqmNuonGHp++Ll1No/sgM4K1dBKvEqXXnKb+1/Uz1UQsI3l2vwVfn+pcynov
         NtaGrd8/DB6JfcTrRII20LTKVki+v2Odvh/B78tZ3ZUIfZ/n8c+y5f8hOlJQp+N/Y3Dk
         gJ1M0niuBpMbTjzheyX/GrKTViV+iX2Nz7p8PX7o97zF6/qgNOGkoq6kaAQGgl4fxPyJ
         MFNf8FRq+XllSIMnj2mCKQCHkwvJcnOaZa/3ywLhhPzg7bBpHh/wSe0bYZpzZW+Ej1eE
         7f6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447068; x=1797051868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IgDClbaQV20s9P8HFff9bcmx3+xdl9Fjakjg4qvjL7M=;
        b=FaoA+kzEnKv7S9K4HDl3mysV7aaWKeRvsmxisDRjT3Rk3kOd/Hw0ArxqhMmMxLVZpd
         nbo032vtUaxedCMILUkgy/IOVaGmld61SdWu4GgBKmTEnzbUIBdcUbwQlrdtJy0jPJfR
         H1N7ytTvDq6Xu674wkaNghbmkp0imLZguKuDiX14lj36Ji8FU7gXW+xDt3PBWkefBo7O
         5wakpm5Eye3THMYR6GK1eLVNWl01IRcN3htg5tKYQiBziDk0QPF6CdkHmkMJkxHL+HPb
         SAGZRiHX5NHuQ26d/nODdfpOcwwiz5zpJh8KlDs4Z++Ec/4dPnS5eX/xpVWvlIDME0SO
         +UcA==
X-Forwarded-Encrypted: i=1; AL+hErGsod0aGl/x5sRCs2Hq2yDJIU0cbBBOzKnJ9dWVW2a41uJGEsVe3uypU4uRrQp/GOBkPMtzAr1fGspq@vger.kernel.org
X-Gm-Message-State: APuU4Z+0K8gJOhLQEsrtxThrCSl3vs9Dtr0rugbSa6f3hAWd49Qx/xe+
	gXwNH6D8C/rJCVtZafhoGkAf4fJUM0dizQMnTUZDSrtq4n8QYWGl7xyD
X-Gm-Gg: AZFdTZf/gAJLZGGptspzmBsYT1u8LIBf39WpZJ7qQ5fw74cQE1kQoIhrA8A78CXsmrw
	kdx5E41jybFreq+U09H348634XKwou6Va3M2/slABDb02kP+aDsGIla3mWqbVNRO3Sw0K+Eeot7
	53hSQ/JFPiswLjj/7gAlV9jR6gUQBwpGMkmWjDM5l+eTMIEF4yrLB0aYW1+y15sgJj5mnaSuZH6
	03xTcQ3D0pduItfEs6pRtfrXwW9D/juvrI7jJ855MPbF5NHGyO3nhN0PizuLNui4aL7SHEwZXoe
	+T2WfcmDAh2yDRHKoRwPVpIf5Dx3OiDs2mhJLdPHRz2erAW+VbP/+w5G/Wwag5XKyrXUE1hd33P
	7C/B3cqMWxhUy+QZV81GwA+/e0R1guamSSvn/lUqQjt8sCMVAjtjzm4KnJirx9EmbwIRWMMMZMj
	NDIbKnI2huSvTdhu8MCyHAx6SkMaNMOCkly+WL4SxL4naGd+DXJOuPaAhCcxrbFjIABk6l4pwAF
	H3XTU7F+6fT0ZSSvyQU9f19tVm4ESqW+HeD3Uz+0NrFbB+56JHDHZW3AKTWFUCbBoAlbWEgjQus
	cQQ0UKkMhNhkVGen6xaFQDnCROCiGycO9i8vWo1AIRrU9k86fmG6sr3rqTjL7vC7ZyQxRHarHIc
	jOTm6ChiXEeOoWV96PdmuNbDIDULkIYA2mpbOBdeUhvcnoBq67TJnJa/pVvkUTnD/oFGwsShRq1
	REjg==
X-Received: by 2002:a05:6a00:2194:b0:8bf:ef6e:1eb5 with SMTP id d2e1a72fcca58-8de2dd04851mr3848338b3a.43.1796447068440;
        Fri, 04 Dec 2026 21:04:28 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm2829470b3a.4.2026.12.04.21.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:04:26 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/2] ARM: dts: armada-385-linksys: describe switch port 6
Date: Fri,  4 Dec 2026 21:04:15 -0800
Message-ID: <20261205050417.61345-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On the Armada 385 Linksys boards, eth0 is wired to port 6 of the
88E6176/88E6352 switch over RGMII, but only port 5 (SGMII to eth2) is
described. Patch 1 adds port 6 as a second CPU port, as was done for the
Turris Omnia in f87db2005f73. Patch 2 changes eth0 to plain rgmii, as
the switch adds the clock delays. This makes no functional difference
with mvneta.

Tested on a WRT3200ACM (Rango).

Claude Code (Opus) was used to help prepare these patches.

Rosen Penev (2):
  ARM: dts: marvell: armada-385-linksys: add switch port 6 node
  ARM: dts: marvell: armada-385-linksys: use rgmii phy-mode for eth0

 arch/arm/boot/dts/marvell/armada-385-linksys.dtsi | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

-- 
2.56.1

