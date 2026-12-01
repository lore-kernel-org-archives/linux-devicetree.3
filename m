Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116855;
	b=sCflugnqAaR40GrwbtFNcFIUTZeuF6rY0qFmZqFkLpdMbwX3mcW2L4OprVeciU88KyTM
	 QD5k2SfjzBxuVsy2jzTO57YJI8vB05J7BmWYgSChuL0wYzT/SQmCkBQRHcale7KPtRO5T
	 ZvUk9XVJEjA8N3MOl5BEux6VLkMe7mlCuYQtha5zw3LcH/i4XMeO0qLKECQW6BE4IGWid
	 jX1lj4O0B2NHHaK9LxL35QVd3u0IjsAx7AhGcQ02xcXqa8dV9mkafQy6ViyVPOt1nW4uT
	 KHHO/bNpU/zZy5r66Q9CLsecn3icV7CbshOCDmJILsNh+7ebfAeMsD0NEBWq0iWUdqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116855;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=sfNja75eTdu3PJ4LZRc2ZvHmslYnviHo2++TMUJxWpM=;
	b=OZJ5joZTNYlxVRG/y9/mD9uyBiDaC4qhc5R0j94s/O0LSesQJUZbS6qaxXYUnwyMmtYe
	 LzLMPEQbzc2TU5ahc6MYSyx6VFg7m/RlhEEzHJ4xMZXOq9dub2WKLmibFsdVocmbnVnQU
	 JpaqCyXySw7mps9Lw75abHBzcf8jcJSPoBflt4tJos54FDsIWvQwZK4uN9NDIiKlBN5vF
	 MyW+fOWTf4SgO8GE3ZFnz1M/W0nyunGAXYOi+9Crc4q3sNyF1uSAB8QkKDdupPDFeC42n
	 9waPxOF4QcGsJS8iKFUu1E4/VBbGo0kazMLiBBY3v1cK41++ajKekGXMR/1V9xzAcbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F41F606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F41F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1380763a91.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:20:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116854; x=1796721654;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sfNja75eTdu3PJ4LZRc2ZvHmslYnviHo2++TMUJxWpM=;
        b=T/yHH1V1Bsl94cg2uTW/AhJtjZWE/yc6f3wLwiv9C3JbvSZer19ttq21RmCTazOAcl
         uB5FBGgfAW6UZIyZIaqtRAf58C9y/9ko3VmZFuXRZQfrHmeKigKF7mwJEiS6fYgNpMVt
         ukd6CQhrde3n64BV9bvThJVbYSKW0qDxIa4Qt4wZq1Wj8jlLDIkomEIWGBmUPVzy77YI
         Djw3YxjPbVkhLgueQzSuJ9H4+oJhYk9g+du7GkEsEAT2RlXvJIstXBn47iSJe90PQhSd
         ReAGvsfFzIG+C6DctZSd7eX7oxHg+GlAftxZlO7LALSSmmpqfIVcE2dylTU7U/v7jgJN
         F2zg==
X-Forwarded-Encrypted: i=1; AL+hErFrMHc78GPGlrCWrNJRckMdF0By24Ss10g177vqPBtF3dsEKfQAJdGuyzOElLEvYyM1/COg5Fh3QbfG@vger.kernel.org
X-Gm-Message-State: APuU4Z/a1JC2X8Kd0JHu6+SvB/WNtbOoo159b8YG5RMTuyaqc5BZOdrE
	66+5zIQ8FvxdAlWCyGdTn/u54whFV2r9pZ09LWdTwn9DMQfRwI78TZ7rEaC7QEKO
