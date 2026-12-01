Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160464;
	b=OP12KuU742EQn00k/1C6EIKxEYrKl5gBmMw8e65SesPuFEuZ3DXk94v37F+AcBIMbbsP
	 DPWXiPVh5BHOIwTq7brW7sFI7kVHjWQSwaKS1I62C4CVHFX/1V+OyIhW86ezPA7DJ9mjY
	 YMp6IGko/NTs/XZNvkkaM1RIRRzXebGL+Q1CW6XenmqBq0q817hQcJsNi9iue5Vhxk021
	 2wUhMSL2NAzgwcyFnqLATZmEMaUJYtOaqNybw1DPEwSJL+vsNSShN5XFEvKs7MbgXJ3bq
	 y4Y1udsicZFGa0CsdYdtXPWVEHRVEX345EjFzO89YLtxiEQBmbEhl2FmSVZlv+v6Buw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160464;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=AzCiq1f6VKseie1B1LSGhDeGyx3VMBRjVzC3fUHGyes=;
	b=FlDz2unqOuqFAS7fS30Ikxtdj/slHyb4ossg9OQx4FtirrbtrAC2dFPSj5UkTjSMagAD
	 eA0Q+uekvl1lkI9Op1vfSG1V5ve7amfPCQnns/yFnAWgiVfqVORMt7HAvzWhQT6tQyGQ2
	 hI5NwaowgVBYrvBbadWnJ7Mhckm3J/LAqAFcp1jWPHVPw/OXeyaJHRX+aHBfeBWzLmtv1
	 4lzWPT2xVSjdRHW4kbj/wCjDphKM+YP5k4QWY7GxTHR2meqA+y2TMovx9h0iGFkykGyyh
	 +wL3dCYTWurNP3Niu60+SLj5V2au0fDgnBXOX6RnEm+fyM1VIgTGDGNHuPwT7Jnx1Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF3A606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 21:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2382bf051so6417437b3a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:27:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160463; x=1796765263;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AzCiq1f6VKseie1B1LSGhDeGyx3VMBRjVzC3fUHGyes=;
        b=Vabb9ysdxYyXl1lv0ceVvtLbzLJUp/kYrGP8/Ms8AxjxeqZu8mb2GRTNvVpRzZPAwR
         TeT7vVngI0oYOMCgFwSQuep6q2Xh5kgQXYgDPBUaXU2Cdmag3ovh161mS1os/qkszYs9
         6r7l7+1IY1tq+WxJkDQe9Nr/VuYiXikxe7X2Y90UY8ywsnowlbG1JRE4HDmHnWsS6mF7
         iWMIadNiSNbT1CPJ3D5DnTiMCQVlv3m9460V8MrvVWhSJDF3ilQ74xBf7afhPi3WZD82
         2YMN6ITL/mKF1SYe4sOACH1EwueNjndyGjBxWWKFPfoQjP/PdUc1JlX7ccf1XK/WvqB8
         1bZw==
X-Forwarded-Encrypted: i=1; AL+hErE5zMDepcWGjSfhaB3cPvXdFOOUUFhxWf42nQ2qwFmZ35HbkHp/SjOcwzYWhJahlnPNaty+zn8K2lZI@vger.kernel.org
X-Gm-Message-State: APuU4Z9qO2JDI8djrx37P7PVUZGQfi6hc//7hcMDMgARihNBEyUZ+Qet
	zw8fhfQhH2qDsAR9CcjhOBFQ7U4J5eOtBacH9z2s/rANFWtEQaenJksJMN4b1VDV
X-Gm-Gg: AZFdTZeNMuqSOKYZThP9O7YxFWFNgCav7Y3SPSW8YfRux87NhHPgWqG/6hc1xZdU6zd
	DmyH+vaLH2w1dzlDktQ8R99JA1caw1YPYOMWu8/plkysLE986PvFafFBCbHunELGaND58dA0pJh
	gmWiY+/WkcmwNeXt/SDlig+lU7KY/eWr7/w6CJpSRdEWGmUVNHqFol1hQ8Pq/jzeHuMs+NOGdGN
	ItNF/8W8zetdnXcn72jPS7+fndCR3jnL9cAfXF/u/oGDGBgK68y0+26TXm1ujRmn6DIfuX76/C8
	wMCuIjvk9+paVB9PFtyLz6bFtOT+mc5Vi+oCVWRf9VzmIcpXJtBgdfLCUaO2lknF35mPxgXQ3aX
	vdCb2AJUgKmibUMkh/vjTTk3fjZosLY9iCuZs34z3bJTT1oCyxC4x+FJ+X5+N+Y6R7MmMACFxR2
	dCgLwnAr6ThSX8iPPCbWMQnCz1JUpmYKlrIgaGgnr85ABDbewIOfBgDQUTnbXp6BD5AKFRzzFuS
	BL1Xx8yI2O02BxspLBHVv7IcRIiCSoRfucj2gbE2EN/9iNOuWktW86AQhGYMS0iJ0X/wA/nXRrm
	Pfa0PIVyOLpOkgTFSU1ff9wbJfOJGABliP4aj8sX37ng6+MahCSyVEcUVGd82eyz4xUWY7ljFWi
	EpgRWm8djFeItp3WAFPk9/AQCPxIXxEnNjLhaf68QOVysfA/RGovE2hgO+zM9Kdx9
X-Received: by 2002:a05:6a00:a904:b0:89f:fc75:6d99 with SMTP id d2e1a72fcca58-8c87d51f15dmr35528811b3a.60.1796160463218;
        Tue, 01 Dec 2026 13:27:43 -0800 (PST)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com. [74.125.82.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm20977338b3a.7.2026.12.01.13.27.42
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:27:42 -0800 (PST)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so6563959eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:27:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH9KZMUZVxAedMp54pKekbUzHfjEpYjuhLp94sBg7cG0RrEbNewjokLKXpcRpMiTzZ6Jl/5no3OtFTq@vger.kernel.org
X-Received: by 2002:a05:7300:cf1e:b0:36c:b138:651e with SMTP id
 5a478bee46e88-3857093fd1cmr43336169eec.22.1796160462278; Tue, 01 Dec 2026
 13:27:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev> <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
In-Reply-To: <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 16:27:31 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ76jnD_xGUTMUUkH=dOaOetmO6BAoqUX_scpmT2FcuZmQ@mail.gmail.com>
X-Gm-Features: Aa3M54o-V1twhjycVptAzq2C781yK3WOouS5tkLW4cfM9KtC2lZ-5fFnkS7Gwak
Message-ID: <CAPY4CJ76jnD_xGUTMUUkH=dOaOetmO6BAoqUX_scpmT2FcuZmQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
To: Andrew Lunn <andrew@lunn.ch>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

> This works well for MAC/PHY pairs, but not when it is MAC/MAC. I
> assume you have the switch inserting the delays? That is O.K, but
> having a comment explaining that stops DT developers trying to sneak
> passed a phy-mode = 'rgmii' for a MAC/PHY pair because there is an in
> tree DT blob doing that.

Yes, the switch port inserts them on that board, and the MAC adds none.
I will add a comment to the example in v2.

Thanks,
Joseph
