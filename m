Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035352;
	b=hSP1+t3K7+ZW0CsEcaPLThGwqd+JUgUOYxsWz5z4esSUvMaiOT3sVp8eSb+799nT2t2i
	 VeLDn/YbkOvqY1oNp67IxBFH681JgWYG63oh4tDkgDJelK8gZBoPiKiUudfl8f1hCq8Lh
	 wvdBTa906lGigfkMMgn7fg5tiFTiqz68h5GjiPRocgpgLomoSzJCvY3EnKMw2tOhVqJ3S
	 RvYs0T5I8qsjCZr+rZUM7yd6X+I3hSDaMIoqwKze6p5iWqowQ3kglbSnp9lvbkKK6UCqZ
	 NTta29AvlL50tA5OvdIF9NzyUblyaFiLhtyi3bcHdth2OIO2WnmDUoRCtygGG8aZITQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hwg0UC9EdMHk3+KD2vchG4gi4nfg5+Yvj8OA6K0iiK8=;
	b=j7/NQ0sch4mMCHC6oJ+h0bjAL3ot4oxDbPmL7PZOv9JecEf8YjkpHDnZ/RSme559w1PZ
	 z7T7ESP1v/V4j0wUyFQYz7I3ZtLjlqF5KuU1b1riVELrC6tCnbSc7K88Z4+hsFhNRpS4W
	 kQKwhiiV92qxJJUEA8P+DNn40/8WyocjhzIw7DEAVOiNKidseq+L+Ue8N2fcEM+Umw+bh
	 AFBGXC0eq7PYCwce30kCAwlVOyvMZkc6NEBAF/gTkCH5yEUAWHT1WVlUKpC0Rz+wRdSv6
	 40SYuykMmEvM7FefAgkq8vUcsJR0tKArtmBZGAULyeevcP6RWzkscMUu/mtA/V1boiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UcEAEjz4;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E37606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UcEAEjz4
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so5670845ad.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797035351; x=1797640151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hwg0UC9EdMHk3+KD2vchG4gi4nfg5+Yvj8OA6K0iiK8=;
        b=UcEAEjz43kT2VDVbMfLykjE0+C3MwwEpPGXpeMFSsq1RwRUBFcBg6qe4XbIuMyNQ6x
         VShvgpjgt7xVCm8MoOH02lPk5Or7GCgj29zdHKFfTAyEF+DGoMiuTD7jNp6HCxhOADSr
         +0MOhNQF03qVFWRotO8dQqkn9Nje7fp20im2WrmzitEDo3dPXbYe6cftKS3B9p2dYebG
         waigZFfsVo9Xe14RTo2Nc0djkmVNjkri8CuToKfN6ypcaVaMaH6FzQSzSeip2NGNWyCM
         NNUFNqiq2dG/FQI2f1YMO/I3mypEnvIT/jFfNLYdLhAR7wviDpObh1DiAmNttSP2dCqw
         EHWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035351; x=1797640151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hwg0UC9EdMHk3+KD2vchG4gi4nfg5+Yvj8OA6K0iiK8=;
        b=t+MeobHPCVG/NWFOKc44izCiq1M+LUn92TCWoQvS1SeXD+x8m6GKcexz9YgfX4Y9tu
         zW51lpKTs83CNazLqd+G0I6pYaOjy77ZpzRmxZ+42Nty7X1IGBtFtKdP4LZyE7nFLIGQ
         k/Mp6LQn6/Q1UGjKKNwzxkVFwY5pjTYsmNOxL5efG8si+N7ynkDTQkH/oJW8F96aZTBc
         vDImdCEyDNbZRyEzS+ELPFBFLngZt2flUqSOuS9kDpWlDxJZV9u94gHsgwmJeqw+bj6s
         Q954q54Ivdrv83Rd5hxCqswQPwiJHW+4wyn2ESRzO1RhomxIRH+QWe91EhPbmWtGrTq7
         lynw==
