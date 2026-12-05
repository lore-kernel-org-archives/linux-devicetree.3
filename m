Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460641;
	b=HlQ1tOPGccpPuZFMfuHOXrC7hQDC4aPeDif0ngtU5s7h7lZ8+Qe0Xj1B7fQVEBOku6tF
	 MW99Oquf+sIs8YWTljOIc3MPcNgTk0oMwRIkQleJzdlipvRYAXShtkRtxAC4VybIDUVSj
	 sxnFRlQ4zWAWzdPvAZV7Gk12avLMQzxHj4mtM1bvMp3k1GoNdjv1UlyN+HWIXxGWzoJc0
	 Z1fWozn/bDWwwpRERJsA0pMv33iR7MLUErQnb13QrP6xVy3FZWmbo8ukEbj6zLOQxQPtX
	 JQH3aBY8VYEabCgaJO3LErOhzNOQ6B9HW+/FNxBgMBGWARdwY9pOx+WCXgcFcret4aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vp2qRCtASODkO2wtXC/T0DEWryL3HP902aAnDRC//dU=;
	b=mFMrF8z7NzoCw96UxbNT3hgkcDs0UdaZndwE/ndx+wgVvikdEl5w2HVBGZx+MZBV50d5
	 U43qtQeWHmENrUj+3DBR14JCAD67ArARIVfZucAqImw+R18H7BeqROWLkH5PKug7VP3kH
	 Wadi2HkpyV9I8IA3iMmxWEtW0Fd/S3UdT+luLvJuB3zn+oCEaElxDMHVRCPMpH/NzTdeP
	 I5k2qxBZSi00Y/oeZOQ4yvTEfYM+2581KHC0xNWunfxNZQ7N1VcCltwxqkQi2nYJ7UPGA
	 YgMvPmSLrtlaEf963OfIVY68H6KFKVD0nGK5TZOBsP3eW6VzlZfHeRSrrNmRVdE0kwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rAPtIQ31;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2059F606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2059F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rAPtIQ31
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso13450235ad.0
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796460639; x=1797065439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vp2qRCtASODkO2wtXC/T0DEWryL3HP902aAnDRC//dU=;
        b=rAPtIQ31J5Y9L8yDBxX/OVNw9pIpWvvNfIbIjcEwiDXSVJp9+efKgaKof7yloui2aV
         AaWng2kHLssNwREi7dsp224r9/XmZF9reCLJyXkx3mNIVmTbIbj9WSM5yBa25MnJfpC7
         faeym9MxMUNUwNF6g9XWuuxALsNJsgCztdzWGrK9MThOKuPX0RCTCk0tPa8Xa8qL28l2
         BiBUngTGMX1NMAkkUznR9tDuv1VZi7tsVSL2ddrhYdQI8a+hDanXAwxT1JYAsOeVZ9rh
         o+d1qlYaEelOqncgi3gMJfzNMCZG1Xpfs5J5bykwFAgRpSOAs7U2dQRm37ADTQ/X1+yW
         Scag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460639; x=1797065439;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vp2qRCtASODkO2wtXC/T0DEWryL3HP902aAnDRC//dU=;
        b=UTqRtDLOjZ4kR0p7x/3s4dtKs3aLCsDBJUxqOjc0dTtReqe4tIwRIJgFe8qva1A/Bw
         MedyvVZxSAcoxN6ktsbXRzsUDCOa3lj+Rcfdj3Scy5KREebOUE9ChQroN/dgVPbweLe8
         GBdyAj0lNxN7cYwzGPbJvZ4qL7qCLmKzkUNn77Ft7iT5DXos0M4NCgSSulP7nlnudAg5
         bmERGNCuHA8QFmZVV4AjfV+fXQKwkdx2eVAhdlcS7L87Xaa0Hq/vyVCxhlNvTk+3f5+d
         UCGGRgkuHS2pCpSOaOafq2iNeouQNAfSJJsq1DM5Jup859aR3+i1BYiHCxi/D2Fj6hNL
         IgEA==
X-Forwarded-Encrypted: i=1; AL+hErFI57kFlsRqfGyuG80q6vCQwpx80WXvyDqkXbVlJ2FP2RPMXQtEJFBRa+OiBSqVxZXK81RdFBG56hcC@vger.kernel.org
X-Gm-Message-State: AB4q+uHk/4U4TH/yE06gH4N8h7L+Rk08IWDLBp0ffLQrdFbzjVpbVsk0
	x3dweZGLLdogZ403MS2hrputIi+SK40gfsETTQFszbXG40NcDVLspi87sTTzo/a1hQ==
X-Gm-Gg: AZFdTZcdyPa1YjOMwQgCA4RwUPBO70pGDRsvjK3pW81MDn06HZXnD0YgI4uR29gacAu
	EPm7a757E0nv2MuqWt52VJZtcRVYADNTD90LmQKFyxrHt7k1Cuk3EGRiT56+g+huNVCjNJyu0PZ
	PftKKxQL39Hc5x5unIpNkjD7Ql6t/1YFe8KUrwIuoy7z6NcRcorcpSNUGuPJfMehVD6SCw72MI2
	cnQYd8x0R5Q2Md/pJRiy/yLNjTGa0RTPiKvNNezNgsmVpKHxzzrPgJEACWmx32K5VdW7w9Tyscn
	FMqPncRjFh2aq6lqEZI13oklWavOqQY6iUBK+E/VvL5u8gGWizth5NLVX0sDS2ZlwR30CnOEvY3
	mB6z6EdyiJ+zVRyfF61QUm8o3TMvp75QGt5Wyvju/jLNHCTWtsyNOpqPQTqXfMa1i80Dh00XeCx
	ftAE7j+/EvYALkoh479ddJZ0pX+GAx6fYwTdMuKW6n2gD3ykwR7p6aXOO7jfykZVxwQby7bOv43
	ZIW1m7G8c9LuxhpC7cPdAd8wQ0VoMn6P/faHFRLFLyU0tyVnlXBqWoTRQ8reYPUmnBLx7I7OoPQ
	ZjxP1LOXW2kfSX4V4L5dLJthShW/9A7g4qEuWaOwzwkkcslaqdJZSjFSQ4JRNljIl4GhTr+CD/2
	u6dzQ4WK1nMWxIQlMgZE=
X-Received: by 2002:a17:902:cf0d:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f1ba13413emr40913485ad.21.1796460639437;
        Sat, 05 Dec 2026 00:50:39 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm24884125ad.39.2026.12.05.00.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:50:38 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 0/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat,  5 Dec 2026 15:50:30 +0700
Message-ID: <cover.1796460469.git.jjc@jclark.com>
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

Changes in v2:
- Patch 2: set the bit in a set_phy_mode() for Agilex 5 (Maxime Chevallier)
- Patch 2: note in the message that fpgaintf_en_3 was disabled during
  the test
- Link to v1: https://lore.kernel.org/netdev/cover.1796106489.git.jjc@jclark.com/

James Clark (2):
  dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
  net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
    the FPGA

 .../bindings/net/altr,socfpga-stmmac.yaml     | 10 +++++++++
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)


base-commit: 62ae6527877e8012d85942763a8f3e9a66839e3e
-- 
2.56.1

