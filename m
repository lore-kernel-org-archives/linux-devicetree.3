Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761262;
	b=cY8weqY4oRli8VZtVOT3iN+OXho3p6i60Dlqk43oZcAp9wOvfp1HUYxjVwVmPcr73Q13
	 DU/lAukzCFUWFfCF3At2ohxJifwX43aqqQB0s6hcN8c6oaQL5TIghGw3MZiOhROQl2wXi
	 rywVK4Zg5ksZwtDa9JNGN1Yy4yZM9Ak9yTNcMez7d/+zvGR7pg4Pdq4cvbH+BknfeUZjf
	 iRaqOPbyB+t492HXGR6LFy/ZnhmDY9XMcUIVZL3JPymKWqo39RbXIRC8OYj/xi+TH67WC
	 ZxbpKirlhy6mW2MruhmWI7pUKD0yY+NsxzYAYQDHIvM+rEvdJpJle+LTIAFAdkRT/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761262;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=THMu05MBsahANcmSb1mp1+WOuMxw/jPz5MrWkANX+n4=;
	b=jVTTMAJubWAEEDCaxPKeX+uDVkSkwBRljTNNinb3MkwMQQFlIJ2lPmXQmNaAx4psa7mB
	 aN16XwIK3Mw8ug7FgONU21WUqw+cksCx/84V2O03WAEeFqIdqrjm482o+M1Faf7xceyf9
	 0wj/nSSO2Fl781IWGQCdwBqlZDvTSjxMBYIb1/VqN056gKOdH11z6rpvNFoZizw2x5jy/
	 6Mz34DU8EaaipryIyT6FP6kHU9XFPKkxeIK7GRxoE+eAt58FVmeSFBraEtWgJiruFGVua
	 s18st1mLiJF5auFbvaFtSBz7kMTeMC2nt4aEolfpX40pfnqQ+Xy0BpKPYAhOpSMzMVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=M9nLDqP0;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C926606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 20:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C926606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=M9nLDqP0
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id ayp9xDeGqVK9Ub1gLx3VSZ; Tue, 08 Dec 2026 20:21:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b1gLxWW9oXduOb1gLxgI4W; Tue, 08 Dec 2026 20:21:01 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b1866ad
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=QyXUC8HyAAAA:8
 a=J_uAHEruYwMJBbodZd8A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=THMu05MBsahANcmSb1mp1+WOuMxw/jPz5MrWkANX+n4=; b=M9nLDqP0w2J8NG1oan2TvybtPO
	dH1a6TZthfyqmDGHgY9SG527zXGxY8FSzcB2GrTlPke28QW48jOmOGIs1Z6GgOYnEIGCkRFGaXUuf
	67l/me258wLjI3NDF9ooiUudYiltC5c0k6GcUAIWuThWW1vtUnEBMpiw8GNITd7G4zLHnKNibREa1
	8sl5KrdO30Zq5QQXF9YikZ0MimY2ZfJYtl1ZHPds73zfBXDCO5nqDSJmrZK4OSa71OBMfd5tvbob6
	UOAhOTpZvf79eFcv4cXXWXFkEQbk1w62ARRHVYKnMA4ivdHWJopY4mzQtxDzcKJ0bE2NnwkEseaDc
	W86u5Jpg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:35652 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb1gK-00000002Nba-2Us1;
	Wed, 09 Dec 2026 01:51:00 +0530
Date: Tue, 8 Dec 2026 12:20:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Cosmo Chou <chou.cosmo@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] hwmon: (pmbus/mp9945) Add support for MP9946
Message-ID: <afd15339-8dcd-41a9-973f-8a13bd5b889e@roeck-us.net>
References: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
 <20261208154214.4116969-3-dawid.glazik@linux.intel.com>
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
In-Reply-To: <20261208154214.4116969-3-dawid.glazik@linux.intel.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb1gK-00000002Nba-2Us1
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:35652
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOqatAAQtu0zFTR6g8YEVJ7vowqZzqzHujZ7tTa1Lmb0JzWadeAZ1exI0EvzZJVTKXV4hDuQpNiwChlCyYPa5C6uAIonzh4dPECa76YX2rBHhmVG1nUA
 s9gTbdZWa/9y4IvkTX/3QyZaEY5E8UWueP8nJmp1hDXZJjPDVp9xohtuesow79DBJlxNJASRnPj0QrctCpRgutSWKuKWDroNOlkXMjYFITkJq3ypJnfsjiiK

On Tue, Dec 08, 2026 at 04:42:14PM +0100, Dawid Glazik wrote:
> The MP9946 is a 20A single-phase digital step-down converter for
> VR14.Cloud. It has the same PMBus register map as the 40A MP9945, so
> the existing driver can be used as is.
> 
> Add it to the device ID tables and the documentation.
> 
> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>

Applied.

Thanks,
Guenter
