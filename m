Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685842;
	b=EreUTAFasqoel1ZjTLBFNkovEJK17JKw9HwoNFUrpLMF8a/Xt+o0YwUzkwwWnYhOw7zp
	 3tgUHJAatwCoBzP8/FwOi405TfsFgdvluHdU6BeCqQA8RuukQryGL5Nlt17mcuP/5WDcg
	 80z67seFt7Hd6J5Y4IxgiQN6ZAp1xkkLAHXborcXYYnbF2CN4Y5nnCbg31J527wFg2Ing
	 i9IA4fW7iS5+jQLsmzc5etYoxb1CVNG4JTTkkT8ycRAhNuxzmW8yUazdv2W8Vb4X4XZPu
	 DZnyUt4M+zC5UQZX9nlMwUFaSe5sV3Fpe4j6TyI1S8ofmfeh7H/CHug2e38CwddYWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685842;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=0+BWNa7lUlnLLVFq+xHaRt5hVMlA84UY/nC9mxTMWfE=;
	b=auaSH8EafquZ9rrwB5b/OT5czHF99zawkB9RpORT9+gJVbmOnCtxYxNDhGA0VTV2LLCN
	 VxhFjiyYmcVu+Mrs6lR5fnq1qOdjSVbGqhAZryEE01HgnoxD7EpjXg/vhOK4fuGaKi3Hr
	 8Dy0xTJwor4WabqGdxVaiKOLW/NnCtqZ0OUOl7u2g310HGXk+bQ4aeZg2HgmLtTGO9yJp
	 Cj6Rm0plmRDWKqjxzlihPf1igQpqsJNgEy+L1UVsYE0dVqruRQoAzeTGkUNzcyQbmzGMP
	 FFhKEURpMeqhbS4ogPdfrCQKS7r7OUKnnhokGywb8GUfRPtVyRaF8Dt3/DpDEQFRohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=U3BVoBG4;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A02606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 23:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=U3BVoBG4
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id ab1mxKHH9X1kwai3txjlu7; Mon, 07 Dec 2026 23:24:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ai3sxPRgdxnYNai3txpGIs; Mon, 07 Dec 2026 23:24:01 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b174011
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=XYAwZIGsAAAA:8 a=bfNfJUR6_U7Cw0WhEHIA:9 a=CjuIK1q_8ugA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=0+BWNa7lUlnLLVFq+xHaRt5hVMlA84UY/nC9mxTMWfE=; b=U3BVoBG4tdBCGvmYCY0zc2o+q0
	fpw5gGbjMvStuZs3YfDJOvKY7hI9OlTTYR/707aLiZVGCaBD/okISoCfPKVwu0iJsV3j2Zlge/2sW
	z5DVM+A6XyG1gy1FqstWH6m7hCTtd57GVC/NmFiMOzs2Lm7+MNU5H2KDLThO25tvcgVXuxupO/oqg
	5z+RfY8DuMxVJmG9z0k92kJPlHmQYBTyoe/u+RB98a74aGT89KLRIYS2kqgM27zaUNKOkZFY6FN65
	2gdevCKjG6aDH12UqS0yQ1jtQ+zIg9KrQI+kmAG/OQATxjdcm+rUpu9+kfmQ0aKjcdbDXpMUdL+Py
	wuR3AS5A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34158 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xai3s-00000000NKP-2nO4;
	Tue, 08 Dec 2026 04:54:00 +0530
Date: Mon, 7 Dec 2026 15:23:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Bruno Thomsen <bruno.thomsen@gmail.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: hwmon: ti,tmp401: Add channel nodes
 with label property
Message-ID: <ecc68563-ca23-4315-aa7f-abec93297bc1@roeck-us.net>
References: <20261206163717.13924-1-bruno.thomsen@gmail.com>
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
In-Reply-To: <20261206163717.13924-1-bruno.thomsen@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xai3s-00000000NKP-2nO4
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34158
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIG+nJ6pHknDHITHWEmkdYKBF839WH+ewEB84I1NXrq4bvAlqY24TGhwaUb+dzFpvVQ9WRmesWo0wAZ/MIaFy1yXt9PVhYwx1TMa5/A5uFymu0epfqiU
 OsVEG5k1OvJjmxKlI7tewfJt+5pFgDQ2W2dB5tJQQzoFoPtaZo3XvZKLfLpnjIW+D3xWPqMEtbFNQnjO4D6e5BkkRTEkejRO5JI0pF4kbU5/9ARezvNUMoFX

On Sun, Dec 06, 2026 at 05:37:16PM +0100, Bruno Thomsen wrote:
> TMP401, TMP411, TMP431 and TMP435 have one local and one remote
> temperature channel; TMP432 has two remote channels. The local channel
> measures the board where the chip sits and a remote channel measures
> whatever diode is wired to it, so only the board design says what each
> channel is.
> 
> kam,am335x-emperor-mini fits a TMP431 in place of the NXP SA56004 on
> kam,am335x-emperor, at the same I2C address. On both boards the local
> channel measures the baseboard and the remote channel the FPGA's
> thermal diode. national,lm90.yaml already lets the SA56004 name its
> channels through channel nodes with a label property; add the same
> nodes to ti,tmp401 so the TMP431 channels get the same names.
> 
> Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

Applied.

Thanks
Guenter
