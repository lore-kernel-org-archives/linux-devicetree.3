Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257524;
	b=uOYk9ny+YaoSKEJ/SqTKlEbi1GPgDvjZiIsHOM0FnoxrvKzCC1TxhJ9KcMQkhKzQcbPl
	 o1029RxT0oNS35DF2GexA0dS01rBqaqBUcQyAC1msf2YmrKfxTAsKG2EQoqRqkIUs79GO
	 c/7GB3O4bdFnBvdO0UkiLBLlciFVQXBaIcgJGm/vOAkgL5rK6RhRiOGavkFX9wFU+h5Bj
	 T31ym9ITWNWOXdV62rXUA+guXxZgaZ8+K5zIH2Cid4h8mHq0kMRLnSPJISFtNqQb8Tg6D
	 JH8M3bjPb5TRBVEcJYvWbuQmTI1bQHPORw0OXLq/2n6O517VAm6J6QMa2Qgy7BfFWUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
	b=mvEXJcAIyjWScZD4BaWuxaSBh3AV4qPmFXYjg9Nh/0YBmS++R6CIwtYVSQ9gHH0gVGWt
	 IC69LmcnDqZWHtIsRD+yiiQGrnjx+q+HZM95CU9MIIUdmCcFQiEbaNy+mtT/czUyonVrp
	 IJNR0HyTMgtgSYMNodV/lT90MbOjloqBXVvyAEaYUJb2n5Azh68mrict4wl+5S2/EUCtk
	 t+QKijuCLg1b+CQGd2PbGtu8DTtVjr5LI4lM0BBFeroPJBxDwPKZZwuHmCCa+lXDEj+Gf
	 /WAHHrmiuGaKhZl1wsGZXmHo2c67Q/f/cme+oQ0ABpN5cKCgal8maH3DZkQQap5qmng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+ApLo0C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE1F606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE1F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+ApLo0C
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db23d8892so2742503d50.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:12:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257523; cv=none;
        d=google.com; s=arc-20260327;
        b=RkNJbFr8LN6RCt4shIywdrYtrDitKIPyRoeOTbpqLERZNgCmLW4Ihrpdltzh9CE6Mm
         ax2LAl6IR09dOLx6Fo7fZW8wRgdjKAHrhPowlAvqRdGa6zA1zZroLy3mZwWtGLWiYyaV
         kof7DGG98I5of09gcQ0j6+b9CpCwKN9r/43n9Qt6/EWkYw19yxCTs4aM37D02K8R9NiL
         P3wBIgGkDZD5dvM47lTUyj1Jl2FZ7ZToaUgK8A71W//iWeYodZDH7WfqDkfaBSykn23Y
         RVcdcKAnX24URg3AlA7LeDKv8RE6Y9ba6nMbd2c8xgm9/CjcE9Qhwwp7vNWzygEufeEq
         yKZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        fh=o+nNyrC5clxeReFVy27U/XOG5xhuAhm49GSlTqg7b58=;
        b=GevDhfChBaB8J63sNlkfgs4BW7cazY9dR7t70dzXll6LLW4sf/7UlK7O8m07i8fZiZ
         DFkUXXCZKUHBqL9a1BnOq7ceXiUcYWc92ykIMWLZT/SSUJpLpq5aXDwn8+RkJYaovHL/
         8cCW/zM9EEs1lc3ZVBaavj98GRKDQ4vUO+v73cbLKl6+82nqO9C8h9Wc3TK78GY2Nsda
         Vk3Yfaz7q9y/M2ICM+OKSTu6b/PypgrxKd+rtbnqqbWnMnVNN6PqopER0W93vhfGCCzZ
         vw6tTs2pkRCefj2/qG1p+/rM+j6exMaBYUSFlE0/QurGQvuqZVsto8IUsaWBOmhOEPWV
         K/6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257523; x=1797862323; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=u+ApLo0CGNH5esb5PVx4FrPuWFQh/+1V+XHPgGQcg4O7JhEpA/H2rMj0xX58cn53e1
         r+mi5NM8a6eWPRqu4CJbx3quhyUT2D4rk6SLoiPZvcIkVG19Epj1fk2TZS5IpchHJX96
         aYI8lEBI8DKsG3Hlphasc7U1m4W7PwCUdBRPdiE+CDCBtltJZDGFskb4zG69sPRZDamC
         CYSexwsJWaqb8PaDFbu5PKTGGgl4uaFDAZHn9knR+0zXFZ1I+gt8RGWWol4GpUrF9G0G
         HQ59DToIHLagr9tJ1jdWxilpL+StvGZ+tzVkFVLTRZXqqO6Ib1x+KF6N5Oh8XZku/aHI
         LiCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257523; x=1797862323;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=dDDFrJEeilYE0VOPeY3wqQxlcWgj3DpO6hi6UxKZ256f6r3NkftraS+eVw1T7iPMSj
         UlsQtTPX/d1Qkf6Haxnr9V9IDYThfe8xHGftGA44RFymL2vXr/wf8Xzo/gg6hAkG2Kjr
         FXgk+piyeAQPcXxPCqRPhIGDQebCp/1oGEt4MN9DaXYnE5pIZKdKrJLzOURK+ILBU4Eu
         jKwZVs8H7HzewGsBoJd3Fkvq1fEb5vlqc7VhpwbNc+O2rOKP9wOuqiylH54s4ywZanSP
         rIOB4Z6x2A4lE6w4hSd/WLP8456D0IrcxWNgCXlEetJZyq/UDgPanvkveEnWjsOWmrzz
         UyBw==
