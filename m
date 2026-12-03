Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321800;
	b=lS6jvdO9ubbzv5d/WCmRxfCvKTVqJKWERWDSYzGoWr8woLYq+zERkTBcyeCL0PDQgO3g
	 /I0qSjinQphfjUDx/Dw019CKf6iBLpp8ME13acw83uIH4tpyW18l/GPqMctXVslko3lTw
	 uK4KroYsA/CL1vai5BWFE+6uph9KHXg14NbudpIC5N4DkfmenI4CBLTYhNTVPaNurqza0
	 MNFqq2lAo2TD6fhnc+h2DF5CAervka6mQfPNZsEBzkoeRE6ZJ1jNBzSDUxRPEBrCZzavF
	 DJ4KjF8GQGktmDS4Ll8H0MvJcN40fxVMZDxhG0E+dcBhc4fqjxX9mD0AtpBLbZtMkDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321800;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=fV+XVoirL07+M3xnmBiJNNvUzx+SEVFtylwPmHhPOcA=;
	b=owcmzE1RdaMTvf71DUzwXkOz0uy+yccXzeoT9OnLNbh+qWEo22EJFOHhh7jg/Yy9kBW5
	 Nc8LEbsgnYkhcBvuTRGsv6r91Q4MW6n/3y5QwwvPiiYY2kKoL37ftAifd4QNYbTIekVuN
	 Gt3ilW6r1oTdTRGY2pjtqrrGF8hQa+SG4vvbf/zh4V230+aSsD/Il97dhEgSGmi18aScZ
	 D7f9Hec9NtDfuVIwt0UsxyaugBx62ic8zxYy9vhkwPvP+oxfRxmrCNTjx048ZrjWdQcR3
	 aWy8i4OPSd7+/jotdl8ZKupYmdCQt1x+BzaVY9cdLmhuz7BMzGmKbjbtLdiXC7tpIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bezArgNO;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20291606A332
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 18:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20291606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bezArgNO
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id Ypx4x3fsiyb4YZBMFxJumU; Thu, 03 Dec 2026 18:16:39 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZBMExvAoBhDA5ZBMEx2gxJ; Thu, 03 Dec 2026 18:16:39 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b11b207
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=BxgfbMJPAAAA:8 a=XwKJzJyuix3x-qzYtNoA:9 a=CjuIK1q_8ugA:10
 a=-j4ASRGczZqhCHD74e4j:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=fV+XVoirL07+M3xnmBiJNNvUzx+SEVFtylwPmHhPOcA=; b=bezArgNOPQ2Hy1RAwMePDjbS4w
	vHnnLzijmqzcp9fiQcQvJqj0qHpdGLY5MwxudzNP580Qm+dmu1xULg3M2/QMXgq/KLOwKRWq3roio
	fN5lQXzJQg4fvmi+tfnEl/JlgVHH0ILn0KmgAOBKaKv2MGYOyJSHiiOeTLbTcR6NwwUtjXTYh98do
	ayby18ShnVsgeWrdmUwZaYwoYqOk/u7HmtvbE33/Jqz5/TDax+AFE10dpvLq0WZBFy63rCQJwlZXh
	H0eGro1Uzk5JNEdQP/BBpsE62cPIgnsMBPLGXKuyDFJd+Vx9eRX4KfYQaP+y/vaMclWhHePvfoxuu
	cFhqHHtg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:32794 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZBME-00000000B9s-17qy;
	Thu, 03 Dec 2026 23:46:38 +0530
Date: Thu, 3 Dec 2026 10:16:37 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: hsyemail2@gmail.com
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: Re: [PATCH v1 0/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
Message-ID: <52b39a88-3172-4c32-9f18-c8950faef801@roeck-us.net>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203084635.5694-1-syhuang3@nuvoton.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZBME-00000000B9s-17qy
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:32794
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDcojwvD7mdVi9qt1c7WpQ7slbjAGkivBlqPlqVCntr0sFiXmlkATUBTAn3EJpYjVGeh+c8XKrG1aWDqepP6+P0WBeYD7N8Fs20mTVreVWEvLnfZCs+v
 NWCOq9wrFff8FbqLQy2MPSe0adZ1uPGtoYLJAc9MzQERDTnoaaBCpbzQSrgFYFB0iELnyY4GyjtBBI68sxAHVZUD4xSXp6qWBfq8DBvkh8Db0iNliWZ806js

Hi,

On Thu, Dec 03, 2026 at 04:46:33PM +0800, hsyemail2@gmail.com wrote:
> From: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> 
> Add support for the Nuvoton NCT7719W, a temperature sensor with one
> local and two remote channels.
> 
> The first patch updates the Device Tree binding. The second adds
> driver support and updates the hwmon documentation.
> 
> Sheng-Yuan Huang (2):
>   dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
>   hwmon: (tmp401) Add support for Nuvoton NCT7719W
> 
>  .../devicetree/bindings/hwmon/ti,tmp401.yaml  |  27 ++-
>  Documentation/hwmon/tmp401.rst                |  14 ++
>  drivers/hwmon/tmp401.c                        | 213 ++++++++++++++++--
>  3 files changed, 227 insertions(+), 27 deletions(-)
> 

These changes look quite invasive. I'll need to determine if it even makes sense
to add support for this chip to the tmp401 driver, if it would be better to add
it to another driver, or if it should be a separate driver. Would it be possible
to send me a datasheet ?

Thanks,
Guenter
