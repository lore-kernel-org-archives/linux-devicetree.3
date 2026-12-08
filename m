Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752551;
	b=vKISoejnyzSuLZyIJoAD8dgRTfbYoVJC4vSNQhXTJTEQ6Op4h0MA+w7C/YgRC+WewD8P
	 VJUMYI7ajoJ95mNfdHJsCVF+rOhvPGiKjHVmn+hhA1ZwylPJE3A1d2J/4cR3o0kMJr1/n
	 q4EI+NSjMEHffPT0mFdlxVptojmPs5z2fTHlESPDGKvfoWNusDOr3cHiJ5xOL53V+ovkZ
	 ePS8W2+YX6yIalJ4aHKhtYXS8Xn8THPrXjf/Sq1Jc266ay3I8hrYFiwT1J929kYp+S6VZ
	 RiLlQlhUJmyOHJXsAWv7T/qey71d+slFuc+LAsn8TOJZmJmpTHN00DWKqG958f8huoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752551;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=PV9qclBovqfGQIJzoVmLbCS9HspYd2a8LDLG5GHsSBA=;
	b=GTGEBKOTTc6BZQlsGxtIxRaoDwQPxZPEKSuwnZfsppZvCq3LaNzOEZOnv0japIH/mfE9
	 bW7vy00ReD996f7B6Ahz7B+uUOYyCMzt7DBtHJFqiDqVEmdUF+tdvhTKlvLXmXXNJNOoD
	 LfxtjvAtmlziyXHfXjIucmmLCybTXSIfQ5tD1VvT7m17wXGCWASZqhI10/Wmgq209KRtF
	 +Keauj2UkhRQsCgBoiIgdbI9JFDzv2LYrDTUmvsI5QRjAIqzVnFlpIrNn9Jp+DrsiuCvF
	 Pwf93nqxET3xYe7s7rV9Zj1OemOH6A4pP3S1fuK8jK1sGm5Wl6MkLaQ0QBCbAL/D2vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=lGX7dudC;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DF1606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=lGX7dudC
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id aq7IxTdKkyb4YazPqxwAn7; Tue, 08 Dec 2026 17:55:51 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azPqxGE1kkya2azPqx3WFS; Tue, 08 Dec 2026 17:55:50 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1844a6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=MvuuwTCpAAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10 a=rJZlOtsc8RcA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=PV9qclBovqfGQIJzoVmLbCS9HspYd2a8LDLG5GHsSBA=; b=lGX7dudCVGMwT4fzMm9011LsOx
	pH7jzd2yV0vDGiq1XkM2CLFPT54mg4NWOzXeMmTcoJgw2/8Tb8Q1yUDObCeGcn9latpnkwoCWunsF
	3y5t+3ChbJw1z2IdIZ664N8u3NGxfqXgx8phUkjIWx42yTWsysLp7DfUhDgRKdDAiq+uxH1Ms9X/G
	kz+8Vz7cfJvTvTDuH1GNjyn6Onfo0uLkIoi7CtsTQyLX30Omikmtuek5ogw/6GVYMKb87eiwCNGmq
	VASX+coG5kXCopIVWSkadkMuq4FBVOQUXkEx9Q4DvdtJxbTlu7zCvVME3DlVOh/l1F4ZmrsaOp3EN
	qZ7e+wqQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40884 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazPp-000000019cU-3M4t;
	Tue, 08 Dec 2026 23:25:49 +0530
Date: Tue, 8 Dec 2026 09:55:48 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: linux-hwmon@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-doc@vger.kernel.org,
	devicetree@vger.kernel.org, debjit.ghosh@hpe.com
Subject: Re: [PATCH v3 3/3] dt-bindings: trivial-devices: add maxim,max20754
 compatible
Message-ID: <454495ba-f75d-48ba-90e2-a68162fddd4d@roeck-us.net>
References: <20261202012744.2802478-1-dghosh@juniper.net>
 <20261202012744.2802478-4-dghosh@juniper.net>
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
In-Reply-To: <20261202012744.2802478-4-dghosh@juniper.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazPp-000000019cU-3M4t
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40884
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 25
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFRI2FBB5nFMubajNLF5Wqs0I3oUgRtskVub0i4QKWy6bon1BRmv2sPq8trAmlb8YLUzKWK9+Kn8XlatHI8UUMKSv2vHFlgQ+2in34Q2E2qOoLMPKW+I
 S5v9qneiIi3m8whFO5NtCkyvbqWUekIXr6+KoPWEAnS5sZvnzb6IaSlWGWuhcvKGqqdI2OPHXAFpTNJRwXqXCbAECwPu4xmw70WboyvNm358lheAWkVXMODA

On Tue, Dec 01, 2026 at 05:27:44PM -0800, Debjit Ghosh wrote:
> From: Debjit Ghosh <debjit.ghosh@hpe.com>
> 
> Add maxim,max20754 compatible to documentation.
> 
> Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