X-Forwarded-Encrypted: i=1; AL+hErGJcy7QiNsviy5zqBkB67ZAewTyjhII78HSIvJDulfjozAlqnL8ue8G0Tk1j95AVw4fdr8yP1K6/w1w@vger.kernel.org
X-Gm-Message-State: AB4q+uHkK12vtREAiH3M6wmpUW4KYhRn2qO9j+qVx4tf0zDDO3HN3Ini
	xJxKWeUZ1ss/i6RSDpsgpTv1UFS0qoSatr/mJ186Pf5XVMy9VWn/d+AFsy4jgIBn6ccVcdCHF6T
	RONzap8uT8bzKajNJBagnrMn2BvuAcvk=
X-Gm-Gg: AZFdTZdqjUZAfjpbk/bY3xglV3931eLGVA/gzZjq20jaXayZSAIVgeJXX9C6gPivAMK
	zGL51Fvf1Ks5GsUIKDpj+8es3c7Elc3V/B/WCG6MILbQ3QIiTCMNWmLUK/diSXSPNeLaVAcjcJH
	gDT5lTwZGn9EzPUO7mJH10Wky2uTAG7rwdby90+dIZvwpjVMOUx6zM6B7J6tDXpNEjrZHJmyMe0
	CbLmylmxroV5UKZ/uoRh+xSQcuTYEIUXCgPfRXZ70A7V1BttC3EGljOMFgbqZUF3bLKb2Qm7SVf
	LpBQ5ry1ZAyFpyT5207+dLk8s8QuxRuUyAayOAWbhghjCOXyiqLnp1I9AD0BDBleE2fEMxfwACZ
	E/nDF8Y5ZM3LDYa+0i8s5T5I7sKw4QWaT4PjWZq7T2mOrXLaYrNUI1TL3IPJewQ3e62ZavfAcal
	p0PU52C75VIwSLAlapyOWI05XjfjgExql1kdCV8SUVG7ytmMjnHOR9wngPaoxpmDC5pgbMeJ3kJ
	SA1MI1IQpPbF1OdXZPbIng14yhcsVw29Oo7vZZj2g==
X-Received: by 2002:a05:690e:138d:b0:67e:64ae:90be with SMTP id
 956f58d0204a3-680644df6f1mr3546831d50.66.1797257522894; Mon, 14 Dec 2026
 06:12:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:12:01 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:09:21 -0500
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 14 Dec 2026 08:09:07 -0600
In-Reply-To: <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com> <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Mon, 14 Dec 2026 09:12:01 -0500
X-Gm-Features: Aa3M54okZH2H9HcFdsg_mFzDzxA616kA00NWqi-Ml_LbzfHptDRFIIvMu6h-c6s
Message-ID: <CAKb52UR1XUjj8W00o4tF8RvX=nkYpdCTL=NvT7KjHe=2CzZ9dg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

> This did not apply cleanly to net-next. As a result, none of the CI
> checks have been run.

I reproduced this on net-next 5522001ea087. Patches 1 and 2 apply,
but 3/8 needs the MT7620 frame engine support from the Ethernet RFC.
I'll submit the PHY driver separately against net-next so it can go
through CI on its own.

> Is this because of an LLM review?

Yes. I added the retry logic in v5 after Sashiko's review of v4.
I only reproduced the MDIO failure with fault injection. I haven't
seen it on hardware.

> Generally, there is a call to phy_package_init_once() here, in order
> to initialise share registers.

I'll drop the private init_done flag and use phy_package_init_once()
in probe after devm_phy_package_join(). I'll keep the per-port
settings in config_init().

Thanks,
Gleb