X-Forwarded-Encrypted: i=1; AL+hErFjb8DNcO364ceqoBuqe20MHKSb0gHKe0+NJ6I7WCcTnEokdGi+Y3FRi1zG4lhYYrHyfS7U5SJ9DEqP@vger.kernel.org
X-Gm-Message-State: AB4q+uFy5n7IFsAqfuU/Uqytl+7G4yIKrAwJ7wGti78Dy4vi0GTBDEJB
	3TTMocsZtca9tx7sVTaQ5WzPS3RCXCLEeRPC3WL6OGklH2UFCiI2XQaLecXf45Gpvg==
X-Gm-Gg: AZFdTZfpowd5neQWYVNlTgWGv62VwMuHN6XtTnF25axySQO91YEumK4LHgzb7XhhqoE
	4YW9DmcUORScYhGn0wJeKoPYMbisXxwF62w7k6mkgVnNarDfbLnBc/gMO3gw3iE8nXsbzv4nszL
	v2aUnvDJ+aLdRcVzR69bPCuFKcQqgVD6JXl9dTa5cYTkhIpBbNU6d8bZ8Av3dgUH1YJw79+wUXx
	ccFhBm6yDlvmTjYqrnBBTqwbXHkc50nHkT5HGdVt/kt54xSErqVMNeqJlDsxxq0epeuZqycxb8E
	C3f7H8pVZO7Hawv0uLRT6UZTjVQVBDtIg7aZq5biFHugH8NvM/a4fYQ38H5Gg9FgxqXoEVXTLE3
	mRDxEdQlRTnQJfCYGXR0cR/rTM6Cc6NSEOALpIeCYoA2ZwWyoXrn8B6H3PNx1FS/DZhnLOeYqRS
	DdxoYJoGKLWRgFzEKgaMSKiCUiE19AqcROHZEomdFmptmk8WORxuqeg28bVVTaGkKaFnhcnS7YD
	g/oViTRlKIrtmMK9vDwMDmxpHJad8fw5uYx9VSgDZqjzwLHhWvZWjvnnYdYi1LBMefFlv36zDjM
	RzcjZw2tdFArBXDlXYcimc2QtRICi0kHZR+jNmnsNSuRQ2iV7l7g6//chpWjH1L8cYj1qs/t4XE
	X6qiY45A+gSdWr0MV8Ds=
X-Received: by 2002:a17:902:d2c2:b0:2ef:d9b8:463 with SMTP id d9443c01a7336-2f47ba0535dmr45879275ad.35.1797035350876;
        Fri, 11 Dec 2026 16:29:10 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm28102965ad.31.2026.12.11.16.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:29:09 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net-next v3 0/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat, 12 Dec 2026 07:29:02 +0700
Message-ID: <cover.1797033254.git.jjc@jclark.com>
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

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC. The EMAC's trigger input takes its signal from
an HPS pin unless a bit in the System Manager selects the FPGA fabric.
Nothing in the kernel sets that bit.

Patch 1 adds a boolean device tree property for an EMAC whose trigger
is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
from it.

Tested on a Terasic DE25-Nano, where the trigger can only come from the
FPGA. External timestamp events on XGMAC cores also need a separate
series, which will follow.

I used an LLM coding assistant to help prepare these patches.

Changes in v3:
- Rebased onto the Agilex 5 TSN GMAC support (Willem de Bruijn)
- Patch 2: set the bit for the Agilex 5 TSN GMAC too
- Link to v2: https://lore.kernel.org/netdev/cover.1796460469.git.jjc@jclark.com/

Changes in v2:
- Patch 2: set the bit in a set_phy_mode() for Agilex 5 (Maxime Chevallier)
- Patch 2: note in the message that fpgaintf_en_3 was disabled during
  the test
- Link to v1: https://lore.kernel.org/netdev/cover.1796106489.git.jjc@jclark.com/

James Clark (2):
  dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
  net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
    the FPGA

 .../bindings/net/altr,socfpga-stmmac.yaml     | 10 ++++++++
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 23 +++++++++++++++++--
 2 files changed, 31 insertions(+), 2 deletions(-)


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1

