Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752477;
	b=sED8PlF8KZW++xLJs3r9JIcCl+iWI2drBEX6fuYfpBqxf/VBn4Y4nnK9cHWi/xBlwrKC
	 7FGVHkuxFwqlh5hK6cCovDNoWgsRcFun5A2yO2FaFW/xc6PSrGXjzAAqkq9thCaqCpbWL
	 qdA4CBtaDsAsC9aSiZ6+gcMi7WTnCXP+3+K+Jce4CVymMVm9ECh+CpXK7OJaHTFNQpe+3
	 Yj01OoKt230Ozmr8fOf9Kt2xGupgm5OiwOr+jvXVHMKTw3f+KLNLNulhCjvfnyvahu891
	 gl2sq6PFN0PCMBEHAz3lMac4awuWDyJrEsNgbsomIE3HW5Q4Fmn7dl4DYgHPdN/74Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752477;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=4R9DbXT0Zc9Zm8UsFHDntYapJpBmhAqq/3LBv5PraD0=;
	b=s2gYQ1xjS4lYAXgfvIfjXzip/IvTdq2wh6Ee4BupHXk3Jnu3s830yqikoC5knqNHL4/q
	 GaLagAS4CU1wQOVadwItPEdB3eNPUjlQ7oLnznpsYn8cBnl4YoRlWgDEqDWR0uuyL3Re9
	 K7vRw9sOyWx/YToP7YzyVFQtrwTPsybAXR38w0LabqhjH5dsp7aWRDY/pf7jFfhErIKxf
	 lHC2H5tLTZiJ68X5J7W/j91X+YpGIrdBLio5oytKPhHiZPVDGfLKQpy3rONnDz2Q4ncuq
	 zc92L2goyuH/Z6WWqBrlFGhaPhr9LOiXEqGAa42ywKbPTMwPx8kt7i8xRKkNIhX0Dzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=N9kBNb+v;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07A0606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=N9kBNb+v
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id axL7xBbDWV16IazOexuvhr; Tue, 08 Dec 2026 17:54:36 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azOexC209ZHbuazOexNBot; Tue, 08 Dec 2026 17:54:36 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b18445c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Q-fNiiVtAAAA:8
 a=VwQbUJbxAAAA:8 a=ommLx38npt8EWNEjxcsA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=4R9DbXT0Zc9Zm8UsFHDntYapJpBmhAqq/3LBv5PraD0=; b=N9kBNb+vIqLYf5BcNWkWf+XRSg
	78UtYeZLX35Y2ROu1UTOWrTbhU2IiAiyuY5jaY4Vw+ZEmaBTjeRcnHDNZuM7qCVyuI9WxcGIzMlvp
	RYvo9ZVjUuCz7CZY2OXFkUDj+3XxRFvuUT+IumwNtWVdgcCw7Bd1wVpTGRqHxOQfaxaOGxJl3YPN7
	l2MTgxpcwlpkZIqw2CWi/X7714SbeB8ap2284SEx/apG2PLU3ybMf4g+HoGaw+R4DeGzBNqpyhi7a
	uwbA/T2wdgPrb2jJYCeDpwTNrxSlz1lC9LjCzq3jvzlXDNoFujYK8umqT05RcrehdrmeM7SKYTMAJ
	euVXUOeQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:45168 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazOd-0000000192B-2lKp;
	Tue, 08 Dec 2026 23:24:35 +0530
Date: Tue, 8 Dec 2026 09:54:34 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-hwmon@vger.kernel.org, Yuval Raviv <yuval.raviv@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH v2 2/3] dt-bindings: hwmon: ina2xx: add ti,ina236
 compatible
Message-ID: <c24b801e-3a29-4967-96ba-35ab22cdc554@roeck-us.net>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
 <20261201174532.3114634-3-florian.fainelli@broadcom.com>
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
In-Reply-To: <20261201174532.3114634-3-florian.fainelli@broadcom.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazOd-0000000192B-2lKp
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:45168
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 9
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfA/1dbyIJ0Qrq+aQ6vzbKuO0UBtuS6P4gZiS/jsEXWm7TjfqWEnXiho/HYCvcwh1PRZQIsqfYT4D+mDx+m4W567Up0/V3rAy6TmWbQGc/swq0okl+Pm2
 Tpj4nbgcyAfxudr84Cs+V9NZnO0WaxHiTPsHnSbW6PXHxiHFvfNa0bFcdM2T5t3YmoOtswR7jgk+YP6WTSJV+9/4eUG1DmUfmuXkJ7Y6pEmiReAscpBzMvx2

On Tue, Dec 01, 2026 at 09:45:31AM -0800, Florian Fainelli wrote:
> From: Yuval Raviv <yuval.raviv@broadcom.com>
> 
> The INA236 is electrically identical to the already-supported INA232
> (same calibration/shunt/bus-voltage/power-LSB characteristics, no
> configurable shunt-gain). Add it to the compatible enum and to the
> same ti,shunt-gain/ti,maximum-expected-current-microamp exclusion
> lists as INA232.
> 
> Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
> [florian: commit message, description]
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
