Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686033;
	b=xHWDDP+n27UStZb4zihycNdEvt7qrMBrN7VfvOCbs8cN8M3XnVV6MM8aXnf+4sFOM8kd
	 mb+heLeMC8uZzCUwRmQFdHm2bO08ECy6PM3DgAr2Hd1Y+kB/q1bvmz57IanyGM0V+MQ2A
	 /YUOFTTvDABYVqh2wpPzKBl+n/mFaw+f0X/QSSKv6rNYON+Jl0coY+eMt5XnTk0bKHWgE
	 j2nrP65isXy1r9AlESO6ruwY+WkmvJu2MYLyrUBHLB8mXf8ViKN5KxLwZhKzzUs94e42O
	 h8/LPcMcw+qlaIMaN6qdgUtrWrz7KOBW+V1x/LDQDmM+nSHHAFmPvJmycfe9pecUPdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686033;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=0YSvdNA8zV0tSW7s/YqQpsoquH998VVQxpc4kA5959Y=;
	b=GnZyjZ6AZA5mMDvwlRNfqqa/W/DJ8IDsUdl4HzTb6PNQwcdca9WwnrMi9larElGk9o29
	 8uEVKqeanUTVGK721ltqy0zheDpl0qFqYxFFTgTwh6oax0878ULLXEAjxumekt+KeVBUw
	 kzYiXZB/rrQutJ19tZbRTd5bGDNbPaZpSTfoN7lyq1yOObxF3IUurGxlNTegQ+WgDmNmH
	 60KA4t+e9C9HCXCa8cBwzc5UJnCTuWMmr/iy/n9uJNjXqeh4lA/r5FSaeeD7xrI+L2+Sl
	 vCwNeny/tOYKQ/ppXNH3jOure7ksBmQW/OEI2+gpTkQ60W7QM3EkQwlBC8vHBF3Tg0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=cvHuOrpx;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5E2606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 23:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A5E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=cvHuOrpx
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id aciyx5q2dV16Iai6yxnuVN; Mon, 07 Dec 2026 23:27:12 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ai6xxUfA9qJ31ai6xxbFZp; Mon, 07 Dec 2026 23:27:11 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b1740cf
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=gAnH3GRIAAAA:8
 a=nGVBan_FBGgAt2btZjQA:9 a=CjuIK1q_8ugA:10 a=GiPHQlO4o4oA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=0YSvdNA8zV0tSW7s/YqQpsoquH998VVQxpc4kA5959Y=; b=cvHuOrpxeY+1J4eWg6FETKstOA
	+cYtL2Y0IRvcgZM25mNTe+a1QQB6lLQerMMbAmdzqKh1L88fdC4HOeU1Dv22l/wKc8NH4yUsaCayG
	Jr/lvI1sZabWR89ifscMFBoK5bMkK8Cg3Jn3goOZSf6LAYe6lNJopg0E/pZFqFd8dDpsGai3aQedM
	ELB3/Gglx1A9vAYp85pXlYSVsvnp70Gwtv3PK+h4Og6CXn3oX3EISLdJKfvxMKFp+AQkyqwjyiFX3
	4kpcg3/4Z2W+zucMy62RDR5lEQBi1mbdB8WkMLxMgZJc6YZRDx28LirrKLkgMn84/efa3umQvCRNo
	8W6JfNLA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52558 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xai6w-00000000OiL-18eX;
	Tue, 08 Dec 2026 04:57:10 +0530
Date: Mon, 7 Dec 2026 15:27:09 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Christopher de Guzman <christopher.deguzman@analog.com>
Cc: Guenter Roeck <linux@sinkhole.paloaltonetworks.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/3] hwmon: ltc2978: Document LT7170L and LT7171L support
Message-ID: <bc258be9-9a8d-45b9-904f-f9ad47f1ca81@roeck-us.net>
References: <20261125-ltc2978-lt7170l-lt7171l-v1-0-7b8d0d5f4266@analog.com>
 <20261125-ltc2978-lt7170l-lt7171l-v1-3-7b8d0d5f4266@analog.com>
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
In-Reply-To: <20261125-ltc2978-lt7170l-lt7171l-v1-3-7b8d0d5f4266@analog.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xai6w-00000000OiL-18eX
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:52558
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 38
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLPTHhCG3acDNhKFpVmnSR9XP7LMfvCgHaedk8ALhWcOGOf70yetiDTz29gAQgbToYazAjV8AjiCiabHDJrQ/t2v5Zv/WS9i/VOFngHAW9C5EkAO/Snh
 HPlJmW25YR26fJEWtLr1BM7m0vYEmwB2w0gbcUWMQkAAms+VRAZFvEdPKgLtnGoqEhzFGR7T5DiwesG2fTjxdVK77pBCkC1WTcXopF7/0bXg/kkPCN8RvAMx

On Wed, Nov 25, 2026 at 12:47:37AM +0800, Christopher de Guzman wrote:
> Document support for the LT7170L and LT7171L PMBus buck regulators.
> 
> Signed-off-by: Christopher de Guzman <christopher.deguzman@analog.com>

Applied.

Thanks,
Guenter
