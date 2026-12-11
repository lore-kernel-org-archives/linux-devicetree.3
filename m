Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024615;
	b=J11x6rNi6oQ/943TomlJyEK3a6LxtHzfOlj54p0DMdyYBiLiaeDH42bOiTGhhi6fomAm
	 zlobsXHBHpHO/zRan2Avu3FYtq/twad9+cdSWuolGFW8icpwqDXi9lYruQBbG6OH0e/xg
	 /IjxzMwvF91eMC6P0anv7Jujxxf1GZOx0yVI+doqXlZk03/++zGkXalQy81kMY4QmB8Ca
	 /lAPgXO2WOPR7mR0HzdWtwPckICSNUQVv8C0dTb975dcvf/zzyhX4MuvrKc+4fgGxRqkL
	 j+C3f8KN0Bs6rT+HPSJv8Lp1Iou2YkpqQpr1PpsbMPy997HkVnAKlEIqaKRUqbFpcqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DVY1f3Bl0Tp2HogskkJ9jaCed7mI54Q5P5S4B4hPB+4=;
	b=IHWdEpWnh5EkG04NmR8tU7SvAfZAvc1jiSfTOrSKARHPxVgPWRLDSZjote5COtzQZtpt
	 GmQd21Us+Ve/6p+deBLxwLLK/70O9qv7xDVRwvma4Lio72FGYaI2bl4dFHuWFrK5x8Oo6
	 YqW9kn7yY+sHQrUkewr/tMEn71ef/Q8pyXZVVM789bkhS6WWoz1R5DYKegs/21DqpGaCV
	 0/4wznefigSoG8axlDFK7KB2TFa5kR8f0T4vfy0wUizqKibWpXw2mN0nXYGMqpOnSQjT8
	 Zr20pxp13SVpcQXb8f40mdwX14CSCR+3Cr9+9mYQ0qHs7w+euBBx69bISKP3she0BOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2aOnKEF;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17A4606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 21:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2aOnKEF
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92111028a03so20094696d6.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024613; x=1797629413; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DVY1f3Bl0Tp2HogskkJ9jaCed7mI54Q5P5S4B4hPB+4=;
        b=Z2aOnKEFZObNSHik59elUWMCjB1tMxKp8ryaIgurGV34aEsv4+Q8VV4JEvpYLWo9bg
         yqs2aaKaLmz/xiWpF1YyRHiTFXKxsoY5m8WDCkxscNxHD2CbF2LTXAMmSY9i1+itzyCn
         c6FSvSxqllx6gaysxqRkksSiomhfwBfAmWbrRvQ3qVaqNivfKroJ5LjkCWOKFPiP1JQA
         cq8DHunUFiFyNtJOBe2UfRm/m3lCvNqFv7i3M45UzwzzXExbwtRN4fkBLLS4VafS0LFj
         /XtSjPxu8rejew4CbES7wDAWqoBSb+XaV2qo4SkoXgIIzSKhCtyJEQofDXgXsrE1pY9S
         OF2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024613; x=1797629413;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVY1f3Bl0Tp2HogskkJ9jaCed7mI54Q5P5S4B4hPB+4=;
        b=yznFAP+EVhypqFzSr3fUNic1esHZZwLyUv6UxuBNeB5Sj/oPr6vIUWgIQiQ+3xYnRR
         XUnkICMesr5Neb8d/KpHfrNpBjvu4WtbwDBJfo45V/TGtE7RcpRMa9u4LmxC1TzqWuW8
         sP2QdRgRRCfla905en7Ku1ZLvTLwv+YT9P7EO6/Cx/N/EP/HXoK/sDTvzBxIpiXkBo3N
         Bo9lpFLJe3yGNGefNJiyhEuugvo6J/PabXU+MhoQ+ytgGky7/296ZivbnNJfDupKD8Kg
         eOtEwpPcpni1Pi6RRSY417R01U28aBSvJ6wJYEXGj+TfqH/YTvBO8H3mxNpO71Sv59VK
         KFhQ==
X-Forwarded-Encrypted: i=1; AL+hErG3ImYGRjMQD8wwQHXTANr1qCb0ZQm7ZIJ9LQay0jQD88h3bgPSb/KfwivoqQLnE9LmMOym8yM9JlpY@vger.kernel.org
X-Gm-Message-State: AB4q+uGJTH2a2bTvQOzSTLZU0KLBmQKTAm8ejGbEGsR5K2TwkbgQZfOc
	RdXVu845qBVXp8ePq+egLDrkpjwso7ZztJeDaVP2BLiSOZUSX9fLHttQhod8xWdc2wV0FK7FyC1
	MD4wcp96giQ==
X-Received: from qvbks24.prod.google.com ([2002:a05:6214:3118:b0:921:dad1:8136])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:576d:0:b0:921:a6be:8f56
 with SMTP id 6a1803df08f44-923e5789eccmr52909866d6.57.1797024613384; Fri, 11
 Dec 2026 13:30:13 -0800 (PST)
Date: Fri, 11 Dec 2026 16:30:12 -0500
In-Reply-To: <cover.1796460469.git.jjc@jclark.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796460469.git.jjc@jclark.com>
Message-ID: <willemb.11d09d14f2bbf@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: stmmac: dwmac-socfpga: route the
 auxiliary snapshot trigger from the FPGA
From: Willem de Bruijn <willemb@google.com>
To: James Clark <jjc@jclark.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"

James Clark wrote:
> On Agilex 5, an external timestamp trigger driven by the FPGA design
> never reaches the EMAC. The EMAC's trigger input takes its signal from
> an HPS pin unless a bit in the System Manager selects the FPGA fabric.
> Nothing in the kernel sets that bit.
> 
> Patch 1 adds a boolean device tree property for an EMAC whose trigger
> is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
> from it.
> 
> Tested on a Terasic DE25-Nano, where the trigger can only come from the
> FPGA. External timestamp events on XGMAC cores also need a separate
> series, which will follow.
> 
> I used an LLM coding assistant to help prepare these patches.
> 
> Changes in v2:
> - Patch 2: set the bit in a set_phy_mode() for Agilex 5 (Maxime Chevallier)
> - Patch 2: note in the message that fpgaintf_en_3 was disabled during
>   the test
> - Link to v1: https://lore.kernel.org/netdev/cover.1796106489.git.jjc@jclark.com/
> 
> James Clark (2):
>   dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
>   net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
>     the FPGA
> 
>  .../bindings/net/altr,socfpga-stmmac.yaml     | 10 +++++++++
>  .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
>  2 files changed, 30 insertions(+), 1 deletion(-)
> 
> 
> base-commit: 62ae6527877e8012d85942763a8f3e9a66839e3e
> -- 
> 2.56.1
> 

Commits 9974fd11f05a and 92c4366a7bc8 (Agilex5 TSN GMAC support) have now
merged into net-next and conflict with Patch 2/2 in struct socfpga_dwmac.

Please rebase v3 onto current net-next (checking whether
socfpga_agilex5_tsn_gmac_ops should also wire up
socfpga_agilex5_set_phy_mode) and obtain a DT bindings ACK on Patch 1/2.

pw-bot: cr
