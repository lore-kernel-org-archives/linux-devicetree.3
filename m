Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679604;
	b=cdy8pKgierb+goHPhZ15YhxkjzQXuCNC9u4ctEpaagBw+kfFz9h8I5ICtLDqAuqQCSTw
	 Hm1Ivf0lf7sQ2vvUlZkWzXMoaTwdPkfNr2X2af5uQh/SMKJryoOXzBDZHyOqklsuG+H0h
	 EaBkuO8T/zad0u2429SHbbYY812RmoDFVx3LD7jW8iMFEmZMdSwMPZZJG5alRMO6wkr4B
	 uI/9J3uUutRRHVnFt0t8rGoTIuqp+ZxfuTQ+gInOe+itQtelLOGlED341etC0FtOwe1tO
	 P7vMyFxMmcL3kuMfmX5y0qVi+EezC+hIqG+unTjFBIhIM22P4Tm4K6ShMRbOXALi3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
	b=ehej9gzs/YvncKPRB7nnIzzzoKoMFJkG5se93BO3ThxdezQL3WV3RiIiGHj8W3UXfkyr
	 i3Bbeosb249ReGlw90PYwLunBD0nkdv+eHUa4rRB1GPlKVUK0Oh1ACZA9vTyHcDlj9B7S
	 Ue/SNzid3kuG2dbxEDYjT/4FAq+ZBgsSSkHqtXXs7PqGzH6mPcesUjsi7qs2bQFIAPjM0
	 tQVX7NnVJBgcA2JXgMoAyEhOs6VjR7a3XIpfPrdCAN1Cs7KiJ5Wi659Z8RBXkKw3/azbW
	 uRRnp+3HTmE88SMK9UjeAipeR6otce0jAOtRTGetET2PghadwPNnBxdTvTk96HTuRHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCpSExyu;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19347606A33E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19347606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCpSExyu
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so6939938eec.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679603; x=1797284403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=OCpSExyuELSnDpy1ewlU2j4+smk04S6VUjWHlnsOBbDd+NaypvVNgw2Oy8XLi9j83f
         NCGUCqpbgMUQnP/ay+xHURZ95R54PiXoAqL4iABHFuiI4iX2l6uSfQ45FAgJQH5K3L60
         RY9sypGyN/5+MmwyiTqfVHJjoB8u8LtDP65/pB7vtA51OY1wPpHAFQPTTIgcG229pMKH
         5XJBQtqm2LXOaDNa32bJp1j8qSSRNDHUhefArKJCOdhx+NMrQ7Y0RCplyL843F+fssF8
         hJIZtMz/nABgc7h2yI1FXxeM/OKfM4+4Rc+wJ+7uWBBBaKO7qaJjbYFwzi+kAdh+ckt9
         MIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679603; x=1797284403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=Lc1IE91mNHHk3ILbRqpCmYbtJuiJIp+NUTkhR8jeNNTquYMFiBY3ADRFJ0E+qy1Y1/
         IDV5x+FQZbbJdYaF+jongQqDXU8K0b2iUwzHWZPdTwvcXjqfLU1tcYYMATKJXFo1nbWY
         3ZufhdvhAWvmOxju3gfRCHrAH4mWW9It04Q9l/gboidtZAZdyW5JHEUKfo5hBTkfVuI9
         97Jw5XCdopmWLrq2IYNE+b8Z43z8xN8GUgyFF0nfcG+xl3xiNOsYlgroW6IDFiu5AJPA
         5HDmtS96rW/psfxg4SnhpPtQ5lFk5C1t5Dmr0HJ+bbZoaM9ceUnnD4xAoxIeg24ZMOiN
         yRzg==
X-Forwarded-Encrypted: i=1; AL+hErGCwfzvFqkUGFwP7xs0mPnD/q77Sbmp8fXcRiJMDYQxQR4swut0jzv6a59wlTJIGCfemHBz82pgN+DQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEeYYEbc1Lpu2Q1gpNJFONnWT9AVfNhkzDEt8wclxnDw90KsiOT
	7PTSIBGJ9xNaL/4tTEAqZMw6L56mh4EGks6YvPMBUrs/rxPsf3E3Pu2v
X-Gm-Gg: AZFdTZfXJhm1VlY/NGC5uEGXN9Fwmm2F5Up768TdeGSbdCbt54iA4zErg61eQc/UR1J
	jh3WsloHASnEyMG4ynpSYNAsXLYzCDsaozIfdX2yNsdHsObicLm+GUU9aj0N7zZCWizlcjtNGRc
	gYEsuE6T5KiM1jVHD7pmihLR1vZR0khRdLMtIl3M4EjdUGoobCyY8aa0zhrI8WR4g4B3J2QX5OQ
	JxdPO+kG7Pk4vIzyuI3HD/PDfgqqMkyMnMgENXQ1N1Kxzy2AzWgOG2xHioP/Bx9o7kJgb7u40e6
	8Vymz/11+ldwPfZskvXpM3RVqxU1NmErtBv8BH0HYmxNkyr1bzI/mrqw1kWKe3OgnrL4+KX/Hji
	Rgs123eAGtBDtQ7sgE/VN148frI/ER2744jg3Zyzg+4/+9KbuSiaV33/4HwuZ23AVV/3/wL6j1M
	K3GEYTqXunbC1QYcGA/PpNCOjm+CCVpQq4zb/46TyQWoIi6ERInkectMk/59TvjqGvCTAtSzrZD
	rVbcp3JCWyU5AcexaugPL8L0rEo5McDIBXb77dnJKWXaDdDZa5jq4bgKF6NBWhvCl962eXYUN0Z
	Kq5/L9DBAIaSqcRbb1PEjwOdUefIRF/n6lGojIS6b6cqZx/mdVxpdaGlJohvNIQBNakNDQcy+0l
	2/h6V0bO6+lo158OR+YdQkVW94ff6ApdCU1Aavi9JW7GTGFpU
X-Received: by 2002:a05:7301:907:b0:369:f291:49da with SMTP id 5a478bee46e88-3875219bfc0mr12341689eec.40.1796679603141;
        Mon, 07 Dec 2026 13:40:03 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:5d80:1c2b:a0eb:d0c1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm52743596eec.21.2026.12.07.13.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:40:02 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon,  7 Dec 2026 18:39:32 -0300
Message-ID: <20261207213934.315664-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207203810.GA3287559-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org> <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com> <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org> <20261207203810.GA3287559-robh@kernel.org>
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

Hi Rob,

On Mon, Dec 7, 2026 at 02:38:10PM -0600, Rob Herring wrote:
> No, Vinicius' series should be fixed. We don't want incomplete bindings
> nor patches that don't apply because of dependencies.

Agreed. I have a revised binding that keeps the D1 fallback and
requires CLK_BUS_OTG ("bus") for the A733. It applies on linux-phy
next without the DTSI patches.

> Or maybe this is another case of needing a bus/interconnect driver to
> manage bus clocks?

USB1 doesn't access the PHY0 control registers behind that gate, and
works with the gate disabled on Alastair's OrangePi 4 Pro. PHY0 does
need it for ISCR and PHYCTL, as Alastair measured. On D1 and A523 MUSB
holds the OTG bus clock, while my revised A733 driver enables it for
PHY0 from phy_init to phy_exit. I haven't found a need for a separate
bus driver here.

The binding checks and the driver build pass. I haven't tested the
revised driver on hardware yet.

I'll coordinate the DTSI change with Alastair before reposting.

Thanks,
Vinicius
