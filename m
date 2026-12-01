Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168458;
	b=5Mnabe1X4P1Gn8nDrgkUd8cL9VfK2JElqy0vLwKC0jZvWZ22IaEsB+vuD9j9CS+hbzJh
	 cMtaVp/Tmn2SbpLmiu/vNkpQF+7Hazcf+tFPzThhbePYy6l5VyEV/ergeiNsrCkBZGCIL
	 1zDl1Ao3UCVPOReDaCmShMhZsarksUpHm6Ueyq9f7GmXU6bUGNy2pBsRwySSzyu0LtCH8
	 3aVUhj3dAeO0GQ0hs1g/kWXKxRbnEeYaZvyS/d/cpymgM/bL+d+CdcJbrAW0ZswBRTGow
	 YUqEJsLdawaJDlix+sRtYSy0CVv3+h358SHQn/Hq0NGj10Vg2LcwqeYlKMX/mb5TUgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168458;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=5oT4I/IDVFHuGQoeCxGBeOBaCok9indgcQ46VGwa3JI=;
	b=X6qRPLvrZTmQG4IEWVPwVMAOJM4pBSJ80j9qgllLO0ePW6xCDZSlRCtYN9AaU1Zjhmad
	 rdNbXucP/BNKJ93qmyuRagIOuiF4364SOVkcEt1lMDYwQkC4ewBZBDVrs7XxGzBkAOsCf
	 9T4z2c1Gi3Ol2+CsvyyhheLpeL5n77mWMb+EOrvAq1sabqT3N3gu1gE9g/SUi6w2FNsde
	 2DqUt5Pk1FRX1rf13+zlfhEUmYRn9SNa1mg9AckmqrtgB9wLbqH7+z1DtXF90u7ZIIfZN
	 8BfPdhOLP1sxv8O7YgSjdenPySicFeOOw4p0t5zNdYZoutjWstoSOgvCz+lkvGPAhxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1qvtXIkM;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42B6606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 23:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42B6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1qvtXIkM
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id YWMQxZ0XaRiNxYXSzxYDbU; Tue, 01 Dec 2026 23:40:57 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXSyxeGw1b2qJYXSzxNqM1; Tue, 01 Dec 2026 23:40:57 +0000
X-Authority-Analysis: v=2.4 cv=A7tsP7WG c=1 sm=1 tr=0 ts=6b0f5b09
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=xpxefOxew168TlSVL5YA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=5oT4I/IDVFHuGQoeCxGBeOBaCok9indgcQ46VGwa3JI=; b=1qvtXIkMWIlo
	45uj68kyyHm3rPZ5M5nuINEKGN3RVjGx5HBauR6D2pjKa/5z1HEr7d5eKfE0JKZvLZA017HTNR42W
	RxZYYoUHTbpJ6oQxJeGdPGpqzgZHTfrZWNJjcIM9q4yKVoGn3TJxRwF0e6k1yQnoHD2QZtzscgrJT
	G4ivYE4BcZwbFD8+ZxFzrDbJHeSWV/ooXnHJ3/NndngetSMcSEJ7tyk/Q+Tap6wDtwBJ9qy0p0UC4
	PKeFCswKlYUUpE1kyMp/SZiXA2CyvunhH8LIlqxgzCfJS3S2HUEmG8OqrkvuJDUKA22wPlaoVPYoB
	pgD/1ikLFuoGV6/24HacOg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43040 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXSx-000000035Qx-05dd;
	Wed, 02 Dec 2026 05:10:55 +0530
Date: Tue, 1 Dec 2026 15:40:53 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] watchdog: max63xx_wdt: Add support for specifying
 WDI logic via GPIO
Message-ID: <4c3fd749-d013-4b7e-95ce-2ddf5b59447d@roeck-us.net>
References: <20261124050118.87944-1-pepe.schlehofer@gmail.com>
 <20261124050118.87944-3-pepe.schlehofer@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124050118.87944-3-pepe.schlehofer@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXSx-000000035Qx-05dd
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43040
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 60
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKjBuw3nVckOOwtoGi4Wjl8tWt0j2AuYkY4PTaf4CP54F33BpmcY5NRbzcFfCCaKYwreQ30A96h3LRrQ+aIsRehandAS02PwVh21fxVa9ME3G/paW5KN
 6yg2etFgHuIGkF3NTlGAxsG/7tJLxsUovV0/z+Ue3OJ9jyQHdX3HqUSB+JcDaKEDcOpR4v2Vot1WtWcqg+L4HDiOdDguPPmKdCw+oc+qjKzMA7H/IHOodCKu

On Tue, Nov 24, 2026 at 06:01:17AM +0100, Josef Schlehofer wrote:
> From: Pali Rohár <pali@kernel.org>
> 
> On some boards the WDI (watchdog input) pin of the chip is connected to
> a GPIO, and only the SET pins are mapped to the register.
> 
> Take the GPIO from the optional wdi-gpios property. When it is present,
> ping the watchdog through it instead of the register.
> 
> Signed-off-by: Pali Rohár <pali@kernel.org>
> [pepe.schlehofer@gmail.com: use wdi-gpios, request the GPIO as an output
>  with devm_gpiod_get_optional(), ping without the lock, include
>  linux/delay.h, update the header comment]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>

Applied.

Thanks,
Guenter
