Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752447;
	b=WKfso/wvzR/l0n95OmmDa2tdM5Mvezx2rlM0LV/WFlbGULjHIFJZvIP2mmAO823vS73d
	 UzaKv1PTKOAnDeWLN2y1e/fUJ9DuP2haiwp4bwTsybiUPqXRHIepV+DgoKTKPnmRf/i5k
	 pJVtYa5a6/B+N1POomUN/w7p3ZF2oXlXFX9efkSYHHM3frJnGK/6mSY9F86Spc51QOdF7
	 Ge5qPlr3Y86nPeSMbjOfv50zcEzuN+Dhtql61mQc4q7GFQiC8RcGwL78EX8n9BMOiaPJI
	 ZaXDXZu69MARXksTQvC3cbWkYWLcoQfBKOvo6qA5oSc55+d9f0rMNlUFx7kJWEKE23w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752447;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=2KP73V9gME4tJocSniDsl9ADrLVlJUGAe80oPjiBMw0=;
	b=XjII17/Va2ZE8lFxMfRZOZ9AAjsU+vX3KMMqnaDA7oRlZuEiq7NlM1mUrQB2Y1VqB5IK
	 07J3o/nN83RI29kh/CrpGdu3YNTIU0N1MSIOdLNeeCmeVlHtCT5ZkyGjijrVcXe4ESrkD
	 AwzrlIPJacelLXnK9bet3VxR+Ey/4EXr+KM0eQM91sT7MWAeRczkFEA6pgkmIZdolOYzM
	 bpzFxNkm9NRVHlbUafrGNCtWWfC0Rh0O7qRPdIMxcNQqPysuS9V4MYpL9lMn1uSqq17Vj
	 6uhlXhg87hYSXhzPpZ3d0rLLGuwgZg2mgNFLJTzO8B1eryoRHmMB90v9zfWa1HWFG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0BrVEVfw;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD96606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0BrVEVfw
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id apBDx9K4GV16IazO9xuvRI; Tue, 08 Dec 2026 17:54:05 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azO8xfHU4dTimazO9xpp5H; Tue, 08 Dec 2026 17:54:05 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b18443d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Q-fNiiVtAAAA:8
 a=k7HUN9gdAQc8AZQ0w0QA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2KP73V9gME4tJocSniDsl9ADrLVlJUGAe80oPjiBMw0=; b=0BrVEVfwD55CPUgnXhAwrkyonL
	Q0OamPPlEDBsOvbRCU3Zn2qBBo6d/ECvoonlv4DHK+fWCWDkC2iOUkzm1b/QqZdvPcDWTzKWf7BkT
	+DaMRyy9E6o4JMbhuP1DNY/gQHGAJ7zRdYBWtLBW/OG9iGclf3+d7fzX+cRAxn6QUnYfH27iC57so
	jqL/jO5LlTAY8QZMKcEPsbkNH2t30/g3nX+5L7emmUr8QnU1xo2MKwml1rn8mX+iaf372cYlPaVpo
	N/knZUcEVIGxv9bMODiQP/Msif6F+xawpB/xjqtW+o4TULi1e777xZRewgzpR+1j7MOlQkr4LciOA
	bf6JncDg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57744 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazO8-000000018ll-1xoa;
	Tue, 08 Dec 2026 23:24:04 +0530
Date: Tue, 8 Dec 2026 09:54:03 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-hwmon@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH v2 1/3] hwmon: ina2xx: document INA232 support
Message-ID: <2847a964-8c5f-4cd5-ba20-ecf041164cf4@roeck-us.net>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
 <20261201174532.3114634-2-florian.fainelli@broadcom.com>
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
In-Reply-To: <20261201174532.3114634-2-florian.fainelli@broadcom.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazO8-000000018ll-1xoa
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57744
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMarc7OojlvgHL4lua1CuRzARl+xeT7Jb91LTxfBfDqHYhEllvs71ABMiCOToQ4kPlVPlL2LQUVmHeNa67DOAk6a8IAE1Put2pyuGUjYAesh1x0Bbbjf
 UcblVdTuRJ/+7nh9Q4nIP3ITRjLiVIXtuST9H8pPcamVIXxqB49MXm5yI4yhNHmSr2zTrqiuHGxbj554Nchp7oZOoJO2tjkUgetyxFyWZi9bA3Ua2F7oVVnS

On Tue, Dec 01, 2026 at 09:45:30AM -0800, Florian Fainelli wrote:
> Commit d1db9b08fbf3 ("hwmon: (ina2xx) Add support for INA232") did not
> update the SENSORS_INA2XX Kconfig help text or
> Documentation/hwmon/ina2xx.rst. List the INA232 in both, including the
> supported chips entry, the description and the alert/limit sysfs
> entries.
> 
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>

Applied.

Thanks,
Guenter