X-Gm-Gg: AZFdTZdwcG4P1Rmu18mhj5wL2er7E/yZ9LkvrXlAdGXE9NaO1HySm9oJF5Prdh0xLrW
	e6cEK4DBkDohdnMVG+8tuIZEokeYk9pC/63g9yfy9VU2oxKs+sbf7R70J3d43EejvSmSFYXgDvR
	vMnTrlUD+wvJC8Oap3YQJHr+RHMSaVWYH++uSjIzp4A/Q7bdXX//3I5U2n6av8PzTiP/3uOvzME
	RtrG25eCzImrliFxAAaJ/DoXhd8txTkPefPbrXpEegB4hcW0L9u9Is1KuD06CzROZ2yBlZ88Ma2
	2nYW4z5LYbPfuBWcH+5uzGGgKNAHS6PeXmldi8v9Khpqd/owjDy2kRNtp+CBu8YdTvqCjeie/ET
	h5ncAIhYTXsRuR/jO04IFbv93/RmlUVyBgaUQCAL9Ep7QTZdpNkSiIxitoKSObWATExV/sbSpLu
	T+V79jIgVd9Ks5HlX/cPSpxKL1S+1o/UUG5qn1FpI4LmMtAkDXUtjmRv+N4jtBaOfTP2hmCQYwI
	UP6b5ZFF+5qfgJh7uGeEtTZnvR2uUmo0ZFa8PLGG9PbvbPH9JqcLwOZ2kfdEPekM20J6x354TVs
	mFrJpHUBSGndWCxc3dMaVmwcgdoBmnL80ooRtoOIQAP78154LUP0L/O85gCoD04Mg08cujHCDJt
	PVPWkGad8RhuzlC5AdZpJOybLH76gwavALi3Znre0bzvNQg==
X-Received: by 2002:a17:90a:e705:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b41c9750e2mr34398800a91.51.1796116854301;
        Tue, 01 Dec 2026 01:20:54 -0800 (PST)
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com. [74.125.82.48])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm19901097a12.22.2026.12.01.01.20.53
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:20:53 -0800 (PST)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so2033436c88.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:20:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3RCnLBLf9jir0Ndw8Ko7a4F39dHNJXdAQ79us7BsaBdkYcOUxu5bGa+DFsvwPNLjYD86EE9eNmDdW@vger.kernel.org
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id
 5a478bee46e88-38571417ca8mr54535492eec.35.1796116853434; Tue, 01 Dec 2026
 01:20:53 -0800 (PST)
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
 <20261201-e1000-phylink-v1-2-21e6f1c816a0@telaak.dev> <4f29e730-b8e0-447f-8418-fd11907ced81@bootlin.com>
In-Reply-To: <4f29e730-b8e0-447f-8418-fd11907ced81@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:20:41 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ6xFU0bDbdgFsKcRSujYVRoGQKXoMccRe-hqtxn63NmiA@mail.gmail.com>
X-Gm-Features: Aa3M54pYHVXqXY0DePgiMduU5CCDJuAgq9E2SRVflXfgN-U9kZrNrFPO7L7CFGQ
Message-ID: <CAPY4CJ6xFU0bDbdgFsKcRSujYVRoGQKXoMccRe-hqtxn63NmiA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 2/4] e1000: use phylink for a CE4100 fixed link
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Maxime,

Thanks for the review.

On 12/1/26 09:58, Maxime Chevallier wrote:
> Nice to see some steps to use phylink in these drivers. I wonder what's
> the amount of work to port "the rest" of the PHY logoc to phylink too here,
> likely quite a bit with the NIC handling the PHY in most cases...

Quite a bit, I think. The 8254x parts drive their PHYs through MDIC and
also have fiber and SerDes modes, and I only have CE4100 boards to test
on. So I limited this to the CE4100, where a fixed link to a switch
currently fails to probe. Without a fixed-link or phy-handle the old
path runs unchanged.

> Not extremely familiar with that driver, but can't we just
> check if the struct phylink *phylink pointer is set in the
> e1000_adapter struct instead of maintaining a bool here ?

Yes. I added the bool because e1000_hw.c only gets struct e1000_hw, but
it can reach the adapter through hw->back, as e1000_get_hw_dev() already
does. I will drop the bool in v2 and check adapter->phylink everywhere.

> phylink is an internal framework, mentionning it in an error log
> is only going to bring confusion :)

Good point, I will change it to "phy-mode must be an rgmii mode".

Thanks,
Joseph
